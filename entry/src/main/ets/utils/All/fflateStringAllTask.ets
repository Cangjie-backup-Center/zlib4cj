// 将任务函数定义为独立的函数
import { PerformanceResults } from '../TaskUtil'
import { deflateSync, inflateSync, gzipSync, gunzipSync, zlibSync, unzlibSync} from 'fflate';
import { util } from '@kit.ArkTS';
// String 压缩方法
@Concurrent
export async function TestfflateAllStringTask(inputData: string): Promise<PerformanceResults> {
  const results: PerformanceResults = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 },
    ungzip: { time: 0 },
    unzlib: { time: 0 }
  }

  // 测试 deflate
  const deflateStart1 = Date.now()

  // 将字符串转换为 Uint8Array
  const encoder1 = new util.TextEncoder()
  const uint8Array1 = encoder1.encodeInto(inputData)

  const deflated = deflateSync(uint8Array1)
  results.deflate.time = Date.now() - deflateStart1
  results.deflate.ratio = (deflated.length / uint8Array1.length) * 100

  // 测试 inflate
  const inflateStart1 = Date.now();
  const decompressed1: Uint8Array = inflateSync(deflated);
  results.inflate.time = Date.now() - inflateStart1



  // 测试 gzip
  const deflateStart2 = Date.now()

  // 将字符串转换为 Uint8Array
  const encoder2 = new util.TextEncoder()
  const uint8Array2 = encoder2.encodeInto(inputData)

  const deflated1 = gzipSync(uint8Array2)
  console.log('xxx123 deflated length = ' + deflated1.length)
  results.gzip.time = Date.now() - deflateStart2
  results.gzip.ratio = (deflated1.length / uint8Array2.byteLength) * 100


  // 测试 gizp解压
  const inflateStart2 = Date.now()
  const deflated2 = gunzipSync(deflated1)
  results.ungzip.time = Date.now() - inflateStart2


  // 测试zlib压缩
  const deflateStart3 = Date.now()
  // 将字符串转换为 Uint8Array
  const encoder3 = new util.TextEncoder()
  const uint8Array3 = encoder3.encodeInto(inputData)

  const deflated3 = zlibSync(uint8Array3)
  results.zlib.time = Date.now() - deflateStart3
  results.zlib.ratio = (deflated3.length / uint8Array3.length) * 100


  // 测试 zlib解压
  const inflateStart3 = Date.now()
  const decompressed = unzlibSync(deflated3)
  results.unzlib.time = Date.now() - inflateStart3

  // 验证解压结果
  const decoder = new util.TextDecoder()
  decoder.decodeToString(decompressed)

  return results;
}