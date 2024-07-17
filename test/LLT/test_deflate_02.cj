// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import zlib4cj.*
import std.collection.* 
import std.io.*

main() { 
    // The compressible data is 0, result: error
    var data = Array<UInt8>(0, item: 0)
    var deflate = Deflate()
    var ret: UInt32
    ret = deflate.deflateInit()
    var flush = Z_NO_FLUSH
    var outbuf = Array<UInt8>(0, item: 0)
    deflate.setInBuf(data)
    deflate.setOutBuf(outbuf)
    ret = deflate.deflate(flush) 
    if(ret == Z_OK) {
        return -1
    }
    return 0
}

