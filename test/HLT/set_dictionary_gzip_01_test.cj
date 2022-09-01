// 3rd_party_lib:zlib4cj/build/zlib4cj

from zlib4cj import zlib.*
from std import unittest.*
from std import unittest.testmacro.*
from std import os.posix.*
from std import io.FileStream
from std import collection.ArrayList
from std import time.*

@Test
public class DictTest1{
    func readFile(path: String): Array<UInt8> { 
        var data = Array<UInt8>()
        var fs = FileStream(path)
        var readnum: Int64 = 0
        if (fs.openFile()) {
            data = fs.readAllBytes()
        }
        return data
    }
    func compressSetDictionary(inbuf: Array<UInt8>, strDictionary: String): Int64 { 
        var deflate: Deflate = Deflate() 
        if (deflate.deflateInit(wrap: GZIP) != Z_OK) { 
            return -1
        }
        var outlen: Int64 = deflate.deflateBound(inbuf.size()) 
        var outbuf: Array<UInt8> = Array<UInt8>(outlen, item: 0) 
        deflate.setInBuf(inbuf) 
        deflate.setOutBuf(outbuf) 
        if (deflate.setDictionary(strDictionary.toUtf8Array()) != Z_OK) {
            return -1 
        }
        return 0
    }
    
    @TestCase
    func mytest(): Unit {
        let path: String = getcwd()
        let fileName: String = "/home/gtt/cangjie/project/zlib4cj/test/HLT/zlib_01_test.md"
        let data: Array<UInt8> = readFile(fileName) 
        
        // 压缩解压设置相同字典,正确输出
        let compressAfterData = compressSetDictionary(data, "使用示例")
    
        @Assert(compressAfterData, -1)        
    }
}
