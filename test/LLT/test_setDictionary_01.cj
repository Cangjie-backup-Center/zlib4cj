// DEPENDENCE: README.md
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from zlib4cj import zlib.*
from std import collection.* 
from std import io.*
from std import os.posix.*
from std import fs.*

main() { 
    var path: String = getcwd()
    var fileName: String = "${path}/README.md"
    var data: Array<UInt8> = readFile(fileName)
    // wrap: GZIP testDictionary, result: error   
    let res: Int64 = compressSetDictionary(data, GZIP, "this is dictionary")

    if(res != -1) {
        return -1
    }
    return 0
}


func compressSetDictionary(inbuf: Array<UInt8>, wrap: WrapType, strDictionary: String): Int64 { 
    var deflate: Deflate = Deflate() 
    var ret = deflate.deflateInit(wrap: wrap)
    if (ret != Z_OK) { 
        return -1
    }
    var outlen: Int64 = deflate.deflateBound(inbuf.size)
    var outbuf: Array<UInt8> = Array<UInt8>(outlen, item: 0) 
    deflate.setInBuf(inbuf) 
    deflate.setOutBuf(outbuf) 
    ret = deflate.setDictionary(strDictionary.toUtf8Array())
    if (ret != Z_OK) {
        return -1
    } 
    return 0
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