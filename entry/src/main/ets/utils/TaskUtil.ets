import { fileIo as fs } from '@kit.CoreFileKit'
import util from '@ohos.util'

import common from '@ohos.app.ability.common';
import { buffer } from '@kit.ArkTS';


export const DEFLATE: string = "DEFLATE"

export const INFLATE: string = "INFLATE"

export const GZIP: string = "GZIP"

export const UNGZIP: string = "UNGZIP"

export const ZLIB: string = "ZLIB"

export const UNZLIB: string = "UNZLIB"

//-------------------------------------------------------------
export const DEFLATEInputStream: string = "DEFLATEInputStream"
export const DEFLATEOutputStream: string = "DEFLATEOutputStream"

export const GZIPInputStream: string = "GZIPInputStream"
export const GZIPOutputStream: string = "GZIPOutputStream"

export const ZLIBInputStream: string = "ZLIBInputStream"
export const ZLIBOutputStream: string = "ZLIBOutputStream"

export const INFLATEInputStream: string = "INFLATEInputStream"
export const INFLATEOutputStream: string = "INFLATEOutputStream"

export const UNGZIPInputStream: string = "UNGZIPInputStream"
export const UNGZIPOutputStream: string = "UNGZIPOutputStream"

export const UNZLIBInputStream: string = "UNZLIBInputStream"
export const UNZLIBOutputStream: string = "UNZLIBOutputStream"

// 添加 StringTestResult 接口定义
export interface StringTestResult {
  compressTime: number
  decompressTime: number
  compressionRatio: number
  originalSize: number
  compressedSize: number
}

// 添加接口定义
export interface TestResult {
  time: number
  ratio: number
}

export interface PerformanceResults {
  deflate: TestResult
  zlib: TestResult
  gzip: TestResult
  unzlib: Time
  inflate: Time
  ungzip: Time
}

export interface PerformanceResultsLP {
  deflate: TestResult
  zlib: TestResult
  gzip: TestResult
  unzlib: TestResult
  inflate: TestResult
  ungzip: TestResult
}

export interface Time {
  time: number
}

export interface DataSize {
  size: string
  name: string
}


export interface GzipTestResult {
  compressTime: number
  decompressTime: number
  compressionRatio: number
}

// 生成测试文件的任务

export function generateTestFileTask(filePath: string, buffer: ArrayBuffer) {
  if (fs.accessSync(filePath)) {
    fs.rmdirSync(filePath)
  }
  const writer = fs.openSync(filePath, fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE)
  fs.writeSync(writer.fd, buffer)
  fs.closeSync(writer)
}

// 从资源文件读取数据
export function readRawFileUint8Array(fileName: string): Uint8Array {
  let data: Uint8Array | undefined = undefined;
  try {
    // 获取资源管理器
    const resourceManager = getContext().resourceManager;

    // 检查文件是否存在
    const fileDescriptor = resourceManager.getRawFdSync(fileName);
    console.log("文件大小：", fileDescriptor.length);
    data = resourceManager.getRawFileContentSync(fileName);

  } catch (error) {
    console.error(`读取文件失败, error `);
  }
  return data!;
}

// 从资源文件读取数据
export function readRawFileString(fileName: string): string {
  try {
    // 获取资源管理器
    const resourceManager = getContext().resourceManager;

    // 检查文件是否存在
    const fileDescriptor = resourceManager.getRawFdSync(fileName);
    console.log("文件大小：", fileDescriptor.length);
    let data: Uint8Array = resourceManager.getRawFileContentSync(fileName);
    let result = buffer.from(data.buffer).toString();
    return result;
  } catch (error) {
    console.error(`读取文件失败, error.`);
    return '';
  }
}