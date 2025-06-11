/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2025. All rights reserved.
 */

/**
 * @file
 *
 * Zlib class, which provides the compress and uncompress interfaces for decompressing and compressing the entire data.
 */
package zlib4cj

import std.collection.*
import std.io.*

/**
 * This class Provides the overall decompression interface.
 *
 * @since 0.28.4
 */

public class Zlib {
    // 解压接口同步
    public static func InflateSync(data: Array<Byte>): Array<Byte> {
        let input = ByteArrayStream()
        input.write(data)
        let gzi = InflaterInputStream(input)
        let out = Array<Byte>(1024, item: 0)
        let output = ByteArrayStream()
        var read = gzi.read(out)
        while (read > 0) {
            output.write(out[0..read])
            read = gzi.read(out)
        }
        return output.readToEnd()
    }

    public static func UnZlibSync(data: Array<Byte>): Array<Byte> {
        let input = ByteArrayStream()
        input.write(data)
        let gzi = UnZlibInputStream(input)
        let out = Array<Byte>(1024, item: 0)
        let output = ByteArrayStream()
        var read = gzi.read(out)
        while (read > 0) {
            output.write(out[0..read])
            read = gzi.read(out)
        }
        return output.readToEnd()
    }

    public static func GunzipSync(data: Array<Byte>): Array<Byte> {
        let input = ByteArrayStream()
        input.write(data)
        let gzi = GunzipInputStream(input)
        let out = Array<Byte>(1024, item: 0)
        let output = ByteArrayStream()
        var read = gzi.read(out)
        while (read > 0) {
            output.write(out[0..read])
            read = gzi.read(out)
        }
        return output.readToEnd()
    }

    public static func DecompressSync(data: Array<Byte>): Array<Byte> {
        let input = ByteArrayStream()
        input.write(data)
        let gzi = AutoDecompressInputStream(input)
        let out = Array<Byte>(1024, item: 0)
        let output = ByteArrayStream()
        var read = gzi.read(out)
        while (read > 0) {
            output.write(out[0..read])
            read = gzi.read(out)
        }
        return output.readToEnd()
    }   

    // 解压接口异步
    public static func Inflate(data: Array<Byte>, callback: (Int32, Array<Byte>) -> Unit): Unit {
        spawn {
            let input = ByteArrayStream()
            input.write(data)
            let inflater = InflaterInputStream(input)
            let out = Array<Byte>(1024, item: 0)
            let output = ByteArrayStream()
            try {
                var read = inflater.read(out)
                while (read > 0) {
                    output.write(out[0..read])
                    read = inflater.read(out)
                }
                callback(inflater.error, output.readToEnd())
            } catch (e: Zlib4cjException) {
                callback(inflater.error, Array<Byte>())
            }
        }
        return
    }
    public static func UnZlib(data: Array<Byte>, callback: (Int32, Array<Byte>) -> Unit): Unit {
        spawn {
            let input = ByteArrayStream()
            input.write(data)
            let inflater = UnZlibInputStream(input)
            let out = Array<Byte>(1024, item: 0)
            let output = ByteArrayStream()
            try {
                var read = inflater.read(out)
                while (read > 0) {
                    output.write(out[0..read])
                    read = inflater.read(out)
                }
                callback(inflater.error, output.readToEnd())
            } catch (e: Zlib4cjException) {
                callback(inflater.error, Array<Byte>())
            }
        }
        return
    }
    public static func Gunzip(data: Array<Byte>, callback: (Int32, Array<Byte>) -> Unit): Unit {
        spawn {
            let input = ByteArrayStream()
            input.write(data)
            let inflater = GunzipInputStream(input)
            let out = Array<Byte>(1024, item: 0)
            let output = ByteArrayStream()
            try {
                var read = inflater.read(out)
                while (read > 0) {
                    output.write(out[0..read])
                    read = inflater.read(out)
                }
                callback(inflater.error, output.readToEnd())
            } catch (e: Zlib4cjException) {
                callback(inflater.error, Array<Byte>())
            }
        }
        return
    }
    public static func Decompress(data: Array<Byte>, callback: (Int32, Array<Byte>) -> Unit): Unit {
        spawn {
            let input = ByteArrayStream()
            input.write(data)
            let inflater = AutoDecompressInputStream(input)
            let out = Array<Byte>(1024, item: 0)
            let output = ByteArrayStream()
            try {
                var read = inflater.read(out)
                while (read > 0) {
                    output.write(out[0..read])
                    read = inflater.read(out)
                }
                callback(inflater.error, output.readToEnd())
            } catch (e: Zlib4cjException) {
                callback(inflater.error, Array<Byte>())
            }
        }
        return
    }   
}

