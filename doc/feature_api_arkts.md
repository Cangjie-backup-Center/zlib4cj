## zlib4cj 库

### 介绍

    该库提供DEFLATE、zlib、gzip 一次性压缩和解压功能。

### 1 主要接口

```cangjie

namespace zlib4cj {
    /*
     * 一次性 zlib 格式压缩。
     *
     * 参数 data - 待压缩的数据
     * 参数 level - 压缩级别
     *
     * 返回值 Uint8Array - 压缩后的数据
     *
     */ 
    export function deflate(data: Uint8Array, level?: number | undefined): Uint8Array

    /*
     * 一次性 deflate 格式压缩。
     *
     * 参数 data - 待压缩的数据
     * 参数 level - 压缩级别
     *
     * 返回值 Uint8Array - 压缩后的数据
     *
     */ 
    export function deflateRaw(data: Uint8Array, level?: number | undefined): Uint8Array

    /*
     * 一次性 gzip 格式压缩。
     *
     * 参数 data - 待压缩的数据
     * 参数 level - 压缩级别
     *
     * 返回值 Uint8Array - 压缩后的数据
     *
     */ 
    export function gzip(data: Uint8Array, level?: number | undefined): Uint8Array

    /*
     * 一次性 zlib 格式解压缩。
     *
     * 参数 data - 待解压缩的数据
     * 参数 level - 解压缩级别
     *
     * 返回值 Uint8Array - 解压后的数据
     *
     */ 
    export function inflate(data: Uint8Array): Uint8Array

    /*
     * 一次性 deflate 格式解压缩。
     *
     * 参数 data - 待解压缩的数据
     * 参数 level - 解压缩级别
     *
     * 返回值 Uint8Array - 解压后的数据
     *
     */ 
    export function inflateRaw(data: Uint8Array): Uint8Array

    /*
     * 一次性 gzip 格式解压缩。
     *
     * 参数 data - 待解压缩的数据
     * 参数 level - 解压缩级别
     *
     * 返回值 Uint8Array - 解压后的数据
     *
     */ 
    export function ungzip(data: Uint8Array): Uint8Array
}
```
