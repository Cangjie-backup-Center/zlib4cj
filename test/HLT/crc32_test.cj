// 3rd_party_lib:zlib4cj/build/zlib4cj

from std import unittest.*
from std import unittest.testmacro.*

from zlib4cj import zlib.*

@Test
public class Mytest {

    @TestCase
    func mytest (): Unit {
        // buf.size = 0
        var check: UInt32 = 0
        var buf = Array<UInt8>()
        var result: UInt32 = crc32(check, buf, 0, buf.size)
        @Assert(result, UInt32(0))

        // buf.size < 8
        check = 0
        var buf2: Array<UInt8> = [1,2,3,4,5]
        var result2: UInt32 = crc32(check, buf2, 0, buf2.size)
        @Assert(result2, UInt32(1191942644))

        // buf.size < 8
        check = 100
        var buf3: Array<UInt8> = [1,2,3,4,5]
        var result3: UInt32 = crc32(check, buf3, 0, buf3.size)
        @Assert(result3, UInt32(733563001))

        // buf.size > 8
        check = 100
        var buf4: Array<UInt8> = [1,2,3,4,5,4,5,6,6,1,255]
        var result4: UInt32 = crc32(check, buf4, 0, buf4.size)
        @Assert(result4, UInt32(3883955959))
    }
}