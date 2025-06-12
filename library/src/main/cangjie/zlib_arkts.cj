/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2024. All rights reserved.
 */

/**
 * @file
 *
 * Zlib class, which provides the compress and uncompress interfaces for decompressing and compressing the entire data.
 */
package zlib4cj

import std.io.*
import std.fs.*
import std.random.*

internal import ohos.ark_interop.*
internal import ohos.ark_interop_helper.*
import ohos.ark_interop_macro.*

//let random = Random()

//let prefixPath = "/data/storage/el2/base/haps/entry/temp/"

//----------------OutputStream 压缩----------------------
// 定义共享类
@Interop[ArkTS]
public class FastDeflaterOutputStreamToArkts {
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
            deflaterCompress(input, out_)
            input.close()
            out_.close()
        } catch (e: Exception) {
            this.finish()
        }
    }

    func deflaterCompress(srcFile: File, out: File): Unit {
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        let deflater: DeflaterOutputStream = DeflaterOutputStream(out)
        while (true) {
            var readNum = srcFile.read(tempBuf)
            if (readNum > 0) {
                deflater.write(tempBuf.slice(0, readNum).toArray())
            } else {
                break
            }
        }
        deflater.flush()
        deflater.close()
    }

}

@Interop[ArkTS]
public class FastGzipOutputStreamToArkts {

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
            gzipCompress(input, out_)
            input.close()
            out_.close()
        } catch (e: Exception) {
            this.finish()
        }
    }

    func gzipCompress(srcFile: File, out: File): Unit {
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        let gzip: GzipOutputStream = GzipOutputStream(out)
        while (true) {
            var readNum = srcFile.read(tempBuf)
            if (readNum > 0) {
                gzip.write(tempBuf.slice(0, readNum).toArray())
            } else {
                break
            }
        }
        gzip.flush()
        gzip.close()
    }

}

@Interop[ArkTS]
public class FastZlibOutputStreamToArkts {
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
            zlibCompress(input, out_)
            input.close()
            out_.close()
        } catch (e: Exception) {
            this.finish()
        }
    }

    func zlibCompress(srcFile: File, out: File): Unit {
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        let zlib: ZlibOutputStream = ZlibOutputStream(out)
        while (true) {
            var readNum = srcFile.read(tempBuf)
            if (readNum > 0) {
                zlib.write(tempBuf.slice(0, readNum).toArray())
            } else {
                break
            }
        }
        zlib.flush()
        zlib.close()
    }

}

//----------------InputStream 压缩----------------------

@Interop[ArkTS]
public class FastDeflaterInputStreamToArkts {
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
            deflaterCompress(input, out_)
            input.close()
            out_.close()
        } catch (e: Exception) {
            this.finish()
        }
    }

    func deflaterCompress(srcFile: File, out: File): Unit {
        let len: Int64 = 1024
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        let deflater: DeflaterInputStream = DeflaterInputStream(srcFile)
        while (true) {
            var readNum = deflater.read(tempBuf)
            if (readNum > 0 && readNum >= 1024) {
                out.write(tempBuf)
            } else if (readNum > 0 && readNum < 1024) {
                out.write(tempBuf.slice(0, readNum).toArray())
                break
            } else {
                break
            }
        }
        deflater.flush()
        deflater.close()
    }

}

@Interop[ArkTS]
public class FastGzipInputStreamToArkts {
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
            gzipCompress(input, out_)
            input.close()
            out_.close()
        } catch (e: Exception) {
            this.finish()
        }
    }

    func gzipCompress(srcFile: File, out: File): Unit {
        let len: Int64 = 1024
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        let deflater: GzipInputStream = GzipInputStream(srcFile)
        while (true) {
            var readNum = deflater.read(tempBuf)
            if (readNum > 0 && readNum >= 1024) {
                out.write(tempBuf)
            } else if (readNum > 0 && readNum < 1024) {
                out.write(tempBuf.slice(0, readNum).toArray())
                break
            } else {
                break
            }
        }
        deflater.flush()
        deflater.close()
    }

}

@Interop[ArkTS]
public class FastZlibInputStreamToArkts {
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
            zlibCompress(input, out_)
            input.close()
            out_.close()
        } catch (e: Exception) {
            this.finish()
        }
    }

    func zlibCompress(srcFile: File, out: File): Unit {
        let len: Int64 = 1024
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        let deflater: ZlibInputStream = ZlibInputStream(srcFile)
        while (true) {
            var readNum = deflater.read(tempBuf)
            if (readNum > 0 && readNum >= 1024) {
                out.write(tempBuf)
            } else if (readNum > 0 && readNum < 1024) {
                out.write(tempBuf.slice(0, readNum).toArray())
                break
            } else {
                break
            }
        }
        deflater.flush()
        deflater.close()
    }

}


//----------------OutputStream 解压缩----------------------

@Interop[ArkTS]
public class FastInflaterOutputStreamToArkts {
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
            inflaterUncompress(input, out_)
            input.close()
            out_.close()
        } catch (e: Exception) {
            this.finish()
        }
    }

    func inflaterUncompress(srcFile: File, out: File): Unit {
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        let deflater: InflaterOutputStream = InflaterOutputStream(out)
        while (true) {
            var readNum = srcFile.read(tempBuf)
            if (readNum > 0) {
                deflater.write(tempBuf.slice(0, readNum).toArray())
            } else {
                break
            }
        }
        deflater.flush()
        deflater.close()
    }

}

@Interop[ArkTS]
public class FastUnGzipOutputStreamToArkts {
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
            gzipUncompress(input, out_)
            input.close()
            out_.close()
        } catch (e: Exception) {
            this.finish()
        }
    }

    func gzipUncompress(srcFile: File, out: File): Unit {
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        let deflater: GunzipOutputStream = GunzipOutputStream(out)
        while (true) {
            var readNum = srcFile.read(tempBuf)
            if (readNum > 0) {
                deflater.write(tempBuf.slice(0, readNum).toArray())
            } else {
                break
            }
        }
        deflater.flush()
        deflater.close()
    }

}

@Interop[ArkTS]
public class FastUnZlibOutputStreamToArkts {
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
            zlibUncompress(input, out_)
            input.close()
            out_.close()
        } catch (e: Exception) {
            this.finish()
        }
    }

    func zlibUncompress(srcFile: File, out: File): Unit {
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        let deflater: UnZlibOutputStream = UnZlibOutputStream(out)
        while (true) {
            var readNum = srcFile.read(tempBuf)
            if (readNum > 0) {
                deflater.write(tempBuf.slice(0, readNum).toArray())
            } else {
                break
            }
        }
        deflater.flush()
        deflater.close()
    }

}

//----------------InputStream 解压缩----------------------

@Interop[ArkTS]
public class FastInflaterInputStreamToArkts {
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
            inflaterUnCompress(input, out_)
            input.close()
            out_.close()
        } catch (e: Exception) {
            this.finish()
        }
    }

    func inflaterUnCompress(srcFile: File, out: File): Unit {
        let len: Int64 = 1024
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        let deflater: InflaterInputStream = InflaterInputStream(srcFile)
        while (true) {
            var readNum = deflater.read(tempBuf)
            if (readNum > 0) {
                out.write(tempBuf.slice(0, readNum).toArray())
            } else {
                break
            }
        }
        deflater.close()
    }

}

@Interop[ArkTS]
public class FastUnGzipInputStreamToArkts {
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
            gzipUnCompress(input, out_)
            input.close()
            out_.close()
        } catch (e: Exception) {
            this.finish()
        }
    }

    func gzipUnCompress(srcFile: File, out: File): Unit {
        let len: Int64 = 1024
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        let deflater: GunzipInputStream = GunzipInputStream(srcFile)
        while (true) {
            var readNum = deflater.read(tempBuf)
            if (readNum > 0) {
                out.write(tempBuf.slice(0, readNum).toArray())
            } else {
                break
            }
        }
        deflater.close()
    }

}

@Interop[ArkTS]
public class FastUnZlibInputStreamToArkts {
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
            zlibUnCompress(input, out_)
            input.close()
            out_.close()
        } catch (e: Exception) {
            this.finish()
        }
    }

    func zlibUnCompress(srcFile: File, out: File): Unit {
        let len: Int64 = 1024
        var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
        let deflater: UnZlibInputStream = UnZlibInputStream(srcFile)
        while (true) {
            var readNum = deflater.read(tempBuf)
            if (readNum > 0 && readNum >= 1024) {
                out.write(tempBuf)
            } else if (readNum > 0 && readNum < 1024) {
                out.write(tempBuf.slice(0, readNum).toArray())
                //break
            } else {
                break
            }
        }
        deflater.close()
    }

}
