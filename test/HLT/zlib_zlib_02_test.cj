// 3rd_party_lib:zlib4cj/build/zlib4cj
// data_file:zlib_01_test.md

from zlib4cj import zlib.*
from std import unittest.*
from std import unittest.testmacro.*
from std import os.posix.*
from std import fs.*
from std import collection.ArrayList

@Test
public class ZlibTest10{

    @TestCase
    func mytest(): Unit {
        let path: String = getcwd()
        let fileName: String = "${path}/zlib_01_test.md"
        let data: Array<UInt8> = File.readFrom(fileName) 
        // 压缩参数: level: 100, wrap: ZLIB
        // 解压参数: wrap = ZLIB
        
        let compressAfterData: ArrayList<UInt8> = Zlib.compress(data, level: 100, wrap: ZLIB)
       
        @Assert(compressAfterData.size, 0)     
    }
}
