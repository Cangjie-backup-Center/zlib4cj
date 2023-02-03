// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from zlib4cj import zlib.*

main() { 
    var stream: Stream = Stream()
    var arr: Array<UInt8> = Array<UInt8>(10,item: 0)
    var res1 = stream.setInBuf(arr, 4, 7)
    var res2 = stream.setOutBuf(arr, 4, 7)
    var ret = stream.getTotalIn()
    if(res1 != 6 || res2 != 6 || ret != 0) {
        return -1
    }
    return 0
}