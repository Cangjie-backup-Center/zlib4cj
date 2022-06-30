// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from test import zlib.*
from std import collection.* 
from std import io.*


main() { 
    var fileName: String = "../../../../README.md" 
    var data: Array<UInt8> = readFile(fileName)
    // Normal data test setDictionary
    testDictionary(data)      
}

func testDictionary(data: Array<UInt8>): Unit { 
    compressAndUncompressSetD(data, "UInt Array func") 
    compressAndUncompressSetD(data, "deflate inflate zlib") 
}
func compressAndUncompressSetD(data: Array<UInt8>, strDictionary: String): Unit { 
    let buf: Array<UInt8> = compressSetDictionary(data, strDictionary) 
    let retbuf: ArrayList<UInt8> = uncompressSetDictionary(buf, strDictionary) 
    checkResult(data, retbuf, "test dictionary: " + strDictionary) 
}
func compressSetDictionary(inbuf: Array<UInt8>, strDictionary: String): Array<UInt8> { 
    var deflate: Deflate = Deflate() 
    if (deflate.deflateInit() != Z_OK) { 
        println("error compressSetDictionary() -> deflateInit(): ${deflate.message}") 
    }
    var outlen: Int64 = deflate.deflateBound(inbuf.size()) 
    var outbuf: Array<UInt8> = Array<UInt8>(outlen, item: 0) 
    deflate.setInBuf(inbuf) 
    deflate.setOutBuf(outbuf) 
    if (deflate.setDictionary(strDictionary.toUtf8Array()) != Z_OK) {
        println("error compressSetDictionary() -> setDictionary(): ${deflate.message}") 
    }
    if (deflate.deflate(Z_FINISH) != Z_STREAM_END) { 
        println("error compressSetDictionary() -> deflate(): ${deflate.message}") 
    }
    var retbuf: Array<UInt8> = outbuf[0..deflate.getOutDataLength()] 
    return retbuf 
}
func uncompressSetDictionary(inbuf: Array<UInt8>, strDictionary: String): ArrayList<UInt8> { 
    var retbuf: ArrayList<UInt8> = ArrayList<UInt8>() 
    var outbuf: Array<UInt8> = Array<UInt8>(inbuf.size(), item: 0) 
    var inflate: Inflate = Inflate() 
    inflate.setInBuf(inbuf) 
    inflate.setOutBuf(outbuf) 
    if (inflate.inflateInit() != Z_OK) { 
        println("error uncompressSetDictionary() -> inflateInit(): ${inflate.message}") 
    }
    var ret: UInt32
    while (true) { 
        ret = inflate.inflate(Z_NO_FLUSH) 
        match { 
            case ret == Z_NEED_DICT =>
                if (inflate.setDictionary(strDictionary.toUtf8Array()) != Z_OK) { 
                    println("error uncompressSetDictionary() -> setDictionary(): ${inflate.message}") 
                } 
            case ret == Z_OK => 
                if (inflate.isHaveOutData()) { 
                    retbuf.appendAll(outbuf[0..inflate.getOutDataLength()])
                    inflate.resetOutBuf() 
                } 
            case ret == Z_STREAM_END => 
                if (inflate.isHaveOutData()) {
                    retbuf.appendAll(outbuf[0..inflate.getOutDataLength()])
                    inflate.resetOutBuf() 
                }
                break 
            case _ => 
                println("error uncompressSetDictionary() -> inflate(): ${inflate.message}") 
                break 
        } 
    }
    return retbuf 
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