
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

func gzip(jsContext: JSContext, callInfo: JSCallInfo): JSValue {
    let value0 = callInfo[0].asArrayBuffer().toUInt8Array()
    let value1: CompressLevel = if (callInfo[1].isUndefined()) {
        CompressLevel.DefaultCompression
    } else {
        let val = Int64(callInfo[1].toNumber())
        if (val < 6) {
            CompressLevel.BestSpeed
        } else if (val > 6) {
            CompressLevel.BestCompression
        } else {
            CompressLevel.DefaultCompression
        }
    }
    let in_ = ByteArrayStream()
    in_.write(value0)
    let out_ = ByteArrayStream()
    var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
    var compressOutputStream: CompressOutputStream = CompressOutputStream(out_, wrap: StdxWrapType.GzipFormat, compressLevel: value1 , bufLen: 10000)
    while (true) {
        var readNum = in_.read(tempBuf)
        if (readNum > 0) {
            compressOutputStream.write(tempBuf[0..readNum])
        } else {
            break
        }
    }
    compressOutputStream.flush()
    compressOutputStream.close()
    return jsContext.arrayBuffer(out_.readToEnd()).toUInt8ArrayJSValue()
}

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

func ungzip(jsContext: JSContext, callInfo: JSCallInfo): JSValue {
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
