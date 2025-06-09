
/**
 * Created on 2025/5/26
 */
package zlib4cj

import ohos.ark_interop_macro.*
import ohos.ark_interop_helper.*
import ohos.ark_interop.*
import compress.zlib.CompressOutputStream
import compress.zlib.DecompressOutputStream
import compress.zlib.DecompressInputStream
import compress.zlib.WrapType as StdxWrapType
import compress.zlib.CompressLevel
import std.io.*
import std.fs.*
import std.random.*
import std.sync.*
import std.collection.*
import ohos.hilog.Hilog

func deflate(jsContext: JSContext, callInfo: JSCallInfo): JSValue {
    let value0 = callInfo[0].asArrayBuffer().toUInt8Array()
    let value1: Int64 = if (callInfo[1].isUndefined()) {
        6
    } else {
        Int64(callInfo[1].toNumber())
    }
    let arr: Array<Byte> = Zlib.compress(value0, wrap: WrapType.ZLIB).toArray()
    return jsContext.arrayBuffer(arr).toUInt8ArrayJSValue()
}

func deflateRaw(jsContext: JSContext, callInfo: JSCallInfo): JSValue {
    let value0 = callInfo[0].asArrayBuffer().toUInt8Array()
    let value1: Int64 = if (callInfo[1].isUndefined()) {
        6
    } else {
        Int64(callInfo[1].toNumber())
    }
    let arr: Array<Byte> = Zlib.compress(value0, wrap: WrapType.DEFLATE).toArray()
    return jsContext.arrayBuffer(arr).toUInt8ArrayJSValue()
}

//func gzip(jsContext: JSContext, callInfo: JSCallInfo): JSValue {
//    let value0 = callInfo[0].asArrayBuffer().toUInt8Array()
//    let value1: CompressLevel = if (callInfo[1].isUndefined()) {
//        CompressLevel.DefaultCompression
//    } else {
//        let val = Int64(callInfo[1].toNumber())
//        if (val < 6) {
//            CompressLevel.BestSpeed
//        } else if (val > 6) {
//            CompressLevel.BestCompression
//        } else {
//            CompressLevel.DefaultCompression
//        }
//    }
//    let in_ = ByteArrayStream()
//    in_.write(value0)
//    let out_ = ByteArrayStream()
//    var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
//    var compressOutputStream: CompressOutputStream = CompressOutputStream(out_, wrap: StdxWrapType.GzipFormat, compressLevel: value1 , bufLen: 10000)
//    while (true) {
//        var readNum = in_.read(tempBuf)
//        if (readNum > 0) {
//            compressOutputStream.write(tempBuf[0..readNum])
//        } else {
//            break
//        }
//    }
//    compressOutputStream.flush()
//    compressOutputStream.close()
//    return jsContext.arrayBuffer(out_.readToEnd()).toUInt8ArrayJSValue()
//}

func inflate(jsContext: JSContext, callInfo: JSCallInfo): JSValue {
    let value0 = callInfo[0].asArrayBuffer().toUInt8Array()
    let arr: Array<Byte> = Zlib.uncompress(value0, wrap: WrapType.ZLIB).toArray()
    return jsContext.arrayBuffer(arr).toUInt8ArrayJSValue()
}

func inflateRaw(jsContext: JSContext, callInfo: JSCallInfo): JSValue {
    let value0 = callInfo[0].asArrayBuffer().toUInt8Array()
    let arr: Array<Byte> = Zlib.uncompress(value0, wrap: WrapType.DEFLATE).toArray()
    return jsContext.arrayBuffer(arr).toUInt8ArrayJSValue()
}

/**func ungzip(jsContext: JSContext, callInfo: JSCallInfo): JSValue {
    let value0 = callInfo[0].asArrayBuffer().toUInt8Array()
    let in_ = ByteArrayStream()
    in_.write(value0)
    let out_ = ByteArrayStream()
    var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
    var decompressInputStream: DecompressInputStream = DecompressInputStream(in_, wrap: StdxWrapType.GzipFormat,
        bufLen: 10000)
    while (true) {
        var readNum = decompressInputStream.read(tempBuf)
        if (readNum <= 0) {
            break
        }
        out_.write(tempBuf[0..readNum])
    }
    decompressInputStream.close()
    return jsContext.arrayBuffer(out_.readToEnd()).toUInt8ArrayJSValue()
}*/

// 定义共享类
let arkts_buffer_size = 8192
@Interop[ArkTS]
public class SlowGzipOuputStreamToArkts {
    let out_ = ByteArrayStream()
    let in_: CompressOutputStream
    let arr: ArrayList<Byte> = ArrayList<Byte>()
    var tempArray: Array<Byte> = Array<Byte>(4096, item: 0)
    public init(level: Int64) {
        this.in_ = CompressOutputStream(out_, wrap: GzipFormat)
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
public class SlowUnGzipOuputStreamToArkts {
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

let random = Random()

let prefixPath = "/data/storage/el2/base/haps/entry/temp/"

@Interop[ArkTS]
public class FastUnGzipOuputStreamToArkts {
    let name: String
    let inputStr: String
    let outStr: String
    public init() {
        this.name = random.nextUInt64().toString()
        this.inputStr = "${prefixPath}${this.name}.temp"
        this.outStr = "${prefixPath}${this.name}"
    }

    public func getRandomString(): String {
        this.name
    }

    public func finish(): Unit {
        File.delete(inputStr)
        File.delete(outStr)
    }

    public func doUnCompress(): Unit {
        let input = File(inputStr, OpenOption.Open(true, false))
        let out_ = File(outStr, OpenOption.CreateOrTruncate(true))
        gzipUncompress(input, out_)
        input.close()
        out_.close()
    }

    func gzipUncompress(srcFile: InputStream, destFile: OutputStream): Unit {
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        var decompressInputStream = DecompressInputStream(srcFile, wrap: GzipFormat,bufLen: 10000)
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
public class FastGzipOuputStreamToArkts {
    let name: String
    let inputStr: String
    let outStr: String
    public init() {
        this.name = random.nextUInt64().toString()
        this.inputStr = "${prefixPath}${this.name}"
        this.outStr = "${prefixPath}${this.name}.gzip"
    }

    public func getRandomString(): String {
        this.name
    }

    public func finish(): Unit {
        File.delete(inputStr)
        File.delete(outStr)
    }

    public func doCompress(): Unit {
        let input = File(inputStr, OpenOption.Open(true, false))
        let out_ = File(outStr, OpenOption.CreateOrTruncate(true))
        gzipCompress(input, out_)
        input.close()
        out_.close()
    }

    func gzipCompress(srcFile: File, out: File): Unit {
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        var compressOutputStream: CompressOutputStream = CompressOutputStream(out, wrap: StdxWrapType.GzipFormat, bufLen: 10000)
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


let EXPORT_MODULE = JSModule.registerModule {
    runtime, exports =>
        exports["deflate"] = runtime.function(deflate).toJSValue()
        exports["deflateRaw"] = runtime.function(deflateRaw).toJSValue()
        exports["inflate"] = runtime.function(inflate).toJSValue()
        exports["inflateRaw"] = runtime.function(inflateRaw).toJSValue()
//        exports["gzip"] = runtime.function(gzip).toJSValue()
//        exports["ungzip"] = runtime.function(ungzip).toJSValue()
}



