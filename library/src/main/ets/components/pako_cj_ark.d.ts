export declare class SlowUnGzipStreamToArkts {
  write(inBuf: Uint8Array): void
  getOutputBytes(): Uint8Array
  getOutputAllBytes(): Uint8Array
  close(): void
  flush(): void
  clear(): void
  getRemainLength(): number
}

export declare class FastUnGzipStreamToArkts {
  doUnCompress(): void
  finish(): void
  getRandomString(): string
}

export declare class FastInflateStreamToArkts {
  doUnCompress(): void
  finish(): void
  getRandomString(): string
}

export declare class FastUnZlibStreamToArkts {
  doUnCompress(): void
  finish(): void
  getRandomString(): string
}

export declare class SlowGzipStreamToArkts {
  write(inBuf: Uint8Array): void
  getOutputBytes(): Uint8Array
  getOutputAllBytes(): Uint8Array
  close(): void
  flush(): void
  clear(): void
  getRemainLength(): number
}

export declare class FastGzipStreamToArkts {
  doCompress(): void
  finish(): void
  getRandomString(): string
}

export declare class FastDeflateStreamToArkts {
  doCompress(): void
  finish(): void
  getRandomString(): string
}

export declare class FastZlibStreamToArkts {
  doCompress(): void
  finish(): void
  getRandomString(): string
}


export declare interface CustomLib {
  SlowGzipStreamToArkts: {new (level: number): SlowGzipStreamToArkts}
  SlowUnGzipStreamToArkts: {new (): SlowUnGzipStreamToArkts}

  FastGzipStreamToArkts: {new (level: number): FastGzipStreamToArkts}
  FastDeflateStreamToArkts: {new (level: number): FastDeflateStreamToArkts}
  FastZlibStreamToArkts: {new (level: number): FastZlibStreamToArkts}
  FastUnGzipStreamToArkts: {new (): FastUnGzipStreamToArkts}
  FastInflateStreamToArkts: {new (): FastInflateStreamToArkts}
  FastUnZlibStreamToArkts: {new (): FastUnZlibStreamToArkts}
}


