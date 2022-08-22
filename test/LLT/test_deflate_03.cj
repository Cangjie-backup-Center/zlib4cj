// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from zlib4cj import zlib.* 
from std import collection.* 
from std import io.*

main() { 
    // Output > data to be compressed , flush = Z_ FINISH, ret = Z_ STREAM_ END = 1, result: error
    var data = Array<UInt8>(100, item: 1)
    var deflate = Deflate()
    var ret: UInt32
    ret = deflate.deflateInit()
    var outbuf = Array<UInt8>(10000, item: 0)
    deflate.setInBuf(data)
    deflate.setOutBuf(outbuf)
    ret = deflate.deflate(Z_FINISH)
    if(ret == Z_OK) {
        return -1
    }
    return 0
    
}

