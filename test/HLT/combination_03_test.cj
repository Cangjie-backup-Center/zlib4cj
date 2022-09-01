// 3rd_party_lib:zlib4cj/build/zlib4cj

from zlib4cj import zlib.*
from std import unittest.*
from std import unittest.testmacro.*
from std import os.posix.*
from std import io.FileStream
from std import collection.ArrayList

@Test
public class CombinationTest3{
    func readFile(path: String): Array<UInt8> { 
        var data = Array<UInt8>()
        var fs = FileStream(path)
        var readnum: Int64 = 0
        if (fs.openFile()) {
            data = fs.readAllBytes()
        }
        return data
    }

    @TestCase
    func mytest(): Unit {
        let path: String = getcwd()
        let fileName: String = "/home/gtt/cangjie/project/zlib4cj/test/HLT/zlib_01_test.md"
        let data: Array<UInt8> = readFile(fileName) 
        // 压缩参数: level: 0-9, wrap: ZLIB
        // 解压参数: wrap = ZLIB
        for(j in 0..9) {
            let compressAfterData: ArrayList<UInt8> = Zlib.compress(data, level: UInt32(j), wrap: ZLIB)
            let arr: Array<UInt8> = Array<UInt8>(compressAfterData.size(), { i => compressAfterData[i]})
            let uncompressAfterData: ArrayList<UInt8> = Zlib.uncompress(arr, wrap: ZLIB)

            let res: Array<UInt8> = Array<UInt8>(uncompressAfterData.size(), { i => uncompressAfterData[i]})

            @Assert(data, res)
        }     
    }
}
