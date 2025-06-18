package zlib4cj

internal import ohos.ark_interop.*
internal import ohos.ark_interop_helper.*
import ohos.ark_interop_macro.*
//internal import cj_res_entry.app
internal import std.io.*
internal import compress.zlib.*
internal import ohos.hilog.*


//----------------OutputStream 解压----------------------
@Interop[ArkTS]
public class InflaterOutputStreamToArkts {
    let buffer = ByteArrayStream()
    let out: InflaterOutputStream
    public init() {
        this.out = InflaterOutputStream(buffer)
    }

    public func write(inBuf: Array<Byte>): Int64 {
        this.out.write(inBuf)
        return this.buffer.remainLength
    }

    public func getOutputBytes(): Array<Byte> {
        if (this.buffer.remainLength <= 0) {
            return Array<Byte>()
        }
        let ret = this.buffer.readToEnd()
        this.buffer.clear()
        return ret
    }

    public func close(): Unit {
        this.out.close()
    }

    public func finish(): Unit {}

}

@Interop[ArkTS]
public class UnGzipOutputStreamToArkts {
    let buffer = ByteArrayStream()
    let out: GunzipOutputStream
    public init() {
        this.out = GunzipOutputStream(buffer)
    }

    public func write(inBuf: Array<Byte>): Int64 {
        this.out.write(inBuf)
        return this.buffer.remainLength
    }

    public func getOutputBytes(): Array<Byte> {
        if (this.buffer.remainLength <= 0) {
            return Array<Byte>()
        }
        let ret = this.buffer.readToEnd()
        this.buffer.clear()
        return ret
    }

    public func close(): Unit {
        this.out.close()
    }

    public func finish(): Unit {}

}

@Interop[ArkTS]
public class UnZlibOutputStreamToArkts {
    let buffer = ByteArrayStream()
    let out: UnZlibOutputStream
    public init() {
        this.out = UnZlibOutputStream(buffer)
    }

    public func write(inBuf: Array<Byte>): Int64 {
        this.out.write(inBuf)
        return this.buffer.remainLength
    }

    public func getOutputBytes(): Array<Byte> {
        if (this.buffer.remainLength <= 0) {
            return Array<Byte>()
        }
        let ret = this.buffer.readToEnd()
        this.buffer.clear()
        return ret
    }

    public func close(): Unit {
        this.out.close()
    }

    public func finish(): Unit {}

}


@Interop[ArkTS]
public class InflaterInputStreamToArkts {
    let buffer = ByteArrayStream()
    var out: InflaterInputStream

    public init() {
        this.out = InflaterInputStream(buffer)
    }

    public func writeToInputStream(outBuf: Array<Byte>): Unit {
        if (this.buffer.remainLength <= 0) {
            this.buffer.clear()
        }
        this.buffer.write(outBuf)
    }

    public func read(outBuf: Array<Byte>): Array<Byte> {
        let len: Int64 = this.out.read(outBuf)
        if (len <= 0) {
            return Array<Byte>()
        }
        if (len < outBuf.size) {
            return outBuf[0..len].toArray()
        }
        return outBuf
    }

    public func close(): Unit {
        this.out.close()
        // 会有还缓存的压缩数组在 read 时引入的数组中？？？
        return
    }

}

@Interop[ArkTS]
public class UnGzipInputStreamToArkts {
    let buffer = ByteArrayStream()
    var out: GunzipInputStream

    public init() {
        this.out = GunzipInputStream(buffer)
    }

    public func writeToInputStream(outBuf: Array<Byte>): Unit {
        if (this.buffer.remainLength <= 0) {
            this.buffer.clear()
        }
        this.buffer.write(outBuf)
    }

    public func read(outBuf: Array<Byte>): Array<Byte> {
        let len: Int64 = this.out.read(outBuf)
        if (len <= 0) {
            return Array<Byte>()
        }
        if (len < outBuf.size) {
            return outBuf[0..len].toArray()
        }
        return outBuf
    }

    public func close(): Unit {
        this.out.close()
        // 会有还缓存的压缩数组在 read 时引入的数组中？？？
        return
    }

}

@Interop[ArkTS]
public class UnZlibInputStreamToArkts {
    let buffer = ByteArrayStream()
    var out: UnZlibInputStream

    public init() {
        this.out = UnZlibInputStream(buffer)
    }

    public func writeToInputStream(outBuf: Array<Byte>): Unit {
        if (this.buffer.remainLength <= 0) {
            this.buffer.clear()
        }
        this.buffer.write(outBuf)
    }

    public func read(outBuf: Array<Byte>): Array<Byte> {
        let len: Int64 = this.out.read(outBuf)
        if (len <= 0) {
            return Array<Byte>()
        }
        if (len < outBuf.size) {
            return outBuf[0..len].toArray()
        }
        return outBuf
    }

    public func close(): Unit {
        this.out.close()
        // 会有还缓存的压缩数组在 read 时引入的数组中？？？
        return
    }

}

