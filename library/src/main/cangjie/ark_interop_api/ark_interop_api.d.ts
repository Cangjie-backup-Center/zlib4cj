export declare class FastUnZlibInputStreamToArkts {
    getRandomString(): string
    finish(): void
    execute(): void
}

export declare class FastUnGzipInputStreamToArkts {
    getRandomString(): string
    finish(): void
    execute(): void
}

export declare class FastInflaterInputStreamToArkts {
    getRandomString(): string
    finish(): void
    execute(): void
}

export declare class FastUnZlibOutputStreamToArkts {
    getRandomString(): string
    finish(): void
    execute(): void
}

export declare class FastUnGzipOutputStreamToArkts {
    getRandomString(): string
    finish(): void
    execute(): void
}

export declare class FastInflaterOutputStreamToArkts {
    getRandomString(): string
    finish(): void
    execute(): void
}

export declare class FastZlibInputStreamToArkts {
    getRandomString(): string
    finish(): void
    execute(): void
}

export declare class FastGzipInputStreamToArkts {
    getRandomString(): string
    finish(): void
    execute(): void
}

export declare class FastDeflaterInputStreamToArkts {
    getRandomString(): string
    finish(): void
    execute(): void
}

export declare class FastZlibOutputStreamToArkts {
    getRandomString(): string
    finish(): void
    execute(): void
}

export declare class FastGzipOutputStreamToArkts {
    getRandomString(): string
    finish(): void
    execute(): void
}

export declare class FastDeflaterOutputStreamToArkts {
    getRandomString(): string
    finish(): void
    execute(): void
}

export declare class FastUnZlibStreamToArkts {
    getRandomString(): string
    finish(): void
    execute(): void
}

export declare class FastZlibStreamToArkts {
    getRandomString(): string
    finish(): void
    execute(): void
}

export declare class FastDeflateStreamToArkts {
    getRandomString(): string
    finish(): void
    execute(): void
}

export declare class FastGzipStreamToArkts {
    getRandomString(): string
    finish(): void
    execute(): void
}

export declare class FastInflateStreamToArkts {
    getRandomString(): string
    finish(): void
    execute(): void
}

export declare class FastUnGzipStreamToArkts {
    getRandomString(): string
    finish(): void
    execute(): void
}

export declare class UnZlibOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
}

export declare class UnGzipOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
}

export declare class InflaterOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
}

export declare class FastUnZlibInputStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
}

export declare class FastUnGzipInputStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
}

export declare class FastInflaterInputStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
}

export declare class FastUnZlibOutputStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
}

export declare class FastUnGzipOutputStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
}

export declare class FastInflaterOutputStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
}

export declare class FastZlibInputStreamToArkts {
    getRandomString(): string
    finish(): void
    doCompress(): void
}

export declare class FastGzipInputStreamToArkts {
    getRandomString(): string
    finish(): void
    doCompress(): void
}

export declare class FastDeflaterInputStreamToArkts {
    getRandomString(): string
    finish(): void
    doCompress(): void
}

export declare class FastZlibOutputStreamToArkts {
    getRandomString(): string
    finish(): void
    doCompress(): void
}

export declare class FastGzipOutputStreamToArkts {
    getRandomString(): string
    finish(): void
    doCompress(): void
}

export declare class FastDeflaterOutputStreamToArkts {
    getRandomString(): string
    finish(): void
    doCompress(): void
}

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

export declare class UnZlibInputStreamToArkts {
    writeToInputStream(outBuf: ArrayBuffer): void
    read(outBuf: ArrayBuffer): ArrayBuffer
    close(): void
}

export declare class UnGzipInputStreamToArkts {
    writeToInputStream(outBuf: ArrayBuffer): void
    read(outBuf: ArrayBuffer): ArrayBuffer
    close(): void
}

export declare class InflaterInputStreamToArkts {
    writeToInputStream(outBuf: ArrayBuffer): void
    read(outBuf: ArrayBuffer): ArrayBuffer
    close(): void
}

export declare class UnZlibOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
    finish(): void
}

export declare class UnGzipOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
    finish(): void
}

export declare class InflaterOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
    finish(): void
}

export declare class ZlibInputStreamToArkts {
    readHasEnd(): boolean
    writeToInputStream(outBuf: ArrayBuffer): void
    read(outBuf: ArrayBuffer, onceInput: boolean): ArrayBuffer
    close(): void
    finish(): void
}

export declare class GzipInputStreamToArkts {
    readHasEnd(): boolean
    writeToInputStream(outBuf: ArrayBuffer): void
    read(outBuf: ArrayBuffer, onceInput: boolean): ArrayBuffer
    close(): void
    finish(): void
}

export declare class DeflaterInputStreamToArkts {
    readHasEnd(): boolean
    writeToInputStream(outBuf: ArrayBuffer): void
    read(outBuf: ArrayBuffer, onceInput: boolean): ArrayBuffer
    close(): void
    finish(): void
}

export declare class ZlibOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
    finish(): void
}

export declare class GzipOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
    finish(): void
}

export declare class DeflaterOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
    finish(): void
}

export declare class FastUnZlibInputStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
}

export declare class FastUnGzipInputStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
}

export declare class FastInflaterInputStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
}

export declare class FastUnZlibOutputStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
}

export declare class FastUnGzipOutputStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
}

export declare class FastInflaterOutputStreamToArkts {
    getRandomString(): string
    finish(): void
    doUnCompress(): void
}

export declare class FastZlibInputStreamToArkts {
    getRandomString(): string
    finish(): void
    doCompress(): void
}

export declare class FastGzipInputStreamToArkts {
    getRandomString(): string
    finish(): void
    doCompress(): void
}

export declare class FastDeflaterInputStreamToArkts {
    getRandomString(): string
    finish(): void
    doCompress(): void
}

export declare class FastZlibOutputStreamToArkts {
    getRandomString(): string
    finish(): void
    doCompress(): void
}

export declare class FastGzipOutputStreamToArkts {
    getRandomString(): string
    finish(): void
    doCompress(): void
}

export declare class FastDeflaterOutputStreamToArkts {
    getRandomString(): string
    finish(): void
    doCompress(): void
}

export declare class UnZlibInputStreamToArkts {
    writeToInputStream(outBuf: ArrayBuffer): void
    read(outBuf: ArrayBuffer): ArrayBuffer
    close(): void
}

export declare class UnGzipInputStreamToArkts {
    writeToInputStream(outBuf: ArrayBuffer): void
    read(outBuf: ArrayBuffer): ArrayBuffer
    close(): void
}

export declare class InflaterInputStreamToArkts {
    writeToInputStream(outBuf: ArrayBuffer): void
    read(outBuf: ArrayBuffer): ArrayBuffer
    close(): void
}

export declare class UnZlibOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
}

export declare class UnGzipOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
}

export declare class InflaterOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
}

export declare class ZlibInputStreamToArkts {
    readHasEnd(): boolean
    writeToInputStream(outBuf: ArrayBuffer): void
    read(outBuf: ArrayBuffer, onceInput: boolean): ArrayBuffer
    close(): void
    finish(): void
}

export declare class GzipInputStreamToArkts {
    readHasEnd(): boolean
    writeToInputStream(outBuf: ArrayBuffer): void
    read(outBuf: ArrayBuffer, onceInput: boolean): ArrayBuffer
    close(): void
    finish(): void
}

export declare class DeflaterInputStreamToArkts {
    readHasEnd(): boolean
    writeToInputStream(outBuf: ArrayBuffer): void
    read(outBuf: ArrayBuffer, onceInput: boolean): ArrayBuffer
    close(): void
    finish(): void
}

export declare class ZlibOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
    finish(): void
}

export declare class GzipOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
    finish(): void
}

export declare class DeflaterOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
    finish(): void
}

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
    DeflaterOutputStreamToArkts: {new (): DeflaterOutputStreamToArkts}
    GzipOutputStreamToArkts: {new (): GzipOutputStreamToArkts}
    ZlibOutputStreamToArkts: {new (): ZlibOutputStreamToArkts}
    DeflaterInputStreamToArkts: {new (): DeflaterInputStreamToArkts}
    GzipInputStreamToArkts: {new (): GzipInputStreamToArkts}
    ZlibInputStreamToArkts: {new (): ZlibInputStreamToArkts}
    InflaterOutputStreamToArkts: {new (): InflaterOutputStreamToArkts}
    UnGzipOutputStreamToArkts: {new (): UnGzipOutputStreamToArkts}
    UnZlibOutputStreamToArkts: {new (): UnZlibOutputStreamToArkts}
    InflaterInputStreamToArkts: {new (): InflaterInputStreamToArkts}
    UnGzipInputStreamToArkts: {new (): UnGzipInputStreamToArkts}
    UnZlibInputStreamToArkts: {new (): UnZlibInputStreamToArkts}
    FastDeflaterOutputStreamToArkts: {new (): FastDeflaterOutputStreamToArkts}
    FastGzipOutputStreamToArkts: {new (): FastGzipOutputStreamToArkts}
    FastZlibOutputStreamToArkts: {new (): FastZlibOutputStreamToArkts}
    FastDeflaterInputStreamToArkts: {new (): FastDeflaterInputStreamToArkts}
    FastGzipInputStreamToArkts: {new (): FastGzipInputStreamToArkts}
    FastZlibInputStreamToArkts: {new (): FastZlibInputStreamToArkts}
    FastInflaterOutputStreamToArkts: {new (): FastInflaterOutputStreamToArkts}
    FastUnGzipOutputStreamToArkts: {new (): FastUnGzipOutputStreamToArkts}
    FastUnZlibOutputStreamToArkts: {new (): FastUnZlibOutputStreamToArkts}
    FastInflaterInputStreamToArkts: {new (): FastInflaterInputStreamToArkts}
    FastUnGzipInputStreamToArkts: {new (): FastUnGzipInputStreamToArkts}
    FastUnZlibInputStreamToArkts: {new (): FastUnZlibInputStreamToArkts}
    DeflaterOutputStreamToArkts: {new (): DeflaterOutputStreamToArkts}
    GzipOutputStreamToArkts: {new (): GzipOutputStreamToArkts}
    ZlibOutputStreamToArkts: {new (): ZlibOutputStreamToArkts}
    DeflaterInputStreamToArkts: {new (): DeflaterInputStreamToArkts}
    GzipInputStreamToArkts: {new (): GzipInputStreamToArkts}
    ZlibInputStreamToArkts: {new (): ZlibInputStreamToArkts}
    InflaterOutputStreamToArkts: {new (): InflaterOutputStreamToArkts}
    UnGzipOutputStreamToArkts: {new (): UnGzipOutputStreamToArkts}
    UnZlibOutputStreamToArkts: {new (): UnZlibOutputStreamToArkts}
    InflaterInputStreamToArkts: {new (): InflaterInputStreamToArkts}
    UnGzipInputStreamToArkts: {new (): UnGzipInputStreamToArkts}
    UnZlibInputStreamToArkts: {new (): UnZlibInputStreamToArkts}
    SlowGzipStreamToArkts: {new (level: number): SlowGzipStreamToArkts}
    SlowUnGzipStreamToArkts: {new (): SlowUnGzipStreamToArkts}
    FastUnGzipStreamToArkts: {new (): FastUnGzipStreamToArkts}
    FastInflateStreamToArkts: {new (): FastInflateStreamToArkts}
    FastGzipStreamToArkts: {new (): FastGzipStreamToArkts}
    FastDeflateStreamToArkts: {new (): FastDeflateStreamToArkts}
    FastZlibStreamToArkts: {new (level: number): FastZlibStreamToArkts}
    FastUnZlibStreamToArkts: {new (): FastUnZlibStreamToArkts}
    FastDeflaterOutputStreamToArkts: {new (): FastDeflaterOutputStreamToArkts}
    FastGzipOutputStreamToArkts: {new (): FastGzipOutputStreamToArkts}
    FastZlibOutputStreamToArkts: {new (): FastZlibOutputStreamToArkts}
    FastDeflaterInputStreamToArkts: {new (): FastDeflaterInputStreamToArkts}
    FastGzipInputStreamToArkts: {new (): FastGzipInputStreamToArkts}
    FastZlibInputStreamToArkts: {new (): FastZlibInputStreamToArkts}
    FastInflaterOutputStreamToArkts: {new (): FastInflaterOutputStreamToArkts}
    FastUnGzipOutputStreamToArkts: {new (): FastUnGzipOutputStreamToArkts}
    FastUnZlibOutputStreamToArkts: {new (): FastUnZlibOutputStreamToArkts}
    FastInflaterInputStreamToArkts: {new (): FastInflaterInputStreamToArkts}
    FastUnGzipInputStreamToArkts: {new (): FastUnGzipInputStreamToArkts}
    FastUnZlibInputStreamToArkts: {new (): FastUnZlibInputStreamToArkts}
    FastGzipStreamToArkts: {new (level: number): FastGzipStreamToArkts}
    FastDeflateStreamToArkts: {new (level: number): FastDeflateStreamToArkts}
}