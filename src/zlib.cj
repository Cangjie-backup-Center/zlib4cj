/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2021-2021. All rights reserved.
 */

/**
 * @file
 *
 * Defines common and externally visible constants for decompression/compression
 * Zlib class, which provides the compress and uncompress interfaces for decompressing and compressing the entire data.
 */
package zlib

/* Header data structure in gzip format */
external class GzHeader {
    public var text: Int32 = 0
    public var time: Int32 = 0
    public var xflags: Int32 = 0
    public var os: Int32 = 0
    public var extra: Buffer<UInt8> = Buffer<UInt8>()
    public var name: Buffer<UInt8> = Buffer<UInt8>()
    public var comment: Buffer<UInt8> = Buffer<UInt8>()
    public var hcrc: Bool = false
    public var done: Int32 = 0

    init () {}

    public func copy(header: GzHeader): Unit {
        text = header.text
        time = header.time
        xflags = header.xflags
        os = header.os
        extra = header.extra
        name = header.name
        comment = header.comment
        hcrc = header.hcrc
        done = header.done
    }
}

/* Return values of the deflate and inflate functions */
internal let Z_OK: UInt32            = 0
internal let Z_STREAM_END: UInt32    = 1
internal let Z_NEED_DICT: UInt32     = 2
internal let Z_ERRNO: UInt32         = 3
internal let Z_STREAM_ERROR: UInt32  = 4
internal let Z_DATA_ERROR: UInt32    = 5
internal let Z_MEM_ERROR: UInt32     = 6
internal let Z_BUF_ERROR: UInt32     = 7
internal let Z_FLUSH_ERROR: UInt32   = 8

/* Flush Type */
internal let Z_NO_FLUSH: UInt32      = 10
internal let Z_PARTIAL_FLUSH: UInt32 = 11
internal let Z_SYNC_FLUSH: UInt32    = 12
internal let Z_FULL_FLUSH: UInt32    = 13
internal let Z_FINISH: UInt32        = 14
internal let Z_BLOCK: UInt32         = 15
internal let Z_TREES: UInt32         = 16
internal let Z_UNKNOWN_FLUSH: UInt32 = 17


/* Original File Data Type */
internal let Z_UNKNOWN: Int32 = 0
internal let Z_BINARY: Int32  = 1
internal let Z_TEXT: Int32    = 2
internal let Z_ASCII: Int32   = 3

/* Compressed file format: gzip zlib deflate */
external enum WrapType {
    | GZIP
    | ZLIB
    | DEFLATE
}

/* Compression Policy */
internal let Z_DEFAULT_STRATEGY: UInt32 = 20
internal let Z_FILTERED: UInt32         = 21
internal let Z_HUFFMAN_ONLY: UInt32     = 22
internal let Z_RLE: UInt32              = 23
internal let Z_FIXED: UInt32            = 24

/* Compression level: 0-9 */
internal let LEVEL_NO_COMPRESSION: UInt32      = 0
internal let LEVEL_BEST_SPEED: UInt32          = 1
internal let LEVEL_DEFAULT_COMPRESSION: UInt32 = 6
internal let LEVEL_BEST_COMPRESSION: UInt32    = 9

/* Memory level: memlevel 1-9 */
internal let MIN_MEM_LEVEL: UInt32 = 1
internal let DEF_MEM_LEVEL: UInt32 = 9
internal let MAX_MEM_LEVEL: UInt32 = 9

/* Number of Window Bits */
internal let MIN_WINDOW_BITS: UInt32 = 8
internal let DEF_WINDOW_BITS: UInt32 = 15
internal let MAX_WINDOW_BITS: UInt32 = 15

/* compression algorithm for internal use: only deflate */
internal let METHOD_DEFLATE: UInt32 = 8

/* operation system type, value of os in GzHeader */
internal let FAT_FILESYSTEM: Int32  = 0
internal let AMIGA: Int32           = 1
internal let VMS: Int32             = 2
internal let UNIX: Int32            = 3
internal let VM_CMS: Int32          = 4
internal let ATARI_TOS: Int32       = 5
internal let HPFS_FILESYSTEM: Int32 = 6
internal let MACINTOSH: Int32       = 7
internal let Z_SYSTEM: Int32        = 8
internal let CP_M: Int32            = 9
internal let TOPS_20: Int32         = 10
internal let NTFS_FILESYSTEM: Int32 = 11
internal let QDOS: Int32            = 12
internal let ACORN_RISCOS: Int32    = 13
internal let UNKNOWN_SYSTEM: Int32  = 255

/**
 * This class Provides the overall decompression interface.
 *
 * @since 0.24.2
 */
external class Zlib {

    /**
     * Compressing data
     *
     * @param inbuf Input compression datas, type is Array<UInt8>
     * @param level Compression level, the default value is LEVEL_DEFAULT_COMPRESSION
     * @return Buffer Returns a value of the Buffer<UInt8> type.
     *
     * @since 0.24.2
     */
    public static func compress(inbuf: Array<UInt8>, level!: UInt32 = LEVEL_DEFAULT_COMPRESSION): Buffer<UInt8> {
        var outbuf: Array<UInt8> = Array<UInt8>()
        var total_out: Int64 = 0
        var retbuf: Buffer<UInt8> = Buffer<UInt8>()
        if (true) {
            var deflate: Deflate = Deflate()
            var outlen: Int64 = deflate.deflateBound(inbuf.size())
            outbuf = Array<UInt8>(outlen, 0)
            if (deflate.deflateInit(inbuf, outbuf, level:level) != Z_OK) {
                return retbuf
            }
            if (deflate.deflate(Z_FINISH) != Z_STREAM_END) {
                return retbuf
            }
            if (deflate.deflateEnd() != Z_OK) {
                return retbuf
            }
            total_out = deflate.getTotalOut()
        }
        for (i in 0..total_out) {
            retbuf.add(outbuf[i])
        }
        return retbuf
    }

    /**
     * Decompressing Data
     *
     * @param inbuf Input decompressing datas, type is Array<UInt8>
     * @return Buffer Returns a value of the Buffer<UInt8> type.
     *
     * @since 0.24.2
     */
    public static func uncompress(inbuf: Array<UInt8>): Buffer<UInt8> {
        var total_out: UInt32 = 0
        var retbuf: Buffer<UInt8> = Buffer<UInt8>()
        if (true) {
            var inflate: Inflate = Inflate()
            var outbuf: Array<UInt8> = Array<UInt8>(inbuf.size(), 0)
            if (inflate.inflateInit(inbuf, outbuf) != Z_OK) {
                return retbuf
            }
            var ret: UInt32
            while (true) {
                ret = inflate.inflate(Z_NO_FLUSH)
                match (ret) {
                    case $Z_OK =>
                        if (inflate.isHaveOutData()) {
                            inflate.getOutData(retbuf)
                        }
                    case $Z_STREAM_END =>
                        if (inflate.isHaveOutData()) {
                            inflate.getOutData(retbuf)
                        }
                        break
                    case _ => break
                }
            }
        }
        return retbuf
    }
}