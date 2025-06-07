
/**
 * Created on 2025/5/26
 */
package zlib4cj

import ohos.ark_interop_macro.*
import ohos.ark_interop_helper.*
import ohos.ark_interop.*
import compress.zlib.CompressOutputStream
import compress.zlib.DecompressOutputStream
import compress.zlib.WrapType as StdxWrapType
import compress.zlib.CompressLevel
import std.io.*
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

//func ungzip(jsContext: JSContext, callInfo: JSCallInfo): JSValue {
//    let value0 = callInfo[0].asArrayBuffer().toUInt8Array()
//
//    let in_ = ByteArrayStream()
//    in_.write(value0)
//    let out_ = ByteArrayStream()
//    var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
//    var decompressInputStream: DecompressInputStream = DecompressInputStream(in_, wrap: StdxWrapType.GzipFormat,
//        bufLen: 10000)
//    while (true) {
//        var readNum = decompressInputStream.read(tempBuf)
//        if (readNum <= 0) {
//            break
//        }
//        out_.write(tempBuf[0..readNum])
//    }
//    decompressInputStream.close()
//
//    return jsContext.arrayBuffer(out_.readToEnd()).toUInt8ArrayJSValue()
//}
// test file


//ffi
//纯仓颉的 ffi malloc class ArrayBuffer




// 定义共享类
let arkts_buffer_size = 8192
@Interop[ArkTS]
public class GzipOuputStreamToArkts {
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
public class UnGzipOuputStreamToArkts {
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

let EXPORT_MODULE = JSModule.registerModule {
    runtime, exports =>
        exports["deflate"] = runtime.function(deflate).toJSValue()
        exports["deflateRaw"] = runtime.function(deflateRaw).toJSValue()
//        exports["gzip"] = runtime.function(gzip).toJSValue()
        exports["inflate"] = runtime.function(inflate).toJSValue()
        exports["inflateRaw"] = runtime.function(inflateRaw).toJSValue()
//        exports["ungzip"] = runtime.function(ungzip).toJSValue()
}



//public class ZlibforArk <: SharedObject & JSInteropType<ZlibforArk> {
//    static init() {
//        JSModule.registerClass("Zlib") {
//            context =>
//            let clazz = context.clazz(jsConstructor)
//
//            let obj = clazz.toJSValue().asObject()
//            obj["commpress"] = context
//                .function(
//                    {
//                        jsContext, jSValue =>
//                        let e = match (Int64(jSValue[2].toNumber())) {
//                            case 1 => WrapType.ZLIB
//                            case 2 => WrapType.DEFLATE
//                            case _ => WrapType.ZLIB
//                        }
//                        let result = Zlib.compress(jSValue[0].asArrayBuffer().toUInt8Array(),
//                            level: UInt32(jSValue[1].toNumber()), wrap: e)
//                        jsContext.arrayBuffer(result.toArray()).toUInt8ArrayJSValue()
//                    }
//                )
//                .toJSValue()
//
//            obj["uncommpress"] = context
//                .function(
//                    {
//                        jsContext, jSValue =>
//                        let e = match (Int64(jSValue[1].toNumber())) {
//                            case 1 => WrapType.ZLIB
//                            case 2 => WrapType.DEFLATE
//                            case _ => WrapType.ZLIB
//                        }
//                        let result = Zlib.uncompress(jSValue[0].asArrayBuffer().toUInt8Array(), wrap: e)
//                        jsContext.arrayBuffer(result.toArray()).toUInt8ArrayJSValue()
//                    }
//                )
//                .toJSValue()
//
//            return clazz
//        }
//    }
//
//    public init() {
//        zlib = Zlib()
//    }
//
//    public static func jsConstructor(context: JSContext, callInfo: JSCallInfo): JSValue {
//        JSCurrentJSContext.set(context)
//        let clazz = ZlibforArk()
//        JSCurrentJSContext.unset()
//        let thisArg = callInfo.thisArg
//        let thisObject = thisArg.asObject(context)
//        let jsExternal = context.external(clazz)
//        thisObject.attachCJObject(jsExternal)
//        return thisObject.toJSValue()
//    }
//
//    public func toJSValue(context: JSContext): JSValue {
//        let ext = context.external(this)
//        let obj = context.object()
//
//        obj.attachCJObject(ext)
//        obj.toJSValue()
//    }
//
//    public static func fromJSValue(context: JSContext, input: JSValue) {
//        let jsObj = input.asObject(context)
//        let jsExt = jsObj.getAttachInfo() ?? throw Exception("class: get external failed.")
//        let obj = jsExt.cast<ZlibforArk>() ?? throw Exception("class: get clazz failed.")
//        return obj
//    }
//    public static func toArkTsType(): String {
//        "class"
//    }
//
//    var zlib: Zlib
//}
