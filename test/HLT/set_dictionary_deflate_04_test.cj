// 3rd_party_lib:zlib4cj/build/zlib4cj

from zlib4cj import zlib.*
from std import unittest.*
from std import unittest.testmacro.*
from std import os.posix.*
from std import io.FileStream
from std import collection.ArrayList
from std import time.*

@Test
public class DictTest4{
    func readFile(path: String): Array<UInt8> { 
        var data = Array<UInt8>()
        var fs = FileStream(path)
        var readnum: Int64 = 0
        if (fs.openFile()) {
            data = fs.readAllBytes()
        }
        return data
    }
    func compressSetDictionary(inbuf: Array<UInt8>, strDictionary: String): UInt32 { 
        var deflate: Deflate = Deflate() 
        if (deflate.deflateInit(wrap: DEFLATE) != Z_OK) { 
            println("error compressSetDictionary() -> deflateInit(): ${deflate.message}") 
        }
        var outlen: Int64 = deflate.deflateBound(inbuf.size()) 
        var outbuf: Array<UInt8> = Array<UInt8>(outlen, item: 0) 
        deflate.setInBuf(inbuf) 
        deflate.setOutBuf(outbuf) 
        var ret: UInt32 = deflate.setDictionary(strDictionary.toUtf8Array())

        return ret 
    }

    @TestCase
    func mytest(): Unit {
        let path: String = getcwd()
        let fileName: String = "/home/gtt/cangjie/project/zlib4cj/test/HLT/zlib_01_test.md"
        let data: Array<UInt8> = readFile(fileName) 
        
        // 压缩设置字典长度为 0, Z_STREAM_ERROR: UInt32  = 4
        let compressReturn = compressSetDictionary(data, "")
        
        @Assert(compressReturn, 4)         
    }
}
