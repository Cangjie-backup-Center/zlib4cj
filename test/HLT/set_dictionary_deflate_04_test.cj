// 3rd_party_lib:zlib4cj/build/zlib4cj
// data_file:zlib_01_test.md

from zlib4cj import zlib.*
from std import unittest.*
from std import unittest.testmacro.*
from std import os.posix.*
from std import fs.*
from std import collection.ArrayList
from std import time.*

@Test
public class DictTest4{
    
    func compressSetDictionary(inbuf: Array<UInt8>, strDictionary: String): UInt32 { 
        var deflate: Deflate = Deflate() 
        if (deflate.deflateInit(wrap: DEFLATE) != Z_OK) { 
            println("error compressSetDictionary() -> deflateInit(): ${deflate.message}") 
        }
        var outlen: Int64 = deflate.deflateBound(inbuf.size) 
        var outbuf: Array<UInt8> = Array<UInt8>(outlen, item: 0) 
        deflate.setInBuf(inbuf) 
        deflate.setOutBuf(outbuf) 
        var ret: UInt32 = deflate.setDictionary(strDictionary.toUtf8Array())

        return ret 
    }

    @TestCase
    func mytest(): Unit {
        let path: String = getcwd()
        let fileName: String = "${path}/zlib_01_test.md"
        let data: Array<UInt8> = File.readFrom(fileName) 
        
        // 压缩设置字典长度为 0, Z_STREAM_ERROR: UInt32  = 4
        let compressReturn = compressSetDictionary(data, "")
        
        @Assert(compressReturn, 4)         
    }
}
