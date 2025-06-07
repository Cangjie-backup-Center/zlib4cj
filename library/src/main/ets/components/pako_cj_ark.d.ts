export declare class UnGzipOuputStreamToArkts {
  write(inBuf: Uint8Array): void
  getOutputBytes(): Uint8Array
  getOutputAllBytes(): Uint8Array
  close(): void
  flush(): void
  clear(): void
  getRemainLength(): number
}

export declare class GzipOuputStreamToArkts {
  write(inBuf: Uint8Array): void
  getOutputBytes(): Uint8Array
  getOutputAllBytes(): Uint8Array
  close(): void
  flush(): void
  clear(): void
  getRemainLength(): number
}

export declare interface CustomLib {
  deflate(src: Uint8Array, level?: number): Uint8Array
  deflateRaw(src: Uint8Array, level?: number): Uint8Array
  gzip(src: Uint8Array, level?: number): Uint8Array
  inflate(src: Uint8Array): Uint8Array
  inflateRaw(src: Uint8Array): Uint8Array
  ungzip(src: Uint8Array): Uint8Array
  GzipOuputStreamToArkts: {new (level: number): GzipOuputStreamToArkts}
  UnGzipOuputStreamToArkts: {new (): UnGzipOuputStreamToArkts}
}

declare namespace pako4cj {
  export function deflate(data: Uint8Array, level?: number | undefined): Uint8Array
  export function deflateRaw(data: Uint8Array, level?: number | undefined): Uint8Array
  export function gzip(data: Uint8Array, level?: number | undefined): Uint8Array
  export function inflate(data: Uint8Array): Uint8Array
  export function inflateRaw(data: Uint8Array): Uint8Array
  export function ungzip(data: Uint8Array): Uint8Array
}

export {pako4cj};

