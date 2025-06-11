/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2022-2025. All rights reserved.
 */

/**
 * Created on 2025/4/28
 */
package zlib4cj

public class GZIPHeader {
    var text: Int32 = 0
    var fhcrc = false;
    var time: Int64 = 0
    var xflags: Int32 = 0
    var os: Int32 = 255;
    var extra: ?Array<Byte> = None
    var extra_len: UInt32 = 0
    var extra_max: UInt32 = 0
    var name: ?Array<Byte> = None
    var name_max: UInt32 = 0
    var comment: ?Array<Byte> = None
    var comm_max: UInt32 = 0
    var hcrc: Int32= 0
    var crc: Int64= 0
    var done: Int64 = 0
    var mtime: Int64 = 0;
}