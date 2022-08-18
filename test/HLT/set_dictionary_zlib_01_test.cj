// 3rd_party_lib:zlib4cj/build/zlib4cj

from zlib4cj import zlib.*
from std import unittest.*
from std import unittest.testmacro.*
from std import os.posix.*
from std import io.FileStream
from std import collection.ArrayList
from std import time.*

@Test
public class DictTest6{
    func readFile(path: String): Array<UInt8> { 
        var data = Array<UInt8>()
        var fs = FileStream(path)
        var readnum: Int64 = 0
        if (fs.openFile()) {
            data = fs.readAllBytes()
        }
        return data
    }
    func compressSetDictionary(inbuf: Array<UInt8>, strDictionary: String): Array<UInt8> { 
        var deflate: Deflate = Deflate() 
        if (deflate.deflateInit() != Z_OK) { 
            println("error compressSetDictionary() -> deflateInit(): ${deflate.message}") 
        }
        var outlen: Int64 = deflate.deflateBound(inbuf.size()) 
        var outbuf: Array<UInt8> = Array<UInt8>(outlen, item: 0) 
        deflate.setInBuf(inbuf) 
        deflate.setOutBuf(outbuf) 
        if (deflate.setDictionary(strDictionary.toUtf8Array()) != Z_OK) {
            println("error compressSetDictionary() -> setDictionary(): ${deflate.message}") 
        }
        if (deflate.deflate(Z_FINISH) != Z_STREAM_END) { 
            println("error compressSetDictionary() -> deflate(): ${deflate.message}") 
        }
        var retbuf: Array<UInt8> = outbuf[0..deflate.getOutDataLength()] 
        return retbuf 
    }
    func uncompressSetDictionary(inbuf: Array<UInt8>, strDictionary: String): ArrayList<UInt8> { 
        var retbuf: ArrayList<UInt8> = ArrayList<UInt8>() 
        var outbuf: Array<UInt8> = Array<UInt8>(inbuf.size(), item: 0) 
        var inflate: Inflate = Inflate() 
        inflate.setInBuf(inbuf) 
        inflate.setOutBuf(outbuf) 
        if (inflate.inflateInit() != Z_OK) { 
            println("error uncompressSetDictionary() -> inflateInit(): ${inflate.message}") 
        }
        var ret: UInt32
        while (true) { 
            ret = inflate.inflate(Z_NO_FLUSH) 
            match { 
                case ret == Z_NEED_DICT =>
                    if (inflate.setDictionary(strDictionary.toUtf8Array()) != Z_OK) { 
                        println("error uncompressSetDictionary() -> setDictionary(): ${inflate.message}") 
                    } 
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
                    println("error uncompressSetDictionary() -> inflate(): ${inflate.message}") 
                    break 
            } 
        }
        return retbuf 
    }

    @TestCase
    func mytest(): Unit {
        let path: String = getcwd()
        let fileName: String = "/home/gtt/cangjie/project/zlib4cj/test/HLT/zlib_01_test.md"
        let data: Array<UInt8> = readFile(fileName) 
        
        // 压缩解压设置与原数据无关的字典相同字典,正确输出
        let compressAfterData = compressSetDictionary(data, "this is dictionary")
        let uncompressAfterData = uncompressSetDictionary(compressAfterData, "this is dictionary")

        let res: Array<UInt8> = Array<UInt8>(uncompressAfterData.size(), { i => uncompressAfterData[i]})
        
        @Assert(data, res)         
    }
}
