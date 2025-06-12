// 将任务函数定义为独立的函数
import { PerformanceResults, PerformanceResultsLP } from './TaskUtil'
import  "@ohos.util"

import { zlib_cj } from '@cangjie-tpc/zlib4cj';

import { fileIo as fs } from '@kit.CoreFileKit';
import { buffer, util } from '@kit.ArkTS';
import { GlobalContext } from '../entryability/GlobalContext';
import hilog from '@ohos.hilog';

interface CompressResult {
  results: PerformanceResults;
  compressedData: Uint8Array;
}

interface CompressResultLP {
  results: PerformanceResultsLP;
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
  console.error("data + '/' + fileName==" + data + '/' + fileName)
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

// @Concurrent
// export async


function readRawFile(fileName: string, context: Context): Uint8Array {
  return context.resourceManager.getRawFileContentSync(fileName)  // 建议使用这种方式

}

@Concurrent
export async function DeflaterOutStreamTestTask(inputData: Uint8Array): Promise<CompressResultLP> {
  const results: PerformanceResultsLP = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 , ratio: 0 },
    ungzip: { time: 0 , ratio: 0 },
    unzlib: { time: 0 , ratio: 0 }
  }

  const deflateStart = Date.now()
  const deflated = zlib_cj.deflaterOut(inputData)

  results.deflate.time = Date.now() - deflateStart
  results.deflate.ratio = (deflated.length / inputData.length) * 100

  return {
    results,
    compressedData: deflated
  }
}

@Concurrent
export async function GzipOutStreamTestTask(inputData: Uint8Array): Promise<CompressResultLP> {
  const results: PerformanceResultsLP = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 , ratio: 0 },
    ungzip: { time: 0 , ratio: 0 },
    unzlib: { time: 0 , ratio: 0 }
  }

  // 测试 DEFLATEInputStream
  const deflateStart = Date.now()
  const gcj = zlib_cj.gzipOut(inputData)

  results.gzip.time = Date.now() - deflateStart
  results.gzip.ratio = (gcj.length / inputData.length) * 100

  return {
    results,
    compressedData: gcj
  }
}

@Concurrent
export async function ZlibOutStreamTestTask(inputData: Uint8Array): Promise<CompressResultLP> {
  const results: PerformanceResultsLP = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 , ratio: 0 },
    ungzip: { time: 0 , ratio: 0 },
    unzlib: { time: 0 , ratio: 0 }
  }

  const deflateStart = Date.now()
  const gcj = zlib_cj.zlibOut(inputData);

  results.zlib.time = Date.now() - deflateStart
  results.zlib.ratio = (gcj.length / inputData.length) * 100

  return {
    results,
    compressedData: gcj
  }
}


@Concurrent
export async function DeflaterInStreamTestTask(inputData: Uint8Array): Promise<CompressResultLP> {
  const results: PerformanceResultsLP = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 , ratio: 0 },
    ungzip: { time: 0 , ratio: 0 },
    unzlib: { time: 0 , ratio: 0 }
  }

  const deflateStart = Date.now()
  const data2 = zlib_cj.deflaterIn(inputData);

  results.deflate.time = Date.now() - deflateStart
  results.deflate.ratio = (data2.length / inputData.length) * 100

  return {
    results,
    compressedData: data2
  }
}

@Concurrent
export async function GzipInStreamTestTask(inputData: Uint8Array): Promise<CompressResultLP> {
  const results: PerformanceResultsLP = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 , ratio: 0 },
    ungzip: { time: 0 , ratio: 0 },
    unzlib: { time: 0 , ratio: 0 }
  }

  const deflateStart = Date.now();
  const data2 = zlib_cj.gzipIn(inputData);

  results.gzip.time = Date.now() - deflateStart
  results.gzip.ratio = (data2.length / inputData.length) * 100

  return {
    results,
    compressedData: data2
  }
}

@Concurrent
export async function ZlibInStreamTestTask(inputData: Uint8Array): Promise<CompressResultLP> {
  const results: PerformanceResultsLP = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 , ratio: 0 },
    ungzip: { time: 0 , ratio: 0 },
    unzlib: { time: 0 , ratio: 0 }
  }

  const deflateStart = Date.now()
  const data2 = zlib_cj.zlibIn(inputData);

  results.zlib.time = Date.now() - deflateStart
  results.zlib.ratio = (data2.length / inputData.length) * 100

  return {
    results,
    compressedData: data2
  }
}

//------------------------------------------------------------------------------------------------------
//------------------------------------------------------------------------------------------------------
//------------------------------------------------------------------------------------------------------

@Concurrent
export async function InflaterOutStreamTestTask(inputData: Uint8Array): Promise<PerformanceResultsLP> {
  const results: PerformanceResultsLP = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 , ratio: 0 },
    ungzip: { time: 0 , ratio: 0 },
    unzlib: { time: 0 , ratio: 0 }
  }
  //hilog.error(123, 'lyq', "[InflaterOutStream-解压]------------------inputData.byteLength = " + inputData.byteLength)

  const deflateStart = Date.now()
  const gcj = zlib_cj.inflaterOut(inputData)

  results.inflate.time = Date.now() - deflateStart
  //results.inflate.ratio = (gcj.result.length / inputData.length) * 100
  results.inflate.ratio = gcj.byteLength
  //hilog.error(123, 'lyq', "[InflaterOutStream-解压]------------------gcj.byteLength = " + gcj.byteLength)

  return results
}

@Concurrent
export async function UnGzipOutStreamTestTask(inputData: Uint8Array): Promise<PerformanceResultsLP> {
  const results: PerformanceResultsLP = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 , ratio: 0 },
    ungzip: { time: 0 , ratio: 0 },
    unzlib: { time: 0 , ratio: 0 }
  }
  //hilog.error(123, 'lyq', "[UnGzipOutStreamTestTask-解压]------------------inputData.byteLength = " + inputData.byteLength)

  const deflateStart = Date.now();
  const gcj = zlib_cj.ungzipOut(inputData)

  results.ungzip.time = Date.now() - deflateStart
  //results.ungzip.ratio = (gcj.result.length / inputData.length) * 100
  results.ungzip.ratio = gcj.byteLength
  //hilog.error(123, 'lyq', "[UnGzipOutStreamTestTask-解压]------------------gcj.byteLength = " + gcj.byteLength)

  return results
}

@Concurrent
export async function UnZlibOutStreamTestTask(inputData: Uint8Array): Promise<PerformanceResultsLP> {
  const results: PerformanceResultsLP = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 , ratio: 0 },
    ungzip: { time: 0 , ratio: 0 },
    unzlib: { time: 0 , ratio: 0 }
  }
  //hilog.error(123, 'lyq', "[UnZlibOutStreamTestTask-解压]------------------inputData.byteLength = " + inputData.byteLength)

  const deflateStart = Date.now();
  const gcj = zlib_cj.unzlibOut(inputData);

  results.unzlib.time = Date.now() - deflateStart
  //results.unzlib.ratio = (gcj.result.length / inputData.length) * 100
  results.unzlib.ratio = gcj.byteLength
  //hilog.error(123, 'lyq', "[UnZlibOutStreamTestTask-解压]------------------gcj.byteLength = " + gcj.byteLength)

  return results
}


@Concurrent
export async function InflaterInStreamTestTask(inputData: Uint8Array): Promise<PerformanceResultsLP> {
  const results: PerformanceResultsLP = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 , ratio: 0 },
    ungzip: { time: 0 , ratio: 0 },
    unzlib: { time: 0 , ratio: 0 }
  }
  //hilog.error(123, 'lyq', "[InflaterInStreamTestTask-解压]------------------inputData.byteLength = " + inputData.byteLength)

  const deflateStart = Date.now();
  const gcj = zlib_cj.inflaterIn(inputData);

  results.inflate.time = Date.now() - deflateStart
  //results.inflate.ratio = (data2.length / inputData.length) * 100
  results.inflate.ratio = gcj.byteLength
  //hilog.error(123, 'lyq', "[InflaterInStreamTestTask-解压]------------------gcj.byteLength = " + gcj.byteLength)

  return results
}

@Concurrent
export async function UnGzipInStreamTestTask(inputData: Uint8Array): Promise<PerformanceResultsLP> {
  const results: PerformanceResultsLP = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 , ratio: 0 },
    ungzip: { time: 0 , ratio: 0 },
    unzlib: { time: 0 , ratio: 0 }
  }
  //hilog.error(123, 'lyq', "[UnGzipInStreamTestTask-解压]------------------inputData.byteLength = " + inputData.byteLength)

  const deflateStart = Date.now()
  const gcj = zlib_cj.ungzipIn(inputData);

  results.ungzip.time = Date.now() - deflateStart
  //results.ungzip.ratio = (data2.length / inputData.length) * 100
  results.ungzip.ratio = gcj.byteLength
  //hilog.error(123, 'lyq', "[UnGzipInStreamTestTask-解压]------------------gcj.byteLength = " + gcj.byteLength)

  return results
}

@Concurrent
export async function UnZlibInStreamTestTask(inputData: Uint8Array): Promise<PerformanceResultsLP> {
  const results: PerformanceResultsLP = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 , ratio: 0 },
    ungzip: { time: 0 , ratio: 0 },
    unzlib: { time: 0 , ratio: 0 }
  }
  //hilog.error(123, 'lyq', "[UnZlibInStreamTestTask-解压]------------------inputData.byteLength = " + inputData.byteLength)

  const deflateStart = Date.now();
  const gcj = zlib_cj.unzlibIn(inputData);

  results.unzlib.time = Date.now() - deflateStart
  //results.unzlib.ratio = (data2.length / inputData.length) * 100
  results.unzlib.ratio = gcj.byteLength
  //hilog.error(123, 'lyq', "[UnZlibInStreamTestTask-解压]------------------gcj.byteLength = " + gcj.byteLength)

  return results
}



export function WriteRawFilesTask(fileName: string, arr: Uint8Array, context: Context): boolean {
  // let context: Context = GlobalContext.getContext().getObject("context") as Context
  let data = context.filesDir
  console.error("data + '/' + fileName==" + data + '/' + fileName)
  if (fs.accessSync(data + '/' + fileName)) {
    console.error(`读取文件名, 已存在: ` + fileName);
    return true
  }
  let writer = fs.openSync(data + '/' + fileName, fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE);

  // let result: string = ''
  // console.error(`读取文件名: ` + fileName);
  // try {
  //   result = buffer.from(arr).toString();
  // }catch (error) {
  //   console.error(`读取文件失败, error code: `);
  // }

  fs.writeSync(writer.fd, arr.buffer);
  fs.closeSync(writer);
  console.info("成功写入");
  return true
}

