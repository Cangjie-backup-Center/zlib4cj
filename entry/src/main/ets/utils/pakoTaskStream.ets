// 将任务函数定义为独立的函数
import { PerformanceResults } from './TaskUtil'
import  "@ohos.util"
import pako from 'pako'
import { GlobalContext } from '../entryability/GlobalContext';
import { fileIo as fs } from '@kit.CoreFileKit';
import { buffer, util } from '@kit.ArkTS';
import hilog from '@ohos.hilog';

interface CompressResult {
  results: PerformanceResults;
  compressedData: Uint8Array;
}

@Concurrent
export async function WriteCompressFile(context: Context, fileName: string, compressedData: Uint8Array): Promise<boolean> {
  // let  context = GlobalContext.getContext().getObject("context") as Context
  console.error("compressedData===" + compressedData.length / 1024)
  let data = context.filesDir
  if (fs.accessSync(data + '/' + fileName)) {
    console.error(`删除压缩文件名: ` + fileName);
    fs.unlinkSync(data + '/' + fileName)
  }
  let writer = fs.openSync(data + '/' + fileName, fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE);
  console.error(`压缩文件名: ` + fileName);
  // console.error(`压缩文件数据: ` + compressedData);

  fs.writeSync(writer.fd, compressedData.buffer);// buffer.from(data.buffer).toString();
  fs.closeSync(writer);
  console.error("已完成");
  return true;
}

// "/data/storage/el2/base/files
@Concurrent
export async function CopyRawFilesTask(fileName: string, context: Context, context2: Context): Promise<boolean> {
  // let context: Context = GlobalContext.getContext().getObject("context") as Context
  let data = context.filesDir
  let data2 = context.tempDir
  console.error("data + '/' + fileName==" + data + '/' + fileName)
  console.error("data2 + '/' + fileName==" + data2 + '/' + fileName)
  if (fs.accessSync(data + '/' + fileName)) {
    console.error(`读取文件名, 已存在: ` + fileName);
    return true
  }
  let writer = fs.openSync(data + '/' + fileName, fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE);

  let result: string = ''
  console.error(`读取文件名: ` + fileName);
  try {
    const fileDescriptor = context2.resourceManager.getRawFdSync(fileName);
    console.log("文件大小：", fileDescriptor.length);
    let data : Uint8Array =  context2.resourceManager.getRawFileContentSync(fileName)
    result = buffer.from(data.buffer).toString();
  }catch (error) {
    console.error(`读取文件失败, error code: `);
  }

  fs.writeSync(writer.fd, result);
  fs.closeSync(writer);
  console.info("成功写入");
  return true
}

function readRawFile(fileName: string, context: Context): Uint8Array {
  return context.resourceManager.getRawFileContentSync(fileName)  // 建议使用这种方式

}

@Concurrent
export async function pakoDeflateTestTask(inputData: Uint8Array): Promise<CompressResult> {
  const results: PerformanceResults = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 },
    ungzip: { time: 0 },
    unzlib: { time: 0 }
  }
  hilog.error(123, 'lyq', "[pakoDeflateTestTask-压缩]------------------inputData.length = " + inputData.length)

  // 测试 deflate
  const deflateStart = Date.now()
  //const deflated = pako.deflate(inputData)

  //let deflateOptions:pako.DeflateOptions = { level: 6, windowBits: -15, raw: true, gzip: false }; // raw = true  =>   生成deflate格式 (不带 zlib 头)   // raw = false  =>   生成zlib格式\
  let deflateOptions:pako.DeflateOptions = { level: 6, raw: true };
  const deflate: pako.Deflate = new pako.Deflate(deflateOptions);
  let start = 0;
  let end = 0;
  while (end < inputData.length) {
    end += 1024;
    if (end >= inputData.length) {
      end = inputData.length;
      deflate.push(inputData.slice(start, end), true)
    } else {
      deflate.push(inputData.slice(start, end), false)
    }
    start = end
  }
  //deflate.onEnd(1)
  let deflateArray: Uint8Array  = new Uint8Array(deflate.result)

  results.deflate.time = Date.now() - deflateStart
  results.deflate.ratio = (deflateArray.length / inputData.length) * 100

  hilog.error(123, 'lyq', "[pakoDeflateTestTask-压缩]------------------deflateArray.length = " + deflateArray.length)

  return {
    results,
    compressedData: deflateArray
  }
}

@Concurrent
export async function pakoInflateTestTask(inputData: Uint8Array): Promise<PerformanceResults> {
  const results: PerformanceResults = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 },
    ungzip: { time: 0 },
    unzlib: { time: 0 }
  }

  // 测试 inflateRaw
  const inflateRawStart = Date.now()
  //pako.inflate(inputData)


  let deflateOptions:pako.InflateOptions = { windowBits: -15, raw: true };  // raw = true  =>   生成deflate格式 (不带 zlib 头)   // raw = false  =>   生成zlib格式
  const inflate: pako.Inflate = new pako.Inflate(deflateOptions);
  let start = 0;
  let end = 0;
  while (end < inputData.length) {
    end += 1024;
    if (end >= inputData.length) {
      end = inputData.length;
      inflate.push(inputData.slice(start, end), true)
    } else {
      inflate.push(inputData.slice(start, end), false)
    }
    start = end
  }
  inflate.onEnd(1)
  let deflateArray: Uint8Array | string = inflate.result
  results.inflate.time = Date.now() - inflateRawStart

  hilog.error(123, 'lyq', "[pakoInflateTestTask-解压缩]------------------inputData.length = " + inputData.length)
  hilog.error(123, 'lyq', "[pakoInflateTestTask-解压缩]------------------deflateArray.length = " + deflateArray.length)

  return results
}

@Concurrent
export async function pakoGzipTestTask(inputData: Uint8Array): Promise<CompressResult> {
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
  //const gzipped = pako.gzip(inputData)


  let deflateOptions:pako.DeflateOptions = { level: 6, windowBits: 31, gzip: true };
  const gzipped: pako.Deflate = new pako.Deflate(deflateOptions);
  let start = 0;
  let end = 0;
  while (end < inputData.length) {
    end += 1024;
    if (end >= inputData.length) {
      end = inputData.length;
      gzipped.push(inputData.slice(start, end), true)
    } else {
      gzipped.push(inputData.slice(start, end), false)
    }
    start = end
  }
  gzipped.onEnd(1)
  let gzipArray: Uint8Array | undefined = gzipped.result

  results.gzip.time = Date.now() - gzipStart
  results.gzip.ratio = (gzipArray.length / inputData.length) * 100


  hilog.error(123, 'lyq', "[pakoGzipTestTask-压缩]------------------inputData.length = " + inputData.length)
  hilog.error(123, 'lyq', "[pakoGzipTestTask-压缩]------------------gzipArray.length = " + gzipArray.length)


  return {
    results,
    compressedData: gzipArray
  }
}

@Concurrent
export async function pakoUnGzipTestTask(inputData: Uint8Array): Promise<PerformanceResults> {
  const results: PerformanceResults = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 },
    ungzip: { time: 0 },
    unzlib: { time: 0 }
  }
  // // 测试 ungzip
  const ungzipStart = Date.now()
  //pako.ungzip(inputData)


  let deflateOptions:pako.InflateOptions = { raw: false, windowBits: 31 };  // raw = true  =>   生成deflate格式 (不带 zlib 头)   // raw = false  =>   生成zlib格式
  const inflate: pako.Inflate = new pako.Inflate(deflateOptions);
  let start = 0;
  let end = 0;
  while (end < inputData.length) {
    end += 1024;
    if (end >= inputData.length) {
      end = inputData.length;
      inflate.push(inputData.slice(start, end), true)
    } else {
      inflate.push(inputData.slice(start, end), false)
    }
    start = end
  }
  inflate.onEnd(1)
  let inflateArray: Uint8Array | string = inflate.result

  results.ungzip.time = Date.now() - ungzipStart

  hilog.error(123, 'lyq', "[pakoUnGzipTestTask-解压缩]------------------inputData.length = " + inputData.length)
  hilog.error(123, 'lyq', "[pakoUnGzipTestTask-解压缩]------------------inflateArray.length = " + inflateArray.length)


  return results
}

@Concurrent
export async function pakoZlibTestTask(inputData: Uint8Array): Promise<CompressResult> {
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
  //const zlibed = pako.deflateRaw(inputData)


  let deflateOptions:pako.DeflateOptions = { level: 6, windowBits: 15, raw: false, gzip: false }; // raw = true  =>   生成deflate格式 (不带 zlib 头)   // raw = false  =>   生成zlib格式
  const deflate: pako.Deflate = new pako.Deflate(deflateOptions);
  let start = 0;
  let end = 0;
  while (end < inputData.length) {
    end += 1024;
    if (end >= inputData.length) {
      end = inputData.length;
      deflate.push(inputData.slice(start, end), true)
    } else {
      deflate.push(inputData.slice(start, end), false)
    }
    start = end
  }
  deflate.onEnd(1)
  let zlibedArray: Uint8Array | undefined = deflate.result

  results.zlib.time = Date.now() - zlibStart
  results.zlib.ratio = (zlibedArray.length / inputData.length) * 100

  hilog.error(123, 'lyq', "[pakoZlibTestTask-压缩]------------------inputData.length = " + inputData.length)
  hilog.error(123, 'lyq', "[pakoZlibTestTask-压缩]------------------zlibedArray.length = " + zlibedArray.length)

  return {
    results,
    compressedData: zlibedArray
  }
}

@Concurrent
export async function pakoUnZlibTestTask(inputData: Uint8Array): Promise<PerformanceResults> {
  const results: PerformanceResults = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 },
    ungzip: { time: 0 },
    unzlib: { time: 0 }
  }
  const unzlibStart = Date.now()
  //pako.inflateRaw(inputData)

  let deflateOptions:pako.InflateOptions = { windowBits: 15, raw: false };  // raw = true  =>   生成deflate格式 (不带 zlib 头)   // raw = false  =>   生成zlib格式
  const unzlib: pako.Inflate = new pako.Inflate(deflateOptions);
  let start = 0;
  let end = 0;
  while (end < inputData.length) {
    end += 1024;
    if (end >= inputData.length) {
      end = inputData.length;
      unzlib.push(inputData.slice(start, end), true)
    } else {
      unzlib.push(inputData.slice(start, end), false)
    }
    start = end
  }
  unzlib.onEnd(1)
  let unzlibArray: Uint8Array | string = unzlib.result

  results.unzlib.time = Date.now() - unzlibStart

  hilog.error(123, 'lyq', "[pakoUnZlibTestTask-解压缩]------------------inputData.length = " + inputData.length)
  hilog.error(123, 'lyq', "[pakoUnZlibTestTask-解压缩]------------------unzlibArray.length = " + unzlibArray.length)

  return results
}

@Concurrent
export async function pakoPerformanceTestTask(inputData: Uint8Array): Promise<PerformanceResults> {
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
  const deflated = pako.deflate(inputData)
  results.deflate.time = Date.now() - deflateStart
  results.deflate.ratio = (deflated.length / inputData.length) * 100

  // 测试 inflateRaw
  const inflateRawStart = Date.now()
  pako.inflate(deflated)
  results.inflate.time = Date.now() - inflateRawStart


  // 测试 gzip
  const gzipStart = Date.now()
  const gzipped = pako.gzip(inputData)
  results.gzip.time = Date.now() - gzipStart
  results.gzip.ratio = (gzipped.length / inputData.length) * 100

  // // 测试 ungzip
  const ungzipStart = Date.now()
  pako.ungzip(gzipped)
  results.ungzip.time = Date.now() - ungzipStart


  // 测试 zlib
  const zlibStart = Date.now()
  const zlibed = pako.deflateRaw(inputData)
  results.zlib.time = Date.now() - zlibStart
  results.zlib.ratio = (deflated.length / inputData.length) * 100

  const unzlibStart = Date.now()
  pako.inflateRaw(zlibed)
  results.unzlib.time = Date.now() - unzlibStart
  return results
}