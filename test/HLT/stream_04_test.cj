// 3rd_party_lib:zlib4cj/build/zlib4cj

from zlib4cj import zlib.*
from std import unittest.*
from std import unittest.testmacro.*

@Test
public class StreamTest4{
    @TestCase
    func mytest(): Unit {
        let stream = Stream()
        let arr: Array<UInt8> = Array<UInt8>([1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
        // func setOutBuf(buf: Array<UInt8>, start: Int64, len: Int64): Int64
        // start < 0
        let res: Int64 = stream.setOutBuf(arr, -1, 0)
        @Assert(res, 0)
    }

    @TestCase
    func mytest2(): Unit {
        let stream = Stream()
        let arr: Array<UInt8> = Array<UInt8>([1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
        // 0 < start < buf.size 
        let res: Int64 = stream.setOutBuf(arr, 5, 10)
        @Assert(res, 5)
    }

    @TestCase
    func mytest3(): Unit {
        let stream = Stream()
        let arr: Array<UInt8> = Array<UInt8>([1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
        // start > buf.size
        let res: Int64 = stream.setOutBuf(arr, 15, 10)
        @Assert(res, 0)
    }

    @TestCase
    func mytest4(): Unit {
        let stream = Stream()
        let arr: Array<UInt8> = Array<UInt8>([1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
        // start > len
        let res: Int64 = stream.setOutBuf(arr, 7, 3)
        @Assert(res, 3)
    }

    @TestCase
    func mytest5(): Unit {
        let stream = Stream()
        let arr: Array<UInt8> = Array<UInt8>([1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
        // start < len
        let res: Int64 = stream.setOutBuf(arr, 3, 8)
        @Assert(res, 7)
    }

    @TestCase
    func mytest6(): Unit {
        let stream = Stream()
        let arr: Array<UInt8> = Array<UInt8>([1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
        // start = len
        let res: Int64 = stream.setOutBuf(arr, 5, 5)
        @Assert(res, 5)
    }

    @TestCase
    func mytest7(): Unit {
        let stream = Stream()
        let arr: Array<UInt8> = Array<UInt8>([1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
        // start = len
        let res: Int64 = stream.setOutBuf(arr, 5, -1)
        @Assert(res, 0)
    }

    @TestCase
    func mytest8(): Unit {
        let stream = Stream()
        let arr: Array<UInt8> = Array<UInt8>([1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
        // len > buf.size
        let res: Int64 = stream.setOutBuf(arr, 3, 15)
        @Assert(res, 7)
    }

    @TestCase
    func mytest9(): Unit {
        let stream = Stream()
        let arr: Array<UInt8> = Array<UInt8>([1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
        // 0 < len < buf.size
        let res: Int64 = stream.setOutBuf(arr, 3, 6)
        @Assert(res, 6)
    }

    @TestCase
    func mytest10(): Unit {
        let stream = Stream()
        let arr: Array<UInt8> = Array<UInt8>([1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
        // start + len > buf.size()
        let res: Int64 = stream.setOutBuf(arr, 7, 10)
        @Assert(res, 3)
    }

    @TestCase
    func mytest11(): Unit {
        let stream = Stream()
        let arr: Array<UInt8> = Array<UInt8>([1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
        // start + len < buf.size()
        let res: Int64 = stream.setOutBuf(arr, 2, 1)
        @Assert(res, 1)
    }

    @TestCase
    func mytest12(): Unit {
        let stream = Stream()
        let arr: Array<UInt8> = Array<UInt8>([1, 2, 3, 4, 5, 6, 7, 8, 9, 10])
        // start + len = buf.size()
        let res: Int64 = stream.setOutBuf(arr, 2, 8)
        @Assert(res, 8)
    }

    @TestCase
    func mytest13(): Unit {
        let stream = Stream()
        let arr: Array<UInt8> = Array<UInt8>()
        // buf 为空,start = 0,len = 0
        let res: Int64 = stream.setOutBuf(arr, 0, 0)
        @Assert(res, 0)
    }

}
