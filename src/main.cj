package zlib4cj
import std.io.*
import std.fs.*

public class ZlibOutputStreamToArkts {
    let buffer = ByteArrayStream()
    var out: ZlibOutputStream

    public init() {
        this.out = ZlibOutputStream(buffer)
    }

    public func write(inBuf: Array<Byte>): Int64 {
        this.out.write(inBuf)
        return buffer.length
    }

    public func getOutputBytes(): Array<Byte> {
        if (this.buffer.length <= 0) {
            return Array<Byte>()
        }
        let ret = this.buffer.readToEnd()
        this.buffer.clear()
        return ret
    }

    public func close(): Unit {
        this.out.close()
    }

    public func finish(): Unit {
        this.out.finish()
    }

}
main() {
    let tool = ZlibOutputStreamToArkts()
    tool.write(File.openRead("E:\\gitcode_liyanqing\\zlib4cj_bug\\bible.txt").readToEnd())
    tool.finish()

    let arr = tool.getOutputBytes()

    let arr2 = Zlib.UnZlibSync(arr).toArray()

    println(arr2.size)

}