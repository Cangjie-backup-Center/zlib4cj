import { requireCJLib } from "libark_interop_loader.so";
import { fileIo } from '@kit.CoreFileKit';
import {
    CustomLib,
    FastGzipOuputStreamToArkts,
    FastUnGzipOuputStreamToArkts,
    SlowGzipOuputStreamToArkts,
    SlowUnGzipOuputStreamToArkts
} from "./pako_cj_ark";

import hilog from "@ohos.hilog";

const global_cjLib = requireCJLib("libzlib4cj.so") as CustomLib
const CJ_ARRAY_SIZE_COMPRESS = 4096;
const CJ_ARRAY_SIZE_UNCOMPRESS = 2048;
const prefixPath = "/data/storage/el2/base/haps/entry/temp/"

namespace zlib4cj {

    // 可以感知解压过程中数据的类, 此类使用性能较慢
    export class SlowGzipStream4cj {
        cj_ptr: SlowGzipOuputStreamToArkts
        err: number;
        msg: string;
        result: Uint8Array
        resultArr: Uint8Array[]

        public constructor(level: number) {
            this.cj_ptr = new global_cjLib.SlowGzipOuputStreamToArkts(level)
            this.err = 0
            this.msg = ''
            this.result = new Uint8Array;
            this.resultArr = []
        }

        mergeArrayBuffers(): void {
            let total_size = 0

            for (let index = 0; index < this.resultArr.length; index++) {
                total_size += this.resultArr[index].byteLength;
            }
            this.result = new Uint8Array(total_size);
            let off = 0
            for (let index = 0; index < this.resultArr.length; index++) {
                for (let i = 0; i < this.resultArr[index].byteLength; i++, off++) {
                    this.result[off] = this.resultArr[index][i]
                }
            }
        }

        public onData(chunk: Uint8Array): void {
            this.push(chunk)
        }

        public getAll(): Uint8Array {
            return new Uint8Array(this.cj_ptr.getOutputAllBytes());
        }

        public onEnd(status: number): void {
            this.cj_ptr.flush()
            while (true) {
                let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                if (temp.byteLength > 0) {
                    this.resultArr.push(new Uint8Array(temp).slice())
                } else {
                    if (this.cj_ptr.getRemainLength() <= 0) {
                        break
                    }
                }
            }
            this.cj_ptr.close()
            while (true) {
                let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                if (temp.byteLength > 0) {
                    this.resultArr.push(new Uint8Array(temp).slice())
                } else {
                    if (this.cj_ptr.getRemainLength() <= 0) {
                        break
                    }
                }
            }
            this.mergeArrayBuffers()
            this.resultArr = []
            this.cj_ptr.clear()
        }

        public push(data: Uint8Array): boolean {
            try {
                if (data.byteLength > CJ_ARRAY_SIZE_COMPRESS) {
                    let off = 0
                    let end = 0
                    while (off < data.byteLength) {
                        end = CJ_ARRAY_SIZE_COMPRESS + off
                        end = end > data.byteLength ? data.byteLength : end
                        this.cj_ptr.write(data.slice(off, end))
                        off = end
                        while (true) {
                            let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                            if (temp.byteLength > 0) {
                                this.resultArr.push(new Uint8Array(temp).slice())
                            } else {
                                if (this.cj_ptr.getRemainLength() <= 0) {
                                    break
                                }
                            }
                        }
                    }
                } else {
                    this.cj_ptr.write(data)
                    while (true) {
                        let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                        if (temp.byteLength > 0) {
                            this.resultArr.push(new Uint8Array(temp).slice())
                        } else {
                            if (this.cj_ptr.getRemainLength() <= 0) {
                                break
                            }
                        }
                    }
                }
            } catch (e) {
                return false
            }
            return true
        }
    }

    // 可以感知解压过程中数据的类, 此类使用性能较慢
    export class SlowUnGzipStream4cj {
        cj_ptr: SlowUnGzipOuputStreamToArkts
        err: number;
        msg: string;
        result: Uint8Array
        resultArr: Uint8Array[]

        public constructor() {
            this.cj_ptr = new global_cjLib.SlowUnGzipOuputStreamToArkts()
            this.err = 0
            this.msg = ''
            this.result = new Uint8Array;
            this.resultArr = []
        }

        mergeArrayBuffers(): void {
            let total_size = 0

            for (let index = 0; index < this.resultArr.length; index++) {
                total_size += this.resultArr[index].byteLength;
            }
            this.result = new Uint8Array(total_size);
            let off = 0
            for (let index = 0; index < this.resultArr.length; index++) {
                for (let i = 0; i < this.resultArr[index].byteLength; i++, off++) {
                    this.result[off] = this.resultArr[index][i]
                }
            }
        }

        public onData(chunk: Uint8Array): void {
            this.push(chunk)
        }

        public getAll(): Uint8Array {
            return new Uint8Array(this.cj_ptr.getOutputAllBytes());
        }

        public onEnd(status: number): void {
            this.cj_ptr.flush()
            while (true) {
                let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                if (temp.byteLength > 0) {
                    this.resultArr.push(new Uint8Array(temp).slice())
                } else {
                    if (this.cj_ptr.getRemainLength() <= 0) {
                        break
                    }
                }
            }
            this.cj_ptr.close()
            while (true) {
                let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                if (temp.byteLength > 0) {
                    this.resultArr.push(new Uint8Array(temp).slice())
                } else {
                    if (this.cj_ptr.getRemainLength() <= 0) {
                        break
                    }
                }
            }
            this.mergeArrayBuffers()
            this.resultArr = []
            this.cj_ptr.clear()
        }

        public push(data: Uint8Array): boolean {
            try {
                if (data.byteLength > CJ_ARRAY_SIZE_UNCOMPRESS) {
                    let off = 0
                    let end = 0
                    while (off < data.byteLength) {
                        end = CJ_ARRAY_SIZE_UNCOMPRESS + off
                        end = end > data.byteLength ? data.byteLength : end
                        this.cj_ptr.write(data.slice(off, end))
                        off = end
                        while (true) {
                            let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                            if (temp.byteLength > 0) {
                                this.resultArr.push(new Uint8Array(temp).slice())
                            } else {
                                if (this.cj_ptr.getRemainLength() <= 0) {
                                    break
                                }
                            }
                        }
                    }
                } else {
                    this.cj_ptr.write(data)
                    while (true) {
                        let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                        if (temp.byteLength > 0) {
                            this.resultArr.push(new Uint8Array(temp).slice())
                        } else {
                            if (this.cj_ptr.getRemainLength() <= 0) {
                                break
                            }
                        }
                    }
                }
            } catch (e) {
                return false
            }
            return true
        }
    }

    // 无法感知数据流的类, 此类使用性能较快
    export class FastGzipStream4cj {
        cj_ptr: FastGzipOuputStreamToArkts
        writer: fileIo.File
        result: Uint8Array
        inputStr: string
        outStr: string
        public constructor(level: number) {
            this.cj_ptr = new global_cjLib.FastGzipOuputStreamToArkts(level)
            let name = this.cj_ptr.getRandomString()
            this.inputStr = prefixPath + name
            this.outStr = prefixPath + name + ".gzip"
            this.writer = fileIo.openSync(this.inputStr,
                fileIo.OpenMode.READ_WRITE | fileIo.OpenMode.CREATE);
            this.result = new Uint8Array;
        }

        public onData(chunk: Uint8Array): void {
            this.push(chunk)
        }

        readFileToBuffer(filePath: string): ArrayBuffer {
            const file = fileIo.openSync(filePath, fileIo.OpenMode.READ_ONLY);
            const size = fileIo.statSync(filePath).size;
            const buffer = new ArrayBuffer(size);
            fileIo.readSync(file.fd, buffer);
            fileIo.closeSync(file.fd);
            return buffer;
        }

        public onEnd(status: number): void {
            fileIo.closeSync(this.writer.fd);
            this.cj_ptr.doCompress()
            let buffer: ArrayBuffer = this.readFileToBuffer(this.outStr);
            this.cj_ptr.finish()
            this.result = new Uint8Array(buffer)
        }

        public push(data: Uint8Array): boolean {
            fileIo.writeSync(this.writer.fd, data.buffer); // buffer.from(data.buffer).toString();
            return false
        }
    }

    // 无法感知数据流的类, 此类使用性能较快
    export class FastUnGzipStream4cj {
        cj_ptr: FastUnGzipOuputStreamToArkts
        writer: fileIo.File
        result: Uint8Array
        inputStr: string
        outStr: string


        public constructor() {
            this.cj_ptr = new global_cjLib.FastUnGzipOuputStreamToArkts()
            let name = this.cj_ptr.getRandomString()
            // this.inputStr = "/data/storage/el2/base/haps/entry/temp/${this.name}.temp"
            // this.outStr = "/data/storage/el2/base/haps/entry/temp/${this.name}"

            this.inputStr = prefixPath + name + ".temp"
            this.outStr = prefixPath + name
            this.writer = fileIo.openSync(this.inputStr,
            fileIo.OpenMode.READ_WRITE | fileIo.OpenMode.CREATE);
            this.result = new Uint8Array;

        }

        public onData(chunk: Uint8Array): void {
            this.push(chunk)
        }

        readFileToBuffer(filePath: string): ArrayBuffer {
            const file = fileIo.openSync(filePath, fileIo.OpenMode.READ_ONLY);
            const size = fileIo.statSync(filePath).size;
            const buffer = new ArrayBuffer(size);
            fileIo.readSync(file.fd, buffer);
            fileIo.closeSync(file.fd);
            return buffer;
        }

        public onEnd(status: number): void {
            fileIo.closeSync(this.writer.fd);
            this.cj_ptr.doUnCompress()
            let buffer: ArrayBuffer = this.readFileToBuffer(this.outStr);
            this.cj_ptr.finish()
            this.result = new Uint8Array(buffer)
        }

        public push(data: Uint8Array): boolean {
            fileIo.writeSync(this.writer.fd, data.buffer); // buffer.from(data.buffer).toString();
            return false
        }
    }

    export function deflate(data: Uint8Array, level?: number | undefined): Uint8Array {
        return global_cjLib.deflate(data, level);
    }

    export function deflateRaw(data: Uint8Array, level?: number | undefined): Uint8Array {
        return global_cjLib.deflateRaw(data, level);
    }

    export function gzip(data: Uint8Array, level?: number | undefined): Uint8Array {
        let gzipout = new FastGzipStream4cj(level ?? 6);
        gzipout.push(data)
        gzipout.onEnd(0)
        return gzipout.result;
    }

    export function inflate(data: Uint8Array): Uint8Array {
        return global_cjLib.inflate(data)
    }

    export function inflateRaw(data: Uint8Array): Uint8Array {
        return global_cjLib.inflateRaw(data)
    }

    export function ungzip(data: Uint8Array): Uint8Array {
        let ungzipout = new FastUnGzipStream4cj();
        ungzipout.push(data)
        ungzipout.onEnd(0)
        return ungzipout.result;
    }
}

export { zlib4cj };







