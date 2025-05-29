// 将任务函数定义为独立的函数
import { PerformanceResults } from '../TaskUtil'
import { deflateSync, inflateSync, gzipSync, gunzipSync, zlibSync, unzlibSync} from 'fflate';

@Concurrent
export async function fflateArrayBufferTaskAll(inputData: Uint8Array): Promise<PerformanceResults> {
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

  // 测试 inflateRaw
  const inflateRawStart = Date.now()
  inflateSync(deflated)
  results.inflate.time = Date.now() - inflateRawStart


  // 测试 gzip
  const gzipStart = Date.now()
  const uInputData2 = new Uint8Array(buffer);
  const gzipped = gzipSync(uInputData2)
  results.gzip.time = Date.now() - gzipStart
  results.gzip.ratio = (gzipped.length / uInputData2.length) * 100

  // // 测试 ungzip
  const ungzipStart = Date.now()
  gunzipSync(gzipped)
  results.ungzip.time = Date.now() - ungzipStart


  // 测试 zlib
  const zlibStart = Date.now()
  const uInputData3 = new Uint8Array(buffer);
  const zlibed = zlibSync(uInputData3)
  results.zlib.time = Date.now() - zlibStart
  results.zlib.ratio = (deflated.length / uInputData3.length) * 100

  const unzlibStart = Date.now()
  unzlibSync(zlibed)
  results.unzlib.time = Date.now() - unzlibStart

  return results
}