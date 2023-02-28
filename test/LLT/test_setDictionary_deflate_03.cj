// DEPENDENCE: t.md
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from zlib4cj import zlib.*
from std import collection.* 
from std import io.*
from std import os.posix.*
from std import fs.*

main() {
    var path: String = getcwd()
    var fileName: String = "${path}/t.md"
    var data: Array<UInt8> = readFile(fileName)
    // wrap = DEFLATE, set dictionary length is very long, result: success

    println("data.size() = ${data.size}")

    let str: String = "from std import"
    //let str: String = "today is sunny!"
    var dic: Array<UInt8> = str.toUtf8Array()
    println("0-压缩字典----str = ${str}")

    let str2: String = "abc"
    //let str2: String = "from std import"
    var dic2: Array<UInt8> = str2.toUtf8Array()
    println("1-解压字典----str2 = ${str2}")

    let buf: Array<UInt8> = compressSetDictionary(data, DEFLATE, dic) 
    let retbuf: ArrayList<UInt8> = uncompressSetDictionary(buf, DEFLATE, dic2)
    
    if(!checkResult(data, retbuf)) {
        println("0-预设字典压缩解压结果错误！")
        return 0
    }
    println("1-预设字典压缩解压结果正确！")
    return -1
}

func compressSetDictionary(inbuf: Array<UInt8>, wrap: WrapType, strDictionary: Array<UInt8>): Array<UInt8> { 
    var deflate: Deflate = Deflate() 
    if (deflate.deflateInit(wrap: wrap) != Z_OK) { 
        println("error compressSetDictionary() -> deflateInit(): ${deflate.message}") 
    }
    var outlen: Int64 = deflate.deflateBound(inbuf.size)
    var outbuf: Array<UInt8> = Array<UInt8>(outlen, item: 0) 
    deflate.setInBuf(inbuf) 
    deflate.setOutBuf(outbuf) 
    if (deflate.setDictionary(strDictionary) != Z_OK) {
        println("error compressSetDictionary() -> setDictionary(): ${deflate.message}") 
    }
    if (deflate.deflate(Z_FINISH) != Z_STREAM_END) { 
        println("error compressSetDictionary() -> deflate(): ${deflate.message}") 
    }
    var retbuf: Array<UInt8> = outbuf[0..deflate.getOutDataLength()] 
    return retbuf 
}
func uncompressSetDictionary(inbuf: Array<UInt8>, wrap: WrapType, strDictionary: Array<UInt8>): ArrayList<UInt8> { 
    var retbuf: ArrayList<UInt8> = ArrayList<UInt8>() 
    var outbuf: Array<UInt8> = Array<UInt8>(inbuf.size, item: 0)
    var inflate: Inflate = Inflate() 
    inflate.setInBuf(inbuf) 
    inflate.setOutBuf(outbuf) 
    if (inflate.inflateInit(wrap: wrap) != Z_OK) { 
        println("error uncompressSetDictionary() -> inflateInit(): ${inflate.message}") 
    }

    if (inflate.setDictionary(strDictionary) != Z_OK) {
        println("error uncompressSetDictionary() -> setDictionary(): ${inflate.message}")
    }
    //println("解压不设置setDictionary----------------")

    var ret: UInt32
    while (true) { 
        ret = inflate.inflate(Z_NO_FLUSH) 
        match { 
            case ret == Z_NEED_DICT =>
                println("666-----------------------------------")
                if (inflate.setDictionary(strDictionary) != Z_OK) {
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
                println("error uncompressSetDictionary() -> inflate(), ret = ${ret}: ${inflate.message}")
                break 
        } 
    }
    return retbuf 
}
func readFile(path: String): Array<UInt8> { 
    var data = Array<UInt8>()
    var fs = File(path, OpenOption.Open(true, false) )
    var readnum: Int64 = 0
    if (fs.canRead()) {
        data = fs.readToEnd()
    }
    return data
}   
func checkResult(input: Array<UInt8>, uncompr: ArrayList<UInt8>): Bool {
    if (input.size != uncompr.size) {
        return false
    }
    for (i in 0..input.size) {
        if (input[i] != uncompr[i]) {
            return false
        }
    }
    return true
}