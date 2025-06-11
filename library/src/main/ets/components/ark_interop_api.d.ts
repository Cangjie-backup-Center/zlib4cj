export declare class DeflaterOutputStreamToArkts {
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

export declare class ZlibOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
    finish(): void
}

export declare class DeflaterInputStreamToArkts {
    writeToInputStream(outBuf: ArrayBuffer): void
    read(outBuf: ArrayBuffer, onceInput: boolean): ArrayBuffer
    readHasEnd(): boolean
    close(): void
    finish(): void
}

export declare class GzipInputStreamToArkts {
    writeToInputStream(outBuf: ArrayBuffer): void
    read(outBuf: ArrayBuffer, onceInput: boolean): ArrayBuffer
    readHasEnd(): boolean
    close(): void
    finish(): void
}

export declare class ZlibInputStreamToArkts {
    writeToInputStream(outBuf: ArrayBuffer): void
    read(outBuf: ArrayBuffer, onceInput: boolean): ArrayBuffer
    readHasEnd(): boolean
    close(): void
    finish(): void
}


export declare class InflaterOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
}

export declare class UnGzipOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
}

export declare class UnZlibOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
}


export declare class InflaterInputStreamToArkts {
    writeToInputStream(outBuf: ArrayBuffer): void
    read(outBuf: ArrayBuffer): ArrayBuffer
    close(): void
}
export declare class UnGzipInputStreamToArkts {
    writeToInputStream(outBuf: ArrayBuffer): void
    read(outBuf: ArrayBuffer): ArrayBuffer
    close(): void
}
export declare class UnZlibInputStreamToArkts {
    writeToInputStream(outBuf: ArrayBuffer): void
    read(outBuf: ArrayBuffer): ArrayBuffer
    close(): void
}

export declare class FastDeflaterOutputStreamToArkts {
    doCompress(): void
    finish(): void
    getRandomString(): string
}

export declare class FastGzipOutputStreamToArkts {
    doCompress(): void
    finish(): void
    getRandomString(): string
}

export declare class FastZlibOutputStreamToArkts {
    doCompress(): void
    finish(): void
    getRandomString(): string
}

export declare class FastDeflaterInputStreamToArkts {
    doCompress(): void
    finish(): void
    getRandomString(): string
}

export declare class FastGzipInputStreamToArkts {
    doCompress(): void
    finish(): void
    getRandomString(): string
}

export declare class FastZlibInputStreamToArkts {
    doCompress(): void
    finish(): void
    getRandomString(): string
}


export declare class FastInflaterOutputStreamToArkts {
    doUnCompress(): void
    finish(): void
    getRandomString(): string
}
export declare class FastUnGzipOutputStreamToArkts {
    doUnCompress(): void
    finish(): void
    getRandomString(): string
}
export declare class FastUnZlibOutputStreamToArkts {
    doUnCompress(): void
    finish(): void
    getRandomString(): string
}
export declare class FastInflaterInputStreamToArkts {
    doUnCompress(): void
    finish(): void
    getRandomString(): string
}
export declare class FastUnGzipInputStreamToArkts {
    doUnCompress(): void
    finish(): void
    getRandomString(): string
}
export declare class FastUnZlibInputStreamToArkts {
    doUnCompress(): void
    finish(): void
    getRandomString(): string
}


export declare interface CustomLib {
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

}