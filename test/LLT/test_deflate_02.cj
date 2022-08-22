// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from zlib4cj import zlib.*
from std import collection.* 
from std import io.*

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

