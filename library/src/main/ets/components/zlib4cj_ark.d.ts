import { fileIo } from '@kit.CoreFileKit';

// 流式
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
    finish(): void
}

export declare class UnGzipOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
    finish(): void
}

export declare class UnZlibOutputStreamToArkts {
    write(inBuf: ArrayBuffer): number
    getOutputBytes(): ArrayBuffer
    close(): void
    finish(): void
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

export declare abstract class CjStreamToArkts {
    finish(): void
    getRandomString(): string
    execute(): void
}

export declare abstract class CjOutStreamToArkts {
    close(): void
    getOutputBytes(): ArrayBuffer
    finish(): void
    write(inBuf: ArrayBuffer): number
}


export declare class FastDeflaterOutputStreamToArkts extends CjStreamToArkts {}
export declare class FastGzipOutputStreamToArkts extends CjStreamToArkts{}
export declare class FastZlibOutputStreamToArkts extends CjStreamToArkts{}
export declare class FastDeflaterInputStreamToArkts extends CjStreamToArkts{}
export declare class FastGzipInputStreamToArkts extends CjStreamToArkts{}
export declare class FastZlibInputStreamToArkts extends CjStreamToArkts {}
export declare class FastInflaterOutputStreamToArkts extends CjStreamToArkts {}
export declare class FastUnGzipOutputStreamToArkts extends CjStreamToArkts {}
export declare class FastUnZlibOutputStreamToArkts extends CjStreamToArkts {}
export declare class FastInflaterInputStreamToArkts extends CjStreamToArkts {}
export declare class FastUnGzipInputStreamToArkts extends CjStreamToArkts {}
export declare class FastUnZlibInputStreamToArkts extends CjStreamToArkts {}
export declare class FastUnGzipStreamToArkts extends CjStreamToArkts {}
export declare class FastInflateStreamToArkts extends CjStreamToArkts {}
export declare class FastUnZlibStreamToArkts extends CjStreamToArkts {}
export declare class FastGzipStreamToArkts extends CjStreamToArkts{}
export declare class FastDeflateStreamToArkts extends CjStreamToArkts{}
export declare class FastZlibStreamToArkts extends CjStreamToArkts{}


export declare interface CustomLib {
    // 一次性
    FastGzipStreamToArkts: {new (level: number): FastGzipStreamToArkts}
    FastDeflateStreamToArkts: {new (level: number): FastDeflateStreamToArkts}
    FastZlibStreamToArkts: {new (level: number): FastZlibStreamToArkts}
    FastUnGzipStreamToArkts: {new (): FastUnGzipStreamToArkts}
    FastInflateStreamToArkts: {new (): FastInflateStreamToArkts}
    FastUnZlibStreamToArkts: {new (): FastUnZlibStreamToArkts}

    // 流式
    DeflaterOutputStreamToArkts: {new (level: number): DeflaterOutputStreamToArkts}
    GzipOutputStreamToArkts: {new (level: number): GzipOutputStreamToArkts}
    ZlibOutputStreamToArkts: {new (level: number): ZlibOutputStreamToArkts}

    DeflaterInputStreamToArkts: {new (level: number): DeflaterInputStreamToArkts}
    GzipInputStreamToArkts: {new (level: number): GzipInputStreamToArkts}
    ZlibInputStreamToArkts: {new (level: number): ZlibInputStreamToArkts}

    InflaterOutputStreamToArkts: {new (): InflaterOutputStreamToArkts}
    UnGzipOutputStreamToArkts: {new (): UnGzipOutputStreamToArkts}
    UnZlibOutputStreamToArkts: {new (): UnZlibOutputStreamToArkts}

    InflaterInputStreamToArkts: {new (): InflaterInputStreamToArkts}
    UnGzipInputStreamToArkts: {new (): UnGzipInputStreamToArkts}
    UnZlibInputStreamToArkts: {new (): UnZlibInputStreamToArkts}

    FastDeflaterOutputStreamToArkts: {new (level: number): FastDeflaterOutputStreamToArkts}
    FastGzipOutputStreamToArkts: {new (level: number): FastGzipOutputStreamToArkts}
    FastZlibOutputStreamToArkts: {new (level: number): FastZlibOutputStreamToArkts}

    FastDeflaterInputStreamToArkts: {new (level: number): FastDeflaterInputStreamToArkts}
    FastGzipInputStreamToArkts: {new (level: number): FastGzipInputStreamToArkts}
    FastZlibInputStreamToArkts: {new (level: number): FastZlibInputStreamToArkts}

    FastInflaterOutputStreamToArkts: {new (): FastInflaterOutputStreamToArkts}
    FastUnGzipOutputStreamToArkts: {new (): FastUnGzipOutputStreamToArkts}
    FastUnZlibOutputStreamToArkts: {new (): FastUnZlibOutputStreamToArkts}

    FastInflaterInputStreamToArkts: {new (): FastInflaterInputStreamToArkts}
    FastUnGzipInputStreamToArkts: {new (): FastUnGzipInputStreamToArkts}
    FastUnZlibInputStreamToArkts: {new (): FastUnZlibInputStreamToArkts}
}


declare namespace zlib4cj {
    abstract class FastStream {
        writer?: fileIo.File
        result: Uint8Array
        inputStr: string
        outStr: string
        public constructor()
        public push(data: Uint8Array): boolean
        public abstract onEnd(status: number): void
    }
    export class FastGzipStream4cj extends FastStream {
        cj_ptr: FastGzipStreamToArkts
        public constructor(level: number)
        public onEnd(status: number): void
    }
    export class FastUnGzipStream4cj extends FastStream {
        cj_ptr: FastUnGzipStreamToArkts
        public constructor()
        public onEnd(status: number): void
    }
    export class FastDeflateStream4cj extends FastStream {
        cj_ptr: FastDeflateStreamToArkts
        public constructor(level: number)
        public onEnd(status: number): void
    }
    export class FastInflateStream4cj extends FastStream {
        cj_ptr: FastInflateStreamToArkts
        public constructor()
        public onEnd(status: number): void
    }
    export class FastZlibStream4cj extends FastStream {
        cj_ptr: FastZlibStreamToArkts
        public constructor(level: number)
        public onEnd(status: number): void
    }
    export class FastUnZlibStream4cj extends FastStream {
        cj_ptr: FastUnZlibStreamToArkts
        public constructor()
        public onEnd(status: number): void
    }

    export function deflate(data: Uint8Array, level?: number): Uint8Array

    export function deflateRaw(data: Uint8Array, level?: number ): Uint8Array

    export function gzip(data: Uint8Array, level?: number): Uint8Array

    export function inflate(data: Uint8Array): Uint8Array

    export function inflateRaw(data: Uint8Array): Uint8Array

    export function ungzip(data: Uint8Array): Uint8Array

    type DeflateType = 0 | 1 | 2

    interface DeflateOptions {
        level?: -1 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 ;
        type?: DeflateType
        fastType?: boolean
    }

    interface InflateOptions {
        type?: DeflateType
        fastType?: boolean
    }

    class Deflate {
        constructor(options?: DeflateOptions);
        err: number;
        msg: string;
        result: Uint8Array;
        push(data: Uint8Array, mode: boolean): boolean;
    }

    class Inflate {
        constructor(options?: InflateOptions);
        // header?: Header | undefined;  // TODO
        err: number;
        msg: string;
        result: Uint8Array;
        push(data: Uint8Array, mode: boolean): boolean;
    }
}

export { zlib4cj };
