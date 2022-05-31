// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from test import zlib.*
from std import collection.* 
from std import io.*
from std import os.*
from std import time.*

main() { 
    var fileName: String = "../../../../README.md"
    var data: Array<UInt8> = readFile(fileName) 
    // Normal data test GzipHeader, result: success
    testGzipHeader(data)  
}

func testGzipHeader(data: Array<UInt8>) {
    var desc: String = "test GzipHead"
    let (comprD, gzheadD) = setDeflateGzipHeader(data, GZIP, Z_DEFAULT_STRATEGY, LEVEL_BEST_SPEED, MIN_WINDOW_BITS, MIN_MEM_LEVEL)
    let (uncompr, gzheadI) = getInflateGzipHead(comprD, GZIP)
    checkGzipHead(gzheadD,gzheadI)
    checkResult(data, uncompr, desc)
}
func setDeflateGzipHeader(input: Array<UInt8>, wrap: WrapType, strategy: UInt32, level: UInt32, windowsBits: UInt32, memLevel: UInt32): (Array<UInt8>, GzHeader) {
    var compr = Array<UInt8>()
    var deflate = Deflate()
    var gzhead: GzHeader = GzHeader()
    var ret: UInt32 = deflate.deflateInit(strategy: strategy, level: level, wrap: wrap, mlevel: memLevel, wbits: windowsBits)
    if(ret != Z_OK) {
        println("error setDeflateGzipHead() -> deflateInit(): ${deflate.message}")
        return (compr, gzhead)
    }
    gzhead.time = Int32(Time.now().second())
    gzhead.os = UNIX
    gzhead.extra = ArrayList<UInt8>("name".toUtf8Array())
    gzhead.comment = ArrayList<UInt8>("common".toUtf8Array())
    gzhead.hcrc = true
    ret = deflate.setGzipHeader(gzhead)
    if(ret != Z_OK) {
        println("error setDeflateGzipHead() -> setDeflateGzipHead(): ${deflate.message}")
        return (compr, gzhead)
    }
    var outbuflen = deflate.deflateBound(input.size())
    var outbuf = Array<UInt8>(outbuflen, item: 0)
    deflate.setInBuf(input)
    deflate.setOutBuf(outbuf)
    ret = deflate.deflate(Z_FINISH)
    match {
        case ret == Z_STREAM_END => 
            if(deflate.isHaveOutData()) {
                compr = outbuf[0..deflate.getOutDataLength()]
                deflate.resetOutBuf()
            }
        case _ =>
            println("error setDeflateGzipHead() -> deflate(): ${deflate.message}")
            return (compr, gzhead)
    }
    return (compr, gzhead)
}
func getInflateGzipHead(input: Array<UInt8>, wrap: WrapType):( ArrayList<UInt8>, GzHeader) {
    var uncompr: ArrayList<UInt8> = ArrayList<UInt8>()
    var outbuf: Array<UInt8> = Array<UInt8>(input.size(), item: 0)
    var gzhead: GzHeader = GzHeader()
    var inflate = Inflate()
    inflate.setInBuf(input)
    inflate.setOutBuf(outbuf)
    var ret: UInt32 = inflate.inflateInit(wrap: wrap)
    if(ret != Z_OK) {
        println("error setDeflateGzipHead() -> inflateInit(): ${inflate.message}")
        return (uncompr, gzhead)
    }
    while(true) {
        ret = inflate.inflate(Z_NO_FLUSH)
        match {
            case ret == Z_OK => 
                if(inflate.isHaveOutData()) {
                    uncompr.appendAll(outbuf[0..inflate.getOutDataLength()])
                    inflate.resetOutBuf()
                }
            case ret == Z_STREAM_END => 
                uncompr.appendAll(outbuf[0..inflate.getOutDataLength()])
                inflate.resetOutBuf()
                break
            case _ => 
                println("error setDeflateGzipHead() -> inflate(): ${inflate.message}")
                return (uncompr, gzhead)
        }
    }
    ret = inflate.getGzipHeader(gzhead)
    if(ret != Z_OK) {
        println("error setDeflateGzipHead() -> getGzipHeader(): ${inflate.message}")
       
    }
    return (uncompr, gzhead)
}

func checkGzipHead(gzheadD: GzHeader, gzheadI: GzHeader) {
    if(gzheadD.time == gzheadI.time &&
       gzheadD.os == gzheadI.os &&
       gzheadD.hcrc == gzheadI.hcrc &&
       gzheadD.extra == gzheadI.extra &&
       gzheadD.name == gzheadI.name &&
       gzheadD.comment == gzheadI.comment
    ) {
        println("success: the GzipHead same")
    } else {
        println("success: the GzipHead different")
    }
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