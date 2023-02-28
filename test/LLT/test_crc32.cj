// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from std import unittest.*
from std import unittest.testmacro.*

from zlib4cj import zlib.*

main() { 
    var check: UInt32 = 0
    var buf = Array<UInt8>()
    var result: UInt32 = crc32(check, buf, 0, buf.size)

    if(result != UInt32(0)) {
        return -1
    } 

    check = 0
    var buf2: Array<UInt8> = [1,2,3,4,5]
    var result2: UInt32 = crc32(check, buf2, 0, buf2.size)

    if(result2 != UInt32(1191942644)) {
        return -1
    } 

    return 0
}