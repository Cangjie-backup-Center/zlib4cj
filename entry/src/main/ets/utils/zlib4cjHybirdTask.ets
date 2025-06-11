// 将任务函数定义为独立的函数
import { PerformanceResults, PerformanceResultsLP } from './TaskUtil'
import  "@ohos.util"

import { DeflaterOutputStream4cj, GzipOutputStream4cj, ZlibOutputStream4cj } from 'library';
import { DeflaterInputStream4cj, GzipInputStream4cj, ZlibInputStream4cj } from 'library';
import { InflaterOutputStream4cj, UnGzipOutputStream4cj, UnZlibOutputStream4cj } from 'library';
import { InflaterInputStream4cj, UnGzipInputStream4cj, UnZlibInputStream4cj } from 'library';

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
export async function DeflaterOutputStreamTestTask(inputData: Uint8Array): Promise<CompressResultLP> {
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
  //const deflated = zlib4cj.deflateRaw(inputData)
  let gcj = new DeflaterOutputStream4cj();
  gcj.push(inputData)
  gcj.onEnd(1)

  results.deflate.time = Date.now() - deflateStart
  results.deflate.ratio = (gcj.result.length / inputData.length) * 100

  return {
    results,
    compressedData: gcj.result
  }
}

@Concurrent
export async function GzipOutputStreamTestTask(inputData: Uint8Array): Promise<CompressResultLP> {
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
  let gcj = new GzipOutputStream4cj();
  gcj.push(inputData)
  gcj.onEnd(1)

  results.gzip.time = Date.now() - deflateStart
  results.gzip.ratio = (gcj.result.length / inputData.length) * 100

  return {
    results,
    compressedData: gcj.result
  }
}

@Concurrent
export async function ZlibOutputStreamTestTask(inputData: Uint8Array): Promise<CompressResultLP> {
  const results: PerformanceResultsLP = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 , ratio: 0 },
    ungzip: { time: 0 , ratio: 0 },
    unzlib: { time: 0 , ratio: 0 }
  }

  const deflateStart = Date.now()
  let gcj = new ZlibOutputStream4cj();
  gcj.push(inputData)
  gcj.onEnd(1)

  results.zlib.time = Date.now() - deflateStart
  results.zlib.ratio = (gcj.result.length / inputData.length) * 100

  return {
    results,
    compressedData: gcj.result
  }
}


@Concurrent
export async function DeflaterInputStreamTestTask(inputData: Uint8Array): Promise<CompressResultLP> {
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
  let gcj = new DeflaterInputStream4cj(inputData);
  let data2 = gcj.pushOnce();

  gcj.onEnd(1)

  results.deflate.time = Date.now() - deflateStart
  results.deflate.ratio = (data2.byteLength / inputData.length) * 100

  return {
    results,
    compressedData: data2
  }
}

@Concurrent
export async function GzipInputStreamTestTask(inputData: Uint8Array): Promise<CompressResultLP> {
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
  let gcj = new GzipInputStream4cj(inputData);
  let data2 = gcj.pushOnce();

  gcj.onEnd(1)

  results.gzip.time = Date.now() - deflateStart
  results.gzip.ratio = (data2.byteLength / inputData.length) * 100

  return {
    results,
    compressedData: data2
  }
}

@Concurrent
export async function ZlibInputStreamTestTask(inputData: Uint8Array): Promise<CompressResultLP> {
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
  let gcj = new ZlibInputStream4cj(inputData);
  let data2 = gcj.pushOnce();

  gcj.onEnd(1)

  results.zlib.time = Date.now() - deflateStart
  results.zlib.ratio = (data2.byteLength / inputData.length) * 100

  return {
    results,
    compressedData: data2
  }
}

//------------------------------------------------------------------------------------------------------
//------------------------------------------------------------------------------------------------------
//------------------------------------------------------------------------------------------------------

@Concurrent
export async function InflaterOutputStreamTestTask(inputData: Uint8Array): Promise<PerformanceResultsLP> {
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
  let gcj = new InflaterOutputStream4cj();
  gcj.push(inputData)
  gcj.onEnd(1)

  results.inflate.time = Date.now() - deflateStart
  //results.inflate.ratio = (gcj.result.length / inputData.length) * 100
  results.inflate.ratio = gcj.result.byteLength

  return results
}

@Concurrent
export async function UnGzipOutputStreamTestTask(inputData: Uint8Array): Promise<PerformanceResultsLP> {
  const results: PerformanceResultsLP = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 , ratio: 0 },
    ungzip: { time: 0 , ratio: 0 },
    unzlib: { time: 0 , ratio: 0 }
  }

  const deflateStart = Date.now()
  let gcj = new UnGzipOutputStream4cj();
  gcj.push(inputData)
  gcj.onEnd(1)

  results.ungzip.time = Date.now() - deflateStart
  //results.ungzip.ratio = (gcj.result.length / inputData.length) * 100
  results.ungzip.ratio = gcj.result.byteLength

  return results
}

@Concurrent
export async function UnZlibOutputStreamTestTask(inputData: Uint8Array): Promise<PerformanceResultsLP> {
  const results: PerformanceResultsLP = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 , ratio: 0 },
    ungzip: { time: 0 , ratio: 0 },
    unzlib: { time: 0 , ratio: 0 }
  }

  const deflateStart = Date.now()
  let gcj = new UnZlibOutputStream4cj();
  gcj.push(inputData)
  gcj.onEnd(1)

  results.unzlib.time = Date.now() - deflateStart
  //results.unzlib.ratio = (gcj.result.length / inputData.length) * 100
  results.unzlib.ratio = gcj.result.byteLength

  return results
}


@Concurrent
export async function InflaterInputStreamTestTask(inputData: Uint8Array): Promise<PerformanceResultsLP> {
  const results: PerformanceResultsLP = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 , ratio: 0 },
    ungzip: { time: 0 , ratio: 0 },
    unzlib: { time: 0 , ratio: 0 }
  }

  const deflateStart = Date.now()
  let gcj = new InflaterInputStream4cj(inputData);
  let data2 = gcj.pushOnce();

  gcj.onEnd(1)

  results.inflate.time = Date.now() - deflateStart
  //results.inflate.ratio = (data2.byteLength / inputData.length) * 100
  results.inflate.ratio = data2.byteLength

  return results
}

@Concurrent
export async function UnGzipInputStreamTestTask(inputData: Uint8Array): Promise<PerformanceResultsLP> {
  const results: PerformanceResultsLP = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 , ratio: 0 },
    ungzip: { time: 0 , ratio: 0 },
    unzlib: { time: 0 , ratio: 0 }
  }

  const deflateStart = Date.now()
  let gcj = new UnGzipInputStream4cj(inputData);
  let data2 = gcj.pushOnce();

  gcj.onEnd(1)

  results.ungzip.time = Date.now() - deflateStart
  //results.ungzip.ratio = (data2.byteLength / inputData.length) * 100
  results.ungzip.ratio = data2.byteLength

  return results
}

@Concurrent
export async function UnZlibInputStreamTestTask(inputData: Uint8Array): Promise<PerformanceResultsLP> {
  const results: PerformanceResultsLP = {
    deflate: { time: 0, ratio: 0 },
    gzip: { time: 0, ratio: 0 },
    zlib: { time: 0 , ratio: 0 },
    inflate: { time: 0 , ratio: 0 },
    ungzip: { time: 0 , ratio: 0 },
    unzlib: { time: 0 , ratio: 0 }
  }

  const deflateStart = Date.now()
  let gcj = new UnZlibInputStream4cj(inputData);
  let data2 = gcj.pushOnce();

  gcj.onEnd(1)

  results.unzlib.time = Date.now() - deflateStart
  //results.unzlib.ratio = (data2.byteLength / inputData.length) * 100
  results.unzlib.ratio = data2.byteLength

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

