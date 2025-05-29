// 将任务函数定义为独立的函数
import { PerformanceResults } from './TaskUtil'
import { deflateSync, inflateSync, gzipSync, gunzipSync, zlibSync, unzlibSync} from 'fflate';
interface CompressResult {
  results: PerformanceResults;
  compressedData: Uint8Array;
}

@Concurrent
export async function DeflateCompressTaskArrayBuffer(inputData: Uint8Array): Promise<CompressResult> {
  const results: PerformanceResults = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 },
    ungzip: { time: 0 },
    unzlib: { time: 0 }
  }

  const buffer = inputData.buffer;
  // 测试 deflate
  const deflateStart = Date.now()
  const uInputData = new Uint8Array(buffer);
  const deflated = deflateSync(uInputData)
  results.deflate.time = Date.now() - deflateStart
  results.deflate.ratio = (deflated.length / uInputData.length) * 100

  return {
    results,
    compressedData: deflated
  }
}

@Concurrent
export async function InflateTaskArrayBuffer(compressedData: Uint8Array): Promise<PerformanceResults> {
  const results: PerformanceResults = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 },
    ungzip: { time: 0 },
    unzlib: { time: 0 }
  }

  // 测试 inflate
  const inflateStart = Date.now()
  inflateSync(compressedData)
  results.inflate.time = Date.now() - inflateStart

  return results
}

@Concurrent
export async function GzipCompressTaskArrayBuffer(inputData: Uint8Array): Promise<CompressResult> {
  const results: PerformanceResults = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 },
    ungzip: { time: 0 },
    unzlib: { time: 0 }
  }

  const buffer = inputData.buffer;
  // 测试 gzip
  const gzipStart = Date.now()
  const uInputData = new Uint8Array(buffer);
  const gzipped = gzipSync(uInputData)
  results.gzip.time = Date.now() - gzipStart
  results.gzip.ratio = (gzipped.length / uInputData.length) * 100

  return {
    results,
    compressedData: gzipped
  }
}

@Concurrent
export async function GunzipTaskArrayBuffer(compressedData: Uint8Array): Promise<PerformanceResults> {
  const results: PerformanceResults = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 },
    ungzip: { time: 0 },
    unzlib: { time: 0 }
  }

  // 测试 ungzip
  const ungzipStart = Date.now()
  gunzipSync(compressedData)
  results.ungzip.time = Date.now() - ungzipStart

  return results
}

@Concurrent
export async function ZlibCompressTaskArrayBuffer(inputData: Uint8Array): Promise<CompressResult> {
  const results: PerformanceResults = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 },
    ungzip: { time: 0 },
    unzlib: { time: 0 }
  }
  const buffer = inputData.buffer;

  // 测试 zlib
  const zlibStart = Date.now()
  const uInputData = new Uint8Array(buffer);
  const zlibed = zlibSync(uInputData)
  results.zlib.time = Date.now() - zlibStart
  results.zlib.ratio = (zlibed.length / uInputData.length) * 100

  return {
    results,
    compressedData: zlibed
  }
}

@Concurrent
export async function UnzlibTaskArrayBuffer(compressedData: Uint8Array): Promise<PerformanceResults> {
  const results: PerformanceResults = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 },
    ungzip: { time: 0 },
    unzlib: { time: 0 }
  }

  // 测试 unzlib
  const unzlibStart = Date.now()
  unzlibSync(compressedData)
  results.unzlib.time = Date.now() - unzlibStart

  return results
}