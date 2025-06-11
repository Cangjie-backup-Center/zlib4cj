/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2025. All rights reserved.
 */

/**
 * @file
 *
 * Defines common constants/type/function for decompression/compression
 */
package zlib4cj

import std.io.*

public open class CompressOutputStream {
    let out : OutputStream
    let deflater: Deflate
    var buf: Array<Byte>
    var level: UInt64
    var closed: Bool
    var syncFlush: Bool
    var ownDeflate: Bool
    var aotuOutClose: Bool

    protected var error: Int32

    public init(out: OutputStream) {
        this(out, Deflate(), DEFAULT_BUFSIZE, 6, true, true)
    }

    public init(out: OutputStream, aotuOutClose: Bool) {
        this(out, Deflate(), DEFAULT_BUFSIZE, 6, true, aotuOutClose)
    }
    public init(out: OutputStream, deflater: Deflate) {
        this(out, deflater, DEFAULT_BUFSIZE, 6, false, true)
    }
    public init(out: OutputStream, deflater: Deflate, level: UInt64) {
        this(out, deflater, DEFAULT_BUFSIZE, level, false, true)
    }

    public init(out: OutputStream, deflater: Deflate, size: Int64) {
        this(out, deflater, size, 6, false, true)
    }

    public init(out: OutputStream, deflater: Deflate, level: UInt64, size: Int64) {
        this(out, deflater, size, level, false, true)
    }

    public init(out: OutputStream, deflater: Deflate, size: Int64, aotuOutClose: Bool) {
        this(out, deflater, size, 6, false, aotuOutClose)
    }

    init(out: OutputStream, deflater: Deflate, size: Int64, 
        level: UInt64, ownDeflate: Bool, aotuOutClose: Bool) {
        this.out = out
        this.deflater = deflater
        this.buf = Array<Byte>(size, item: 0)
        this.closed = false
        this.error = 0
        this.syncFlush = false
        this.ownDeflate = ownDeflate
        this.aotuOutClose = aotuOutClose
        this.level = if (level > 9) {
            9
        } else {
            level
        }
        // this.deflater.deflateInit(Int64(this.level))
    }

    public func setDictionary(dict: Array<UInt8>): Int32 {
        return this.deflater.setDictionary(dict)
    }

    public func write(buffer: Array<Byte>): Unit {
        if (this.deflater.finished) {
            throw IOException("Stream closed")
        }
        else if (buffer.size == 0) {
            return
        }

        let flush = if (this.syncFlush) {
            Z_SYNC_FLUSH
        } else {
            Z_NO_FLUSH
        }

        //let flush = Z_PARTIAL_FLUSH  //TODO: lipei----------

        this.deflater.setInBuf(buffer)
        while(this.deflater.avail_in > 0) {
            this.deflater.setOutBuf(this.buf)
            this.error = this.deflater.deflate(flush)
            let len = this.deflater.pos_out
            //println("[write]-------------------------len = ${len}")
            if (len > 0) {
                this.out.write(this.buf[0..len])
                this.deflater.resetOutBuf()
            }
            if (this.error == Z_OK) {}
            else if (this.error == Z_STREAM_END) {
                break
            }
            else if (this.error == Z_BUF_ERROR) {
                if (this.deflater.avail_out <= 0 && flush != Z_FINISH) {
                    break
                }
            }
            else {
                throw IOException(deflater.message)
            }
        }
    }

    public  func flush(): Unit {
        if (this.closed) {
            return
        }

        //TODO: lipei-----------------
        this.syncFlush = true //TODO: lipei-----------------

        if (syncFlush && !deflater.finished) {
            while (true) {
                this.deflater.setOutBuf(this.buf)
                //this.error = this.deflater.deflate(Z_SYNC_FLUSH)
                //this.error = this.deflater.deflate(Z_PARTIAL_FLUSH)  //TODO: lipei-----------------
                //this.error = this.deflater.deflate(Z_NO_FLUSH)  //TODO: lipei-----------------
                this.error = this.deflater.deflate(Z_FINISH)  //TODO: lipei-----------------
                
                let len = this.deflater.pos_out
                if (len > 0) {
                    this.out.write(this.buf[0..len])
                    this.deflater.resetOutBuf()
                }
                if (this.error == Z_OK) {}
                else if (this.error == Z_STREAM_END) {
                    break
                }
                else if (this.error == Z_BUF_ERROR) {
                    if (this.deflater.avail_out <= 0 && Z_SYNC_FLUSH != Z_FINISH) {
                        break
                    }
                }
                else {
                    throw IOException(deflater.message)
                }
                //TODO: lipei
                if (this.deflater.pos_out < this.buf.size) {
                //if (this.deflater.pos_out >= this.buf.size) {
                    break
                }
                if (this.error == Z_STREAM_END) {
                    break
                }
            }
        }
        this.out.flush()
    }

    public func close(): Unit {
        if (this.closed) {
            return
        }
        this.finish()
        if (this.aotuOutClose) {
            if (let Some(v) <- (this.out as Resource)) {
                v.close()
            }
        }
        if (this.ownDeflate) {
            this.deflater.deflateEnd()
        }
        println("close deflater total_out: ${this.deflater.total_out}")
    }


    public  func flush(status: Int32): Unit {
        if (this.closed) {
            return
        }

        //TODO: lipei-----------------
        this.syncFlush = true //TODO: lipei-----------------

        if (syncFlush && !deflater.finished) {
            //while (true) {
                this.deflater.setOutBuf(this.buf)
                this.error = this.deflater.deflate(Z_SYNC_FLUSH)
                //this.error = this.deflater.deflate(Z_PARTIAL_FLUSH)  //TODO: lipei-----------------
                //this.error = this.deflater.deflate(Z_NO_FLUSH)  //TODO: lipei-----------------
                //this.error = this.deflater.deflate(status)  //TODO: lipei-----------------
                
                let len = this.deflater.pos_out
                if (len > 0) {
                    this.out.write(this.buf[0..len])
                    this.deflater.resetOutBuf()
                }
                if (this.error == Z_OK) {}
                else if (this.error == Z_STREAM_END) {
                    //break
                }
                else if (this.error == Z_BUF_ERROR) {
                    if (this.deflater.avail_out <= 0 && Z_SYNC_FLUSH != Z_FINISH) {
                        //break
                    }
                }
                else {
                    throw IOException(deflater.message)
                }
                if (this.deflater.pos_out < this.buf.size) {
                    //break
                }
                if (this.error == Z_STREAM_END) {
                    //break
                }
            //}
        }
        this.out.flush()
    }


    public func finishOnce(): Array<Byte> {
        if (this.closed) {
            return Array<Byte>()
        }
        this.deflater.setOutBuf(this.buf)
        //while (true) {
            this.error = this.deflater.deflate(Z_FINISH)
            let len = this.deflater.pos_out
            if (len > 0) {
                //this.out.write(this.buf[0..len])
                this.deflater.resetOutBuf()
            }
            if (this.error == Z_OK) {}
            else if (this.error == Z_STREAM_END) {
                //break
            }
            else if (this.error == Z_BUF_ERROR) {
                if (this.deflater.avail_out <= 0 && Z_FINISH != Z_FINISH) {
                    //break
                }
            }
            else {
                throw IOException(deflater.message)
            }
            return this.buf[0..len]
        //}
    }

    public func finish(): Unit {
        if (this.closed) {
            return
        }
        this.deflater.setOutBuf(this.buf)
        while (true) {
            this.error = this.deflater.deflate(Z_FINISH)
            let len = this.deflater.pos_out
            if (len > 0) {
                this.out.write(this.buf[0..len])
                //File.writeTo("E:/spaces/gitcode_space/zlib4cj/zlib4cj_cj/doc/gzip_compressed.zlib", this.buf[0..len])

                this.deflater.resetOutBuf()
            }
            if (this.error == Z_OK) {}
            else if (this.error == Z_STREAM_END) {
                break
            }
            else if (this.error == Z_BUF_ERROR) {
                if (this.deflater.avail_out <= 0 && Z_FINISH != Z_FINISH) {
                    break
                }
            }
            else {
                throw IOException(deflater.message)
            }
        }
    }
}

public class DeflaterOutputStream <: CompressOutputStream {
    public init(out: OutputStream) {
        super(out)
        this.deflater.deflateInit(Int64(this.level), -15)
    }

    public init(out: OutputStream, level: Int64) {
        super(out)
        this.deflater.deflateInit(level, -15)
    }
}

public class GzipOutputStream <: CompressOutputStream {
    public init(out: OutputStream) {
        super(out)
        this.deflater.deflateInit(Int64(this.level), 15 + 16)
    }

    public init(out: OutputStream, level: Int64) {
        super(out)
        this.deflater.deflateInit(level, 15 + 16)
    }
}

public class ZlibOutputStream <: CompressOutputStream {
    public init(out: OutputStream) {
        super(out)
        this.deflater.deflateInit(Int64(this.level), 15)
    }

    public init(out: OutputStream, level: Int64) {
        super(out)
        this.deflater.deflateInit(level, 15)
    }
}

// DEFLATE zlib gzip


public open class CompressInputStream {
    let input: InputStream
    //从输入流中读取数据，存在 this.buf 中，用于后续压缩。
    var inbuf: Array<Byte>
    //let out: ByteArrayStream
    let deflater: Deflate
    var buf: Array<Byte>
    var level: UInt64
    var closed: Bool
    var syncFlush: Bool
    var ownDeflate: Bool
    var aotuOutClose: Bool

    //已到达基础输入流的末尾。
    private var reachEOF: Bool = false

    //读取到的压缩好的数据长度
    var cnt: Int64 = 0
    //需要读取的压缩好的数据长度
    var sum: Int64 = 0

    public init(input: InputStream) {
        this(input, Deflate(), DEFAULT_BUFSIZE, 6, true, true)
    }

    public init(input: InputStream, aotuOutClose: Bool) {
        this(input, Deflate(), DEFAULT_BUFSIZE, 6, true, aotuOutClose)
    }
    public init(input: InputStream, deflater: Deflate) {
        this(input, deflater, DEFAULT_BUFSIZE, 6, false, true)
    }
    public init(input: InputStream, deflater: Deflate, level: UInt64) {
        this(input, deflater, DEFAULT_BUFSIZE, level, false, true)
    }

    public init(input: InputStream, deflater: Deflate, size: Int64) {
        this(input, deflater, size, 6, false, true)
    }

    public init(input: InputStream, deflater: Deflate, level: UInt64, size: Int64) {
        this(input, deflater, size, level, false, true)
    }

    public init(input: InputStream, deflater: Deflate, size: Int64, aotuOutClose: Bool) {
        this(input, deflater, size, 6, false, aotuOutClose)
    }

    init(input: InputStream, deflater: Deflate, size: Int64, 
        level: UInt64, ownDeflate: Bool, aotuOutClose: Bool) {
        this.input = input
        //this.out = ByteArrayStream()
        this.deflater = deflater
        //从输入流中读取数据，存在 this.buf 中，用于后续压缩。
        this.inbuf = Array<Byte>(size, item: 0)
        this.buf = Array<Byte>()
        this.closed = false
        this.syncFlush = false
        this.ownDeflate = ownDeflate
        this.aotuOutClose = aotuOutClose
        this.level = if (level > 9) {
            9
        } else {
            level
        }
        // this.deflater.deflateInit(Int64(this.level))
    }

    public func read(buffer: Array<Byte>, onceInput!: Bool = true): Int64 {
        if (this.deflater.finished) {
            throw IOException("Stream closed")
        }
        else if (buffer.size == 0) {
            return 0
        }
        let flush = if (this.syncFlush) {
            Z_SYNC_FLUSH
        } else {
            Z_NO_FLUSH
        }

        this.buf = buffer

        var off: Int64 = 0
        var len: Int64 = buffer.size
        //var cnt: Int64 = 0
        this.cnt = 0
        this.sum = buffer.size

        while(cnt < sum && len > 0 && !this.deflater.finished) {
            var n: Int64 = 0
            if (this.deflater.avail_in <= 0) {
                n = this.input.read(this.inbuf)
                if (n <= 0 && onceInput) {
                    //已到达输入流的末尾
                    //this.deflater.finish()
                    this.finish()
                } else if (n > 0) {
                    this.deflater.setInBuf(this.inbuf, 0, n)
                    //TODO:lipei
                    //this.deflater.setOutBuf(inbuf, cnt, inbuf.size - cnt)
                } else if (n <= 0 && !onceInput) {//TODO: 从 arkts 流端多次向 InputStream 中写入待压缩数据
                    //break
                    return cnt
                }
            }

            while(cnt < sum && this.deflater.avail_in > 0) {
                if (sum - cnt == 96) {
                    println("----------------------------cnt = ${cnt}")
                    println("----------------------------sum = ${sum}")
                }
                this.deflater.setOutBuf(this.buf, cnt, sum - cnt)

                let err = this.deflater.deflate(flush)
                n = this.deflater.pos_out - cnt
                if (n > 0) {
                    cnt += n
                    off += n
                    len -= n

                    //this.out.write(this.buf[0..len])
                    this.deflater.resetOutBuf()
                }
                if (err == Z_OK) {}
                else if (err == Z_OK && n <= 0 && !onceInput) {//TODO: 从 arkts 流端多次向 InputStream 中写入待压缩数据
                    return cnt
                }
                else if (err == Z_STREAM_END) {
                    break
                }
                else if (err == Z_BUF_ERROR) {
                    if (this.deflater.avail_out <= 0 && flush != Z_FINISH) {
                        break
                    }
                }
                else {
                    throw IOException(deflater.message)
                }
            }
        }
        if (cnt == 0 && this.deflater.finished) {
            reachEOF = true
            cnt = -1
        }

        return cnt
    }

    // public  func flush(): Unit {
    //     if (this.closed) {
    //         return
    //     }
    //     if (syncFlush && !deflater.finished) {
    //         while (cnt < sum) {
    //             if (sum - cnt == 0) {
    //                 println("----------------------------cnt = ${cnt}")
    //                 println("----------------------------sum = ${sum}")
    //             }
    //             this.deflater.setOutBuf(this.buf, cnt, sum - cnt)
    //             let err = this.deflater.deflate(Z_SYNC_FLUSH)
                
    //             let len = this.deflater.pos_out - cnt
    //             if (len > 0) {
    //                 cnt += len
    //                 //this.out.write(this.buf[0..len])
    //                 this.deflater.resetOutBuf()
    //             }
    //             if (err == Z_OK) {}
    //             else if (err == Z_STREAM_END) {
    //                 break
    //             }
    //             else if (err == Z_BUF_ERROR) {
    //                 if (this.deflater.avail_out <= 0 && Z_SYNC_FLUSH != Z_FINISH) {
    //                     break
    //                 }
    //             }
    //             else {
    //                 throw IOException(deflater.message)
    //             }
    //             if (this.deflater.pos_out < this.buf.size) {
    //                 break
    //             }
    //             if (err == Z_STREAM_END) {
    //                 break
    //             }
    //         }
    //     }
    //     //this.out.flush()
    // }

    public func close(): Unit {
        if (this.closed) {
            return
        }
        this.finish()
        //if (this.aotuOutClose) {
        //    if (let Some(v) <- (this.out as Resource)) {
        //        v.close()
        //    }
        //}
        if (this.ownDeflate) {
            this.deflater.deflateEnd()
        }
        println("close deflater total_out: ${this.deflater.total_out}")
    }

    public func finish(): Unit {
        if (this.closed) {
            return
        }
        if (sum - cnt == 0) {
            println("----------------------------cnt = ${cnt}")
            println("----------------------------sum = ${sum}")
        }
        this.deflater.setOutBuf(this.buf, cnt, sum - cnt)
        while (cnt < sum) {
            let err = this.deflater.deflate(Z_FINISH)
            let len = this.deflater.pos_out - cnt
            if (len > 0) {
                cnt += len
                //this.out.write(this.buf[0..len])
                this.deflater.resetOutBuf()
            }
            if (err == Z_OK) {}
            else if (err == Z_STREAM_END) {
                break
            }
            else if (err == Z_BUF_ERROR) {
                if (this.deflater.avail_out <= 0 && Z_FINISH != Z_FINISH) {
                    break
                }
            }
            else {
                throw IOException(deflater.message)
            }
        }
    }
}


public class DeflaterInputStream <: CompressInputStream {
    public init(input: InputStream) {
        super(input)
        this.deflater.deflateInit(Int64(this.level), -15)
    }

    public init(input: InputStream, level: Int64) {
        super(input)
        this.deflater.deflateInit(level, -15)
    }
}

public class GzipInputStream <: CompressInputStream {
    public init(input: InputStream) {
        super(input)
        this.deflater.deflateInit(Int64(this.level), 15 + 16)
    }

    public init(input: InputStream, level: Int64) {
        super(input)
        this.deflater.deflateInit(level, 15 + 16)
    }
}

public class ZlibInputStream <: CompressInputStream {
    public init(input: InputStream) {
        super(input)
        this.deflater.deflateInit(Int64(this.level), 15)
    }

    public init(input: InputStream, level: Int64) {
        super(input)
        this.deflater.deflateInit(level, 15)
    }
}



