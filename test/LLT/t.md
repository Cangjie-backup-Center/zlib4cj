// 3rd_party_lib:zlib4cj/build/zlib4cj

from zlib4cj import zlib.*
from std import unittest.*
from std import unittest.testmacro.*
from std import os.posix.*
from std import io.FileStream
from std import collection.ArrayList
from std import time.*

@Test
public class SyncTest2{
    func readFile(path: String): Array<UInt8> { 
        var data = Array<UInt8>()
        var fs = FileStream(path)
        var readnum: Int64 = 0
        if (fs.openFile()) {
            data = fs.readAllBytes()
        }
        return data
    }

    func deflateWithFullFlush(data: Array<UInt8>): Array<UInt8> {
        var deflate = Deflate()
        if(deflate.deflateInit(wrap: GZIP, mlevel: 1) != Z_OK) {
            println("error compressFullFlush() -> deflateInit(): ${deflate.message}")
            return Array<UInt8>()
        }

        var comprLen: Int64 = deflate.deflateBound(data.size())
        var compr = Array<UInt8>(comprLen, item: 0)
        deflate.setInBuf(data, 0, 2)
        deflate.setOutBuf(compr)
        if(deflate.deflate(Z_FULL_FLUSH) != Z_OK) {
            println("error compressFullFlush() -> deflate(Z_FULL_FLUSH): ${deflate.message}")
            return Array<UInt8>()
        }
        deflate.setInBuf(data, 2, data.size() - 2)
        if(deflate.deflate(Z_FINISH) != Z_STREAM_END) {
            println("error compressFullFlush() -> deflate(Z_FINISH): ${deflate.message}")
            return Array<UInt8>()
        }
        return compr[0..deflate.getTotalOut()]
    }

    func inflateWithSync(comprData: Array<UInt8>, sourceDataLen: Int64): Array<UInt8> {
        var inflate = Inflate()
        if(inflate.inflateInit(wrap: GZIP) != Z_OK) {
            println("error inflateWithSync() -> inflateInit: ${inflate.message}")
            return Array<UInt8>()
        }
        var uncompr: Array<UInt8> = Array<UInt8>(sourceDataLen, item: 0)
        inflate.setInBuf(comprData)
        inflate.setOutBuf(uncompr)
        while(true) {
            var ret = inflate.inflate(Z_FINISH)
            match {
                case ret == Z_STREAM_END =>
                    break
                case _ =>
                    ret = inflate.inflateSync()
                    println(ret)  // ---7 Z_BUF_ERROR  这里报错
                    if(ret != Z_OK) {
                        println("error inflateWithSync() -> inflateSync: ${inflate.message}")
                        return Array<UInt8>()
                    }
            }
        }
        return uncompr[0..inflate.getTotalOut()]
    } 
    @TestCase
    func mytest(): Unit {
        let path: String = getcwd()
        let fileName: String = "/home/lipei/lp/ceshi/zlib4cj/zlib4cj/test/HLT/zlib_01_test.md"
        let data: Array<UInt8> = readFile(fileName) 
        
        var compr: Array<UInt8> = deflateWithFullFlush(data)
        if(compr.size() > 0) {
            compr[2] += 1
        }
        var uncompr: Array<UInt8> = inflateWithSync(compr, data.size())
        //println(uncompr.toString())
		println("data.size() = ${data.size()}")
		println("uncompr.size() = ${uncompr.size()}")

        @Assert(data, uncompr)         
    }
}
