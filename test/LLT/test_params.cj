// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from test import zlib.*
from std import collection.* 
from std import io.*
from std import format.*

main() { 
    var fileName: String = "../../../../README.md"
    var data: Array<UInt8> = readFile(fileName) 
    testParams(data)     
}
func testParams(data: Array<UInt8>): Unit {
    testWrap(data)
}
func testWrap(data: Array<UInt8>): Unit {
    testStrategy(data, ZLIB)
    testStrategy(data, GZIP)
    testStrategy(data, DEFLATE)
}
func testStrategy(data: Array<UInt8>, wrap: WrapType): Unit {
    testLevel(data, wrap, Z_DEFAULT_STRATEGY)
    testLevel(data, wrap, Z_FILTERED)
    testLevel(data, wrap, Z_HUFFMAN_ONLY)
    testLevel(data, wrap, Z_RLE)
    testLevel(data, wrap, Z_FIXED)
}
func testLevel(data: Array<UInt8>, wrap: WrapType, strategy: UInt32): Unit {
    if(strategy == Z_DEFAULT_STRATEGY || strategy == Z_FILTERED || strategy == Z_FIXED) {
        testWindowBits(data, wrap, strategy, LEVEL_NO_COMPRESSION)
        testWindowBits(data, wrap, strategy, LEVEL_BEST_SPEED)
        testWindowBits(data, wrap, strategy, LEVEL_DEFAULT_COMPRESSION)
        testWindowBits(data, wrap, strategy, LEVEL_BEST_COMPRESSION)
    } else {
        testWindowBits(data, wrap, strategy, LEVEL_DEFAULT_COMPRESSION)
    }
}
func testWindowBits(data: Array<UInt8>, wrap: WrapType, strategy: UInt32, level: UInt32): Unit {
    testMemoryLevel(data, wrap, strategy, level, MIN_WINDOW_BITS)
    testMemoryLevel(data, wrap, strategy, level, MAX_WINDOW_BITS)
}
func testMemoryLevel(data: Array<UInt8>, wrap: WrapType, strategy: UInt32, level: UInt32, windowBits: UInt32): Unit {
    testBuffer(data, wrap, strategy, level, windowBits, MIN_MEM_LEVEL)
    testBuffer(data, wrap, strategy, level, windowBits, MAX_MEM_LEVEL)
}
func testBuffer(data: Array<UInt8>, wrap: WrapType, strategy: UInt32, level: UInt32, windowBits: UInt32, memLevel: UInt32): Unit {
    var strWrap: String
    match (wrap){
        case GZIP => strWrap = "GZIP"
        case ZLIB => strWrap = "ZLIB"
        case DEFLATE => strWrap = "DEFLATE"
    }
    var paramsInfo: String = "wrap:" + strWrap + "strategy:" + strategy.format("") + "level:" + level.format("") + "windowBits:" + windowBits.format("") + "memLevel:" + memLevel.format("")
    var desc: String = ""
    var bufSize: Int64
    var compr: ArrayList<UInt8>
    var uncompr: ArrayList<UInt8>

    bufSize = 1
    desc = paramsInfo + "bufSize:" + bufSize.format("")
    compr = testDeflateSmallBuffer(data, bufSize, wrap, strategy, level, windowBits, memLevel)
    uncompr = testInflateSmallBuffer(compr, bufSize, wrap)
    checkResult(data, uncompr, desc)

    bufSize = 100
    desc = paramsInfo + "bufSize:" + bufSize.format("")
    compr = testDeflateSmallBuffer(data, bufSize, wrap, strategy, level, windowBits, memLevel)
    uncompr = testInflateSmallBuffer(compr, bufSize, wrap)
    checkResult(data, uncompr, desc)

    bufSize = 300
    desc = paramsInfo + "bufSize:" + bufSize.format("")
    compr = testDeflateSmallBuffer(data, bufSize, wrap, strategy, level, windowBits, memLevel)
    uncompr = testInflateSmallBuffer(compr, bufSize, wrap)
    checkResult(data, uncompr, desc)

    desc = paramsInfo + "LargeArrayList"
    compr = testDeflateLargeBuffer(data, bufSize, wrap, strategy, level, windowBits, memLevel)
    uncompr = testInflateLargeBuffer(compr, wrap)
    checkResult(data, uncompr, desc)
}
func testDeflateSmallBuffer(input: Array<UInt8>, bufSize: Int64, wrap: WrapType, strategy: UInt32, level: UInt32, windowBits: UInt32, memLevel: UInt32): ArrayList<UInt8> {
    var compr = ArrayList<UInt8>()
    var deflate = Deflate()
    var ret = deflate.deflateInit(wrap: wrap, strategy: strategy, level: level, wbits: windowBits, mlevel: memLevel)
    if(ret != Z_OK) {
        println("error testDeflateSmallBuffer() -> deflateInit(): ${deflate.message}")
        return compr
    }
    
    var flush = Z_NO_FLUSH
    var outbuf = Array<UInt8>(bufSize, item: 0)
    var start: Int64 = 0
    var len: Int64 = bufSize
    if(bufSize >= (input.size() - start)) {
        len = input.size() - start
    }
    start += deflate.setInBuf(input, start, len)
    deflate.setOutBuf(outbuf)
    while (true) {
        ret = deflate.deflate(flush) 
        match { 
            case ret == Z_OK => 
                if (deflate.isInbufEmpty()) { 
                    if(len >= (input.size() - start)) {
                        len = input.size() - start
                        flush = Z_FINISH
                    }
                    start += deflate.setInBuf(input, start, len)
                } 
                if (deflate.isHaveOutData()) {
                    compr.appendAll(outbuf[0..deflate.getOutDataLength()]) 
                    deflate.resetOutBuf() 
                }
            case ret == Z_STREAM_END => 
                if (deflate.isHaveOutData()) {
                    compr.appendAll(outbuf[0..deflate.getOutDataLength()]) 
                    deflate.resetOutBuf() 
                }
                break 
            case _ => 
                println("error testDeflateSmallBuffer() -> deflate(): ${deflate.message}") 
                return compr 
        } 
    }
    return compr
}

func testInflateSmallBuffer(buf: ArrayList<UInt8>, bufSize: Int64, wrap: WrapType): ArrayList<UInt8> {
    var input: Array<UInt8> = Array<UInt8>(buf)
    var uncompr: ArrayList<UInt8> = ArrayList<UInt8>()
    var inflate = Inflate()
    if(inflate.inflateInit(wrap: wrap) != Z_OK) {
        println("error testInflateSmallBuffer() -> inflateInit(): ${inflate.message}")
        return uncompr
    }
    var outbuf = Array<UInt8>(bufSize, item: 0)
    var start: Int64 = 0
    var len: Int64 = bufSize
    if(bufSize >= (input.size() - start)) {
        len = input.size() - start
    }
    start += inflate.setInBuf(input, start, len)
    inflate.setOutBuf(outbuf)
    var ret: UInt32
    while (true) {
        ret = inflate.inflate(Z_NO_FLUSH) 
        match { 
            case ret == Z_OK => 
                if (inflate.isInbufEmpty()) { 
                    if(len >= (input.size() - start)) {
                        len = input.size() - start
                    }
                    start += inflate.setInBuf(input, start, len)
                } 
                if (inflate.isHaveOutData()) {
                    uncompr.appendAll(outbuf[0..inflate.getOutDataLength()]) 
                    inflate.resetOutBuf() 
                }
            case ret == Z_STREAM_END => 
                if (inflate.isHaveOutData()) {
                    uncompr.appendAll(outbuf[0..inflate.getOutDataLength()]) 
                    inflate.resetOutBuf() 
                }
                break 
            case _ => 
                println("error testInflateSmallBuffer() -> inflate(): ${inflate.message}") 
                return uncompr 
        } 
    }
    return uncompr
}
func testDeflateLargeBuffer(input: Array<UInt8>, bufSize: Int64, wrap: WrapType, strategy: UInt32, level: UInt32, windowBits: UInt32, memLevel: UInt32): ArrayList<UInt8> {
    var compr = ArrayList<UInt8>()
    var deflate = Deflate()
    var ret = deflate.deflateInit(wrap: wrap, strategy: strategy, level: level, wbits: windowBits, mlevel: memLevel)
    if(ret != Z_OK) {
        println("error testDeflateLargeBuffer() -> deflateInit(): ${deflate.message}")
        return compr
    }
    
    var outBufSize = deflate.deflateBound(input.size())
    var outbuf = Array<UInt8>(outBufSize, item: 0)
    deflate.setInBuf(input)
    deflate.setOutBuf(outbuf)
    ret = deflate.deflate(Z_FINISH)
    match {
        case ret == Z_STREAM_END => 
            if(deflate.isHaveOutData()) {
                compr.appendAll(outbuf[0..deflate.getOutDataLength()])
            }
        case _ => 
            println("error testDeflateSmallBuffer() -> deflate(): ${deflate.message}")
            return compr
    }
    return compr
}

func testInflateLargeBuffer(buf: ArrayList<UInt8>, wrap: WrapType): ArrayList<UInt8> {
    var input: Array<UInt8> = Array<UInt8>(buf)
    var uncompr: ArrayList<UInt8> = ArrayList<UInt8>()
    var inflate = Inflate()
    if(inflate.inflateInit(wrap: wrap) != Z_OK) {
        println("error testInflateLargeBuffer() -> inflateInit(): ${inflate.message}")
        return uncompr
    }
    var outbuf = Array<UInt8>(input.size(), item: 0)
    inflate.setInBuf(input)
    inflate.setOutBuf(outbuf)

    var ret: UInt32
    while (true) {
        ret = inflate.inflate(Z_NO_FLUSH) 
        match { 
            case ret == Z_OK => 
                if (inflate.isHaveOutData()) {
                    uncompr.appendAll(outbuf[0..inflate.getOutDataLength()]) 
                    inflate.resetOutBuf() 
                } 
            case ret == Z_STREAM_END => 
                if (inflate.isHaveOutData()) {
                    uncompr.appendAll(outbuf[0..inflate.getOutDataLength()]) 
                    inflate.resetOutBuf() 
                }
                break 
            case _ => 
                println("error testInflateLargeBuffer() -> inflate(): ${inflate.message}") 
                return uncompr 
        } 
    }
    return uncompr
}
func readFile(path: String): Array<UInt8> { 
    var data = Array<UInt8>()
    var fs = FileStream(path, ReadOnly)
    var readnum: Int64 = 0
    if (fs.openFile()) {
        var size = fs.seek(0, EndPos)
        fs.seek(0, BeginPos)
        data = Array<UInt8>(size, item: 0)
        readnum = fs.read(data, 0, size)
        if (readnum != size) {
            println("read file failed: ${path}\n")
        }
    }
    return data
}   
func compareBuffer(input: Array<UInt8>, uncompr: ArrayList<UInt8>): Bool {
    if (input.size() != uncompr.size()) {
        return false
    }
    for (i in 0..input.size()) {
        if (input[i] != uncompr[i]) {
            return false
        }
    }
    return true
}
func checkResult(input: Array<UInt8>, uncompr: ArrayList<UInt8>, desc: String): Unit {
    if (compareBuffer(input, uncompr)) {
        print("successed: ${desc}\n")
    } else {
        print("failed: ${desc}\n")
    }
}