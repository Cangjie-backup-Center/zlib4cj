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
}