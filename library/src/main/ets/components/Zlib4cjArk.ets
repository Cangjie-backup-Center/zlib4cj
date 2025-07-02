import { requireCJLib } from "libark_interop_loader.so";
import { CustomLib } from "./zlib4cj_ark";
import { CompressStream, DecompressStream, FastCompress, FastDecompress } from "./ZlibStreamArk";

const global_cjLib = requireCJLib("libzlib4cj.zlib4cjArkts.so") as CustomLib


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


    export interface DeflateFunctionOptions {
        level?: -1 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | undefined;
        windowBits?: number | undefined;
        memLevel?: number | undefined;
        strategy?: StrategyValues | undefined;
        bufferSize?: number | undefined;
        dictionary?: Uint8Array | undefined;
    }


    export interface InflateFunctionOptions {
        dictionary?: Uint8Array | undefined;
    }

    export function deflate(data: Uint8Array, opt?: DeflateFunctionOptions): Uint8Array {
        if (data.byteLength == 0) {
            return data
        }
        let wrap = 1
        let compress: FastCompress
        if (opt == undefined) {
            compress = new FastCompress(new global_cjLib.FastCompressArkts(255, 255, 255, 1024, wrap));
        } else {
            compress = new FastCompress(new global_cjLib.FastCompressArkts(opt.level ?? 255, opt.memLevel ?? 255,
                opt.strategy ?? 255, opt.bufferSize ?? 1024, wrap));
            if (opt.dictionary != undefined) {
                compress.setDict(opt.dictionary)
            }
        }
        compress.push(data)
        compress.finish()
        return compress.result;
    }

    export async function deflateAsync(data: Uint8Array, opt?: DeflateFunctionOptions): Promise<Uint8Array> {
        return new Promise((resolve) => {
            resolve(deflate(data, opt));
        });
    }

    export function deflateRaw(data: Uint8Array, opt?: DeflateFunctionOptions): Uint8Array {
        if (data.byteLength == 0) {
            return data
        }
        let wrap = 0
        let compress: FastCompress
        if (opt == undefined) {
            compress = new FastCompress(new global_cjLib.FastCompressArkts(255, 255, 255, 1024, wrap));
        } else {
            compress = new FastCompress(new global_cjLib.FastCompressArkts(opt.level ?? 255, opt.memLevel ?? 255,
                opt.strategy ?? 255, opt.bufferSize ?? 1024, wrap));
            if (opt.dictionary != undefined) {
                compress.setDict(opt.dictionary)
            }
        }
        compress.push(data)
        compress.finish()
        return compress.result;
    }

    export async function deflateRawAsync(data: Uint8Array, opt?: DeflateFunctionOptions): Promise<Uint8Array> {
        return new Promise((resolve) => {
            resolve(deflateRaw(data, opt));
        });
    }

    export function gzip(data: Uint8Array, opt?: DeflateFunctionOptions): Uint8Array {
        if (data.byteLength == 0) {
            return data
        }
        let wrap = 2
        let compress: FastCompress
        if (opt == undefined) {
            compress = new FastCompress(new global_cjLib.FastCompressArkts(255, 255, 255, 1024, wrap));
        } else {
            compress = new FastCompress(new global_cjLib.FastCompressArkts(opt.level ?? 255, opt.memLevel ?? 255,
                opt.strategy ?? 255, opt.bufferSize ?? 1024, wrap));
            if (opt.dictionary != undefined) {
                compress.setDict(opt.dictionary)
            }
        }
        compress.push(data)
        compress.finish()
        return compress.result;
    }

    export async function gzipAsync(data: Uint8Array, opt?: DeflateFunctionOptions): Promise<Uint8Array> {
        return new Promise((resolve) => {
            resolve(gzip(data, opt));
        });
    }

    export function inflate(data: Uint8Array, opt?: InflateFunctionOptions): Uint8Array {
        if (data.byteLength == 0) {
            return data
        }
        let wrap = 1
        let decompress = new FastDecompress(new global_cjLib.FastDeCompressArkts(wrap));
        if (opt != undefined && opt.dictionary != undefined) {
            decompress.setDictionary(opt.dictionary)
        }
        decompress.push(data)
        decompress.finish()
        return decompress.result;
    }

    export async function inflateAsync(data: Uint8Array, opt?: InflateFunctionOptions): Promise<Uint8Array> {
        return new Promise((resolve) => {
            resolve(inflate(data, opt));
        });
    }

    export function inflateRaw(data: Uint8Array, opt?: InflateFunctionOptions): Uint8Array {
        if (data.byteLength == 0) {
            return data
        }
        let wrap = 0
        let decompress = new FastDecompress(new global_cjLib.FastDeCompressArkts(wrap));
        if (opt != undefined && opt.dictionary != undefined) {
            decompress.setDictionary(opt.dictionary)
        }
        decompress.push(data)
        decompress.finish()
        return decompress.result;
    }

    export async function inflateRawAsync(data: Uint8Array, opt?: InflateFunctionOptions): Promise<Uint8Array> {
        return new Promise((resolve) => {
            resolve(inflateRaw(data, opt));
        });
    }

    export function ungzip(data: Uint8Array, opt?: InflateFunctionOptions): Uint8Array {
        if (data.byteLength == 0) {
            return data
        }
        let wrap = 2
        let decompress = new FastDecompress(new global_cjLib.FastDeCompressArkts(wrap));
        if (opt != undefined && opt.dictionary != undefined) {
            decompress.setDictionary(opt.dictionary)
        }
        decompress.push(data)
        decompress.finish()
        return decompress.result;
    }

    export async function ungzipAsync(data: Uint8Array, opt?: InflateFunctionOptions): Promise<Uint8Array> {
        return new Promise((resolve) => {
            resolve(ungzip(data, opt));
        });
    }

    export interface DeflateOptions {
        level?: -1 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | undefined;
        type?: WrapType
        fastType?: boolean
        memLevel?: number | undefined;
        strategy?: StrategyValues | undefined;
        bufferSize?: number | undefined;
        dictionary?: Uint8Array | undefined;
    }

    export interface InflateOptions {
        type?: WrapType
        fastType?: boolean
        dictionary?: Uint8Array | undefined;
    }

    export class Deflate {
        err: number
        msg: string
        result: Uint8Array
        total_size: number
        stream: FastCompress | CompressStream

        constructor(opt?: DeflateOptions) {
            this.err = 0
            this.total_size = 0
            this.msg = ''
            this.result = new Uint8Array
            if (opt == undefined) {
                this.stream = new FastCompress(new global_cjLib.FastCompressArkts(255, 255, 255, 1024, 0));
            } else {
                let type = opt.type == undefined ? 0 : opt.type
                let fastType = opt.fastType == undefined ? true : opt.fastType
                this.stream = fastType ?
                    new FastCompress(new global_cjLib.FastCompressArkts(opt.level ?? 255, opt.memLevel ?? 255,
                        opt.strategy ?? 255, opt.bufferSize ?? 1024, type)) :
                    new CompressStream(new global_cjLib.CompressStreamArkts(opt.level ?? 255, opt.memLevel ?? 255,
                        opt.strategy ?? 255, opt.bufferSize ?? 1024, type))
                if (opt.dictionary != undefined && type != 2) {
                    this.stream.setDictionary(opt.dictionary)
                }
            }
        }

        public push(data: Uint8Array, mode?: boolean): boolean {
            this.total_size += data.byteLength
            if (this.total_size == 0) {
                return false
            }
            this.stream.push(data)
            if (mode != undefined && mode) {
                this.stream.finish()
                this.result = this.stream.result
            }
            if (this.stream instanceof CompressStream) {
                this.err = this.stream.err
            }
            return true
        }
    }

    export class Inflate {
        err: number
        total_size: number
        msg: string
        result: Uint8Array
        stream: DecompressStream | FastDecompress
        constructor(opt?: InflateOptions){
            this.err = 0
            this.total_size = 0
            this.msg = ''
            this.result = new Uint8Array
            if (opt == undefined) {
                this.stream = new FastDecompress(new global_cjLib.FastDeCompressArkts(0));
            } else {
                let type = opt.type == undefined ? 0 : opt.type
                let fastType = opt.fastType == undefined ? true : opt.fastType
                this.stream = fastType ?
                    new FastDecompress(new global_cjLib.FastDeCompressArkts(type)) :
                    new DecompressStream(new global_cjLib.DecompressStreamArkts(type))
                if (opt.dictionary != undefined && type != 2) {
                    this.stream.setDictionary(opt.dictionary)
                }
            }
        }

        public push(data: Uint8Array, mode?: boolean): boolean {
            this.total_size += data.byteLength
            if (this.total_size == 0) {
                return false
            }
            this.stream.push(data)
            if (mode != undefined && mode) {
                this.stream.finish()
                this.result = this.stream.result
            }
            if (this.stream instanceof DecompressStream) {
                this.err = this.stream.err
            }
            return true
        }
    }

}
