// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from zlib4cj import zlib.*
from std import collection.* 
from std import io.*

main() { 
    var deflate = Deflate()
    var ret: String = ""
    
    // level: 0-9 strategy: 10-24 mlevel: 1-9 wbits: 8-15
    // Parameter is out of range, result: error
    var arrLevel: Array<UInt32> = [10]
    var arrmLevel: Array<UInt32> = [0, 10]
    var arrStrategy: Array<UInt32> = [9, 25]
    var arrWbits: Array<UInt32> = [7, 16]

    for(i in 0..arrLevel.size()) {
        ret = deflate.deflateInit(level: arrLevel[i]).toString()
    }
    for(i in 0..arrStrategy.size()) {
        ret = ret.concat(deflate.deflateInit(strategy: arrStrategy[i]).toString())
    }
    for(i in 0..arrmLevel.size()) {
        ret = ret.concat(deflate.deflateInit(mlevel: arrmLevel[i]).toString())
    }
    for(i in 0..arrWbits.size()) {
        ret = ret.concat(deflate.deflateInit(wbits: arrWbits[i]).toString())
    }
    if(ret == "0000000") {
        return -1
    }
    return 0
}
