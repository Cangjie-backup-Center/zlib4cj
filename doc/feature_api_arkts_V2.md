## zlib4cj 库

### 介绍

    该库提供DEFLATE、zlib、gzip 一次性压缩和解压功能。
    注意: 
    DEFALTE 格式对应 deflateRaw 
    ZLIB 格式对应 deflate 
    gzip 格式对应 gzip 


```cangjie
namespace zlib4cj {
    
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
    
    /*
     * DEFLATE_RAW  与deflate相同，但创建原始数据，不使用包装器（header和adler32-crc）。
     * DEFLATE      使用deflate算法和选项压缩数据。
     * GZIP         与deflate相同，但创建gzip包装器而不是deflate包装器。
     */
    export enum WrapType {
        DEFLATE_RAW = 0,
        DEFLATE = 1,
        GZIP = 2
    }
    
    /*
     * 压缩级别类型
     */
    export type LevelType = -1 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | undefined;
    
    /*
     * 一次性压缩时[可选]需要的参数
     * level        要使用的压缩级别，范围从0到9。
     * memLevel     要使用的内存级别，范围从0到9。增加此值会以牺牲内存为代价提高速度和压缩比。
     * strategy     支持或强制霍夫曼编码，范围从0到4。
     * bufferSize   内部缓存大小，默认1024
     * dictionary   一种缓冲区，包含输入数据中的公共字节序列，可用于显著提高压缩比。
     */
    export interface DeflateFunctionOptions {
        level?: LevelType;
        memLevel?: number | undefined;
        strategy?: StrategyValues | undefined;
        bufferSize?: number | undefined;
        dictionary?: Uint8Array | undefined;
    }

    /*
     * 一次性解压时[可选]需要的参数
     * dictionary   一种缓冲区，包含输入数据中的公共字节序列，可用于显著提高压缩比。
     */
    export interface InflateFunctionOptions {
        dictionary?: Uint8Array | undefined;
    }
    
    /*
     * 一次性 zlib 格式压缩。
     *
     * 参数 data - 待压缩的数据
     * 参数 opt - 压缩时需要的参数
     *
     * 返回值 Uint8Array - 压缩后的数据
     *
     */ 
    export function deflate(data: Uint8Array, opt?: DeflateFunctionOptions): Uint8Array

    /*
     * 异步一次性 zlib 格式压缩。
     *
     * 参数 data - 待压缩的数据
     * 参数 opt - 压缩时需要的参数
     *
     * 返回值 Promise<Uint8Array> - 执行异步压缩后返回的结果
     *
     */ 
    export async function deflateAsync(data: Uint8Array, opt?: DeflateFunctionOptions): Promise<Uint8Array>

    /*
     * 一次性 deflate 格式压缩。
     *
     * 参数 data - 待压缩的数据
     * 参数 opt - 压缩时需要的参数
     *
     * 返回值 Uint8Array - 压缩后的数据
     *
     */ 
    export function deflateRaw(data: Uint8Array, opt?: DeflateFunctionOptions): Uint8Array

    /*
     * 异步一次性 deflate 格式压缩。
     *
     * 参数 data - 待压缩的数据
     * 参数 opt - 压缩时需要的参数
     *
     * 返回值 Promise<Uint8Array> - 执行异步压缩后返回的结果
     *
     */ 
    export async function deflateRawAsync(data: Uint8Array, opt?: DeflateFunctionOptions): Promise<Uint8Array>

    /*
     * 一次性 gzip 格式压缩。
     *
     * 参数 data - 待压缩的数据
     * 参数 opt - 压缩时需要的参数
     *
     * 返回值 Uint8Array - 压缩后的数据
     *
     */ 
    export function gzip(data: Uint8Array, opt?: DeflateFunctionOptions): Uint8Array

    /*
     * 异步一次性 gzip 格式压缩。
     *
     * 参数 data - 待压缩的数据
     * 参数 opt - 压缩时需要的参数
     *
     * 返回值 Promise<Uint8Array> - 执行异步压缩后返回的结果
     *
     */ 
    export async function gzipAsync(data: Uint8Array, opt?: DeflateFunctionOptions): Promise<Uint8Array>

    /*
     * 一次性解压缩, 默认支持三种格式的解压缩.
     *
     * 参数 data - 待解压缩的数据
     * 参数 opt - 解压时需要的参数
     *
     * 返回值 Uint8Array - 解压后的数据
     *
     */ 
    export function inflate(data: Uint8Array, opt?: InflateFunctionOptions): Uint8Array

    /*
     * 异步一次性解压缩, 默认支持三种格式的解压缩.
     *
     * 参数 data - 待解压缩的数据
     * 参数 opt - 解压时需要的参数
     *
     * 返回值 Promise<Uint8Array> - 执行异步解压缩后返回的结果
     *
     */ 
    export async function inflateAsync(data: Uint8Array, opt?: InflateFunctionOptions): Promise<Uint8Array>

    /*
     * 一次性 deflate 格式解压缩。
     *
     * 参数 data - 待解压缩的数据
     * 参数 opt - 解压时需要的参数
     *
     * 返回值 Uint8Array - 解压后的数据
     *
     */ 
    export function inflateRaw(data: Uint8Array, opt?: InflateFunctionOptions): Uint8Array

    /*
     * 异步一次性 deflate 格式解压缩。
     *
     * 参数 data - 待解压缩的数据
     * 参数 opt - 解压时需要的参数
     *
     * 返回值 Promise<Uint8Array> - 执行异步解压缩后返回的结果
     *
     */ 
    export async function inflateRawAsync(data: Uint8Array, opt?: InflateFunctionOptions): Promise<Uint8Array>

    /*
     * 一次性 gzip 格式解压缩。
     *
     * 参数 data - 待解压缩的数据
     * 参数 opt - 解压时需要的参数
     *
     * 返回值 Uint8Array - 解压后的数据
     *
     */ 
    export function ungzip(data: Uint8Array, opt?: InflateFunctionOptions): Uint8Array

    /*
     * 异步执行一次性 gzip 格式解压缩。
     *
     * 参数 data - 待解压缩的数据
     * 参数 opt - 解压时需要的参数
     *
     * 返回值 Promise<Uint8Array> - 执行异步解压缩后返回的结果
     *
     */ 
    export async function ungzipAsync(data: Uint8Array, opt?: InflateFunctionOptions): Promise<Uint8Array>
    
    
    /*
     * 流式压缩时[可选]需要的参数
     * level        要使用的压缩级别，范围从0到9。
     * type         选择压缩格式.
     * fastType     是否使用相对于时间的快速压缩以及使用文件传输数据的快速方法
     * memLevel     要使用的内存级别，范围从0到9。增加此值会以牺牲内存为代价提高速度和压缩比。
     * strategy     支持或强制霍夫曼编码，范围从0到4。
     * bufferSize   内部缓存大小，默认1024
     * dictionary   一种缓冲区，包含输入数据中的公共字节序列，可用于显著提高压缩比。
     */
    export interface DeflateOptions {
        level?: LevelType
        type?: WrapType
        fastType?: boolean
        memLevel?: number | undefined;
        strategy?: StrategyValues | undefined;
        bufferSize?: number | undefined;
        dictionary?: Uint8Array | undefined;
    }
    
    /*
     * 流式解压时[可选]需要的参数
     * type         选择压缩格式.
     * fastType     是否使用相对于时间的快速压缩以及使用文件传输数据的快速方法
     * dictionary   一种缓冲区，包含输入数据中的公共字节序列，可用于显著提高压缩比。
     */
    export interface InflateOptions {
        type?: WrapType
        fastType?: boolean
        dictionary?: Uint8Array | undefined;
    }
    
    
    /*
     * 压缩类
     */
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
         * 参数 mode - 是否是最后一个待压缩数据块。为 true 时，执行后会关闭压缩流的操作。
         *
         * 返回值 boolean - 压缩数据执行是否成功，成功返回 true，否则返回 false。
         *
         */ 
        public push(data: Uint8Array, mode?: boolean): boolean
    }
    
    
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
         * 参数 mode - 是否是最后一个待解压缩数据块。为 true 时，执行后会关闭解压流的操作。
         *
         * 返回值 boolean - 解压缩数据执行是否成功，成功返回 true，否则返回 false。
         *
         */ 
        public push(data: Uint8Array, mode?: boolean): boolean
        
        /*
         * 获取当前缓冲区的剩余空间大小, 仅仅适用于DEFLATE_RAW格式的解压
         *
         * 返回值 number - 返回当前缓冲区的剩余空间大小
         */ 
        public getRemaining(): number
    }
}
```
