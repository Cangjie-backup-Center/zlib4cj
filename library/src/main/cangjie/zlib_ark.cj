
/**
 * Created on 2025/5/26
 */
package zlib4cj

import ohos.ark_interop_macro.*
import ohos.ark_interop_helper.*
import ohos.ark_interop.*
import compress.zlib.CompressOutputStream as ZlibCompressOutputStream
import compress.zlib.DecompressOutputStream
import compress.zlib.DecompressInputStream
import compress.zlib.WrapType as StdxWrapType
import compress.zlib.CompressLevel
import std.io.*
import std.fs.*
import std.time.*
import std.random.*
import std.sync.*
import std.collection.*
import ohos.hilog.Hilog

func Int64ToCompressLevel(level: Int64): CompressLevel {
    if (level < 0 || level > 9) {
        return CompressLevel.DefaultCompression
    } else if (level < 3) {
        return CompressLevel.BestSpeed
    }else if (level < 6) {
        return CompressLevel.DefaultCompression
    } else {
        return CompressLevel.BestCompression
    }
}

let random = Random()
func GetRandomString(): String {
    "${DateTime.now().toUnixTimeStamp().toMilliseconds()}${random.nextUInt64()}"
}

// 定义共享类
let arkts_buffer_size = 8192
@Interop[ArkTS]
public class SlowGzipStreamToArkts {
    let out_ = ByteArrayStream()
    let in_: ZlibCompressOutputStream
    let arr: ArrayList<Byte> = ArrayList<Byte>()
    var tempArray: Array<Byte> = Array<Byte>(4096, item: 0)
    public init(level: Int64) {
        this.in_ = ZlibCompressOutputStream(out_, wrap: GzipFormat)
    }

    public func write(inBuf: Array<Byte>): Unit {
        this.in_.write(inBuf.toArray())  // 一定要toArray, 否则数据copy错误
    }

    public func getOutputBytes(): Array<Byte> {
        if (this.out_.remainLength == 0) {
            this.out_.clear()
            return []
        }
        let read = this.out_.read(tempArray)
        return if (read == 0) {
            []
        } else if (read == 8192)  {
            tempArray
        } else {
            tempArray[..read].toArray()  // 一定要toArray, 否则数据copy错误
        }
    }

    public func getRemainLength(): Int64 {
        return this.out_.remainLength
    }

    public func getOutputAllBytes(): Array<Byte> {
        this.out_.readToEnd()
    }

    public func flush(): Unit {
        this.in_.flush()
    }

    public func close(): Unit {
        this.in_.close()
    }

    public func clear(): Unit {
        this.out_.clear()
    }
}

@Interop[ArkTS]
public class SlowUnGzipStreamToArkts {
    let out_ = ByteArrayStream()
    let in_: DecompressOutputStream
    var tempArray: Array<Byte> = Array<Byte>(8192, item: 0)
    public init() {
        this.in_ = DecompressOutputStream(out_, wrap: GzipFormat)
    }

    public func write(inBuf: Array<Byte>): Unit {
        this.in_.write(inBuf.toArray())  // 一定要toArray, 否则数据copy错误
    }

    public func getOutputBytes(): Array<Byte> {  // TODO 可优化地方
        if (this.out_.remainLength == 0) {
            this.out_.clear()
            return []
        }
        let read = this.out_.read(tempArray)
        return if (read == 0) {
            []
        } else if (read == 8192)  {
            tempArray
        } else {
            tempArray[..read].toArray()  // 一定要toArray, 否则数据copy错误
        }
    }

    public func getRemainLength(): Int64 {
        let len = this.out_.remainLength
        if (len <= 0) {
            this.out_.clear()
        }
        return len
    }

    public func getOutputAllBytes(): Array<Byte> {
        this.out_.readToEnd()
    }

    public func flush(): Unit {
        this.in_.flush()
    }

    public func close(): Unit {
        this.in_.close()
    }

    public func clear(): Unit {
        this.out_.clear()
    }
}



let prefixPath = "/data/storage/el2/base/haps/entry/temp/"

@Interop[ArkTS]
public class FastUnGzipStreamToArkts {
    let name: String
    let inputStr: String
    let outStr: String
    public init() {
        this.name = GetRandomString()
        this.inputStr = "${prefixPath}${this.name}"
        this.outStr = "${prefixPath}${this.name}.temp"
    }

    public func getRandomString(): String {
        this.name
    }

    public func finish(): Unit {
        if (File.exists(inputStr)) {
            File.delete(inputStr)
        }
        if (File.exists(outStr)) {
            File.delete(outStr)
        }
    }

    public func execute(): Unit {
        try {
            let input = File(inputStr, OpenOption.Open(true, false))
            let out_ = File(outStr, OpenOption.CreateOrTruncate(true))
            uncompress(input, out_)
            input.close()
            out_.close()
        } catch (e: Exception) {
            this.finish()
        }
    }

    func uncompress(srcFile: InputStream, destFile: OutputStream): Unit {
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        var decompressInputStream = DecompressInputStream(srcFile, wrap: StdxWrapType.GzipFormat,bufLen: 10000)
        while (true) {
            var readNum = decompressInputStream.read(tempBuf)
            if (readNum <= 0) {
                break
            }
            destFile.write(tempBuf.slice(0, readNum))
        }
        decompressInputStream.close()
    }
}

@Interop[ArkTS]
public class FastInflateStreamToArkts {
    let name: String
    let inputStr: String
    let outStr: String
    public init() {
        this.name = GetRandomString()
        this.inputStr = "${prefixPath}${this.name}"
        this.outStr = "${prefixPath}${this.name}.temp"
    }

    public func getRandomString(): String {
        this.name
    }

    public func finish(): Unit {
        if (File.exists(inputStr)) {
            File.delete(inputStr)
        }
        if (File.exists(outStr)) {
            File.delete(outStr)
        }
    }

    public func execute(): Unit {
        try{
            let input = File(inputStr, OpenOption.Open(true, false))
            let out_ = File(outStr, OpenOption.CreateOrTruncate(true))
            uncompress(input, out_)
            input.close()
            out_.close()
        } catch (e: Exception) {
            this.finish()
        }
    }

    func uncompress(srcFile: InputStream, destFile: OutputStream): Unit {
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        var decompressInputStream = DecompressInputStream(srcFile, wrap: StdxWrapType.DeflateFormat,bufLen: 10000)
        while (true) {
            var readNum = decompressInputStream.read(tempBuf)
            if (readNum <= 0) {
                break
            }
            destFile.write(tempBuf.slice(0, readNum))
        }
        decompressInputStream.close()
    }
}

@Interop[ArkTS]
public class FastGzipStreamToArkts {
    let name: String
    let inputStr: String
    let outStr: String
    let level: Int64
    public init(level: Int64) {
        this.level = if (level < 0 || level > 9) {
            6
        } else{
            level
        }
        this.name = GetRandomString()
        this.inputStr = "${prefixPath}${this.name}"
        this.outStr = "${prefixPath}${this.name}.temp"
    }

    public func getRandomString(): String {
        this.name
    }

    public func finish(): Unit {
        if (File.exists(inputStr)) {
            File.delete(inputStr)
        }
        if (File.exists(outStr)) {
            File.delete(outStr)
        }
    }

    public func execute(): Unit {
        try{
            let input = File(inputStr, OpenOption.Open(true, false))
            let out_ = File(outStr, OpenOption.CreateOrTruncate(true))
            compress(input, out_)
            input.close()
            out_.close()
        } catch (e: Exception) {
            this.finish()
        }
    }

    func compress(srcFile: File, out: File): Unit {
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        var compressOutputStream: ZlibCompressOutputStream =
            ZlibCompressOutputStream(out, wrap: StdxWrapType.GzipFormat, compressLevel: Int64ToCompressLevel(this.level), bufLen: 10000)
        while (true) {
            var readNum = srcFile.read(tempBuf)
            if (readNum > 0) {
                compressOutputStream.write(tempBuf.slice(0, readNum).toArray())
            } else {
                break
            }
        }
        compressOutputStream.flush()
        compressOutputStream.close()
    }
}

@Interop[ArkTS]
public class FastDeflateStreamToArkts {
    let name: String
    let inputStr: String
    let outStr: String
    let level: Int64
    public init(level: Int64) {
        this.level = if (level < 0 || level > 9) {
            6
        } else{
            level
        }
        this.name = GetRandomString()
        this.inputStr = "${prefixPath}${this.name}"
        this.outStr = "${prefixPath}${this.name}.temp"
    }

    public func getRandomString(): String {
        this.name
    }

    public func finish(): Unit {
        if (File.exists(inputStr)) {
            File.delete(inputStr)
        }
        if (File.exists(outStr)) {
            File.delete(outStr)
        }
    }

    public func execute(): Unit {
        try{
            let input = File(inputStr, OpenOption.Open(true, false))
            let out_ = File(outStr, OpenOption.CreateOrTruncate(true))
            compress(input, out_)
            input.close()
            out_.close()
        } catch (e: Exception) {
            this.finish()
        }
    }

    func compress(srcFile: File, out: File): Unit {
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        var compressOutputStream: ZlibCompressOutputStream = 
                ZlibCompressOutputStream(out, wrap: StdxWrapType.DeflateFormat, compressLevel: Int64ToCompressLevel(this.level),bufLen: 10000)
        while (true) {
            var readNum = srcFile.read(tempBuf)
            if (readNum > 0) {
                compressOutputStream.write(tempBuf.slice(0, readNum).toArray())
            } else {
                break
            }
        }
        compressOutputStream.flush()
        compressOutputStream.close()
    }
}

@Interop[ArkTS]
public class FastZlibStreamToArkts {
    let name: String
    let inputStr: String
    let outStr: String
    let level: Int64
    public init(level: Int64) {
        this.level = if (level < 0 || level > 9) {
            6
        } else{
            level
        }
        this.name = GetRandomString()
        this.inputStr = "${prefixPath}${this.name}"
        this.outStr = "${prefixPath}${this.name}.temp"
    }

    public func getRandomString(): String {
        this.name
    }

    public func finish(): Unit {
        if (File.exists(inputStr)) {
            File.delete(inputStr)
        }
        if (File.exists(outStr)) {
            File.delete(outStr)
        }
    }

    public func execute(): Unit {
        try{
            let input = File(inputStr, OpenOption.Open(true, false))
            let out_ = File(outStr, OpenOption.CreateOrTruncate(true))
            var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
            let output = ZlibOutputStream(out_, this.level)
            while (true) {
                var readNum = input.read(tempBuf)
                if (readNum > 0) {
                    output.write(tempBuf.slice(0, readNum))
                } else {
                    break
                }
            }
            output.flush()
            output.close()
            input.close()
            out_.close()
        } catch (e: Exception) {
            this.finish()
        }
    }
}

@Interop[ArkTS]
public class FastUnZlibStreamToArkts {
    let name: String
    let inputStr: String
    let outStr: String
    public init() {
        this.name = GetRandomString()
        this.inputStr = "${prefixPath}${this.name}"
        this.outStr = "${prefixPath}${this.name}.temp"
    }

    public func getRandomString(): String {
        this.name
    }

    public func finish(): Unit {
        if (File.exists(inputStr)) {
            File.delete(inputStr)
        }
        if (File.exists(outStr)) {
            File.delete(outStr)
        }
    }

    public func execute(): Unit {
        try {
            let input = File(inputStr, OpenOption.Open(true, false))
            let out_ = File(outStr, OpenOption.CreateOrTruncate(true))
            uncompress(input, out_)
            input.close()
            out_.close()
        } catch (e: Exception) {
            this.finish()
        }
    }

    func uncompress(srcFile: InputStream, destFile: OutputStream): Unit {
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        var decompressInputStream = UnZlibInputStream(srcFile)
        while (true) {
            var readNum = decompressInputStream.read(tempBuf)
            if (readNum <= 0) {
                break
            }
            destFile.write(tempBuf.slice(0, readNum))
        }
        decompressInputStream.close()
    }
}


