// 3rd_party_lib:zlib4cj/build/zlib4cj
// data_file:zlib_01_test.md

from zlib4cj import zlib.*
from std import unittest.*
from std import unittest.testmacro.*
from std import os.posix.*
from std import fs.*
from std import collection.ArrayList

@Test
public class CombinationTest1{

    func streamDecompress(inbuf: Array<UInt8>): ArrayList<UInt8> { 
        var retbuf: ArrayList<UInt8> = ArrayList<UInt8>() 
        var outbuf: Array<UInt8> = Array<UInt8>(inbuf.size, item: 0) 
        var inflate: Inflate = Inflate() 
        inflate.setInBuf(inbuf) 
        inflate.setOutBuf(outbuf) 
        if (inflate.inflateInit() != Z_OK) { 
            println("error -> inflateInit(): ${inflate.message}") 
        }
        var ret: UInt32
        while (true) { 
            ret = inflate.inflate(Z_NO_FLUSH) 
            match { 
                case ret == Z_OK => 
                    if (inflate.isHaveOutData()) { 
                        retbuf.appendAll(outbuf[0..inflate.getOutDataLength()])
                        inflate.resetOutBuf() 
                    } 
                case ret == Z_STREAM_END => 
                    if (inflate.isHaveOutData()) {
                        retbuf.appendAll(outbuf[0..inflate.getOutDataLength()])
                        inflate.resetOutBuf() 
                    }
                    break 
                case _ => 
                    println("error -> inflate(): ${inflate.message}") 
                    break 
            } 
        }
        return retbuf 
    }
    @TestCase
    func mytest(): Unit {
        let path: String = getcwd()
        let fileName: String = "${path}/zlib_01_test.md"
        let data: Array<UInt8> = File.readFrom(fileName) 
        
        let compressAfterData: ArrayList<UInt8> = Zlib.compress(data)
        let arr: Array<UInt8> = Array<UInt8>(compressAfterData.size, { i => compressAfterData[i]})
        
        let uncompressAfterData = streamDecompress(arr)
        let res: Array<UInt8> = Array<UInt8>(uncompressAfterData.size, { i => uncompressAfterData[i]})
        
        @Assert(data, res)      
    }
}
