// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from std import unittest.*
from std import unittest.testmacro.*

from zlib4cj import zlib.*

main() { 
    var check: UInt32 = 0
    var result: UInt32 = adler32(check, Array<UInt8>(), 0, 0)

    if(result != UInt32(1)) {
        return -1
    } 

    var buf1: Array<UInt8> = [255]
    check = UInt32(100)
    var result1: UInt32 = adler32(check, buf1, 0, buf1.size)

    if(result1 != UInt32(23265635)) {
        return -1
    } 

    return 0
}