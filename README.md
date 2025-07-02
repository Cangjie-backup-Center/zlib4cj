<div align="center">
<h1>zlib4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v1.2.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.53.20-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-91%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

## <img alt="" src="./doc/assets/readme-icon-introduction.png" style="display: inline-block;" width=3%/>简介

本项目是arkts和仓颉混合工程项目, 支持zlib,DEFLATE,gzip格式压缩和解压缩

### 特性

- 🚀 支持DEFLATE、zlib、gzip格式压缩方式
- 💪 支持DEFLATE、zlib、gzip流式压缩和解压
- 🚀 支持DEFLATE、zlib设置字典压缩和解压
- 🚀 支持解压时自动识别格式解压
- 🚀 支持arkts和仓颉互操作混合工程

## <img alt="" src="./doc/assets/readme-icon-framework.png" style="display: inline-block;" width=3%/> 架构

### 源码目录

```shell
├─AppScope
├─doc
├─entry
│  └─src
│      └─main
│          ├─cangjie
│          └─resources
├─library
│  └─src
│      └─main
│          ├─cangjie
│          │  └─src
│          └─resources
└─hvigor

```


### 类和接口说明：

详情见 [API](https://gitcode.com/Cangjie-TPC/zlib4cj/blob/hybrid_plugin5.0.13.200_V2/doc/feature_api_arkts_V2.md)

## <img alt="" src="https://raw.gitcode.com/Cangjie-TPC/zlib4cj/files/develop/doc/assets/readme-icon-compile.png" style="display: inline-block;" width=3%/> 使用说明

### 编译构建

1. 通过中心仓下载安装
   ```
   ohpm install @cangjie-tpc/zlib4cj
   ```

2. 通过module引入
   1. 克隆下载项目
   2. 将library模块拷贝到应用项目下
   3. 将library模块当module引用，修改项目下的 build-profile.json5 文件，在 modules 字段添加下面代码
      ```json
      {
      "name": "library",
      "srcPath": "./library"
      }
      ```
   4. 修改自身应用 entry 下的 oh-package.json5 文件，在 dependencies 字段添加 "@cangjie-tpc/zlib4cj": "file:../library"
      ```json
      {
         "name": "entry",
         "version": "1.0.0",
         "description": "Please describe the basic information.",
         "main": "",
         "author": "",
         "license": "",
        "dependencies": {
            "@cangjie-tpc/zlib4cj": "file:../library"
        }
      }
      ```
   5. 修改自身应用 entry/src/main/cangjie 下的 cjpm.toml 文件，在 [dependencies] 字段下添加
      ```toml
      [dependencies.zlib4cj]
      path = "../../../../library/src/main/cangjie"
      ```
   6. 在项目中使用 import zlib4cj.* 引用zlib4cj项目
      ```cangjie
      import zlib4cj.*
## 接口介绍
```ts
export namespace zlib4cj {
    export enum constants {
        // StrategyValues
        Z_FILTERED = 1,
        Z_HUFFMAN_ONLY = 2,
        Z_RLE = 3,
        Z_FIXED = 4,
        Z_DEFAULT_STRATEGY = 0,
        // ReturnCodes
        Z_OK = 0,
        Z_STREAM_END = 1,
        Z_NEED_DICT = 2,
        Z_ERRNO = -1,
        Z_STREAM_ERROR = -2,
        Z_DATA_ERROR = -3,
        Z_BUF_ERROR = -5,
    }

    /**
     * DEFLATE_RAW  The same as deflate, but creates raw data, without wrapper (header and adler32 crc).
     * DEFLATE      Compress data with deflate algorithm and options.
     * GZIP         The same as deflate, but create gzip wrapper instead of deflate one.
     */
    export enum WrapType {
        DEFLATE_RAW = 0,
        DEFLATE = 1,
        GZIP = 2
    }

    export type StrategyValues =
        | constants.Z_FILTERED
        | constants.Z_HUFFMAN_ONLY
        | constants.Z_RLE
        | constants.Z_FIXED
        | constants.Z_DEFAULT_STRATEGY;

    export type ReturnCodes =
        | constants.Z_OK
        | constants.Z_STREAM_END
        | constants.Z_NEED_DICT
        | constants.Z_ERRNO
        | constants.Z_STREAM_ERROR
        | constants.Z_DATA_ERROR
        | constants.Z_BUF_ERROR
        | constants.Z_DEFAULT_STRATEGY;

    export type LevelType = -1 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | undefined;

    export interface DeflateFunctionOptions {
        /**
         * The level of compression to use, ranging from 0-9.
         *
         * 0 will store the data without compression. This feature is temporarily not supported
         * 1 is fastest but compresses the worst, 9 is slowest but compresses the best.
         * The default level is 6.
         *
         * Typically, binary data benefits much more from higher values than text data.
         * In both cases, higher values usually take disproportionately longer than the reduction in final size that results.
         *
         * For example, a 1 MB text file could:
         * - become 1.01 MB with level 0 in 1ms
         * - become 400 kB with level 1 in 10ms
         * - become 320 kB with level 9 in 100ms
         */
        level?: LevelType;

        /**
         * The memory level to use, ranging from 0-9. Increasing this increases speed and compression ratio at the cost of memory.
         *
         * Note that this is exponential: while level 0 uses 4 kB, level 4 uses 64 kB, level 8 uses 1 MB
         * It is recommended not to lower the value below 4, since that tends to hurt performance.
         * In addition, values above 8 tend to help very little on most data and can even hurt performance.
         *
         * The default value is automatically determined based on the size of the input data.
         */
        memLevel?: number | undefined;

        /**
         * favor or force Huffman coding, ranging from 0-4.
         * #define Z_FILTERED            1
         * #define Z_HUFFMAN_ONLY        2
         * #define Z_RLE                 3
         * #define Z_FIXED               4
         * #define Z_DEFAULT_STRATEGY    0
         *
         */
        strategy?: StrategyValues | undefined;

        /**
         * Internal cache size, default 1024
         */
        bufferSize?: number | undefined;

        /**
         * A buffer containing common byte sequences in the input data that can be used to significantly improve compression ratios.
         *
         * Dictionaries should be 32kB or smaller and include strings or byte sequences likely to appear in the input.
         * The decompressor must supply the same dictionary as the compressor to extract the original data.
         *
         * Dictionaries only improve aggregate compression ratio when reused across multiple small inputs. They should typically not be used otherwise.
         *
         * Avoid using dictionaries with GZIP and ZIP to maximize software compatibility.
         */
        dictionary?: Uint8Array | undefined;
    }

    export interface InflateFunctionOptions {

        /**
         * A buffer containing common byte sequences in the input data that can be used to significantly improve compression ratios.
         *
         * Dictionaries should be 32kB or smaller and include strings or byte sequences likely to appear in the input.
         * The decompressor must supply the same dictionary as the compressor to extract the original data.
         *
         * Dictionaries only improve aggregate compression ratio when reused across multiple small inputs. They should typically not be used otherwise.
         *
         * Avoid using dictionaries with GZIP and ZIP to maximize software compatibility.
         */
        dictionary?: Uint8Array | undefined;
    }

    /**
     * Compress data with deflate algorithm and options.
     */
    export function deflate(data: Uint8Array, opt?: DeflateFunctionOptions): Uint8Array 

    /**
     * asynchronous method, Compress data with deflate algorithm and options.
     */
    export async function deflateAsync(data: Uint8Array, opt?: DeflateFunctionOptions): Promise<Uint8Array> 

    /**
     * The same as deflate, but creates raw data, without wrapper (header and adler32 crc).
     */
    export function deflateRaw(data: Uint8Array, opt?: DeflateFunctionOptions): Uint8Array 

    /**
     * asynchronous method, The same as deflate, but creates raw data, without wrapper (header and adler32 crc).
     */
    export async function deflateRawAsync(data: Uint8Array, opt?: DeflateFunctionOptions): Promise<Uint8Array> 

    /**
     * The same as deflate, but create gzip wrapper instead of deflate one.
     */
    export function gzip(data: Uint8Array, opt?: DeflateFunctionOptions): Uint8Array 

    /**
     * asynchronous method, The same as deflate, but create gzip wrapper instead of deflate one.
     */
    export async function gzipAsync(data: Uint8Array, opt?: DeflateFunctionOptions): Promise<Uint8Array> 
        
    /**
     * Decompress data with inflate/ungzip and options. Autodetect format via wrapper header
     * by default. That's why we don't provide separate ungzip method.
     */
    export function inflate(data: Uint8Array, opt?: InflateFunctionOptions): Uint8Array 

    /**
     * asynchronous method, Decompress data with inflate/ungzip and options. Autodetect format via wrapper header
     * by default. That's why we don't provide separate ungzip method.
     */
    export async function inflateAsync(data: Uint8Array, opt?: InflateFunctionOptions): Promise<Uint8Array> 
        
    /**
     * The same as deflate, but create gzip wrapper instead of deflate one.
     */
    export function inflateRaw(data: Uint8Array, opt?: InflateFunctionOptions): Uint8Array 

    /**
     * asynchronous method, The same as deflate, but create gzip wrapper instead of deflate one.
     */
    export async function inflateRawAsync(data: Uint8Array, opt?: InflateFunctionOptions): Promise<Uint8Array> 
        
    /**
     * Just shortcut to inflate, because it autodetects format by header.content. Done for convenience.
     */
    export function ungzip(data: Uint8Array, opt?: InflateFunctionOptions): Uint8Array 

    /**
     * asynchronous method, Just shortcut to inflate, because it autodetects format by header.content. Done for convenience.
     */
    export async function ungzipAsync(data: Uint8Array, opt?: InflateFunctionOptions): Promise<Uint8Array> 
        

    export interface DeflateOptions {
        /**
         * The level of compression to use, ranging from 0-9.
         *
         * 0 will store the data without compression. This feature is temporarily not supported
         * 1 is fastest but compresses the worst, 9 is slowest but compresses the best.
         * The default level is 6.
         *
         * Typically, binary data benefits much more from higher values than text data.
         * In both cases, higher values usually take disproportionately longer than the reduction in final size that results.
         *
         * For example, a 1 MB text file could:
         * - become 1.01 MB with level 0 in 1ms
         * - become 400 kB with level 1 in 10ms
         * - become 320 kB with level 9 in 100ms
         */
        level?: LevelType 

        /**
         * Which compression method should be used
         */
        type?: WrapType

        /**
         *
         Whether to use fast compression relative to time and a fast way to transfer data using files
         */
        fastType?: boolean

        /**
         * The memory level to use, ranging from 0-9. Increasing this increases speed and compression ratio at the cost of memory.
         *
         * Note that this is exponential: while level 0 uses 4 kB, level 4 uses 64 kB, level 8 uses 1 MB
         * It is recommended not to lower the value below 4, since that tends to hurt performance.
         * In addition, values above 8 tend to help very little on most data and can even hurt performance.
         *
         * The default value is automatically determined based on the size of the input data.
         */
        memLevel?: number | undefined;

        /**
         * favor or force Huffman coding, ranging from 0-4.
         * #define Z_FILTERED            1
         * #define Z_HUFFMAN_ONLY        2
         * #define Z_RLE                 3
         * #define Z_FIXED               4
         * #define Z_DEFAULT_STRATEGY    0
         *
         */
        strategy?: StrategyValues | undefined;

        /**
         * Internal cache size, default 1024
         */
        bufferSize?: number | undefined;

        /**
         * A buffer containing common byte sequences in the input data that can be used to significantly improve compression ratios.
         *
         * Dictionaries should be 32kB or smaller and include strings or byte sequences likely to appear in the input.
         * The decompressor must supply the same dictionary as the compressor to extract the original data.
         *
         * Dictionaries only improve aggregate compression ratio when reused across multiple small inputs. They should typically not be used otherwise.
         *
         * Avoid using dictionaries with GZIP and ZIP to maximize software compatibility.
         */
        dictionary?: Uint8Array | undefined;
    }

    export interface InflateOptions {
        /**
         * Which compression method should be used
         */
        type?: WrapType

        /**
         *
         Whether to use fast compression relative to time and a fast way to transfer data using files
         */
        fastType?: boolean

        /**
         * A buffer containing common byte sequences in the input data that can be used to significantly improve compression ratios.
         *
         * Dictionaries should be 32kB or smaller and include strings or byte sequences likely to appear in the input.
         * The decompressor must supply the same dictionary as the compressor to extract the original data.
         *
         * Dictionaries only improve aggregate compression ratio when reused across multiple small inputs. They should typically not be used otherwise.
         *
         * Avoid using dictionaries with GZIP and ZIP to maximize software compatibility.
         */
        dictionary?: Uint8Array | undefined;
    }

    /**
     * Compression class
     */
    export class Deflate {
        err: number
        msg: string
        result: Uint8Array
        total_size: number
        stream: FastCompress | CompressStream

        constructor(opt?: DeflateOptions) 

        /**
         * Add compressed data, when mode is true, it represents the last compression action
         */
        public push(data: Uint8Array, mode?: boolean): boolean 
    }

    /**
     * Decompression class, default decompression method using auto recognized format
     */
    export class Inflate {
        err: number
        total_size: number
        msg: string
        result: Uint8Array
        stream: DecompressStream | FastDecompress
        constructor(opt?: InflateOptions)

        /**
         * Add decompressed data, when mode is true, it represents the last decompression action
         */
        public push(data: Uint8Array, mode?: boolean): boolean 
            
    }
}
```

## 功能示例
```ts
import { zlib4cj } from '@cangjie-tpc/zlib4cj';

// deflate 流式解压
InflateInflateTest() {
   const chunk1 = new Uint8Array([1,2,3,4,5,6,7,8,9])
   const chunk2 = new Uint8Array([1,2,3,4,5,6,7,8,9])
   const inflate = new zlib4cj.Deflate();
   inflate.push(chunk1);
   inflate.push(chunk2, true); 
   this.Inflate = inflate.result.toString();
}

// inflate流式解压
InflateInflateTest() {
   const chunk1 = new Uint8Array([120, 94, 99, 100, 98, 102, 97, 101, 99, 231, 224])
   const chunk2 = new Uint8Array([228, 226, 230, 225, 229, 227, 23, 16, 20, 18, 6, 0, 5, 69, 0, 191]);
   const inflate = new zlib4cj.Inflate();
   inflate.push(chunk1);
   inflate.push(chunk2, true); 
   this.Inflate = inflate.result.toString();
}

// gzip 压缩和解压
ungzipTest() {
   let array = new Uint8Array([1, 2, 3, 4, 5, 6, 7, 8, 9]);
   let gzip: Uint8Array | undefined = zlib4cj.gzip(array, {level: 9});
   let ungzip: Uint8Array = zlib4cj.ungzip(gzip);
   this.ungzip1 = ungzip?.toString();
   let result: Boolean = (ungzip.toString() === array.toString());
   prompt.showToast({ message: result.toString(), duration: 4000 });
}

// deflate 压缩和解压
ungzipTest() {
   let array = new Uint8Array([1, 2, 3, 4, 5, 6, 7, 8, 9]);
   let data: Uint8Array | undefined = zlib4cj.deflateRaw(array, {level: 9});
   let ungzip: Uint8Array = zlib4cj.inflateRaw(data);
   this.ungzip1 = ungzip?.toString();
   let result: Boolean = (ungzip.toString() === array.toString());
   prompt.showToast({ message: result.toString(), duration: 4000 });
}


// zlib 压缩和解压
ungzipTest() {
   let array = new Uint8Array([1, 2, 3, 4, 5, 6, 7, 8, 9]);
   let data: Uint8Array | undefined = zlib4cj.deflate(array, {level: 9});
   let ungzip: Uint8Array = zlib4cj.inflate(data);
   this.ungzip1 = ungzip?.toString();
   let result: Boolean = (ungzip.toString() === array.toString());
   prompt.showToast({ message: result.toString(), duration: 4000 });
}
```

## 约束与限制
1.    暂时不支持level等于0的压缩场景, 为0时可能存在未预期的错误
2.    在下述版本验证通过：  
      IDE: DevEco Studio 5.0.5 Release(Build Version:5.0.13.200)  
      Cangjie Plugin: DevEco Studio-Cangjie Plugin 5.0.13.200 Canary (Build Version:5.0.13.200)

## 开源协议

本项目基于 [个人：(C) 1995-2022 Jean-loup Gailly and Mark Adler](https://gitcode.com/Cangjie-TPC/zlib4cj/blob/develop/LICENSE) ，请自由的享受和参与开源。

## 仓库地址
https://gitcode.com/Cangjie-TPC/zlib4cj

## <img alt="" src="https://raw.gitcode.com/Cangjie-TPC/zlib4cj/files/develop/doc/assets/readme-icon-contribute.png" style="display: inline-block;" width=3%/>参与贡献

欢迎给我们提交 PR，欢迎给我们提交 issue，欢迎参与任何形式的贡献。