// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from zlib4cj import zlib.*

main() { 
    var stream: Stream = Stream()
    var arr: Array<UInt8> = Array<UInt8>(10,item: 0)
    var res1 = stream.setInBuf(arr, 11, 0)
    var res2 = stream.setOutBuf(arr, 11, 0)
    if(res1 != 0 || res2 != 0) {
        return -1
    }
    return 0
}