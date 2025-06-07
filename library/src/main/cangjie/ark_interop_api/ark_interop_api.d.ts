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

export declare interface CustomLib {
    GzipOuputStreamToArkts: {new (level: number): GzipOuputStreamToArkts}
    UnGzipOuputStreamToArkts: {new (level: number): UnGzipOuputStreamToArkts}
    UnGzipOuputStreamToArkts: {new (): UnGzipOuputStreamToArkts}
}