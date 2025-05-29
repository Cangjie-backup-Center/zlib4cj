// 将任务函数定义为独立的函数
import { generateTestFileTask, PerformanceResults } from './TaskUtil'
import { deflateSync, inflateSync, gzipSync, gunzipSync, zlibSync, unzlibSync} from 'fflate';
import { util } from '@kit.ArkTS';
import { GlobalContext } from '../entryability/GlobalContext';

interface CompressResult {
  results: PerformanceResults;
  compressedData: Uint8Array;
}

// String 压缩方法
@Concurrent
export async function DeflateCompressStringTask(inputData: string): Promise<CompressResult> {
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

  // 将字符串转换为 Uint8Array
  const encoder = new util.TextEncoder()
  const uint8Array = encoder.encodeInto(inputData)

  const deflated = deflateSync(uint8Array)
  results.deflate.time = Date.now() - deflateStart
  results.deflate.ratio = (deflated.length / uint8Array.length) * 100

  return {
    results,
    compressedData: deflated
  }
}

@Concurrent
export async function InflateStringTask(compressedData: Uint8Array,fileDir: string): Promise<PerformanceResults> {
  const results: PerformanceResults = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 },
    ungzip: { time: 0 },
    unzlib: { time: 0 }
  }

  // 测试 inflate
  const inflateStart = Date.now();
  const decompressed: Uint8Array = inflateSync(compressedData);
  results.inflate.time = Date.now() - inflateStart
  generateTestFileTask(fileDir, decompressed.buffer as ArrayBuffer);
  return results;
}


@Concurrent
export async function gzipSyncStringTask(inputData: string): Promise<CompressResult> {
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

  // 将字符串转换为 Uint8Array
  const encoder = new util.TextEncoder()
  const uint8Array = encoder.encodeInto(inputData)

  const deflated = gzipSync(uint8Array)
  console.log('xxx123 deflated length = ' + deflated.length)
  results.gzip.time = Date.now() - deflateStart
  results.gzip.ratio = (deflated.length / uint8Array.byteLength) * 100

  return {
    results,
    compressedData: deflated
  }
}

@Concurrent
export async function gunzipSyncStringTask(compressedData: ArrayBuffer,fileDir: string): Promise<PerformanceResults> {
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
  const deflated = gunzipSync(new Uint8Array(compressedData))
  results.ungzip.time = Date.now() - inflateStart
  generateTestFileTask(fileDir, deflated.buffer as ArrayBuffer);
  return results
}

// String 压缩方法
@Concurrent
export async function zlibSyncStringTask(inputData: string): Promise<CompressResult> {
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
  // 将字符串转换为 Uint8Array
  const encoder = new util.TextEncoder()
  const uint8Array = encoder.encodeInto(inputData)

  const deflated = zlibSync(uint8Array)
  results.zlib.time = Date.now() - deflateStart
  results.zlib.ratio = (deflated.length / uint8Array.length) * 100

  return {
    results,
    compressedData: deflated
  }
}

@Concurrent
export async function unzlibSyncStringTask(compressedData: Uint8Array): Promise<PerformanceResults> {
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
  const decompressed = unzlibSync(compressedData)
  results.unzlib.time = Date.now() - inflateStart

  // 验证解压结果
  const decoder = new util.TextDecoder()
  decoder.decodeToString(decompressed)

  return results
}