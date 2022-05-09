/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2021-2021. All rights reserved.
 */

/**
 * @file
 *
 * Define Stream class
 */
package zlib

/**
 * Streaming Compression/Decompression Base Class.
 *
 * @since 0.24.2
 */
public open class Stream {

    /* Input buffer */
    protected var next_in: Array<UInt8> = Array<UInt8>()

    /* Read cursor in next_in */
    protected var pos_in: Int64 = 0

    /* Number of unread bytes in next_in */
    protected var avail_in: Int64 = 0

    /* Total number of data read from next_in */
    protected var total_in: Int64 = 0

    /* Output buffer */
    protected var next_out: Array<UInt8> = Array<UInt8>()

    /* Write Cursor in next_out */
    protected var pos_out: Int64 = 0

    /* Remaining space in next_out */
    protected var avail_out: Int64 = 0

    /* Total number of next_out data written */
    protected var total_out: Int64 = 0

    /* Error Messages */
    public var message: String = ""

    /*
     * 1. Compression: Compressor guessed raw data type
     * 2. Decompressed: Decoding status
     */
    protected var data_type: Int32 = 0

    /* Original data check value: adler32 check or crc32 check */
    protected var adler: UInt32 = 0

    public init() {}

    /*
     * Check whether the internal input buffer is empty.
     * If yes, set the input data before invoking the deflate/inflate interface.
     */
    public func isInbufEmpty(): Bool {
        return avail_in == 0
    }

    /*
     * Check whether there is data in the output buffer.
     */
    public func isHaveOutData(): Bool {
        return pos_out > 0
    }

    public func setInBuf(buf: Array<UInt8>): Int64 {
        return setInBuf(buf, 0, buf.size())
    }



    /*
     * Set input buffer
     */
    public func setInBuf(buf: Array<UInt8>, start: Int64, len: Int64): Int64 {
        var length: Int64 = len
        if (length < 0 || start > buf.size()) {
            return 0
        }
        if (start + length > buf.size()) {
            length = buf.size() - start
        }
        next_in = buf
        pos_in = start
        avail_in = length
        return length
    }

    public func setOutBuf(buf: Array<UInt8>): Int64 {
        return setOutBuf(buf, 0, buf.size())
    }

    /*
     * Set output buffer
     */
    public func setOutBuf(buf: Array<UInt8>, start: Int64, len: Int64): Int64 {
        var length: Int64 = len
        if (length < 0 || start > buf.size()) {
            return 0
        }
        if (start + length > buf.size()) {
            length = buf.size() - start
        }
        next_out = buf
        pos_out = start
        avail_out = length
        return length
    }

    /*
     * Reset output buffer state
     */
    public func resetOutBuf(): Unit {
        pos_out = 0
        avail_out = next_out.size()
    }

    /*
     * Returns the length of data in the output buffer
     */
    public func getOutDataLength(): Int64 {
        return pos_out
    }

    /*
     * Returns the size of the output data that has been generated so far
     */
    public func getTotalOut(): Int64 {
        return total_out
    }

    /*
     * Returns the size of the input data consumed so far
     */
    public func getTotalIn(): Int64 {
        return total_in
    }
}