// 3rd_party_lib:zlib4cj/build/zlib4cj

import zlib4cj.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
public class StreamTest3{
    @TestCase
    func mytest(): Unit {
        let stream = Stream()
        let arr: Array<UInt8> = Array<UInt8>([1,2,3,4,5])
        let res: Int64 = stream.setOutBuf(arr)
        @Assert(res, 5)
    }

    @TestCase
    func mytest1(): Unit {
        let stream = Stream()
        let arr: Array<UInt8> = Array<UInt8>()
        let res: Int64 = stream.setOutBuf(arr)
        @Assert(res, 0)
    }
}
