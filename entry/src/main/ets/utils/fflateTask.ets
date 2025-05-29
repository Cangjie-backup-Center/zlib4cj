// 将任务函数定义为独立的函数
import { PerformanceResults } from './TaskUtil'
import { deflateSync, inflateSync, gzipSync, gunzipSync, zlibSync, unzlibSync} from 'fflate';
interface CompressResult {
  results: PerformanceResults;
  compressedData: Uint8Array;
}

@Concurrent
export async function DeflateCompressTask(inputData: Uint8Array): Promise<CompressResult> {
  const results: PerformanceResults = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 },
    ungzip: { time: 0 },
    unzlib: { time: 0 }
  }

  // 测试 deflate
  const deflateStart = Date.now()
  const deflated = deflateSync(inputData)
  results.deflate.time = Date.now() - deflateStart
  results.deflate.ratio = (deflated.length / inputData.length) * 100

  return {
    results,
    compressedData: deflated
  }
}

@Concurrent
export async function InflateTask(compressedData: Uint8Array): Promise<PerformanceResults> {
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
export async function GzipCompressTask(inputData: Uint8Array): Promise<CompressResult> {
  const results: PerformanceResults = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 },
    ungzip: { time: 0 },
    unzlib: { time: 0 }
  }

  // 测试 gzip
  const gzipStart = Date.now()
  const gzipped = gzipSync(inputData)
  results.gzip.time = Date.now() - gzipStart
  results.gzip.ratio = (gzipped.length / inputData.length) * 100

  return {
    results,
    compressedData: gzipped
  }
}

@Concurrent
export async function GunzipTask(compressedData: Uint8Array): Promise<PerformanceResults> {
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
export async function ZlibCompressTask(inputData: Uint8Array): Promise<CompressResult> {
  const results: PerformanceResults = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 },
    ungzip: { time: 0 },
    unzlib: { time: 0 }
  }

  // 测试 zlib
  const zlibStart = Date.now()
  const zlibed = zlibSync(inputData)
  results.zlib.time = Date.now() - zlibStart
  results.zlib.ratio = (zlibed.length / inputData.length) * 100

  return {
    results,
    compressedData: zlibed
  }
}

@Concurrent
export async function UnzlibTask(compressedData: Uint8Array): Promise<PerformanceResults> {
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