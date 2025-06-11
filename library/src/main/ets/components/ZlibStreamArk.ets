
import hilog from '@ohos.hilog';

import { requireCJLib } from "libark_interop_loader.so";
import { fileIo } from '@kit.CoreFileKit';
import { register_hsp_api } from 'cjhyapiregister';
import { CustomLib,
  DeflaterOutputStreamToArkts,
  GzipOutputStreamToArkts,
  ZlibOutputStreamToArkts,
  DeflaterInputStreamToArkts,
  GzipInputStreamToArkts,
  ZlibInputStreamToArkts,
  FastDeflaterOutputStreamToArkts,
  FastGzipOutputStreamToArkts,
  FastZlibOutputStreamToArkts
} from "./ark_interop_api";

import {
  DeflaterOutputStream4cj,
  GzipOutputStream4cj,
  ZlibOutputStream4cj,
  DeflaterInputStream4cj,
  GzipInputStream4cj,
  ZlibInputStream4cj,
  FastDeflaterOutputStream4cj,
  FastGzipOutputStream4cj,
  FastZlibOutputStream4cj,
  FastDeflaterInputStream4cj,
  FastGzipInputStream4cj,
  FastZlibInputStream4cj,
} from "./DeflaterStreamArk";

import {
  InflaterOutputStream4cj,
  UnGzipOutputStream4cj,
  UnZlibOutputStream4cj,
  InflaterInputStream4cj,
  UnGzipInputStream4cj,
  UnZlibInputStream4cj,
  FastInflaterOutputStream4cj,
  FastUnGzipOutputStream4cj,
  FastUnZlibOutputStream4cj,
  FastInflaterInputStream4cj,
  FastUnGzipInputStream4cj,
  FastUnZlibInputStream4cj,
} from "./InflaterStreamArk";



register_hsp_api()


export const global_cjLib: CustomLib = requireCJLib("libzlib4cj.so") as CustomLib

namespace zlib_cj {

  export function deflaterOut(data: Uint8Array, level?: number | undefined): Uint8Array {
    let deflaterpout = new DeflaterOutputStream4cj();
    deflaterpout.push(data)
    deflaterpout.onEnd(0)
    return deflaterpout.result;
  }

  export function gzipOut(data: Uint8Array, level?: number | undefined): Uint8Array {
    //let deflaterpout = new FastDeflaterOutputStream4cj(level ?? 6);
    let gzippout = new GzipOutputStream4cj();
    gzippout.push(data)
    gzippout.onEnd(0)
    return gzippout.result;
  }

  export function zlibOut(data: Uint8Array, level?: number | undefined): Uint8Array {
    //let deflaterpout = new FastDeflaterOutputStream4cj(level ?? 6);
    let zlibout = new ZlibOutputStream4cj();
    zlibout.push(data)
    zlibout.onEnd(0)
    return zlibout.result;
  }


  export function deflaterIn(data: Uint8Array, level?: number | undefined): Uint8Array {
    let deflaterin = new DeflaterInputStream4cj(data);
    let data2 = deflaterin.pushOnce()
    deflaterin.onEnd(0)
    return data2;
  }

  export function gzipIn(data: Uint8Array, level?: number | undefined): Uint8Array {
    let gzipin = new GzipInputStream4cj(data);
    let data2 = gzipin.pushOnce()
    gzipin.onEnd(0)
    return data2;
  }

  export function zlibIn(data: Uint8Array, level?: number | undefined): Uint8Array {
    let zlibin = new ZlibInputStream4cj(data);
    let data2 = zlibin.pushOnce();
    zlibin.onEnd(0)
    return data2;
  }

  //--------------------------------------------------------------------------------------
  export function inflaterOut(data: Uint8Array, level?: number | undefined): Uint8Array {
    let inflaterout = new InflaterOutputStream4cj();
    inflaterout.push(data)
    inflaterout.onEnd(0)
    return inflaterout.result;
  }

  export function ungzipOut(data: Uint8Array, level?: number | undefined): Uint8Array {
    let ungzippout = new UnGzipOutputStream4cj();
    ungzippout.push(data)
    ungzippout.onEnd(0)
    return ungzippout.result;
  }

  export function unzlibOut(data: Uint8Array, level?: number | undefined): Uint8Array {
    let unzlibout = new UnZlibOutputStream4cj();
    unzlibout.push(data)
    unzlibout.onEnd(0)
    return unzlibout.result;
  }


  export function inflaterIn(data: Uint8Array, level?: number | undefined): Uint8Array {
    let inflaterin = new InflaterInputStream4cj(data);
    let data2 = inflaterin.pushOnce()
    inflaterin.onEnd(0)
    return data2;
  }

  export function ungzipIn(data: Uint8Array, level?: number | undefined): Uint8Array {
    let ungzipin = new UnGzipInputStream4cj(data);
    let data2 = ungzipin.pushOnce()
    ungzipin.onEnd(0)
    return data2;
  }

  export function unzlibIn(data: Uint8Array, level?: number | undefined): Uint8Array {
    let unzlibin = new UnZlibInputStream4cj(data);
    let data2 = unzlibin.pushOnce();
    unzlibin.onEnd(0)
    return data2;
  }

  //--------------------------------------------------------------------------------------
  //--------------------------------------------------------------------------------------

  export function deflaterOutFast(data: Uint8Array, level?: number | undefined): Uint8Array {
    //let deflaterpout = new FastDeflaterOutputStream4cj(level ?? 6);
    let deflaterout = new FastDeflaterOutputStream4cj();
    deflaterout.push(data)
    deflaterout.onEnd(0)
    return deflaterout.result;
  }

  export function gzipOutFast(data: Uint8Array, level?: number | undefined): Uint8Array {
    //let deflaterpout = new FastDeflaterOutputStream4cj(level ?? 6);
    let gzipout = new FastGzipOutputStream4cj();
    gzipout.push(data)
    gzipout.onEnd(0)
    return gzipout.result;
  }

  export function zlibOutFast(data: Uint8Array, level?: number | undefined): Uint8Array {
    //let deflaterpout = new FastDeflaterOutputStream4cj(level ?? 6);
    let zlibout = new FastZlibOutputStream4cj();
    zlibout.push(data)
    zlibout.onEnd(0)
    return zlibout.result;
  }

  export function deflaterInFast(data: Uint8Array, level?: number | undefined): Uint8Array {
    let deflaterin = new FastDeflaterInputStream4cj();
    deflaterin.push(data)
    deflaterin.onEnd(0)
    return deflaterin.result;
  }

  export function gzipInFast(data: Uint8Array, level?: number | undefined): Uint8Array {
    let gzipin = new FastGzipInputStream4cj();
    gzipin.push(data)
    gzipin.onEnd(0)
    return gzipin.result;
  }

  export function zlibInFast(data: Uint8Array, level?: number | undefined): Uint8Array {
    let zlibin = new FastZlibInputStream4cj();
    zlibin.push(data)
    zlibin.onEnd(0)
    return zlibin.result;
  }

  //--------------------------------------------------------------------------------------
  export function inflaterOutFast(data: Uint8Array, level?: number | undefined): Uint8Array {
    let inflaterout = new FastInflaterOutputStream4cj();
    inflaterout.push(data)
    inflaterout.onEnd(0)
    return inflaterout.result;
  }

  export function ungzipOutFast(data: Uint8Array, level?: number | undefined): Uint8Array {
    let ungzipout = new FastUnGzipOutputStream4cj();
    ungzipout.push(data)
    ungzipout.onEnd(0)
    return ungzipout.result;
  }

  export function unzlibOutFast(data: Uint8Array, level?: number | undefined): Uint8Array {
    let unzlibout = new FastUnZlibOutputStream4cj();
    unzlibout.push(data)
    unzlibout.onEnd(0)
    return unzlibout.result;
  }

  export function inflaterInFast(data: Uint8Array, level?: number | undefined): Uint8Array {
    let inflaterin = new FastInflaterInputStream4cj();
    inflaterin.push(data)
    inflaterin.onEnd(0)
    return inflaterin.result;
  }

  export function ungzipInFast(data: Uint8Array, level?: number | undefined): Uint8Array {
    let ungzipin = new FastUnGzipInputStream4cj();
    ungzipin.push(data)
    ungzipin.onEnd(0)
    return ungzipin.result;
  }

  export function unzlibInFast(data: Uint8Array, level?: number | undefined): Uint8Array {
    let unzlibin = new FastUnZlibInputStream4cj();
    unzlibin.push(data)
    unzlibin.onEnd(0)
    return unzlibin.result;
  }

}

export { zlib_cj };
