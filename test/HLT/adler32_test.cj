// 3rd_party_lib:zlib4cj/build/zlib4cj

from std import unittest.*
from std import unittest.testmacro.*

from zlib4cj import zlib.*

@Test
public class Mytest {

    @TestCase
    func mytest (): Unit {
        var check: UInt32 = 0
        var result: UInt32 = adler32(check, Array<UInt8>(), 0, 0)
        @Assert(result, UInt32(1))

        // buf.size = 1 && check + UInt32(buf[0]) < 65521
        var buf1: Array<UInt8> = [255]
        check = UInt32(100)
        var result1: UInt32 = adler32(check, buf1, 0, buf1.size)
        @Assert(result1, UInt32(23265635))

        // buf.size = 1 && check + UInt32(buf[0]) > 65521
        check = UInt32(7000)
        var buf2: Array<UInt8> = [255]
        var result2: UInt32 = adler32(check, buf2, 0, buf2.size)
        @Assert(result2, UInt32(475470935))

        // buf.size < 16
        check = 0
        var buf3: Array<UInt8> = [1, 2, 3, 4, 5]
        var result3: UInt32 = adler32(check, buf3, 0, buf3.size)
        @Assert(result3, UInt32(2293775))

        // buf.size < 16
        check = UInt32(7000)
        var buf4: Array<UInt8> = [1, 2, 3, 4, 255]
        var result4: UInt32 = adler32(check, buf4, 0, buf4.size)
        @Assert(result4, UInt32(2312445025))

        // buf.size > 5552
        check = UInt32(7000)
        var buf5: Array<UInt8> = Array<UInt8>(5555, item: 1)
        var result5: UInt32 = adler32(check, buf5, 0, buf5.size)
        @Assert(result5, UInt32(4286198027))

        // buf.size > 5552
        check = UInt32(0)
        var buf6: Array<UInt8> = Array<UInt8>(5555, item: 1)
        var result6: UInt32 = adler32(check, buf6, 0, buf6.size)
        @Assert(result6, UInt32(2251494835))
    }
}