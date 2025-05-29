// 将任务函数定义为独立的函数
import { PerformanceResults } from './TaskUtil'
import { inflate, deflate, gzip, ungzip, deflateRaw, inflateRaw } from 'pako_arkts'

@Concurrent
export async function pakoArkTSPerformanceTestTask(inputData: Uint8Array): Promise<PerformanceResults> {
  const results: PerformanceResults = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0, ratio: 0 },
    inflate: { time: 0 },
    ungzip: { time: 0 },
    unzlib: { time: 0 }
  }

  // 测试 deflate
  let deflateStart = Date.now()
  let deflated = deflate(inputData)
  results.deflate.time = Date.now() - deflateStart
  console.log(`压缩： deflated.length = ${deflated.length}, inputData.length = ${inputData.length}`)
  results.deflate.ratio = (deflated.length / inputData.length) * 100

  // 测试 inflate
  let inflateRawStart = Date.now()
  inflate(deflated)

  results.inflate.time = Date.now() - inflateRawStart


  // 测试 gzip
  const gzipStart = Date.now()
  const gzipped = gzip(inputData)
  results.gzip.time = Date.now() - gzipStart
  console.log(`压缩： gzipped.length = ${gzipped.length}, inputData.length = ${inputData.length}`)
  results.gzip.ratio = (gzipped.length / inputData.length) * 100

  // // 测试 ungzip
  const ungzipStart = Date.now()
  ungzip(gzipped)
  results.ungzip.time = Date.now() - ungzipStart


  // 测试 zlib
  const zlibStart = Date.now()
  const zlibed = deflateRaw(inputData)
  results.zlib.time = Date.now() - zlibStart
  console.log(`压缩： zlib.length = ${zlibed.length}, inputData.length = ${inputData.length}`)
  results.zlib.ratio = (deflated.length / inputData.length) * 100

  const unzlibStart = Date.now()
  inflateRaw(zlibed)
  results.unzlib.time = Date.now() - unzlibStart
  return results
}