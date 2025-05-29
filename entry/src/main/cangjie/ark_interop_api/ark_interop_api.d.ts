export declare class DeflateForArk {
    deflateInit(wrap: number, level: number, wbits: number, mlevel: number, strategy: number): number
    deflate(flush: number): number
    deflateEnd(): number
    deflateBound(sourceLen: number): number
    setDictionary(dict: ArrayBuffer): number
}

export declare interface CustomLib {
    DeflateForArk: {new (): DeflateForArk}
}