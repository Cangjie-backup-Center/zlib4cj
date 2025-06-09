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


