package ohos_app_cangjie_entry

import ohos.base.*
import ohos.component.Flex
import ohos.component.FlexParams
import ohos.component.FlexWrap
import ohos.component.Text
import ohos.component.Button
import ohos.component.Column
import ohos.component.Row
import ohos.component.Radio
import ohos.component.ForEach
import ohos.component.CustomView
import ohos.state_manage.LocalStorage
import ohos.state_manage.ObservedProperty
import ohos.state_manage.SubscriberManager
import ohos.state_manage.ViewStackProcessor
import ohos.state_macro_manage.State
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.HybridComponentEntry
import ohos.hybrid_base.CJPageEntry
import ohos.hybrid_base.HybridComponentBase
import cj_res_entry.app
import zlib4cj.*
import std.time.*
import std.io.*
import std.fs.*
import compress.zlib
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.ability.getStageContext
import ohos.resource_manager.ResourceManager
import ohos.base.Color
import ohos.hilog.*
import ohos.file_fs

public func compress_zlib(inbuf: File, out: File): Unit {
    var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
    let output = ZlibOutputStream(out)
    while (true) {
        var readNum = inbuf.read(tempBuf)
        if (readNum > 0) {
            output.write(tempBuf.slice(0, readNum))
        } else {
            break
        }
    }
    output.flush()
    output.close()
}

public func uncompress_zlib(srcFile: InputStream, destFile: OutputStream): Unit {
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


//public func compress_Deflate(srcFile: InputStream, destFile: OutputStream): Unit {
func compress_Deflate(srcFile: InputStream, destFile: OutputStream): Unit {

    var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
//    let out = ByteArrayStream()
    var compressOutputStream: zlib.CompressOutputStream = zlib.CompressOutputStream(destFile, wrap: zlib.WrapType.DeflateFormat, bufLen: 10000)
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

public func uncompress_Deflate(srcFile: InputStream, destFile: OutputStream): Unit {
    var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
    var decompressInputStream: zlib.DecompressInputStream = zlib.DecompressInputStream(srcFile, wrap: zlib.WrapType.DeflateFormat, bufLen: 10000)
    while (true) {
        var readNum = decompressInputStream.read(tempBuf)
        if (readNum <= 0) {
            break
        }
        destFile.write(tempBuf.slice(0, readNum).toArray())
    }
    decompressInputStream.close()
}

func gzipCompress(srcFile: InputStream, out: File): Unit {

    var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
//    let out = ByteArrayStream()
    var compressOutputStream: zlib.CompressOutputStream = zlib.CompressOutputStream(out, wrap: zlib.WrapType.GzipFormat, bufLen: 10000)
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


func gzipUncompress(srcFile: InputStream, destFile: OutputStream): Unit {
    var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
    var decompressInputStream: zlib.DecompressInputStream = zlib.DecompressInputStream(srcFile, wrap: zlib.WrapType.GzipFormat, bufLen: 10000)
    while (true) {
        var readNum = decompressInputStream.read(tempBuf)
        if (readNum <= 0) {
            break
        }
        destFile.write(tempBuf.slice(0, readNum).toArray())
    }
    decompressInputStream.close()
}

