// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from test import zlib.*
from std import collection.* 
from std import io.*

main() { 
    var fileName: String = "../../../../README.md"
    var data: Array<UInt8> = readFile(fileName) 
    // level: 0-9 success
    testCompressAndUncompress(data)     
}

func testCompressAndUncompress(data: Array<UInt8>): Unit {
    for(j in 0..9) {
        let buf: ArrayList<UInt8> = Zlib.compress(data, level: UInt32(j))
        let arr: Array<UInt8> = Array<UInt8>(buf.size(), { i => buf[i] })
        let result: ArrayList<UInt8> = Zlib.uncompress(arr)
        checkResult(data, result, "testCompressAndUncompress") 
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
func compareBuffer(input: Array<UInt8>, uncompr: ArrayList<UInt8>): Bool {
    if (input.size() != uncompr.size()) {
        return false
    }
    for (i in 0..input.size()) {
        if (input[i] != uncompr[i]) {
            return false
        }
    }
    return true
}
func checkResult(input: Array<UInt8>, uncompr: ArrayList<UInt8>, desc: String): Unit {
    if (compareBuffer(input, uncompr)) {
        print("successed: ${desc}\n")
    } else {
        print("failed: ${desc}\n")
    }
}