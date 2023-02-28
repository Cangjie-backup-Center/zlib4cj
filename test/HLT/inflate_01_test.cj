// 3rd_party_lib:zlib4cj/build/zlib4cj

from zlib4cj import zlib.*
from std import unittest.*
from std import unittest.testmacro.*

@Test
public class InflateTest{
    @TestCase
    func mytest(): Unit {
        let deflate = Inflate()
        let res = deflate.inflateInit()
        let res1 = deflate.inflateInit(wrap: ZLIB, wbits: DEF_WINDOW_BITS, ischeck: true)
        let resend = deflate.inflateEnd()
        @Assert(res, res1)
        @Assert(resend, 0)
    }

    @TestCase
    func mytest1(): Unit {
        let deflate = Inflate()
        let res1 = deflate.inflateInit(wbits: 8)
        let res2 = deflate.inflateInit(wbits: 11)
        let res3 = deflate.inflateInit(wbits: 15)
        let res4 = deflate.inflateInit(wbits: 100)
        let res5 = deflate.inflateInit(wbits: 3)
        let resend = deflate.inflateEnd()
        @Assert(res1, 0)
        @Assert(res2, 0)
        @Assert(res3, 0)
        @Assert(res4, 7)
        @Assert(res5, 7)
        @Assert(resend, 0)
    }

    @TestCase
    func mytest2(): Unit {
        let deflate = Inflate()
        let res2 = deflate.inflateInit(wrap: ZLIB)
        let res3 = deflate.inflateInit(wrap: DEFLATE)
        let resend = deflate.inflateEnd()
        @Assert(res2, 0)
        @Assert(res3, 0)
        @Assert(resend, 0)
    }
}
