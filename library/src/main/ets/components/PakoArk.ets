import { requireCJLib } from "libark_interop_loader.so";

declare interface CJLib {
  deflate(src: Uint8Array, level?: number): Uint8Array

  deflateRaw(src: Uint8Array, level?: number): Uint8Array

  gzip(src: Uint8Array, level?: number): Uint8Array

  inflate(src: Uint8Array): Uint8Array

  inflateRaw(src: Uint8Array): Uint8Array

  ungzip(src: Uint8Array): Uint8Array
}


namespace pako4cj {
  const lib = requireCJLib("libzlib4cj.so") as CJLib

  export function deflate(data: Uint8Array, level?: number | undefined): Uint8Array {
    let result = lib.deflate(data, level)
    return result;
  }

  export function deflateRaw(data: Uint8Array, level?: number | undefined): Uint8Array {
    let result = lib.deflateRaw(data, level)
    return result;
  }

  export function gzip(data: Uint8Array, level?: number | undefined): Uint8Array {
    let result = lib.gzip(data, level)
    return result;
  }

  export function inflate(data: Uint8Array): Uint8Array {
    let result = lib.inflate(data)
    return result
  }

  export function inflateRaw(data: Uint8Array): Uint8Array {
    let result = lib.inflateRaw(data)
    return result
  }


  export function ungzip(data: Uint8Array): Uint8Array {
    let a = lib.ungzip(data)
    return new Uint8Array(a);
  }
}

export {pako4cj};







