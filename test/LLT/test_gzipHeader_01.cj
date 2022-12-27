// DEPENDENCE: README.md
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from zlib4cj import zlib.*
from std import collection.* 
from std import io.*
from std import os.*
from std import time.*
from std import os.posix.*
from std import fs.*

main() { 
    var path: String = getcwd()
    var fileName: String = "${path}/README.md"
    var data: Array<UInt8> = readFile(fileName) 
    // When wrap is set to zlib, setting the compression header fails
    let res1 = setDeflateGzipHeader(data, ZLIB, Z_DEFAULT_STRATEGY, LEVEL_BEST_SPEED, MIN_WINDOW_BITS, MIN_MEM_LEVEL)
    let res2 = getInflateGzipHead(data, ZLIB)

    if(res1 != -1 || res2 != -1 ) {
        return -1
    }
    return 0
}

func testGzipHeader(data: Array<UInt8>) {
    var desc: String = "test GzipHead"
    
}
func setDeflateGzipHeader(input: Array<UInt8>, wrap: WrapType, strategy: UInt32, level: UInt32, windowsBits: UInt32, memLevel: UInt32): Int64 {
    var compr = Array<UInt8>()
    var deflate = Deflate()
    var gzhead: GzHeader = GzHeader()
    var ret: UInt32 = deflate.deflateInit(strategy: strategy, level: level, wrap: wrap, mlevel: memLevel, wbits: windowsBits)
    if(ret != Z_OK) {
        return -1
    }
    gzhead.time = Int32(Time.now().second())
    gzhead.os = UNIX
    gzhead.extra = ArrayList<UInt8>("name".toUtf8Array())
    gzhead.comment = ArrayList<UInt8>("common".toUtf8Array())
    gzhead.hcrc = true
    ret = deflate.setGzipHeader(gzhead)
    if(ret != Z_OK) {
        return -1
    }
    return 0
    
}
func getInflateGzipHead(input: Array<UInt8>, wrap: WrapType): Int64 {
    var uncompr: ArrayList<UInt8> = ArrayList<UInt8>()
    var outbuf: Array<UInt8> = Array<UInt8>(input.size, item: 0)
    var gzhead: GzHeader = GzHeader()
    var inflate = Inflate()
    inflate.setInBuf(input)
    inflate.setOutBuf(outbuf)
    var ret: UInt32 = inflate.inflateInit(wrap: wrap)
    if(ret != Z_OK) {
        return -1
    }
    while(true) {
        ret = inflate.inflate(Z_NO_FLUSH)
        if(ret != Z_OK) {
            return -1
        }
    }
    return 0
}
func readFile(path: String): Array<UInt8> { 
    var data = Array<UInt8>()
    var fs = File(path, OpenOption.Open(true, false) )
    var readnum: Int64 = 0
    if (fs.canRead()) {
        data = fs.readToEnd()
    }
    return data
}   