// 3rd_party_lib:zlib4cj/build/zlib4cj
// data_file:zlib_01_test.md

from zlib4cj import zlib.*
from std import unittest.*
from std import unittest.testmacro.*
from std import os.posix.*
from std import fs.*
from std import collection.ArrayList

@Test
public class ZlibBenchTest {
    var path: String = getcwd()
    var fileName: String = "${path}/zlib_01_test.md"
    var data: Array<UInt8> = Array<UInt8>()
    var compressAfterData_9: ArrayList<UInt8> = ArrayList<UInt8>()
    var compressAfterData_1: ArrayList<UInt8> = ArrayList<UInt8>()
    var arr_9: Array<UInt8> = Array<UInt8>()
    var arr_1: Array<UInt8> = Array<UInt8>()
    var uncompressAfterData_9: ArrayList<UInt8> = ArrayList<UInt8>()
    var uncompressAfterData_1: ArrayList<UInt8> = ArrayList<UInt8>()
    var res_9: Array<UInt8> = Array<UInt8>()
    var res_1: Array<UInt8> = Array<UInt8>()

    public override func beforeAll(): Unit {
       data = File.readFrom(fileName) 
       println("beforeAll:数据长度 = ${data.size}")
       compressAfterData_9 = Zlib.compress(data, level: UInt32(9), wrap: ZLIB) 
       arr_9 = Array<UInt8>(compressAfterData_9.size, { i => compressAfterData_9[i]})
       
       compressAfterData_1 = Zlib.compress(data, level: UInt32(1), wrap: ZLIB) 
       arr_1 = Array<UInt8>(compressAfterData_1.size, { i => compressAfterData_1[i]}) 
    }

    public override func afterAll(): Unit {
       uncompressAfterData_9 = Zlib.uncompress(arr_9, wrap: ZLIB)
       res_9 = Array<UInt8>(uncompressAfterData_9.size, { i => uncompressAfterData_9[i]})

       uncompressAfterData_1 = Zlib.uncompress(arr_1, wrap: ZLIB)
       res_1 = Array<UInt8>(uncompressAfterData_1.size, { i => uncompressAfterData_1[i]})
  
       println("afterAll:leve_9压缩后长度 = ${arr_9.size}")
       println("afterAll:leve_1压缩后长度 = ${arr_1.size}")
       println("afterAll:leve_9解压缩后长度 = ${res_9.size}")
       println("afterAll:leve_1解压缩后长度 = ${res_1.size}")
    }

    @Bench[10000]
    @TestCase
    func zlib_compress_level9(): Unit {
        Zlib.compress(data, level: UInt32(9), wrap: ZLIB)   
    }

    @Bench[10000]
    @TestCase
    func zlib_compress_level1(): Unit {
        Zlib.compress(data, level: UInt32(1), wrap: ZLIB)   
    }
}