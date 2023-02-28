// 3rd_party_lib:zlib4cj/build/zlib4cj

from zlib4cj import zlib.*
from std import unittest.*
from std import unittest.testmacro.*

@Test
public class DeflateTest2{
    @TestCase
    func mytest(): Unit {
        let deflate = Deflate()
        let res = deflate.deflate(15)
        let res1 = deflate.deflate(5)
        let res2 = deflate.deflate(20)
        @Assert(res, 4)
        @Assert(res1, 4)
        @Assert(res2, 4)
        let resend = deflate.deflateEnd()
        @Assert(resend, 0)
    }

    @TestCase
    func mytest1(): Unit {
        let deflate = Deflate()
        let res = deflate.deflateBound(100)
        @Assert(res, 113)
        let resend = deflate.deflateEnd()
        @Assert(resend, 0)
    }
}
