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

export declare class FastDeflateOuputStreamToArkts {
    getRandomString(): string
    finish(): void
    doCompress(): void
}

export declare class FastInflateOuputStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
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

export declare class SlowUnGzipOuputStreamToArkts {
    write(inBuf: Uint8Array): void
    getOutputBytes(): Uint8Array
    getOutputAllBytes(): Uint8Array
    close(): void
    flush(): void
    clear(): void
    getRemainLength(): number
}

export declare class FastUnGzipOuputStreamToArkts {
    doUnCompress(): void
    finish(): void
    getRandomString(): string
}

export declare class SlowGzipOuputStreamToArkts {
    write(inBuf: Uint8Array): void
    getOutputBytes(): Uint8Array
    getOutputAllBytes(): Uint8Array
    close(): void
    flush(): void
    clear(): void
    getRemainLength(): number
}

export declare class FastGzipOuputStreamToArkts {
    doCompress(): void
    finish(): void
    getRandomString(): string
}


export declare interface CustomLib {
    deflate(src: Uint8Array, level?: number): Uint8Array
    deflateRaw(src: Uint8Array, level?: number): Uint8Array
    gzip(src: Uint8Array, level?: number): Uint8Array
    inflate(src: Uint8Array): Uint8Array
    inflateRaw(src: Uint8Array): Uint8Array
    ungzip(src: Uint8Array): Uint8Array
    SlowGzipOuputStreamToArkts: {new (level: number): SlowGzipOuputStreamToArkts}
    FastGzipOuputStreamToArkts: {new (level: number): FastGzipOuputStreamToArkts}
    SlowUnGzipOuputStreamToArkts: {new (): SlowUnGzipOuputStreamToArkts}
    FastUnGzipOuputStreamToArkts: {new (): FastUnGzipOuputStreamToArkts}
}

    SlowGzipOuputStreamToArkts: {new (level: number): SlowGzipOuputStreamToArkts}
    SlowUnGzipOuputStreamToArkts: {new (): SlowUnGzipOuputStreamToArkts}
    FastUnGzipOuputStreamToArkts: {new (): FastUnGzipOuputStreamToArkts}
    FastGzipOuputStreamToArkts: {new (): FastGzipOuputStreamToArkts}
    FastInflateOuputStreamToArkts: {new (): FastInflateOuputStreamToArkts}
    FastDeflateOuputStreamToArkts: {new (): FastDeflateOuputStreamToArkts}
    SlowGzipStreamToArkts: {new (level: number): SlowGzipStreamToArkts}
    SlowUnGzipStreamToArkts: {new (): SlowUnGzipStreamToArkts}
    FastUnGzipStreamToArkts: {new (): FastUnGzipStreamToArkts}
    FastInflateStreamToArkts: {new (): FastInflateStreamToArkts}
    FastGzipStreamToArkts: {new (): FastGzipStreamToArkts}
    FastDeflateStreamToArkts: {new (): FastDeflateStreamToArkts}
    FastZlibStreamToArkts: {new (level: number): FastZlibStreamToArkts}
    FastUnZlibStreamToArkts: {new (): FastUnZlibStreamToArkts}
}