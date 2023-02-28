// 3rd_party_lib:zlib4cj/build/zlib4cj

from zlib4cj import zlib.*
from std import unittest.*
from std import unittest.testmacro.*

@Test
public class StreamTest5{
    @TestCase
    func mytest(): Unit {
        let stream = Stream()
        let arrin: Array<UInt8> = Array<UInt8>([1,2,3,4,5,6,7,8,9,10,11,12,13,14])
        let arrout: Array<UInt8> = Array<UInt8>([1,2,3,4,5,6,7,8,9,10])
        let resin: Int64 = stream.setInBuf(arrin,4,14)
        let resout: Int64 = stream.setOutBuf(arrout,4,10)

        let isIn = stream.isInbufEmpty()
        let isOut = stream.isHaveOutData()
        let totalin = stream.getTotalIn()
        let totalout = stream.getTotalOut()
        let dataLength = stream.getOutDataLength()
        let resetIn = stream.resetOutBuf()

        @Assert(isIn, false)
        @Assert(isOut, true)
        @Assert(totalin, 0)
        @Assert(totalout, 0)
        @Assert(dataLength, 4)
    }

}
