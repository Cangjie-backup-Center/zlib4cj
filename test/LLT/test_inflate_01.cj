// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from zlib4cj import zlib.*
from std import collection.* 
from std import io.*

main() { 
    var data: Array<UInt8> = Array<UInt8>(3, item: 1)
    var inflate = Inflate()
    var ret = inflate.inflateInit(wbits: 7)
    if(ret != 7) {
        return -1
    }
    return 0
}

