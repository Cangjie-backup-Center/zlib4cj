// 3rd_party_lib:zlib4cj/build/zlib4cj

from zlib4cj import zlib.*
from std import unittest.*
from std import unittest.testmacro.*

@Test
public class DeflateTest1{
    @TestCase
    func mytest(): Unit {
        let deflate = Deflate()
        let res = deflate.deflateInit()
        let res1 = deflate.deflateInit(wrap: ZLIB, level: LEVEL_DEFAULT_COMPRESSION, wbits: DEF_WINDOW_BITS, mlevel: DEF_MEM_LEVEL, strategy: Z_DEFAULT_STRATEGY)
        @Assert(res, res1)
        let resend = deflate.deflateEnd()
        @Assert(resend, 0)
    }

    @TestCase
    func mytest1(): Unit {
        let deflate = Deflate()
        let res1 = deflate.deflateInit(level: 0)
        let res2 = deflate.deflateInit(level: 1)
        let res3 = deflate.deflateInit(level: 6)
        let res4 = deflate.deflateInit(level: 9)
        let res5 = deflate.deflateInit(level: 4)
        let res6 = deflate.deflateInit(level: 100)
        @Assert(res1, 0)
        @Assert(res2, 0)
        @Assert(res3, 0)
        @Assert(res4, 0)
        @Assert(res5, 0)
        @Assert(res6, 4)
        let resend = deflate.deflateEnd()
        @Assert(resend, 0)
    }

    @TestCase
    func mytest2(): Unit {
        let deflate = Deflate()
        let res1 = deflate.deflateInit(wbits: 8)
        let res2 = deflate.deflateInit(wbits: 11)
        let res3 = deflate.deflateInit(wbits: 15)
        let res4 = deflate.deflateInit(wbits: 100)
        let res5 = deflate.deflateInit(wbits: 3)
        @Assert(res1, 0)
        @Assert(res2, 0)
        @Assert(res3, 0)
        @Assert(res4, 4)
        @Assert(res5, 4)
        let resend = deflate.deflateEnd()
        @Assert(resend, 0)
    }

    @TestCase
    func mytest3(): Unit {
        let deflate = Deflate()
        let res1 = deflate.deflateInit(mlevel: 1)
        let res2 = deflate.deflateInit(mlevel: 8)
        let res3 = deflate.deflateInit(mlevel: 9)
        let res4 = deflate.deflateInit(mlevel: 7)
        let res5 = deflate.deflateInit(mlevel: 100)
        @Assert(res1, 0)
        @Assert(res2, 0)
        @Assert(res3, 0)
        @Assert(res4, 0)
        @Assert(res5, 4)
        let resend = deflate.deflateEnd()
        @Assert(resend, 0)
    }

    @TestCase
    func mytest4(): Unit {
        let deflate = Deflate()
        let res1 = deflate.deflateInit(strategy: 20)
        let res2 = deflate.deflateInit(strategy: 21)
        let res3 = deflate.deflateInit(strategy: 22)
        let res4 = deflate.deflateInit(strategy: 23)
        let res5 = deflate.deflateInit(strategy: 24)
        let res6 = deflate.deflateInit(strategy: 100)
        let res7 = deflate.deflateInit(strategy: 10)
        @Assert(res1, 0)
        @Assert(res2, 0)
        @Assert(res3, 0)
        @Assert(res4, 0)
        @Assert(res5, 0)
        @Assert(res6, 4)
        @Assert(res7, 4)
        let resend = deflate.deflateEnd()
        @Assert(resend, 0)
    }

    @TestCase
    func mytest5(): Unit {
        let deflate = Deflate()
        let res2 = deflate.deflateInit(wrap: ZLIB)
        let res3 = deflate.deflateInit(wrap: DEFLATE)
        @Assert(res2, 0)
        @Assert(res3, 0)
        let resend = deflate.deflateEnd()
        @Assert(resend, 0)
    }
}
