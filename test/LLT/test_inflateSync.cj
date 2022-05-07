// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from test import zlib.*
from std import collection.* 
from std import io.*

main() { 
    var fileName: String = "../../../../README.md"
    var data: Array<UInt8> = readFile(fileName) 
    // Normal data test inflateSync, result: success
    testInflateSync(data)  
}

func testInflateSync(data: Array<UInt8>): Unit {
    var compr: Array<UInt8> = deflateWithFullFlush(data)
    if(compr.size() > 0) {
        compr[2] += 1
    }
    var uncompr: Array<UInt8> = inflateWithSync(compr, data.size())
    checkSyncResult(data, uncompr)
}

func deflateWithFullFlush(data: Array<UInt8>): Array<UInt8> {
    var deflate = Deflate()
    if(deflate.deflateInit(mlevel: 1) != Z_OK) {
        println("error compressFullFlush() -> deflateInit(): ${deflate.message}")
        return Array<UInt8>()
    }

    var comprLen: Int64 = deflate.deflateBound(data.size())
    var compr = Array<UInt8>(comprLen, item: 0)
    deflate.setInBuf(data, 0, 2)
    deflate.setOutBuf(compr)
    if(deflate.deflate(Z_FULL_FLUSH) != Z_OK) {
        println("error compressFullFlush() -> deflate(Z_FULL_FLUSH): ${deflate.message}")
        return Array<UInt8>()
    }
    deflate.setInBuf(data, 2, data.size() - 2)
    if(deflate.deflate(Z_FINISH) != Z_STREAM_END) {
        println("error compressFullFlush() -> deflate(Z_FINISH): ${deflate.message}")
        return Array<UInt8>()
    }
    return compr[0..deflate.getTotalOut()]
}

func inflateWithSync(comprData: Array<UInt8>, sourceDataLen: Int64): Array<UInt8> {
    var inflate = Inflate()
    if(inflate.inflateInit() != Z_OK) {
        println("error inflateWithSync() -> inflateInit: ${inflate.message}")
        return Array<UInt8>()
    }
    var uncompr: Array<UInt8> = Array<UInt8>(sourceDataLen, item: 0)
    inflate.setInBuf(comprData)
    inflate.setOutBuf(uncompr)
    while(true) {
        var ret = inflate.inflate(Z_FINISH)
        match {
            case ret == Z_STREAM_END =>
                break
            case _ =>
                ret = inflate.inflateSync()
                if(ret != Z_OK) {
                    println("error inflateWithSync() -> inflateSync: ${inflate.message}")
                    return Array<UInt8>()
                }
        }
    }
    return uncompr[0..inflate.getTotalOut()]
} 
func checkSyncResult(sourceData: Array<UInt8>, uncomprData: Array<UInt8>): Unit {
    if(uncomprData.size() > 0) {
        var sIndex: Int64 = sourceData.size() - 1
        var uIndex: Int64 = uncomprData.size() -1
        while (sIndex >= 0 && uIndex >= 0) {
            if(sourceData[sIndex] != uncomprData[uIndex]) {
                println("failed: test inflateSync")
                return
            }
            sIndex--
            uIndex--
        }
         println("success: test inflateSync")
    } else {
        println("failed: test inflateSync")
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