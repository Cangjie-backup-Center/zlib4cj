// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from zlib4cj import zlib.*
from std import collection.* 
from std import io.*

main() { 
    // flush >= Z_TREES || flush < Z_NO_FLUSH  ret = Z_STREAM_ERROR, result: error
    var data = Array<UInt8>(100, item: 1)
    var deflate = Deflate()
    var ret: UInt32
    ret = deflate.deflateInit()
    var outBufSize = deflate.deflateBound(data.size())
    var outbuf = Array<UInt8>(outBufSize, item: 0)
    deflate.setInBuf(data)
    deflate.setOutBuf(outbuf)
    ret = deflate.deflate(100)
    if(ret == Z_OK) {
        return -1
    }
    return 0
}

