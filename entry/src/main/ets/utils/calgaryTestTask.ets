// 将任务函数定义为独立的函数
import { PerformanceResults } from './TaskUtil'
import { deflateSync, inflateSync, gzipSync, gunzipSync, zlibSync, unzlibSync} from 'fflate';
import pako from 'pako';

//import { zlib4cj } from '@cangjie-tpc/zlib4cj';
import { zlib4cj } from '@cangjie-tpc/zlib4cj';

import hilog from '@ohos.hilog';

import systemDateTime from '@ohos.systemDateTime';

@Concurrent
export async function CalgaryfflateTaskAll(inputData: Uint8Array): Promise<PerformanceResults> {
    const results: PerformanceResults = {
        deflate: { time: 0, ratio: 0 },
        gzip: { time: 0, ratio: 0 },
        zlib: { time: 0 , ratio: 0 },
        inflate: { time: 0 },
        ungzip: { time: 0 },
        unzlib: { time: 0 }
    }

    // 测试 deflate
    const deflateStart = systemDateTime.getTime(true)
    const deflated = deflateSync(inputData)
    results.deflate.time = systemDateTime.getTime(true) - deflateStart
    results.deflate.ratio = (deflated.length / inputData.length) * 100

    // 测试 inflateRaw
    const inflateRawStart = systemDateTime.getTime(true)
    inflateSync(deflated)
    results.inflate.time = systemDateTime.getTime(true) - inflateRawStart


    // 测试 gzip
    const gzipStart = systemDateTime.getTime(true)
    const gzipped = gzipSync(inputData)
    results.gzip.time = systemDateTime.getTime(true) - gzipStart
    results.gzip.ratio = (gzipped.length / inputData.length) * 100

    // // 测试 ungzip
    const ungzipStart = systemDateTime.getTime(true)
    gunzipSync(gzipped)
    results.ungzip.time = systemDateTime.getTime(true) - ungzipStart


    // 测试 zlib
    const zlibStart = systemDateTime.getTime(true)
    const zlibed = zlibSync(inputData)
    results.zlib.time = systemDateTime.getTime(true) - zlibStart
    results.zlib.ratio = (deflated.length / inputData.length) * 100

    const unzlibStart = systemDateTime.getTime(true)
    unzlibSync(zlibed)
    results.unzlib.time = systemDateTime.getTime(true) - unzlibStart

    return results
}

@Concurrent
export async function CalgarypakoHybirdBenchTestTask(inputData: Uint8Array): Promise<PerformanceResults> {
    const results: PerformanceResults = {
        deflate: { time: 0, ratio: 0 },
        gzip: { time: 0, ratio: 0 },
        zlib: { time: 0 , ratio: 0 },
        inflate: { time: 0 },
        ungzip: { time: 0 },
        unzlib: { time: 0 }
    }
    hilog.error(123, 'lyq', "[CalgarypakoHybirdBenchTestTask]----------------00--inputData.length = " + inputData.length)

    // 测试 deflate
    const deflateStart = systemDateTime.getTime(true)
    const deflated = zlib4cj.deflate(inputData)
    results.deflate.time = systemDateTime.getTime(true) - deflateStart
    hilog.error(123, 'lyq', "[CalgarypakoHybirdBenchTestTask]----------------01--inputData.length = " + inputData.length)
    results.deflate.ratio = (deflated.length / inputData.length) * 100

    // 测试 inflateRaw
    const inflateRawStart = systemDateTime.getTime(true)
    zlib4cj.inflate(deflated)
    results.inflate.time = systemDateTime.getTime(true) - inflateRawStart
    hilog.error(123, 'lyq', "[CalgarypakoHybirdBenchTestTask]----------------02--inputData.length = " + inputData.length)


    // 测试 gzip
    const gzipStart = systemDateTime.getTime(true)
    const gzipped = zlib4cj.gzip(inputData)
    results.gzip.time = systemDateTime.getTime(true) - gzipStart
    results.gzip.ratio = (gzipped.length / inputData.length) * 100
    hilog.error(123, 'lyq', "[CalgarypakoHybirdBenchTestTask]----------------03--inputData.length = " + inputData.length)

    // // 测试 ungzip
    const ungzipStart = systemDateTime.getTime(true)
    zlib4cj.ungzip(gzipped)
    results.ungzip.time = systemDateTime.getTime(true) - ungzipStart
    hilog.error(123, 'lyq', "[CalgarypakoHybirdBenchTestTask]----------------04--inputData.length = " + inputData.length)


    // 测试 zlib
    const zlibStart = systemDateTime.getTime(true)
    const zlibed = zlib4cj.deflateRaw(inputData)
    results.zlib.time = systemDateTime.getTime(true) - zlibStart
    results.zlib.ratio = (deflated.length / inputData.length) * 100
    hilog.error(123, 'lyq', "[CalgarypakoHybirdBenchTestTask]----------------05--inputData.length = " + inputData.length)

    const unzlibStart = systemDateTime.getTime(true)
    zlib4cj.inflateRaw(zlibed)
    results.unzlib.time = systemDateTime.getTime(true) - unzlibStart
    hilog.error(123, 'lyq', "[CalgarypakoHybirdBenchTestTask]----------------06--inputData.length = " + inputData.length)
    return results
}

@Concurrent
export async function CalgarypakoPerformanceTestTask(inputData: Uint8Array): Promise<PerformanceResults> {
    const results: PerformanceResults = {
        deflate: { time: 0, ratio: 0 },
        gzip: { time: 0, ratio: 0 },
        zlib: { time: 0 , ratio: 0 },
        inflate: { time: 0 },
        ungzip: { time: 0 },
        unzlib: { time: 0 }
    }

    // 测试 deflate
    const deflateStart = systemDateTime.getTime(true)
    const deflated = pako.deflate(inputData)
    results.deflate.time = systemDateTime.getTime(true) - deflateStart
    results.deflate.ratio = (deflated.length / inputData.length) * 100

    // 测试 inflateRaw
    const inflateRawStart = systemDateTime.getTime(true)
    pako.inflate(deflated)
    results.inflate.time = systemDateTime.getTime(true) - inflateRawStart


    // 测试 gzip
    const gzipStart = systemDateTime.getTime(true)
    const gzipped = pako.gzip(inputData)
    results.gzip.time = systemDateTime.getTime(true) - gzipStart
    results.gzip.ratio = (gzipped.length / inputData.length) * 100

    // // 测试 ungzip
    const ungzipStart = systemDateTime.getTime(true)
    pako.ungzip(gzipped)
    results.ungzip.time = systemDateTime.getTime(true) - ungzipStart


    // 测试 zlib
    const zlibStart = systemDateTime.getTime(true)
    const zlibed = pako.deflateRaw(inputData)
    results.zlib.time = systemDateTime.getTime(true) - zlibStart
    results.zlib.ratio = (deflated.length / inputData.length) * 100

    const unzlibStart = systemDateTime.getTime(true)
    pako.inflateRaw(zlibed)
    results.unzlib.time = systemDateTime.getTime(true) - unzlibStart
    return results
}

