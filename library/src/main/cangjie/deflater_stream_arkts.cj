package zlib4cj

internal import ohos.ark_interop.*
internal import ohos.ark_interop_helper.*
import ohos.ark_interop_macro.*
internal import std.io.*
internal import compress.zlib.*
internal import ohos.hilog.*

//----------------OutputStream 压缩----------------------
// 定义共享类
@Interop[ArkTS]
public class DeflaterOutputStreamToArkts {
    let buffer = ByteArrayStream()
    var out: DeflaterOutputStream

    public init() {
        this.out = DeflaterOutputStream(buffer)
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

@Interop[ArkTS]
public class GzipOutputStreamToArkts {
    let buffer = ByteArrayStream()
    var out: GzipOutputStream

    public init() {
        this.out = GzipOutputStream(buffer)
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

@Interop[ArkTS]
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

//----------------InputStream 压缩----------------------

@Interop[ArkTS]
public class DeflaterInputStreamToArkts {
    let buffer = ByteArrayStream()
    var out: DeflaterInputStream

    //临时存放压缩后 read 出来的数据。
    //var output: ByteArrayStream = ByteArrayStream(1024)

    /*
     * 是否读取压缩数据完成--
     * 只有在 read(outBuf: Array<Byte>, onceInput: Bool): Array<Byte>
     * 调用后后，onceInput = true && 读取后的数组长度 < outBuf.size，读取压缩数据完成。
     */
    var readEnd: Bool = false

    public init() {
        this.out = DeflaterInputStream(buffer)
    }

    public func readHasEnd(): Bool {
        return this.readEnd
    }

    public func writeToInputStream(outBuf: Array<Byte>): Unit {
        if (this.buffer.remainLength <= 0) {
            this.buffer.clear()
        }
        this.buffer.write(outBuf)
    }

    public func read(outBuf: Array<Byte>, onceInput: Bool): Array<Byte> {
        let len: Int64 = this.out.read(outBuf, onceInput: onceInput)
        if (len <= 0) {
            return Array<Byte>()
        }
        if (len < outBuf.size) {
            if (!onceInput) {
                /*
                 * 是否读取压缩数据完成--
                 * 只有在 read(outBuf: Array<Byte>, onceInput: Bool): Array<Byte>
                 * 调用后后，onceInput = true && 读取后的数组长度 < outBuf.size，读取压缩数据完成。
                 */
                readEnd = true
            }
            return outBuf[0..len].toArray()
        }
        return outBuf
    }

    public func close(): Unit {
        this.out.close()
    }

    public func finish(): Unit {
        this.out.finish()
    }

}

@Interop[ArkTS]
public class GzipInputStreamToArkts {
    let buffer = ByteArrayStream()
    var out: GzipInputStream

    /*
     * 是否读取压缩数据完成--
     * 只有在 read(outBuf: Array<Byte>, onceInput: Bool): Array<Byte>
     * 调用后后，onceInput = true && 读取后的数组长度 < outBuf.size，读取压缩数据完成。
     */
    var readEnd: Bool = false

    public init() {
        this.out = GzipInputStream(buffer)
    }

    public func readHasEnd(): Bool {
        return this.readEnd
    }

    public func writeToInputStream(outBuf: Array<Byte>): Unit {
        if (this.buffer.remainLength <= 0) {
            this.buffer.clear()
        }
        this.buffer.write(outBuf)
    }

    public func read(outBuf: Array<Byte>, onceInput: Bool): Array<Byte> {
        let len: Int64 = this.out.read(outBuf, onceInput: onceInput)
        if (len <= 0) {
            return Array<Byte>()
        }
        if (len < outBuf.size) {
            if (!onceInput) {
                /*
                 * 是否读取压缩数据完成--
                 * 只有在 read(outBuf: Array<Byte>, onceInput: Bool): Array<Byte>
                 * 调用后后，onceInput = true && 读取后的数组长度 < outBuf.size，读取压缩数据完成。
                 */
                readEnd = true
            }
            return outBuf[0..len].toArray()
        }
        return outBuf
    }

    public func close(): Unit {
        this.out.close()
    }

    public func finish(): Unit {
        this.out.finish()
    }

}

@Interop[ArkTS]
public class ZlibInputStreamToArkts {
    let buffer = ByteArrayStream()
    var out: ZlibInputStream

    /*
     * 是否读取压缩数据完成--
     * 只有在 read(outBuf: Array<Byte>, onceInput: Bool): Array<Byte>
     * 调用后后，onceInput = true && 读取后的数组长度 < outBuf.size，读取压缩数据完成。
     */
    var readEnd: Bool = false

    public init() {
        this.out = ZlibInputStream(buffer)
    }

    public func readHasEnd(): Bool {
        return this.readEnd
    }

    public func writeToInputStream(outBuf: Array<Byte>): Unit {
        if (this.buffer.remainLength <= 0) {
            this.buffer.clear()
        }
        this.buffer.write(outBuf)
    }

    public func read(outBuf: Array<Byte>, onceInput: Bool): Array<Byte> {
        let len: Int64 = this.out.read(outBuf, onceInput: onceInput)
        if (len <= 0) {
            return Array<Byte>()
        }
        if (len < outBuf.size) {
            if (!onceInput) {
                /*
                 * 是否读取压缩数据完成--
                 * 只有在 read(outBuf: Array<Byte>, onceInput: Bool): Array<Byte>
                 * 调用后后，onceInput = true && 读取后的数组长度 < outBuf.size，读取压缩数据完成。
                 */
                readEnd = true
            }
            return outBuf[0..len].toArray()
        }
        return outBuf
    }

    public func close(): Unit {
        this.out.close()
    }

    public func finish(): Unit {
        this.out.finish()
    }

}
