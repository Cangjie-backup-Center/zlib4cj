## zlib4cj 库

### 介绍

    该库提供DEFLATE、zlib、gzip 一次性压缩和解压功能。

### 1 一次性压缩/解压缩接口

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
     * 异步一次性 zlib 格式压缩。
     *
     * 参数 data - 待压缩的数据
     * 参数 level - 压缩级别
     *
     * 返回值 Promise<Uint8Array> - 执行异步压缩后返回的结果
     *
     */ 
    export async function deflateAsync(data: Uint8Array, level?: number): Promise<Uint8Array>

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
     * 异步一次性 deflate 格式压缩。
     *
     * 参数 data - 待压缩的数据
     * 参数 level - 压缩级别
     *
     * 返回值 Promise<Uint8Array> - 执行异步压缩后返回的结果
     *
     */ 
    export async function deflateRawAsync(data: Uint8Array, level?: number): Promise<Uint8Array>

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
     * 异步一次性 gzip 格式压缩。
     *
     * 参数 data - 待压缩的数据
     * 参数 level - 压缩级别
     *
     * 返回值 Promise<Uint8Array> - 执行异步压缩后返回的结果
     *
     */ 
    export async function gzipAsync(data: Uint8Array, level?: number): Promise<Uint8Array>

    /*
     * 一次性 zlib 格式解压缩。
     *
     * 参数 data - 待解压缩的数据
     * 参数 level - 压缩级别
     *
     * 返回值 Uint8Array - 解压后的数据
     *
     */ 
    export function inflate(data: Uint8Array): Uint8Array

    /*
     * 异步一次性 zlib 格式解压缩。
     *
     * 参数 data - 待解压缩的数据
     * 参数 level - 压缩级别
     *
     * 返回值 Promise<Uint8Array> - 执行异步解压缩后返回的结果
     *
     */ 
    export async function inflateAsync(data: Uint8Array): Promise<Uint8Array>

    /*
     * 一次性 deflate 格式解压缩。
     *
     * 参数 data - 待解压缩的数据
     *
     * 返回值 Uint8Array - 解压后的数据
     *
     */ 
    export function inflateRaw(data: Uint8Array): Uint8Array

    /*
     * 异步一次性 deflate 格式解压缩。
     *
     * 参数 data - 待解压缩的数据
     *
     * 返回值 Promise<Uint8Array> - 执行异步解压缩后返回的结果
     *
     */ 
    export async function inflateRawAsync(data: Uint8Array): Promise<Uint8Array>

    /*
     * 一次性 gzip 格式解压缩。
     *
     * 参数 data - 待解压缩的数据
     *
     * 返回值 Uint8Array - 解压后的数据
     *
     */ 
    export function ungzip(data: Uint8Array): Uint8Array

    /*
     * 异步执行一次性 gzip 格式解压缩。
     *
     * 参数 data - 待解压缩的数据
     *
     * 返回值 Promise<Uint8Array> - 执行异步解压缩后返回的结果
     *
     */ 
    export async function ungzipAsync(data: Uint8Array): Promise<Uint8Array>
}
```

### 2 压缩 Deflate

```cangjie
压缩配置。
interface DeflateOptions {
    //压缩等级
    level?: -1 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 ;
    //压缩格式
    type?: DeflateType
    //是否调用快速压缩/解压。此压缩/解压，在执行中会生成临时文件，执行完成删除临时文件。
    fastType?: boolean
}
```

```cangjie
压缩格式。0 - DEFLATE；1 - ZLIB； 2- GZIP。
type DeflateType = 0 | 1 | 2
```

```cangjie
export class Deflate {
    /*
     * 根据压缩配置，构造 Deflate 实例。
     *
     * 参数 options - 压缩配置
     */ 
    public constructor(options?: DeflateOptions)

    /*
     * 推送待压缩数据块，进行数据压缩。
     *
     * 参数 data - 待压缩的数据块。
     * 参数 mode - 是否是最后一个待压缩数据块。为 true 时，执行后会关闭 Deflate 实例。
     *
     * 返回值 boolean - 压缩数据执行是否成功，成功返回 true，否则返回 false。
     *
     */ 
    public push(data: Uint8Array, mode: boolean): boolean
}
```


### 3 解压缩 Inflate

```cangjie
解压缩配置。
interface InflateOptions {
    //压缩格式
    type?: DeflateType
    //是否调用快速压缩/解压。此压缩/解压，在执行中会生成临时文件，执行完成删除临时文件。
    fastType?: boolean
}
```

```cangjie
export class Inflate {
    /*
     * 根据压缩配置，构造 Inflate 实例。
     *
     * 参数 options - 解压缩配置
     */ 
    public constructor(options?: InflateOptions)

    /*
     * 推送待解压缩数据块，进行数据解压缩。
     *
     * 参数 data - 待解压缩的数据块。
     * 参数 mode - 是否是最后一个待解压缩数据块。为 true 时，执行后会关闭 Inflate 实例。
     *
     * 返回值 boolean - 解压缩数据执行是否成功，成功返回 true，否则返回 false。
     *
     */ 
    public push(data: Uint8Array, mode: boolean): boolean
}
```



```cangjie
```

```cangjie
```
