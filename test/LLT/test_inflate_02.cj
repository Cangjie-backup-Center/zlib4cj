// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from zlib4cj import zlib.*
from std import collection.* 
from std import io.*

main() { 
    var data: Array<UInt8> = Array<UInt8>(3, item: 1)
    var dict: String = "#@"
    var inflate = Inflate()
    var retbuf: ArrayList<UInt8> = ArrayList<UInt8>() 
    var outbuf: Array<UInt8> = Array<UInt8>(data.size, item: 0)
    inflate.setInBuf(data) 
    inflate.setOutBuf(outbuf) 

    var ret = inflate.inflateInit()
    ret = inflate.inflate(Z_NO_FLUSH)
    ret = inflate.setDictionary(dict.toUtf8Array())
    if(ret != 4) {
        return -1
    }
    return 0
}

