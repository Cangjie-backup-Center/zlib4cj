// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from test import zlib.*
from std import collection.* 
from std import io.*


main() { 
    var fileName: String = "../../../../README.md"
    var data: Array<UInt8> = readFile(fileName)
    //set Dictionary size = 0, result: error
    testDictionary(data)      
}

func testDictionary(data: Array<UInt8>): Unit { 
    compressAndUncompressSetD(data, "")
}
func compressAndUncompressSetD(data: Array<UInt8>, strDictionary: String): Unit { 
    let buf: Unit = compressSetDictionary(data, strDictionary)
}
func compressSetDictionary(inbuf: Array<UInt8>, strDictionary: String): Unit { 
    var deflate: Deflate = Deflate() 
    if (deflate.deflateInit() != Z_OK) { 
        println("error compressSetDictionary() -> deflateInit(): ${deflate.message}") 
    }
    var outlen: Int64 = deflate.deflateBound(inbuf.size()) 
    var outbuf: Array<UInt8> = Array<UInt8>(outlen, item: 0) 
    deflate.setInBuf(inbuf) 
    deflate.setOutBuf(outbuf) 
    if (deflate.setDictionary(strDictionary.toUtf8Array()) != Z_OK) {
        println("error") 
    } 
}
func readFile(path: String): Array<UInt8> { 
    var data = Array<UInt8>()
    var fs = FileStream(path, ReadOnly)
    var readnum: Int64 = 0
    if (fs.openFile()) {
        var size = fs.seek(0, EndPos)
        fs.seek(0, BeginPos)
        data = Array<UInt8>(size, item: 0)
        readnum = fs.read(data, 0, size)
        if (readnum != size) {
            println("read file failed: ${path}\n")
        }
    }
    return data
}