export declare class FastUnZlibStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
}

export declare class FastZlibStreamToArkts {
    getRandomString(): string
    finish(): void
    doCompress(): void
}

export declare class FastDeflateStreamToArkts {
    getRandomString(): string
    finish(): void
    doCompress(): void
}

export declare class FastGzipStreamToArkts {
    getRandomString(): string
    finish(): void
    doCompress(): void
}

export declare class FastInflateStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
}

export declare class FastUnGzipStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
}

export declare class SlowUnGzipStreamToArkts {
    write(inBuf: ArrayBuffer): void
    getOutputBytes(): ArrayBuffer
    getRemainLength(): number
    getOutputAllBytes(): ArrayBuffer
    flush(): void
    close(): void
    clear(): void
}

export declare class SlowGzipStreamToArkts {
    write(inBuf: ArrayBuffer): void
    getOutputBytes(): ArrayBuffer
    getRemainLength(): number
    getOutputAllBytes(): ArrayBuffer
    flush(): void
    close(): void
    clear(): void
}

export declare class FastGzipOuputStreamToArkts {
    getRandomString(): string
    finish(): void
    doCompress(): void
}

export declare class FastUnGzipOuputStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
}

export declare class SlowUnGzipOuputStreamToArkts {
    write(inBuf: ArrayBuffer): void
    getOutputBytes(): ArrayBuffer
    getRemainLength(): number
    getOutputAllBytes(): ArrayBuffer
    flush(): void
    close(): void
    clear(): void
}

export declare class SlowGzipOuputStreamToArkts {
    write(inBuf: ArrayBuffer): void
    getOutputBytes(): ArrayBuffer
    getRemainLength(): number
    getOutputAllBytes(): ArrayBuffer
    flush(): void
    close(): void
    clear(): void
}

export declare class FastGzipOuputStreamToArkts {
    getRandomString(): string
    finish(): void
    doCompress(): void
}

export declare class FastUnGzipOuputStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
}

export declare class SlowUnGzipOuputStreamToArkts {
    write(inBuf: ArrayBuffer): void
    getOutputBytes(): ArrayBuffer
    getRemainLength(): number
    getOutputAllBytes(): ArrayBuffer
    flush(): void
    close(): void
    clear(): void
}

export declare class SlowGzipOuputStreamToArkts {
    write(inBuf: ArrayBuffer): void
    getOutputBytes(): ArrayBuffer
    getRemainLength(): number
    getOutputAllBytes(): ArrayBuffer
    flush(): void
    close(): void
    clear(): void
}

export declare class UnGzipOuputStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
}

export declare class UnGzipOuputStreamToArkts {
    doUnCompress(): void
}

export declare class UnGzipOuputStreamToArkts222 {
    write(inBuf: ArrayBuffer): void
    getOutputBytes(): ArrayBuffer
    getRemainLength(): number
    getOutputAllBytes(): ArrayBuffer
    flush(): void
    close(): void
    clear(): void
}

export declare class UnGzipOuputStreamToArkts {
    write(inBuf: ArrayBuffer): void
    getOutputBytes(): ArrayBuffer
    getRemainLength(): number
    getOutputAllBytes(): ArrayBuffer
    flush(): void
    close(): void
    clear(): void
}

export declare class GzipOuputStreamToArkts {
    write(inBuf: ArrayBuffer): void
    getOutputBytes(): ArrayBuffer
    getRemainLength(): number
    getOutputAllBytes(): ArrayBuffer
    flush(): void
    close(): void
    clear(): void
}

export declare class GzipOuputStreamToArkts {
    write(inBuf: ArrayBuffer): void
    getOutputBytes(): ArrayBuffer
    getOutputAllBytes(): ArrayBuffer
    flush(): void
    close(): void
    clear(): void
}

export declare class GzipOuputStreamToArkts {
    write(inBuf: ArrayBuffer): void
    getOutputBytes(): ArrayBuffer
    getOutputAllBytes(): ArrayBuffer
    close(): void
    finish(): void
}

export declare class UnGzipOuputStreamToArkts {
    write(inBuf: ArrayBuffer): void
    getOutputBytes(): ArrayBuffer
    close(): void
    finish(): void
}

export declare class GzipOuputStreamToArkts {
    write(inBuf: ArrayBuffer): void
    getOutputBytes(): ArrayBuffer
    close(): void
    finish(): void
}

export declare class UnGzipOuputStreamToArkts {
    write(inBuf: ArrayBuffer): ArrayBuffer
    close(): ArrayBuffer
}

export declare class GzipOuputStreamToArkts {
    write(inBuf: ArrayBuffer): ArrayBuffer
    close(): ArrayBuffer
}

export declare class DeflateForArk {
    deflateInit(wrap: number, level: number, wbits: number, mlevel: number, strategy: number): number
    deflate(flush: number): number
    deflateEnd(): number
    deflateBound(sourceLen: number): number
    setDictionary(dict: ArrayBuffer): number
}

export declare interface CustomLib {
    DeflateForArk: {new (): DeflateForArk}
    GzipOuputStreamToArkts: {new (level: number): GzipOuputStreamToArkts}
    UnGzipOuputStreamToArkts: {new (): UnGzipOuputStreamToArkts}
    UnGzipOuputStreamToArkts: {new (level: number): UnGzipOuputStreamToArkts}
    UnGzipOuputStreamToArkts222: {new (): UnGzipOuputStreamToArkts222}
    SlowGzipOuputStreamToArkts: {new (level: number): SlowGzipOuputStreamToArkts}
    SlowUnGzipOuputStreamToArkts: {new (): SlowUnGzipOuputStreamToArkts}
    FastUnGzipOuputStreamToArkts: {new (): FastUnGzipOuputStreamToArkts}
    FastGzipOuputStreamToArkts: {new (): FastGzipOuputStreamToArkts}
    SlowGzipOuputStreamToArkts: {new (level: number): SlowGzipOuputStreamToArkts}
    SlowUnGzipOuputStreamToArkts: {new (): SlowUnGzipOuputStreamToArkts}
    FastUnGzipOuputStreamToArkts: {new (): FastUnGzipOuputStreamToArkts}
    FastGzipOuputStreamToArkts: {new (): FastGzipOuputStreamToArkts}
    SlowGzipStreamToArkts: {new (level: number): SlowGzipStreamToArkts}
    SlowUnGzipStreamToArkts: {new (): SlowUnGzipStreamToArkts}
    FastUnGzipStreamToArkts: {new (): FastUnGzipStreamToArkts}
    FastInflateStreamToArkts: {new (): FastInflateStreamToArkts}
    FastGzipStreamToArkts: {new (): FastGzipStreamToArkts}
    FastDeflateStreamToArkts: {new (): FastDeflateStreamToArkts}
    FastZlibStreamToArkts: {new (level: number): FastZlibStreamToArkts}
    FastUnZlibStreamToArkts: {new (): FastUnZlibStreamToArkts}
}