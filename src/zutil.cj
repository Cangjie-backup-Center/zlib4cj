/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2021-2021. All rights reserved.
 */

/**
 * @file
 *
 * Defines common constants/type/function for decompression/compression
 */
package zlib

from std import collection.*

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

/* Compressed file format: gzip zlib deflate */
external enum WrapType {
    | GZIP
    | ZLIB
    | DEFLATE
}

/* Return values of the deflate and inflate functions */
external let Z_OK: UInt32            = 0
external let Z_STREAM_END: UInt32    = 1
external let Z_NEED_DICT: UInt32     = 2
external let Z_ERRNO: UInt32         = 3
external let Z_STREAM_ERROR: UInt32  = 4
external let Z_DATA_ERROR: UInt32    = 5
external let Z_MEM_ERROR: UInt32     = 6
external let Z_BUF_ERROR: UInt32     = 7
external let Z_FLUSH_ERROR: UInt32   = 8

/* Flush Type */
external let Z_NO_FLUSH: UInt32      = 10
external let Z_PARTIAL_FLUSH: UInt32 = 11
external let Z_SYNC_FLUSH: UInt32    = 12
external let Z_FULL_FLUSH: UInt32    = 13
external let Z_FINISH: UInt32        = 14
external let Z_BLOCK: UInt32         = 15
external let Z_TREES: UInt32         = 16
external let Z_UNKNOWN_FLUSH: UInt32 = 17


/* Original File Data Type */
external let Z_UNKNOWN: Int32 = 0
external let Z_BINARY: Int32  = 1
external let Z_TEXT: Int32    = 2
external let Z_ASCII: Int32   = 3

/* Compression Policy */
external let Z_DEFAULT_STRATEGY: UInt32 = 20
external let Z_FILTERED: UInt32         = 21
external let Z_HUFFMAN_ONLY: UInt32     = 22
external let Z_RLE: UInt32              = 23
external let Z_FIXED: UInt32            = 24

/* Compression level: 0-9 */
external let LEVEL_NO_COMPRESSION: UInt32      = 0
external let LEVEL_BEST_SPEED: UInt32          = 1
external let LEVEL_DEFAULT_COMPRESSION: UInt32 = 6
external let LEVEL_BEST_COMPRESSION: UInt32    = 9
/* Memory level: memlevel 1-9 */
external let MIN_MEM_LEVEL: UInt32 = 1
external let DEF_MEM_LEVEL: UInt32 = 9
external let MAX_MEM_LEVEL: UInt32 = 9

/* Number of Window Bits */
external let MIN_WINDOW_BITS: UInt32 = 8
external let DEF_WINDOW_BITS: UInt32 = 15
external let MAX_WINDOW_BITS: UInt32 = 15

/* compression algorithm for internal use: only deflate */
internal let METHOD_DEFLATE: UInt32 = 8

/* operation system type, value of os in GzHeader */
external let FAT_FILESYSTEM: Int32  = 0
external let AMIGA: Int32           = 1
external let VMS: Int32             = 2
external let UNIX: Int32            = 3
external let VM_CMS: Int32          = 4
external let ATARI_TOS: Int32       = 5
external let HPFS_FILESYSTEM: Int32 = 6
external let MACINTOSH: Int32       = 7
external let Z_SYSTEM: Int32        = 8
external let CP_M: Int32            = 9
external let TOPS_20: Int32         = 10
external let NTFS_FILESYSTEM: Int32 = 11
external let QDOS: Int32            = 12
external let ACORN_RISCOS: Int32    = 13
external let UNKNOWN_SYSTEM: Int32  = 255

/* Decompressing/Compressing Common Constants */
internal let STORED_BLOCK: UInt32 = 0
internal let STATIC_TREES: UInt32 = 1
internal let DYN_TREES: UInt32    = 2

internal let MIN_MATCH: UInt32 = 3
internal let MAX_MATCH: UInt32 = 258

internal let PRESET_DICT: UInt32 = 0x20

internal let error_msg: List<String> = [
    "ok",
    "stream end",
    "need dictionary",
    "file error",
    "stream error",
    "data error",
    "insufficient memory",
    "buffer error",
    "flush type error"
]

internal let bl_order: List<Int64> = [16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15]

/* adler32 Verification */
internal let BASE: UInt32 = 65521
internal let NMAX: Int64 = 5552

internal func adler32(check: UInt32, buf: Array<UInt8>, start: Int64, length: Int64): UInt32 {
    var sum2: UInt32 = (check >> 16) & 0xFFFF
    var adler: UInt32 = check & 0xFFFF
    var startpos: Int64 = start
    var len: Int64 = length
    if (len == 1) {
        adler += UInt32(buf[startpos])
        if (adler >= BASE) {
            adler -= BASE
        }
        sum2 += adler
        if (sum2 >= BASE) {
            sum2 -= BASE
        }
        return adler | (sum2 << 16)
    }
    if (len == 0) {
        return UInt32(1)
    }
    if (len < 16) {
        for (i in 0..Int64(len)) {
            adler += UInt32(buf[startpos])
            sum2 += adler
            startpos++
        }
        if (adler >= BASE) {
            adler -= BASE
        }
        sum2 %= BASE
        return adler | (sum2 << 16)
    }
    var n: Int64
    while (len >= NMAX) {
        len -= NMAX
        n = NMAX / 16
        do {
            for (i in 0..16) {
                adler += UInt32(buf[startpos])
                sum2 += adler
                startpos++
            }
            n--
        } while (n > 0)
        adler %= BASE
        sum2 %= BASE
    }
    if (len > 0) {
        while (len >= 16) {
            len -= 16
            for (i in 0..16) {
                adler += UInt32(buf[startpos])
                sum2 += adler
                startpos++
            }
        }
        while (len > 0) {
            len--
            adler += UInt32(buf[startpos])
            sum2 += adler
            startpos++
        }
        adler %= BASE
        sum2 %= BASE
    }
    return adler | (sum2 << 16)
}

/* crc32 Verification */
internal let CRC_TABLE: List<UInt32> = [
    0x00000000, 0x77073096, 0xee0e612c, 0x990951ba, 0x076dc419,
    0x706af48f, 0xe963a535, 0x9e6495a3, 0x0edb8832, 0x79dcb8a4,
    0xe0d5e91e, 0x97d2d988, 0x09b64c2b, 0x7eb17cbd, 0xe7b82d07,
    0x90bf1d91, 0x1db71064, 0x6ab020f2, 0xf3b97148, 0x84be41de,
    0x1adad47d, 0x6ddde4eb, 0xf4d4b551, 0x83d385c7, 0x136c9856,
    0x646ba8c0, 0xfd62f97a, 0x8a65c9ec, 0x14015c4f, 0x63066cd9,
    0xfa0f3d63, 0x8d080df5, 0x3b6e20c8, 0x4c69105e, 0xd56041e4,
    0xa2677172, 0x3c03e4d1, 0x4b04d447, 0xd20d85fd, 0xa50ab56b,
    0x35b5a8fa, 0x42b2986c, 0xdbbbc9d6, 0xacbcf940, 0x32d86ce3,
    0x45df5c75, 0xdcd60dcf, 0xabd13d59, 0x26d930ac, 0x51de003a,
    0xc8d75180, 0xbfd06116, 0x21b4f4b5, 0x56b3c423, 0xcfba9599,
    0xb8bda50f, 0x2802b89e, 0x5f058808, 0xc60cd9b2, 0xb10be924,
    0x2f6f7c87, 0x58684c11, 0xc1611dab, 0xb6662d3d, 0x76dc4190,
    0x01db7106, 0x98d220bc, 0xefd5102a, 0x71b18589, 0x06b6b51f,
    0x9fbfe4a5, 0xe8b8d433, 0x7807c9a2, 0x0f00f934, 0x9609a88e,
    0xe10e9818, 0x7f6a0dbb, 0x086d3d2d, 0x91646c97, 0xe6635c01,
    0x6b6b51f4, 0x1c6c6162, 0x856530d8, 0xf262004e, 0x6c0695ed,
    0x1b01a57b, 0x8208f4c1, 0xf50fc457, 0x65b0d9c6, 0x12b7e950,
    0x8bbeb8ea, 0xfcb9887c, 0x62dd1ddf, 0x15da2d49, 0x8cd37cf3,
    0xfbd44c65, 0x4db26158, 0x3ab551ce, 0xa3bc0074, 0xd4bb30e2,
    0x4adfa541, 0x3dd895d7, 0xa4d1c46d, 0xd3d6f4fb, 0x4369e96a,
    0x346ed9fc, 0xad678846, 0xda60b8d0, 0x44042d73, 0x33031de5,
    0xaa0a4c5f, 0xdd0d7cc9, 0x5005713c, 0x270241aa, 0xbe0b1010,
    0xc90c2086, 0x5768b525, 0x206f85b3, 0xb966d409, 0xce61e49f,
    0x5edef90e, 0x29d9c998, 0xb0d09822, 0xc7d7a8b4, 0x59b33d17,
    0x2eb40d81, 0xb7bd5c3b, 0xc0ba6cad, 0xedb88320, 0x9abfb3b6,
    0x03b6e20c, 0x74b1d29a, 0xead54739, 0x9dd277af, 0x04db2615,
    0x73dc1683, 0xe3630b12, 0x94643b84, 0x0d6d6a3e, 0x7a6a5aa8,
    0xe40ecf0b, 0x9309ff9d, 0x0a00ae27, 0x7d079eb1, 0xf00f9344,
    0x8708a3d2, 0x1e01f268, 0x6906c2fe, 0xf762575d, 0x806567cb,
    0x196c3671, 0x6e6b06e7, 0xfed41b76, 0x89d32be0, 0x10da7a5a,
    0x67dd4acc, 0xf9b9df6f, 0x8ebeeff9, 0x17b7be43, 0x60b08ed5,
    0xd6d6a3e8, 0xa1d1937e, 0x38d8c2c4, 0x4fdff252, 0xd1bb67f1,
    0xa6bc5767, 0x3fb506dd, 0x48b2364b, 0xd80d2bda, 0xaf0a1b4c,
    0x36034af6, 0x41047a60, 0xdf60efc3, 0xa867df55, 0x316e8eef,
    0x4669be79, 0xcb61b38c, 0xbc66831a, 0x256fd2a0, 0x5268e236,
    0xcc0c7795, 0xbb0b4703, 0x220216b9, 0x5505262f, 0xc5ba3bbe,
    0xb2bd0b28, 0x2bb45a92, 0x5cb36a04, 0xc2d7ffa7, 0xb5d0cf31,
    0x2cd99e8b, 0x5bdeae1d, 0x9b64c2b0, 0xec63f226, 0x756aa39c,
    0x026d930a, 0x9c0906a9, 0xeb0e363f, 0x72076785, 0x05005713,
    0x95bf4a82, 0xe2b87a14, 0x7bb12bae, 0x0cb61b38, 0x92d28e9b,
    0xe5d5be0d, 0x7cdcefb7, 0x0bdbdf21, 0x86d3d2d4, 0xf1d4e242,
    0x68ddb3f8, 0x1fda836e, 0x81be16cd, 0xf6b9265b, 0x6fb077e1,
    0x18b74777, 0x88085ae6, 0xff0f6a70, 0x66063bca, 0x11010b5c,
    0x8f659eff, 0xf862ae69, 0x616bffd3, 0x166ccf45, 0xa00ae278,
    0xd70dd2ee, 0x4e048354, 0x3903b3c2, 0xa7672661, 0xd06016f7,
    0x4969474d, 0x3e6e77db, 0xaed16a4a, 0xd9d65adc, 0x40df0b66,
    0x37d83bf0, 0xa9bcae53, 0xdebb9ec5, 0x47b2cf7f, 0x30b5ffe9,
    0xbdbdf21c, 0xcabac28a, 0x53b39330, 0x24b4a3a6, 0xbad03605,
    0xcdd70693, 0x54de5729, 0x23d967bf, 0xb3667a2e, 0xc4614ab8,
    0x5d681b02, 0x2a6f2b94, 0xb40bbe37, 0xc30c8ea1, 0x5a05df1b,
    0x2d02ef8d
]

internal func crc32(value: UInt32, buf: Array<UInt8>, start: Int64, length: Int64): UInt32 {
    if (length <= 0) {
        return UInt32(0)
    }
    var crc: UInt32 = value ^ 0xFFFFFFFF
    var startpos: Int64 = start
    var len: Int64 = length
    while (len >= 8) {
        len -= 8
        crc = (crc >> 8) ^ CRC_TABLE[Int64((UInt8(crc & 0xFF) ^ buf[startpos]))]
        startpos++
        crc = (crc >> 8) ^ CRC_TABLE[Int64((UInt8(crc & 0xFF) ^ buf[startpos]))]
        startpos++
        crc = (crc >> 8) ^ CRC_TABLE[Int64((UInt8(crc & 0xFF) ^ buf[startpos]))]
        startpos++
        crc = (crc >> 8) ^ CRC_TABLE[Int64((UInt8(crc & 0xFF) ^ buf[startpos]))]
        startpos++
        crc = (crc >> 8) ^ CRC_TABLE[Int64((UInt8(crc & 0xFF) ^ buf[startpos]))]
        startpos++
        crc = (crc >> 8) ^ CRC_TABLE[Int64((UInt8(crc & 0xFF) ^ buf[startpos]))]
        startpos++
        crc = (crc >> 8) ^ CRC_TABLE[Int64((UInt8(crc & 0xFF) ^ buf[startpos]))]
        startpos++
        crc = (crc >> 8) ^ CRC_TABLE[Int64((UInt8(crc & 0xFF) ^ buf[startpos]))]
        startpos++
    }
    while (len > 0) {
        len--
        crc = (crc >> 8) ^ CRC_TABLE[Int64((UInt8(crc & 0xFF) ^ buf[startpos]))]
        startpos++
    }
    return crc ^ 0xFFFFFFFF
}


