import { requireCJLib } from "libark_interop_loader.so";
import { fileIo } from '@kit.CoreFileKit';
import {
    CustomLib,
    FastGzipStreamToArkts,
    FastUnGzipStreamToArkts,
    FastDeflateStreamToArkts,
    FastZlibStreamToArkts,
    FastInflateStreamToArkts,
    FastUnZlibStreamToArkts,
    InflaterOutputStreamToArkts,
    UnGzipOutputStreamToArkts,
    UnZlibOutputStreamToArkts,
    InflaterInputStreamToArkts,
    UnGzipInputStreamToArkts,
    UnZlibInputStreamToArkts,
    FastInflaterOutputStreamToArkts,
    FastUnGzipOutputStreamToArkts,
    FastUnZlibOutputStreamToArkts,
    FastInflaterInputStreamToArkts,
    FastUnGzipInputStreamToArkts,
    DeflaterOutputStreamToArkts,
    GzipOutputStreamToArkts,
    ZlibOutputStreamToArkts,
    DeflaterInputStreamToArkts,
    FastZlibOutputStreamToArkts,
    GzipInputStreamToArkts,
    FastDeflaterInputStreamToArkts,
    FastDeflaterOutputStreamToArkts,
    FastGzipOutputStreamToArkts,
    FastGzipInputStreamToArkts,
    CjStreamToArkts,
    ZlibInputStreamToArkts
} from "./zlib4cj_ark";

const global_cjLib = requireCJLib("libzlib4cj.so") as CustomLib
export const MAX_LEN = 1024

const prefixPath = "/data/storage/el2/base/haps/entry/temp/"

export function mergeToUint8Array(res: Uint8Array, dest: Uint8Array, off: number): void {
    for (let i = 0; i < res.byteLength; i++) {
        dest[off + i] = res[i]
    }
}

export function mergeArrayBuffers(list: Uint8Array[]): Uint8Array {
    let total_size = 0

    for (let index = 0; index < list.length; index++) {
        total_size += list[index].byteLength;
    }
    // const result = new Uint8Array(total_size);
    const resultView = new Uint8Array(total_size);
    let off = 0
    for (let index = 0; index < list.length; index++) {
        for (let i = 0; i < list[index].byteLength; i++, off++) {
            resultView[off] = list[index][i]
        }
    }
    return resultView;
}

namespace zlib4cj {

    export class DeflaterOutputStream4cj {
        cj_ptr: DeflaterOutputStreamToArkts
        err: number;
        msg: string;
        result: Uint8Array
        resultArr: Uint8Array[]
        inputSize = 0

        public constructor(level?: number) {
            this.cj_ptr = new global_cjLib.DeflaterOutputStreamToArkts(level??6)
            this.err = 0
            this.msg = ''
            this.result = new Uint8Array;
            this.resultArr = []
        }

        public onData(chunk: Uint8Array): void {
            this.push(chunk)
        }

        public onEnd(status: number): void {
            this.cj_ptr.close()
            while (true) {
                let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                if (temp.byteLength > 0) {
                    this.resultArr.push(new Uint8Array(temp).slice())
                } else {
                    break
                }
            }
            this.result = mergeArrayBuffers(this.resultArr)
            this.resultArr = []
            this.cj_ptr.finish()
        }

        public push(data: Uint8Array): boolean {
            try {
                if (data.byteLength > MAX_LEN) {
                    let off = 0
                    let end = MAX_LEN
                    while (off < data.byteLength) {
                        end = MAX_LEN + off
                        if (end > data.byteLength) {
                            end = data.byteLength
                        }
                        let arr = data.slice(off, end)

                        let outBufLen = this.cj_ptr.write(arr)
                        this.inputSize += end - off
                        off = end

                        if (outBufLen >= MAX_LEN) {
                            let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                            if (temp.byteLength > 0) {
                                this.resultArr.push(new Uint8Array(temp).slice())
                            }
                        }
                    }

                    let otemp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                    if (otemp.byteLength > 0) {
                        this.resultArr.push(new Uint8Array(otemp).slice())
                    }
                } else {
                    this.cj_ptr.write(data)
                    this.inputSize += data.byteLength
                    while (true) {
                        let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                        if (temp.byteLength > 0) {
                            this.resultArr.push(new Uint8Array(temp).slice())
                        } else {
                            break
                        }
                    }
                }
            } catch (e) {
                return false
            }
            return true
        }
    }

    export class GzipOutputStream4cj {
        cj_ptr: GzipOutputStreamToArkts
        err: number;
        msg: string;
        result: Uint8Array
        resultArr: Uint8Array[]
        inputSize = 0

        public constructor(level?: number) {
            this.cj_ptr = new global_cjLib.GzipOutputStreamToArkts(level??6)
            this.err = 0
            this.msg = ''
            this.result = new Uint8Array;
            this.resultArr = []
        }

        public onData(chunk: Uint8Array): void {
            this.push(chunk)
        }

        public onEnd(status: number): void {
            this.cj_ptr.close()
            while (true) {
                let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                if (temp.byteLength > 0) {
                    this.resultArr.push(new Uint8Array(temp).slice())
                } else {
                    break
                }
            }
            this.result = mergeArrayBuffers(this.resultArr)
            this.resultArr = []
            this.cj_ptr.finish()
        }

        public push(data: Uint8Array): boolean {
            try {
                if (data.byteLength > MAX_LEN) {
                    let off = 0
                    let end = MAX_LEN
                    while (off < data.byteLength) {
                        end = MAX_LEN + off
                        if (end > data.byteLength) {
                            end = data.byteLength
                        }
                        let arr = data.slice(off, end)
                        let outBufLen = this.cj_ptr.write(arr)
                        this.inputSize += end - off
                        off = end

                        if (outBufLen >= MAX_LEN) {
                            let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                            if (temp.byteLength > 0) {
                                this.resultArr.push(new Uint8Array(temp).slice())
                            }
                        }
                    }

                    let otemp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                    if (otemp.byteLength > 0) {
                        this.resultArr.push(new Uint8Array(otemp).slice())
                    }
                } else {
                    this.cj_ptr.write(data)
                    this.inputSize += data.byteLength
                    while (true) {
                        let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                        if (temp.byteLength > 0) {
                            this.resultArr.push(new Uint8Array(temp).slice())
                        } else {
                            break
                        }
                    }
                }
            } catch (e) {
                return false
            }
            return true
        }
    }

    export class ZlibOutputStream4cj {
        cj_ptr: ZlibOutputStreamToArkts
        err: number;
        msg: string;
        result: Uint8Array
        resultArr: Uint8Array[]
        inputSize = 0

        public constructor(level?: number) {
            this.cj_ptr = new global_cjLib.ZlibOutputStreamToArkts(level??6)
            this.err = 0
            this.msg = ''
            this.result = new Uint8Array;
            this.resultArr = []
        }

        public onData(chunk: Uint8Array): void {
            this.push(chunk)
        }

        public onEnd(status: number): void {
            this.cj_ptr.close()
            while (true) {
                let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                if (temp.byteLength > 0) {
                    this.resultArr.push(new Uint8Array(temp).slice())
                } else {
                    break
                }
            }
            this.result = mergeArrayBuffers(this.resultArr)
            this.resultArr = []
            this.cj_ptr.finish()
        }

        public push(data: Uint8Array): boolean {
            try {
                if (data.byteLength > MAX_LEN) {
                    let off = 0
                    let end = MAX_LEN
                    while (off < data.byteLength) {
                        end = MAX_LEN + off
                        if (end > data.byteLength) {
                            end = data.byteLength
                        }
                        let arr = data.slice(off, end)
                        let outBufLen = this.cj_ptr.write(arr)
                        this.inputSize += end - off
                        off = end

                        if (outBufLen >= MAX_LEN) {
                            let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                            if (temp.byteLength > 0) {
                                this.resultArr.push(new Uint8Array(temp).slice())
                            }
                        }
                    }

                    let otemp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                    if (otemp.byteLength > 0) {
                        this.resultArr.push(new Uint8Array(otemp).slice())
                    }
                } else {
                    this.cj_ptr.write(data)
                    this.inputSize += data.byteLength
                    while (true) {
                        let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                        if (temp.byteLength > 0) {
                            this.resultArr.push(new Uint8Array(temp).slice())
                        } else {
                            break
                        }
                    }
                }
            } catch (e) {
                return false
            }
            return true
        }
    }

    export class DeflaterInputStream4cj {
        cj_ptr: DeflaterInputStreamToArkts
        err: number;
        msg: string;
        result: Uint8Array
        resultArr: Uint8Array[]
        input: Uint8Array;
        inputPost: number = 0;

        public constructor(inBuf: Uint8Array, level?:number) {
            this.cj_ptr = new global_cjLib.DeflaterInputStreamToArkts(level??6)
            this.err = 0
            this.msg = ''
            this.result = new Uint8Array;
            this.resultArr = []
            this.input = inBuf;
        }

        public onData(chunk: Uint8Array): void {
            this.push(chunk)
        }

        public onEnd(status: number): void {
            this.cj_ptr.close()
            this.cj_ptr.finish()
        }

        //判断是否读取压缩数据完成。
        public isEnd(status: number): boolean {
            return this.cj_ptr.readHasEnd()
        }

        public pushOnce(): Uint8Array {
            try {
                //let sum = 0;//读取到的压缩好的数据的总字节数
                const datanew = new Uint8Array(MAX_LEN); //每次以 MAX_LEN 长度的数组去读取数据

                //还有待压缩的数据，需要写到输入流中
                if (this.inputPost < this.input.byteLength) {
                    let end = MAX_LEN;
                    //循环把数据写到输入流中
                    while (this.inputPost < this.input.byteLength) {
                        end = MAX_LEN + this.inputPost;
                        if (end > this.input.byteLength) {
                            end = this.input.byteLength;
                        }
                        let arr = this.input.slice(this.inputPost, end)
                        this.cj_ptr.writeToInputStream(arr);
                        this.inputPost = end;

                        //循环读取压缩好的数据
                        let temp: ArrayBuffer = this.cj_ptr.read(datanew, false);
                        if (temp.byteLength > 0) {
                            //hilog.error(123, 'lyq', "[pushOnce-解压]----------------1--temp.byteLength = " + temp.byteLength)
                            this.resultArr.push(new Uint8Array(temp).slice());
                        }
                    }
                }

                //循环读取压缩好的数据
                while (true) { //判断是否读取压缩数据完成。
                    let temp: ArrayBuffer = this.cj_ptr.read(datanew, true);
                    //hilog.error(123, 'lyq', "[pushOnce-解压]----------------2--temp.byteLength = " + temp.byteLength)

                    if (temp.byteLength > 0 && temp.byteLength == datanew.byteLength) {
                        this.resultArr.push(new Uint8Array(temp).slice());
                        //sum += temp.byteLength;
                    } else if (temp.byteLength > 0 && temp.byteLength < datanew.byteLength) {
                        this.resultArr.push(new Uint8Array(temp).slice());
                        //sum += temp.byteLength;
                        break;//TODO:lipei---------------------
                    } else {
                        break;
                    }
                }

                let dest = mergeArrayBuffers(this.resultArr)
                this.resultArr = []
                return dest
            } catch (e) {
                return new Uint8Array();
            }
        }

        //实际读取的数据长度可能会小于 data.byteLength，不代表压缩数据读取完成。用 this.cj_ptr.readHasEnd() 判断是否读取压缩数据完成。
        public push(data: Uint8Array): Uint8Array {
            try {
                let sum = 0; //读取到的压缩好的数据的总字节数
                if (data.byteLength > MAX_LEN) {
                    //let off = 0;  //往 data 中存储的数据的下标
                    const datanew = new Uint8Array(MAX_LEN); //每次以 MAX_LEN 长度的数组去读取数据
                    while (sum < data.byteLength) {
                        //还有待压缩的数据，需要写到输入流中
                        if (this.inputPost < this.input.byteLength) {
                            let end = MAX_LEN;
                            //循环把数据写到输入流中
                            while (this.inputPost < this.input.byteLength) {
                                end = MAX_LEN + this.inputPost;
                                if (end > this.input.byteLength) {
                                    end = this.input.byteLength;
                                }
                                let arr = this.input.slice(this.inputPost, end)
                                this.cj_ptr.writeToInputStream(arr);
                                this.inputPost = end;

                                //循环读取压缩好的数据
                                //let temp: ArrayBuffer = this.cj_ptr.read(datanew, false);
                                let temp: ArrayBuffer;
                                if (sum + MAX_LEN > data.byteLength) {
                                    temp = this.cj_ptr.read(datanew.slice(0, data.byteLength - sum), false);
                                } else {
                                    temp = this.cj_ptr.read(datanew, false);
                                }
                                if (temp.byteLength > 0) {
                                    this.resultArr.push(new Uint8Array(temp).slice());
                                    sum += temp.byteLength;
                                    //off += temp.byteLength;
                                    if (sum >= data.byteLength) { //给 data 中存储的数据不能超过其长度
                                        break;
                                    }
                                }
                            }
                        }

                        //循环读取压缩好的数据
                        while (sum < data.byteLength) { //判断是否读取压缩数据完成。
                            //let temp: ArrayBuffer = this.cj_ptr.read(datanew, true);
                            let temp: ArrayBuffer;
                            if (sum + MAX_LEN > data.byteLength) {
                                temp = this.cj_ptr.read(datanew.slice(0, (data.byteLength - sum)), true);
                            } else {
                                temp = this.cj_ptr.read(datanew, true);
                            }
                            if (temp.byteLength > 0 && temp.byteLength >= (data.byteLength - sum)) {
                                this.resultArr.push(new Uint8Array(temp).slice());
                                sum += temp.byteLength;
                                //off += temp.byteLength;
                                if (sum >= data.byteLength) { //给 data 中存储的数据不能超过其长度
                                    break;
                                }
                            } else if (temp.byteLength > 0 && temp.byteLength < (data.byteLength - sum)) {
                                this.resultArr.push(new Uint8Array(temp).slice());
                                sum += temp.byteLength;
                                break;
                            } else {
                                break;
                            }
                        }
                    }

                    let dest = mergeArrayBuffers(this.resultArr)
                    this.resultArr = []
                    return dest
                } else {

                    //还有待压缩的数据，需要写到输入流中
                    if (this.inputPost < this.input.byteLength) {
                        let end = MAX_LEN;
                        //循环把数据写到输入流中
                        while (this.inputPost < this.input.byteLength) {
                            end = MAX_LEN + this.inputPost;
                            if (end > this.input.byteLength) {
                                end = this.input.byteLength;
                            }
                            let arr = this.input.slice(this.inputPost, end)
                            this.cj_ptr.writeToInputStream(arr);
                            this.inputPost = end;

                            //循环读取压缩好的数据
                            let temp: ArrayBuffer = this.cj_ptr.read(data.slice(sum, data.byteLength), false);
                            if (temp.byteLength > 0) {
                                this.resultArr.push(new Uint8Array(temp).slice());
                                sum += temp.byteLength;
                                //给 data 中存储的数据不能超过其长度
                                if (sum >= data.byteLength) {
                                    break;
                                }
                                //return new Uint8Array(temp)
                            }
                        }
                    }

                    //循环读取压缩好的数据
                    while (sum < data.byteLength) { //判断是否读取压缩数据完成。
                        let temp: ArrayBuffer = this.cj_ptr.read(data.slice(sum, data.byteLength), true);
                        if (temp.byteLength > 0 && temp.byteLength >= (data.byteLength - sum)) {
                            this.resultArr.push(new Uint8Array(temp).slice());
                            sum += temp.byteLength;
                            if (sum >= data.byteLength) { //给 data 中存储的数据不能超过其长度
                                break;
                            }
                        } else if (temp.byteLength > 0 && temp.byteLength < (data.byteLength - sum)) {
                            this.resultArr.push(new Uint8Array(temp).slice());
                            sum += temp.byteLength;
                            break;
                        } else {
                            break;
                        }
                    }

                    let dest = mergeArrayBuffers(this.resultArr)
                    this.resultArr = []
                    return dest
                }
            } catch (e) {
                return new Uint8Array();
            }
        }
    }

    export class GzipInputStream4cj {
        cj_ptr: GzipInputStreamToArkts
        err: number;
        msg: string;
        result: Uint8Array
        resultArr: Uint8Array[]
        input: Uint8Array;
        inputPost: number = 0;

        public constructor(inBuf: Uint8Array, level?:number) {
            this.cj_ptr = new global_cjLib.GzipInputStreamToArkts(level??6)
            this.err = 0
            this.msg = ''
            this.result = new Uint8Array;
            this.resultArr = []
            this.input = inBuf;
        }

        public onData(chunk: Uint8Array): void {
            this.push(chunk)
        }

        public onEnd(status: number): void {
            this.cj_ptr.close()
            this.cj_ptr.finish()
        }

        //判断是否读取压缩数据完成。
        public isEnd(status: number): boolean {
            return this.cj_ptr.readHasEnd()
        }

        public pushOnce(): Uint8Array {
            try {
                //let sum = 0;//读取到的压缩好的数据的总字节数
                const datanew = new Uint8Array(MAX_LEN); //每次以 MAX_LEN 长度的数组去读取数据

                //还有待压缩的数据，需要写到输入流中
                if (this.inputPost < this.input.byteLength) {
                    let end = MAX_LEN;
                    //循环把数据写到输入流中
                    while (this.inputPost < this.input.byteLength) {
                        end = MAX_LEN + this.inputPost;
                        if (end > this.input.byteLength) {
                            end = this.input.byteLength;
                        }
                        let arr = this.input.slice(this.inputPost, end)
                        this.cj_ptr.writeToInputStream(arr);
                        this.inputPost = end;

                        //循环读取压缩好的数据
                        let temp: ArrayBuffer = this.cj_ptr.read(datanew, false);
                        if (temp.byteLength > 0) {
                            this.resultArr.push(new Uint8Array(temp).slice());
                        }
                    }
                }

                //循环读取压缩好的数据
                while (true) { //判断是否读取压缩数据完成。
                    let temp: ArrayBuffer = this.cj_ptr.read(datanew, true);

                    if (temp.byteLength > 0 && temp.byteLength == datanew.byteLength) {
                        this.resultArr.push(new Uint8Array(temp).slice());
                        //sum += temp.byteLength;
                    } else if (temp.byteLength > 0 && temp.byteLength < datanew.byteLength) {
                        this.resultArr.push(new Uint8Array(temp).slice());
                        //sum += temp.byteLength;
                        break;
                    } else {
                        break;
                    }
                }

                let dest = mergeArrayBuffers(this.resultArr)
                this.resultArr = []
                return dest
            } catch (e) {
                return new Uint8Array();
            }
        }

        //实际读取的数据长度可能会小于 data.byteLength，不代表压缩数据读取完成。用 this.cj_ptr.readHasEnd() 判断是否读取压缩数据完成。
        public push(data: Uint8Array): Uint8Array {
            try {
                let sum = 0; //读取到的压缩好的数据的总字节数
                if (data.byteLength > MAX_LEN) {
                    //let off = 0;  //往 data 中存储的数据的下标
                    const datanew = new Uint8Array(MAX_LEN); //每次以 MAX_LEN 长度的数组去读取数据
                    while (sum < data.byteLength) {
                        //还有待压缩的数据，需要写到输入流中
                        if (this.inputPost < this.input.byteLength) {
                            let end = MAX_LEN;
                            //循环把数据写到输入流中
                            while (this.inputPost < this.input.byteLength) {
                                end = MAX_LEN + this.inputPost;
                                if (end > this.input.byteLength) {
                                    end = this.input.byteLength;
                                }
                                let arr = this.input.slice(this.inputPost, end)
                                this.cj_ptr.writeToInputStream(arr);
                                this.inputPost = end;

                                //循环读取压缩好的数据
                                //let temp: ArrayBuffer = this.cj_ptr.read(datanew, false);
                                let temp: ArrayBuffer;
                                if (sum + MAX_LEN > data.byteLength) {
                                    temp = this.cj_ptr.read(datanew.slice(0, data.byteLength - sum), false);
                                } else {
                                    temp = this.cj_ptr.read(datanew, false);
                                }
                                if (temp.byteLength > 0) {
                                    this.resultArr.push(new Uint8Array(temp).slice());
                                    sum += temp.byteLength;
                                    //off += temp.byteLength;
                                    if (sum >= data.byteLength) { //给 data 中存储的数据不能超过其长度
                                        break;
                                    }
                                }
                            }
                        }

                        //循环读取压缩好的数据
                        while (sum < data.byteLength) { //判断是否读取压缩数据完成。
                            //let temp: ArrayBuffer = this.cj_ptr.read(datanew, true);
                            let temp: ArrayBuffer;
                            if (sum + MAX_LEN > data.byteLength) {
                                temp = this.cj_ptr.read(datanew.slice(0, (data.byteLength - sum)), true);
                            } else {
                                temp = this.cj_ptr.read(datanew, true);
                            }
                            if (temp.byteLength > 0 && temp.byteLength >= (data.byteLength - sum)) {
                                this.resultArr.push(new Uint8Array(temp).slice());
                                sum += temp.byteLength;
                                //off += temp.byteLength;
                                if (sum >= data.byteLength) { //给 data 中存储的数据不能超过其长度
                                    break;
                                }
                            } else if (temp.byteLength > 0 && temp.byteLength < (data.byteLength - sum)) {
                                this.resultArr.push(new Uint8Array(temp).slice());
                                sum += temp.byteLength;
                                break;
                            } else {
                                break;
                            }
                        }
                    }

                    let dest = mergeArrayBuffers(this.resultArr)
                    this.resultArr = []
                    return dest
                } else {

                    //还有待压缩的数据，需要写到输入流中
                    if (this.inputPost < this.input.byteLength) {
                        let end = MAX_LEN;
                        //循环把数据写到输入流中
                        while (this.inputPost < this.input.byteLength) {
                            end = MAX_LEN + this.inputPost;
                            if (end > this.input.byteLength) {
                                end = this.input.byteLength;
                            }
                            let arr = this.input.slice(this.inputPost, end)
                            this.cj_ptr.writeToInputStream(arr);
                            this.inputPost = end;

                            //循环读取压缩好的数据
                            let temp: ArrayBuffer = this.cj_ptr.read(data.slice(sum, data.byteLength), false);
                            if (temp.byteLength > 0) {
                                this.resultArr.push(new Uint8Array(temp).slice());
                                sum += temp.byteLength;
                                //给 data 中存储的数据不能超过其长度
                                if (sum >= data.byteLength) {
                                    break;
                                }
                                //return new Uint8Array(temp)
                            }
                        }
                    }

                    //循环读取压缩好的数据
                    while (sum < data.byteLength) { //判断是否读取压缩数据完成。
                        let temp: ArrayBuffer = this.cj_ptr.read(data.slice(sum, data.byteLength), true);
                        if (temp.byteLength > 0 && temp.byteLength >= (data.byteLength - sum)) {
                            this.resultArr.push(new Uint8Array(temp).slice());
                            sum += temp.byteLength;
                            if (sum >= data.byteLength) { //给 data 中存储的数据不能超过其长度
                                break;
                            }
                        } else if (temp.byteLength > 0 && temp.byteLength < (data.byteLength - sum)) {
                            this.resultArr.push(new Uint8Array(temp).slice());
                            sum += temp.byteLength;
                            break;
                        } else {
                            break;
                        }
                    }

                    let dest = mergeArrayBuffers(this.resultArr)
                    this.resultArr = []
                    return dest
                }
            } catch (e) {
                return new Uint8Array();
            }
        }
    }

    export class ZlibInputStream4cj {
        cj_ptr: ZlibInputStreamToArkts
        err: number;
        msg: string;
        result: Uint8Array
        resultArr: Uint8Array[]
        input: Uint8Array;
        inputPost: number = 0;

        public constructor(inBuf: Uint8Array, level?:number) {
            this.cj_ptr = new global_cjLib.ZlibInputStreamToArkts(level??6)
            this.err = 0
            this.msg = ''
            this.result = new Uint8Array;
            this.resultArr = []
            this.input = inBuf;
        }

        public onData(chunk: Uint8Array): void {
            this.push(chunk)
        }

        public onEnd(status: number): void {
            this.cj_ptr.close()
            this.cj_ptr.finish()
        }

        //判断是否读取压缩数据完成。
        public isEnd(status: number): boolean {
            return this.cj_ptr.readHasEnd()
        }

        public pushOnce(): Uint8Array {
            try {
                //let sum = 0;//读取到的压缩好的数据的总字节数
                const datanew = new Uint8Array(MAX_LEN); //每次以 MAX_LEN 长度的数组去读取数据

                //还有待压缩的数据，需要写到输入流中
                if (this.inputPost < this.input.byteLength) {
                    let end = MAX_LEN;
                    //循环把数据写到输入流中
                    while (this.inputPost < this.input.byteLength) {
                        end = MAX_LEN + this.inputPost;
                        if (end > this.input.byteLength) {
                            end = this.input.byteLength;
                        }
                        let arr = this.input.slice(this.inputPost, end)
                        this.cj_ptr.writeToInputStream(arr);
                        this.inputPost = end;

                        //循环读取压缩好的数据
                        let temp: ArrayBuffer = this.cj_ptr.read(datanew, false);
                        if (temp.byteLength > 0) {
                            this.resultArr.push(new Uint8Array(temp).slice());
                        }
                    }
                }

                //循环读取压缩好的数据
                while (true) { //判断是否读取压缩数据完成。
                    let temp: ArrayBuffer = this.cj_ptr.read(datanew, true);

                    if (temp.byteLength > 0 && temp.byteLength == datanew.byteLength) {
                        this.resultArr.push(new Uint8Array(temp).slice());
                        //sum += temp.byteLength;
                    } else if (temp.byteLength > 0 && temp.byteLength < datanew.byteLength) {
                        this.resultArr.push(new Uint8Array(temp).slice());
                        //sum += temp.byteLength;
                        break;
                    } else {
                        break;
                    }
                }

                let dest = mergeArrayBuffers(this.resultArr)
                this.resultArr = []
                return dest
            } catch (e) {
                return new Uint8Array();
            }
        }

        //实际读取的数据长度可能会小于 data.byteLength，不代表压缩数据读取完成。用 this.cj_ptr.readHasEnd() 判断是否读取压缩数据完成。
        public push(data: Uint8Array): Uint8Array {
            try {
                let sum = 0; //读取到的压缩好的数据的总字节数
                if (data.byteLength > MAX_LEN) {
                    //let off = 0;  //往 data 中存储的数据的下标
                    const datanew = new Uint8Array(MAX_LEN); //每次以 MAX_LEN 长度的数组去读取数据
                    while (sum < data.byteLength) {
                        //还有待压缩的数据，需要写到输入流中
                        if (this.inputPost < this.input.byteLength) {
                            let end = MAX_LEN;
                            //循环把数据写到输入流中
                            while (this.inputPost < this.input.byteLength) {
                                end = MAX_LEN + this.inputPost;
                                if (end > this.input.byteLength) {
                                    end = this.input.byteLength;
                                }
                                let arr = this.input.slice(this.inputPost, end)
                                this.cj_ptr.writeToInputStream(arr);
                                this.inputPost = end;

                                //循环读取压缩好的数据
                                //let temp: ArrayBuffer = this.cj_ptr.read(datanew, false);
                                let temp: ArrayBuffer;
                                if (sum + MAX_LEN > data.byteLength) {
                                    temp = this.cj_ptr.read(datanew.slice(0, data.byteLength - sum), false);
                                } else {
                                    temp = this.cj_ptr.read(datanew, false);
                                }
                                if (temp.byteLength > 0) {
                                    this.resultArr.push(new Uint8Array(temp).slice());
                                    sum += temp.byteLength;
                                    //off += temp.byteLength;
                                    if (sum >= data.byteLength) { //给 data 中存储的数据不能超过其长度
                                        break;
                                    }
                                }
                            }
                        }

                        //循环读取压缩好的数据
                        while (sum < data.byteLength) { //判断是否读取压缩数据完成。
                            //let temp: ArrayBuffer = this.cj_ptr.read(datanew, true);
                            let temp: ArrayBuffer;
                            if (sum + MAX_LEN > data.byteLength) {
                                temp = this.cj_ptr.read(datanew.slice(0, (data.byteLength - sum)), true);
                            } else {
                                temp = this.cj_ptr.read(datanew, true);
                            }
                            if (temp.byteLength > 0 && temp.byteLength >= (data.byteLength - sum)) {
                                this.resultArr.push(new Uint8Array(temp).slice());
                                sum += temp.byteLength;
                                //off += temp.byteLength;
                                if (sum >= data.byteLength) { //给 data 中存储的数据不能超过其长度
                                    break;
                                }
                            } else if (temp.byteLength > 0 && temp.byteLength < (data.byteLength - sum)) {
                                this.resultArr.push(new Uint8Array(temp).slice());
                                sum += temp.byteLength;
                                break;
                            } else {
                                break;
                            }
                        }
                    }

                    let dest = mergeArrayBuffers(this.resultArr)
                    this.resultArr = []
                    return dest
                } else {

                    //还有待压缩的数据，需要写到输入流中
                    if (this.inputPost < this.input.byteLength) {
                        let end = MAX_LEN;
                        //循环把数据写到输入流中
                        while (this.inputPost < this.input.byteLength) {
                            end = MAX_LEN + this.inputPost;
                            if (end > this.input.byteLength) {
                                end = this.input.byteLength;
                            }
                            let arr = this.input.slice(this.inputPost, end)
                            this.cj_ptr.writeToInputStream(arr);
                            this.inputPost = end;

                            //循环读取压缩好的数据
                            let temp: ArrayBuffer = this.cj_ptr.read(data.slice(sum, data.byteLength), false);
                            if (temp.byteLength > 0) {
                                this.resultArr.push(new Uint8Array(temp).slice());
                                sum += temp.byteLength;
                                //给 data 中存储的数据不能超过其长度
                                if (sum >= data.byteLength) {
                                    break;
                                }
                                //return new Uint8Array(temp)
                            }
                        }
                    }

                    //循环读取压缩好的数据
                    while (sum < data.byteLength) { //判断是否读取压缩数据完成。
                        let temp: ArrayBuffer = this.cj_ptr.read(data.slice(sum, data.byteLength), true);
                        if (temp.byteLength > 0 && temp.byteLength >= (data.byteLength - sum)) {
                            this.resultArr.push(new Uint8Array(temp).slice());
                            sum += temp.byteLength;
                            if (sum >= data.byteLength) { //给 data 中存储的数据不能超过其长度
                                break;
                            }
                        } else if (temp.byteLength > 0 && temp.byteLength < (data.byteLength - sum)) {
                            this.resultArr.push(new Uint8Array(temp).slice());
                            sum += temp.byteLength;
                            break;
                        } else {
                            break;
                        }
                    }

                    let dest = mergeArrayBuffers(this.resultArr)
                    this.resultArr = []
                    return dest
                }
            } catch (e) {
                return new Uint8Array();
            }
        }
    }

    export class InflaterOutputStream4cj {
        cj_ptr : InflaterOutputStreamToArkts
        err: number;
        msg: string;
        result: Uint8Array;
        resultArr: Uint8Array[]
        inputSize = 0

        public constructor() {
            this.cj_ptr = new global_cjLib.InflaterOutputStreamToArkts()
            this.err = 0
            this.msg = ''
            this.result = new Uint8Array
            this.resultArr = []
        }

        public onData(chunk: Uint8Array): void {
            this.push(chunk)
        }

        public onEnd(status: number): void {
            this.cj_ptr.close()
            while (true) {
                let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                if (temp.byteLength > 0) {
                    this.resultArr.push(new Uint8Array(temp).slice())
                } else {
                    break
                }
            }
            this.result = mergeArrayBuffers(this.resultArr)
            this.resultArr = []
        }

        public push(data: Uint8Array): boolean {
            try {
                if (data.byteLength > MAX_LEN) {
                    let off = 0
                    let end = MAX_LEN
                    while (off < data.byteLength) {
                        end = MAX_LEN + off
                        if (end > data.byteLength) {
                            end = data.byteLength
                        }
                        let arr = data.slice(off, end)

                        let outBufLen = this.cj_ptr.write(arr)
                        this.inputSize += (end - off)
                        off = end

                        if (outBufLen >= MAX_LEN) {
                            let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                            if (temp.byteLength > 0) {
                                this.resultArr.push(new Uint8Array(temp).slice())
                            }
                        }
                    }

                    let otemp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                    if (otemp.byteLength > 0) {
                        this.resultArr.push(new Uint8Array(otemp).slice())
                    }
                } else {
                    this.cj_ptr.write(data)
                    this.inputSize += data.byteLength
                    while (true) {
                        let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                        if (temp.byteLength > 0) {
                            this.resultArr.push(new Uint8Array(temp).slice())
                        } else {
                            break
                        }
                    }
                }
            } catch (e) {
                return false
            }
            return true
        }

    }

    export class UnGzipOutputStream4cj {
        cj_ptr : UnGzipOutputStreamToArkts
        err: number;
        msg: string;
        result: Uint8Array;
        resultArr: Uint8Array[]
        inputSize = 0

        public constructor() {
            this.cj_ptr = new global_cjLib.UnGzipOutputStreamToArkts()
            this.err = 0
            this.msg = ''
            this.result = new Uint8Array
            this.resultArr = []
        }
        public onData(chunk: Uint8Array): void {
            this.push(chunk)
        }

        public onEnd(status: number): void {
            this.cj_ptr.close()
            while (true) {
                let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                if (temp.byteLength > 0) {
                    this.resultArr.push(new Uint8Array(temp).slice())
                } else {
                    break
                }
            }
            this.result = mergeArrayBuffers(this.resultArr)
            this.resultArr = []
        }

        public push(data: Uint8Array): boolean {
            try {
                if (data.byteLength > MAX_LEN) {
                    let off = 0
                    let end = MAX_LEN
                    while (off < data.byteLength) {
                        end = MAX_LEN + off
                        if (end > data.byteLength) {
                            end = data.byteLength
                        }
                        let arr = data.slice(off, end)

                        let outBufLen = this.cj_ptr.write(arr)
                        this.inputSize += end - off
                        off = end

                        if (outBufLen >= MAX_LEN) {
                            let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                            if (temp.byteLength > 0) {
                                this.resultArr.push(new Uint8Array(temp).slice())
                            }
                        }
                    }

                    let otemp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                    if (otemp.byteLength > 0) {
                        this.resultArr.push(new Uint8Array(otemp).slice())
                    }
                } else {
                    this.cj_ptr.write(data)
                    this.inputSize += data.byteLength
                    while (true) {
                        let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                        if (temp.byteLength > 0) {
                            this.resultArr.push(new Uint8Array(temp).slice())
                        } else {
                            break
                        }
                    }
                }
            } catch (e) {
                return false
            }
            return true
        }

    }

    export class UnZlibOutputStream4cj {
        cj_ptr : UnZlibOutputStreamToArkts
        err: number;
        msg: string;
        result: Uint8Array;
        resultArr: Uint8Array[]
        inputSize = 0

        public constructor() {
            this.cj_ptr = new global_cjLib.UnZlibOutputStreamToArkts()
            this.err = 0
            this.msg = ''
            this.result = new Uint8Array
            this.resultArr = []
        }
        public onData(chunk: Uint8Array): void {
            this.push(chunk)
        }

        public onEnd(status: number): void {
            this.cj_ptr.close()
            while (true) {
                let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                if (temp.byteLength > 0) {
                    this.resultArr.push(new Uint8Array(temp).slice())
                } else {
                    break
                }
            }
            this.result = mergeArrayBuffers(this.resultArr)
            this.resultArr = []
        }

        public push(data: Uint8Array): boolean {
            try {
                if (data.byteLength > MAX_LEN) {
                    let off = 0
                    let end = MAX_LEN
                    while (off < data.byteLength) {
                        end = MAX_LEN + off
                        if (end > data.byteLength) {
                            end = data.byteLength
                        }
                        let arr = data.slice(off, end)

                        let outBufLen = this.cj_ptr.write(arr)
                        this.inputSize += end - off
                        off = end

                        if (outBufLen >= MAX_LEN) {
                            let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                            if (temp.byteLength > 0) {
                                this.resultArr.push(new Uint8Array(temp).slice())
                            }
                        }
                    }

                    let otemp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                    if (otemp.byteLength > 0) {
                        this.resultArr.push(new Uint8Array(otemp).slice())
                    }
                } else {
                    this.cj_ptr.write(data)
                    this.inputSize += data.byteLength
                    while (true) {
                        let temp: ArrayBuffer = this.cj_ptr.getOutputBytes()
                        if (temp.byteLength > 0) {
                            this.resultArr.push(new Uint8Array(temp).slice())
                        } else {
                            break
                        }
                    }
                }
            } catch (e) {
                return false
            }
            return true
        }

    }

    export class InflaterInputStream4cj {
        cj_ptr : InflaterInputStreamToArkts
        err: number;
        msg: string;
        result: Uint8Array
        resultArr: Uint8Array[]

        input: Uint8Array;
        inputPost: number = 0;

        public constructor(inBuf: Uint8Array) {
            this.cj_ptr = new global_cjLib.InflaterInputStreamToArkts()
            this.err = 0
            this.msg = ''
            this.result = new Uint8Array;
            this.resultArr = [];
            this.input = inBuf;
        }

        public onData(chunk: Uint8Array): void {
            this.push(chunk)
        }

        public onEnd(status: number): void {
            this.cj_ptr.close()
        }

        public pushOnce(): Uint8Array {
            try {
                //let sum = 0;//读取到的压缩好的数据的总字节数
                const datanew = new Uint8Array(MAX_LEN);  //每次以 MAX_LEN 长度的数组去读取数据

                //还有待压缩的数据，需要写到输入流中
                if (this.inputPost < this.input.byteLength) {
                    let end = MAX_LEN;
                    //循环把数据写到输入流中
                    while (this.inputPost < this.input.byteLength) {
                        end = MAX_LEN + this.inputPost;
                        if (end > this.input.byteLength) {
                            end = this.input.byteLength;
                        }
                        let arr = this.input.slice(this.inputPost, end)
                        this.cj_ptr.writeToInputStream(arr);
                        this.inputPost = end;

                        //循环读取压缩好的数据
                        let temp: ArrayBuffer = this.cj_ptr.read(datanew);
                        if (temp.byteLength > 0) {
                            this.resultArr.push(new Uint8Array(temp).slice());
                        }
                    }
                }

                //循环读取解压好的数据
                while (true) {//判断是否读取解压数据完成。
                    let temp: ArrayBuffer = this.cj_ptr.read(datanew);

                    if (temp.byteLength > 0 && temp.byteLength == datanew.byteLength) {
                        this.resultArr.push(new Uint8Array(temp).slice());
                        //sum += temp.byteLength;
                    } else if (temp.byteLength > 0 && temp.byteLength < datanew.byteLength) {
                        this.resultArr.push(new Uint8Array(temp).slice());
                        //sum += temp.byteLength;
                        //break;//TODO:lipei------------------------
                    } else {
                        break;
                    }
                }

                let dest = mergeArrayBuffers(this.resultArr)  //TODO：lipei-------------------
                this.resultArr = []  //TODO：lipei-------------------
                return dest
            } catch (e) {
                return new Uint8Array();
            }
        }

        public push(data: Uint8Array): Uint8Array {
            try {
                let sum = 0;//读取到的压缩好的数据的总字节数
                if (data.byteLength > MAX_LEN) {
                    //let off = 0;  //往 data 中存储的数据的下标
                    const datanew = new Uint8Array(MAX_LEN);  //每次以 MAX_LEN 长度的数组去读取数据
                    while (sum < data.byteLength) {
                        //还有待压缩的数据，需要写到输入流中
                        if (this.inputPost < this.input.byteLength) {
                            let end = MAX_LEN;
                            //循环把数据写到输入流中
                            while (this.inputPost < this.input.byteLength) {
                                end = MAX_LEN + this.inputPost;
                                if (end > this.input.byteLength) {
                                    end = this.input.byteLength;
                                }
                                let arr = this.input.slice(this.inputPost, end)
                                this.cj_ptr.writeToInputStream(arr);
                                this.inputPost = end;

                                //循环读取压缩好的数据
                                //let temp: ArrayBuffer = this.cj_ptr.read(datanew);
                                let temp: ArrayBuffer;
                                if (sum + MAX_LEN > data.byteLength) {
                                    temp = this.cj_ptr.read(datanew.slice(0, data.byteLength - sum));
                                } else {
                                    temp = this.cj_ptr.read(datanew);
                                }
                                if (temp.byteLength > 0) {
                                    this.resultArr.push(new Uint8Array(temp).slice());
                                    sum += temp.byteLength;
                                    //off += temp.byteLength;
                                    if (sum >= data.byteLength) { //给 data 中存储的数据不能超过其长度
                                        break;
                                    }
                                }
                            }
                        }

                        //循环读取压缩好的数据
                        while (sum < data.byteLength) {//判断是否读取压缩数据完成。
                            //let temp: ArrayBuffer = this.cj_ptr.read(datanew);
                            let temp: ArrayBuffer;
                            if (sum + MAX_LEN > data.byteLength) {
                                temp = this.cj_ptr.read(datanew.slice(0, (data.byteLength - sum)));
                            } else {
                                temp = this.cj_ptr.read(datanew);
                            }
                            if (temp.byteLength > 0 && temp.byteLength >= (data.byteLength - sum)) {
                                this.resultArr.push(new Uint8Array(temp).slice());
                                sum += temp.byteLength;
                                //off += temp.byteLength;
                                if (sum >= data.byteLength) { //给 data 中存储的数据不能超过其长度
                                    break;
                                }
                            } else if (temp.byteLength > 0 && temp.byteLength < (data.byteLength - sum)) {
                                this.resultArr.push(new Uint8Array(temp).slice());
                                sum += temp.byteLength;
                                //break;//TODO:lipei------------------------
                            } else {
                                break;
                            }
                        }
                    }

                    let dest = mergeArrayBuffers(this.resultArr)
                    this.resultArr = []
                    return dest
                } else {

                    //还有待压缩的数据，需要写到输入流中
                    if (this.inputPost < this.input.byteLength) {
                        let end = MAX_LEN;
                        //循环把数据写到输入流中
                        while (this.inputPost < this.input.byteLength) {
                            end = MAX_LEN + this.inputPost;
                            if (end > this.input.byteLength) {
                                end = this.input.byteLength;
                            }
                            let arr = this.input.slice(this.inputPost, end)
                            this.cj_ptr.writeToInputStream(arr);
                            this.inputPost = end;

                            //循环读取压缩好的数据
                            let temp: ArrayBuffer = this.cj_ptr.read(data.slice(sum, data.byteLength));
                            if (temp.byteLength > 0) {
                                this.resultArr.push(new Uint8Array(temp).slice());
                                sum += temp.byteLength;
                                //给 data 中存储的数据不能超过其长度
                                if (sum >= data.byteLength) {
                                    break;
                                }
                                //return new Uint8Array(temp)
                            }
                        }
                    }

                    //循环读取压缩好的数据
                    while (sum < data.byteLength) {//判断是否读取压缩数据完成。
                        let temp: ArrayBuffer = this.cj_ptr.read(data.slice(sum, data.byteLength));
                        if (temp.byteLength > 0 && temp.byteLength >= (data.byteLength - sum)) {
                            this.resultArr.push(new Uint8Array(temp).slice());
                            sum += temp.byteLength;
                            if (sum >= data.byteLength) {  //给 data 中存储的数据不能超过其长度
                                break;
                            }
                        } else if (temp.byteLength > 0 && temp.byteLength < (data.byteLength - sum)) {
                            this.resultArr.push(new Uint8Array(temp).slice());
                            sum += temp.byteLength;
                            //break;//TODO:lipei------------------------
                        } else {
                            break;
                        }
                    }

                    let dest = mergeArrayBuffers(this.resultArr)
                    this.resultArr = []
                    return dest
                }
            } catch (e) {
                return new Uint8Array();
            }
        }

    }

    export class UnGzipInputStream4cj {
        cj_ptr : UnGzipInputStreamToArkts
        err: number;
        msg: string;
        result: Uint8Array
        resultArr: Uint8Array[]

        input: Uint8Array;
        inputPost: number = 0;

        public constructor(inBuf: Uint8Array) {
            this.cj_ptr = new global_cjLib.UnGzipInputStreamToArkts()
            this.err = 0
            this.msg = ''
            this.result = new Uint8Array;
            this.resultArr = [];
            this.input = inBuf;
        }

        public onData(chunk: Uint8Array): void {
            this.push(chunk)
        }

        public onEnd(status: number): void {
            this.cj_ptr.close()
        }

        public pushOnce(): Uint8Array {
            try {
                //let sum = 0;//读取到的压缩好的数据的总字节数
                const datanew = new Uint8Array(MAX_LEN);  //每次以 MAX_LEN 长度的数组去读取数据

                //还有待压缩的数据，需要写到输入流中
                if (this.inputPost < this.input.byteLength) {
                    let end = MAX_LEN;
                    //循环把数据写到输入流中
                    while (this.inputPost < this.input.byteLength) {
                        end = MAX_LEN + this.inputPost;
                        if (end > this.input.byteLength) {
                            end = this.input.byteLength;
                        }
                        let arr = this.input.slice(this.inputPost, end)
                        this.cj_ptr.writeToInputStream(arr);
                        this.inputPost = end;

                        //循环读取压缩好的数据
                        let temp: ArrayBuffer = this.cj_ptr.read(datanew);
                        if (temp.byteLength > 0) {
                            this.resultArr.push(new Uint8Array(temp).slice());
                        }
                    }
                }

                //循环读取压缩好的数据
                while (true) {//判断是否读取压缩数据完成。
                    let temp: ArrayBuffer = this.cj_ptr.read(datanew);

                    if (temp.byteLength > 0 && temp.byteLength == datanew.byteLength) {
                        this.resultArr.push(new Uint8Array(temp).slice());
                        //sum += temp.byteLength;
                    } else if (temp.byteLength > 0 && temp.byteLength < datanew.byteLength) {
                        this.resultArr.push(new Uint8Array(temp).slice());
                        //sum += temp.byteLength;
                        //break;//TODO:lipei------------------------
                    } else {
                        break;
                    }
                }

                let dest = mergeArrayBuffers(this.resultArr)
                this.resultArr = []
                return dest
            } catch (e) {
                return new Uint8Array();
            }
        }

        public push(data: Uint8Array): Uint8Array {
            try {
                let sum = 0;//读取到的压缩好的数据的总字节数
                if (data.byteLength > MAX_LEN) {
                    //let off = 0;  //往 data 中存储的数据的下标
                    const datanew = new Uint8Array(MAX_LEN);  //每次以 MAX_LEN 长度的数组去读取数据
                    while (sum < data.byteLength) {
                        //还有待压缩的数据，需要写到输入流中
                        if (this.inputPost < this.input.byteLength) {
                            let end = MAX_LEN;
                            //循环把数据写到输入流中
                            while (this.inputPost < this.input.byteLength) {
                                end = MAX_LEN + this.inputPost;
                                if (end > this.input.byteLength) {
                                    end = this.input.byteLength;
                                }
                                let arr = this.input.slice(this.inputPost, end)
                                this.cj_ptr.writeToInputStream(arr);
                                this.inputPost = end;

                                //循环读取压缩好的数据
                                //let temp: ArrayBuffer = this.cj_ptr.read(datanew);
                                let temp: ArrayBuffer;
                                if (sum + MAX_LEN > data.byteLength) {
                                    temp = this.cj_ptr.read(datanew.slice(0, data.byteLength - sum));
                                } else {
                                    temp = this.cj_ptr.read(datanew);
                                }
                                if (temp.byteLength > 0) {
                                    this.resultArr.push(new Uint8Array(temp).slice());
                                    sum += temp.byteLength;
                                    //off += temp.byteLength;
                                    if (sum >= data.byteLength) { //给 data 中存储的数据不能超过其长度
                                        break;
                                    }
                                }
                            }
                        }

                        //循环读取压缩好的数据
                        while (sum < data.byteLength) {//判断是否读取压缩数据完成。
                            //let temp: ArrayBuffer = this.cj_ptr.read(datanew);
                            let temp: ArrayBuffer;
                            if (sum + MAX_LEN > data.byteLength) {
                                temp = this.cj_ptr.read(datanew.slice(0, (data.byteLength - sum)));
                            } else {
                                temp = this.cj_ptr.read(datanew);
                            }
                            if (temp.byteLength > 0 && temp.byteLength >= (data.byteLength - sum)) {
                                this.resultArr.push(new Uint8Array(temp).slice());
                                sum += temp.byteLength;
                                //off += temp.byteLength;
                                if (sum >= data.byteLength) { //给 data 中存储的数据不能超过其长度
                                    break;
                                }
                            } else if (temp.byteLength > 0 && temp.byteLength < (data.byteLength - sum)) {
                                this.resultArr.push(new Uint8Array(temp).slice());
                                sum += temp.byteLength;
                                //break;//TODO:lipei------------------------
                            } else {
                                break;
                            }
                        }
                    }

                    let dest = mergeArrayBuffers(this.resultArr)
                    this.resultArr = []
                    return dest
                } else {

                    //还有待压缩的数据，需要写到输入流中
                    if (this.inputPost < this.input.byteLength) {
                        let end = MAX_LEN;
                        //循环把数据写到输入流中
                        while (this.inputPost < this.input.byteLength) {
                            end = MAX_LEN + this.inputPost;
                            if (end > this.input.byteLength) {
                                end = this.input.byteLength;
                            }
                            let arr = this.input.slice(this.inputPost, end)
                            this.cj_ptr.writeToInputStream(arr);
                            this.inputPost = end;

                            //循环读取压缩好的数据
                            let temp: ArrayBuffer = this.cj_ptr.read(data.slice(sum, data.byteLength));
                            if (temp.byteLength > 0) {
                                this.resultArr.push(new Uint8Array(temp).slice());
                                sum += temp.byteLength;
                                //给 data 中存储的数据不能超过其长度
                                if (sum >= data.byteLength) {
                                    break;
                                }
                                //return new Uint8Array(temp)
                            }
                        }
                    }

                    //循环读取压缩好的数据
                    while (sum < data.byteLength) {//判断是否读取压缩数据完成。
                        let temp: ArrayBuffer = this.cj_ptr.read(data.slice(sum, data.byteLength));
                        if (temp.byteLength > 0 && temp.byteLength >= (data.byteLength - sum)) {
                            this.resultArr.push(new Uint8Array(temp).slice());
                            sum += temp.byteLength;
                            if (sum >= data.byteLength) {  //给 data 中存储的数据不能超过其长度
                                break;
                            }
                        } else if (temp.byteLength > 0 && temp.byteLength < (data.byteLength - sum)) {
                            this.resultArr.push(new Uint8Array(temp).slice());
                            sum += temp.byteLength;
                            //break;//TODO:lipei------------------------
                        } else {
                            break;
                        }
                    }

                    let dest = mergeArrayBuffers(this.resultArr)
                    this.resultArr = []
                    return dest
                }
            } catch (e) {
                return new Uint8Array();
            }
        }

    }

    export class UnZlibInputStream4cj {
        cj_ptr : UnZlibInputStreamToArkts
        err: number;
        msg: string;
        result: Uint8Array
        resultArr: Uint8Array[]

        input: Uint8Array;
        inputPost: number = 0;

        public constructor(inBuf: Uint8Array) {
            this.cj_ptr = new global_cjLib.UnZlibInputStreamToArkts()
            this.err = 0
            this.msg = ''
            this.result = new Uint8Array;
            this.resultArr = [];
            this.input = inBuf;
        }

        public onData(chunk: Uint8Array): void {
            this.push(chunk)
        }

        public onEnd(status: number): void {
            this.cj_ptr.close()
        }

        public pushOnce(): Uint8Array {
            try {
                //let sum = 0;//读取到的压缩好的数据的总字节数
                const datanew = new Uint8Array(MAX_LEN);  //每次以 MAX_LEN 长度的数组去读取数据

                //还有待压缩的数据，需要写到输入流中
                if (this.inputPost < this.input.byteLength) {
                    let end = MAX_LEN;
                    //循环把数据写到输入流中
                    while (this.inputPost < this.input.byteLength) {
                        end = MAX_LEN + this.inputPost;
                        if (end > this.input.byteLength) {
                            end = this.input.byteLength;
                        }
                        let arr = this.input.slice(this.inputPost, end)
                        this.cj_ptr.writeToInputStream(arr);
                        this.inputPost = end;

                        //循环读取压缩好的数据
                        let temp: ArrayBuffer = this.cj_ptr.read(datanew);
                        if (temp.byteLength > 0) {
                            this.resultArr.push(new Uint8Array(temp).slice());
                        }
                    }
                }

                //循环读取压缩好的数据
                while (true) {//判断是否读取压缩数据完成。
                    let temp: ArrayBuffer = this.cj_ptr.read(datanew);

                    if (temp.byteLength > 0 && temp.byteLength == datanew.byteLength) {
                        this.resultArr.push(new Uint8Array(temp).slice());
                        //sum += temp.byteLength;
                    } else if (temp.byteLength > 0 && temp.byteLength < datanew.byteLength) {
                        this.resultArr.push(new Uint8Array(temp).slice());
                        //sum += temp.byteLength;
                        //break;//TODO:lipei------------------------
                    } else {
                        break;
                    }
                }

                let dest = mergeArrayBuffers(this.resultArr)
                this.resultArr = []
                return dest
            } catch (e) {
                return new Uint8Array();
            }
        }

        public push(data: Uint8Array): Uint8Array {
            try {
                let sum = 0;//读取到的压缩好的数据的总字节数
                if (data.byteLength > MAX_LEN) {
                    //let off = 0;  //往 data 中存储的数据的下标
                    const datanew = new Uint8Array(MAX_LEN);  //每次以 MAX_LEN 长度的数组去读取数据
                    while (sum < data.byteLength) {
                        //还有待压缩的数据，需要写到输入流中
                        if (this.inputPost < this.input.byteLength) {
                            let end = MAX_LEN;
                            //循环把数据写到输入流中
                            while (this.inputPost < this.input.byteLength) {
                                end = MAX_LEN + this.inputPost;
                                if (end > this.input.byteLength) {
                                    end = this.input.byteLength;
                                }
                                let arr = this.input.slice(this.inputPost, end)
                                this.cj_ptr.writeToInputStream(arr);
                                this.inputPost = end;

                                //循环读取压缩好的数据
                                //let temp: ArrayBuffer = this.cj_ptr.read(datanew);
                                let temp: ArrayBuffer;
                                if (sum + MAX_LEN > data.byteLength) {
                                    temp = this.cj_ptr.read(datanew.slice(0, data.byteLength - sum));
                                } else {
                                    temp = this.cj_ptr.read(datanew);
                                }
                                if (temp.byteLength > 0) {
                                    this.resultArr.push(new Uint8Array(temp).slice());
                                    sum += temp.byteLength;
                                    //off += temp.byteLength;
                                    if (sum >= data.byteLength) { //给 data 中存储的数据不能超过其长度
                                        break;
                                    }
                                }
                            }
                        }

                        //循环读取压缩好的数据
                        while (sum < data.byteLength) {//判断是否读取压缩数据完成。
                            //let temp: ArrayBuffer = this.cj_ptr.read(datanew);
                            let temp: ArrayBuffer;
                            if (sum + MAX_LEN > data.byteLength) {
                                temp = this.cj_ptr.read(datanew.slice(0, (data.byteLength - sum)));
                            } else {
                                temp = this.cj_ptr.read(datanew);
                            }
                            if (temp.byteLength > 0 && temp.byteLength >= (data.byteLength - sum)) {
                                this.resultArr.push(new Uint8Array(temp).slice());
                                sum += temp.byteLength;
                                //off += temp.byteLength;
                                if (sum >= data.byteLength) { //给 data 中存储的数据不能超过其长度
                                    break;
                                }
                            } else if (temp.byteLength > 0 && temp.byteLength < (data.byteLength - sum)) {
                                this.resultArr.push(new Uint8Array(temp).slice());
                                sum += temp.byteLength;
                                //break;//TODO:lipei------------------------
                            } else {
                                break;
                            }
                        }
                    }

                    let dest = mergeArrayBuffers(this.resultArr)
                    this.resultArr = []
                    return dest
                } else {

                    //还有待压缩的数据，需要写到输入流中
                    if (this.inputPost < this.input.byteLength) {
                        let end = MAX_LEN;
                        //循环把数据写到输入流中
                        while (this.inputPost < this.input.byteLength) {
                            end = MAX_LEN + this.inputPost;
                            if (end > this.input.byteLength) {
                                end = this.input.byteLength;
                            }
                            let arr = this.input.slice(this.inputPost, end)
                            this.cj_ptr.writeToInputStream(arr);
                            this.inputPost = end;

                            //循环读取压缩好的数据
                            let temp: ArrayBuffer = this.cj_ptr.read(data.slice(sum, data.byteLength));
                            if (temp.byteLength > 0) {
                                this.resultArr.push(new Uint8Array(temp).slice());
                                sum += temp.byteLength;
                                //给 data 中存储的数据不能超过其长度
                                if (sum >= data.byteLength) {
                                    break;
                                }
                                //return new Uint8Array(temp)
                            }
                        }
                    }

                    //循环读取压缩好的数据
                    while (sum < data.byteLength) {//判断是否读取压缩数据完成。
                        let temp: ArrayBuffer = this.cj_ptr.read(data.slice(sum, data.byteLength));
                        if (temp.byteLength > 0 && temp.byteLength >= (data.byteLength - sum)) {
                            this.resultArr.push(new Uint8Array(temp).slice());
                            sum += temp.byteLength;
                            if (sum >= data.byteLength) {  //给 data 中存储的数据不能超过其长度
                                break;
                            }
                        } else if (temp.byteLength > 0 && temp.byteLength < (data.byteLength - sum)) {
                            this.resultArr.push(new Uint8Array(temp).slice());
                            sum += temp.byteLength;
                            //break;//TODO:lipei------------------------
                        } else {
                            break;
                        }
                    }

                    let dest = mergeArrayBuffers(this.resultArr)
                    this.resultArr = []
                    return dest
                }
            } catch (e) {
                return new Uint8Array();
            }
        }

    }


    //-----------------------------------------------------------------
    abstract class FastStream {
        cj_ptr: CjStreamToArkts
        writer: fileIo.File
        result: Uint8Array
        inputStr: string
        outStr: string
        public constructor(ptr: CjStreamToArkts) {
            this.cj_ptr = ptr
            let name = this.cj_ptr.getRandomString()
            this.inputStr = prefixPath + name
            this.outStr = prefixPath + name + ".temp"
            this.writer = fileIo.openSync(this.inputStr, fileIo.OpenMode.READ_WRITE | fileIo.OpenMode.CREATE);
            this.result = new Uint8Array
        }

        readFileToBuffer(filePath: string): ArrayBuffer {
            const file = fileIo.openSync(filePath, fileIo.OpenMode.READ_ONLY);
            const size = fileIo.statSync(filePath).size;
            const buffer = new ArrayBuffer(size);
            fileIo.readSync(file.fd, buffer);
            fileIo.closeSync(file.fd);
            return buffer;
        }

        public push(data: Uint8Array): boolean {
            fileIo.writeSync(this.writer?.fd, data.buffer); // buffer.from(data.buffer).toString();
            return false
        }

        public onEnd(status: number): void {
            try {
                fileIo.closeSync(this.writer?.fd);
                this.cj_ptr.execute()
                let buffer: ArrayBuffer = this.readFileToBuffer(this.outStr);
                this.result = new Uint8Array(buffer)
            } finally {
                this.cj_ptr.finish()
            }
        }
    }

    export class FastDeflaterOutputStream4cj extends FastStream {
        public constructor(level?:number) {
            super(new global_cjLib.FastDeflaterOutputStreamToArkts(level??6))
        }
    }

    export class FastGzipOutputStream4cj extends FastStream {
        public constructor(level?:number) {
            super(new global_cjLib.FastGzipOutputStreamToArkts(level??6))
        }
    }

    export class FastZlibOutputStream4cj extends FastStream {
        public constructor(level?:number) {
            super(new global_cjLib.FastZlibOutputStreamToArkts(level??6))
        }
    }

    export class FastInflaterOutputStream4cj extends FastStream {
        public constructor() {
            super(new global_cjLib.FastInflaterOutputStreamToArkts())
        }
    }

    export class FastUnGzipOutputStream4cj extends FastStream {
        public constructor() {
            super(new global_cjLib.FastUnGzipOutputStreamToArkts())
        }
    }

    export class FastUnZlibOutputStream4cj extends FastStream {
        public constructor() {
            super(new global_cjLib.FastUnZlibOutputStreamToArkts())
        }
    }

    export class FastDeflaterInputStream4cj extends FastStream {
        public constructor(level?:number) {
            super(new global_cjLib.FastDeflaterInputStreamToArkts(level??6))
        }
    }

    export class FastGzipInputStream4cj extends FastStream {
        public constructor(level?:number) {
            super(new global_cjLib.FastGzipInputStreamToArkts(level??6))
        }
    }

    export class FastZlibInputStream4cj extends FastStream {
        public constructor(level?:number) {
            super(new global_cjLib.FastZlibInputStreamToArkts(level??6))
        }
    }

    export class FastInflaterInputStream4cj extends FastStream {
        public constructor() {
            super(new global_cjLib.FastInflaterInputStreamToArkts())
        }
    }

    export class FastUnGzipInputStream4cj extends FastStream {
        public constructor() {
            super(new global_cjLib.FastUnGzipInputStreamToArkts())
        }
    }

    export class FastUnZlibInputStream4cj extends FastStream {
        public constructor() {
            super(new global_cjLib.FastUnZlibInputStreamToArkts())
        }
    }

    export class FastGzipStream4cj extends FastStream {
        public constructor(level: number) {
            super(new global_cjLib.FastGzipStreamToArkts(level??6))
        }
    }

    export class FastUnGzipStream4cj extends FastStream {
        public constructor() {
            super(new global_cjLib.FastUnGzipStreamToArkts())
        }
    }

    export class FastDeflateStream4cj extends FastStream {
        public constructor(level: number) {
            super(new global_cjLib.FastDeflateStreamToArkts(level??6))
        }
    }

    export class FastInflateStream4cj extends FastStream {
        public constructor() {
            super(new global_cjLib.FastInflateStreamToArkts())
        }
    }

    export class FastZlibStream4cj extends FastStream {
        public constructor(level: number) {
            super(new global_cjLib.FastZlibStreamToArkts(level??6))
        }
    }

    export class FastUnZlibStream4cj extends FastStream {
        public constructor() {
            super(new global_cjLib.FastUnZlibStreamToArkts())
        }
    }

    export function deflate(data: Uint8Array, level?: number): Uint8Array {
        let gzipout = new FastZlibStream4cj(level ?? 6);
        gzipout.push(data)
        gzipout.onEnd(0)
        return gzipout.result;
    }

    export async function deflateAsync(data: Uint8Array, level?: number): Promise<Uint8Array> {
        return new Promise((resolve) => {
            resolve(deflate(data, level));
        });
    }

    export function deflateRaw(data: Uint8Array, level?: number): Uint8Array {
        let gzipout = new FastDeflateStream4cj(level ?? 6);
        gzipout.push(data)
        gzipout.onEnd(0)
        return gzipout.result;
    }

    export async function deflateRawAsync(data: Uint8Array, level?: number): Promise<Uint8Array> {
        return new Promise((resolve) => {
            resolve(deflateRaw(data, level));
        });
    }

    export function gzip(data: Uint8Array, level?: number): Uint8Array {
        let gzipout = new FastGzipStream4cj(level ?? 6);
        gzipout.push(data)
        gzipout.onEnd(0)
        return gzipout.result;
    }

    export async function gzipAsync(data: Uint8Array, level?: number): Promise<Uint8Array> {
        return new Promise((resolve) => {
            resolve(gzip(data, level));
        });
    }

    export function inflate(data: Uint8Array): Uint8Array {
        let gzipout = new FastUnZlibStream4cj()
        gzipout.push(data)
        gzipout.onEnd(0)
        return gzipout.result;
    }

    export async function inflateAsync(data: Uint8Array): Promise<Uint8Array> {
        return new Promise((resolve) => {
            resolve(inflate(data));
        });
    }

    export function inflateRaw(data: Uint8Array): Uint8Array {
        let gzipout = new FastInflateStream4cj()
        gzipout.push(data)
        gzipout.onEnd(0)
        return gzipout.result;
    }

    export async function inflateRawAsync(data: Uint8Array): Promise<Uint8Array> {
        return new Promise((resolve) => {
            resolve(inflateRaw(data));
        });
    }

    export function ungzip(data: Uint8Array): Uint8Array {
        let ungzipout = new FastUnGzipStream4cj();
        ungzipout.push(data)
        ungzipout.onEnd(0)
        return ungzipout.result;
    }

    export async function ungzipAsync(data: Uint8Array): Promise<Uint8Array> {
        return new Promise((resolve) => {
            resolve(ungzip(data));
        });
    }

    type DeflateType = 0 | 1 | 2

    interface DeflateOptions {
        level?: -1 | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 ;
        type?: DeflateType
        fastType?: boolean
    }

    interface InflateOptions {
        type?: DeflateType
        fastType?: boolean
    }

    class Deflate {
        err: number;
        msg: string;
        result: Uint8Array;
        stream: FastStream
        constructor(options?: DeflateOptions) {
            this.err = 0
            this.msg = ''
            this.result = new Uint8Array
            if (options == undefined) {
                this.stream = new FastDeflateStream4cj(6)
            } else {
                let type = options.type == undefined ? 0 : options.type
                let fastType = options.fastType == undefined ? true : options.fastType
                if (type == 0) {
                    this.stream = fastType ? new FastDeflateStream4cj(options.level ?? 6) : new FastDeflateStream4cj(options.level ?? 6)
                } else if (type == 1) {
                    this.stream = new FastZlibStream4cj(options.level ?? 6)
                } else {
                    this.stream = new FastGzipStream4cj(options.level ?? 6)
                }
            }
        }
        public push(data: Uint8Array, mode: boolean): boolean {
            this.stream.push(data)
            if (mode) {
                this.stream.onEnd(0)
                this.result = this.stream.result
            }
            return true
        }
    }

    class Inflate {
        err: number;
        msg: string;
        result: Uint8Array;
        stream: FastStream
        constructor(options?: InflateOptions){
            this.err = 0
            this.msg = ''
            this.result = new Uint8Array
            if (options == undefined) {
                this.stream = new FastInflateStream4cj()
            } else {
                if (options.type == 0) {
                    this.stream = new FastInflateStream4cj()
                } else if (options.type == 1) {
                    this.stream = new FastUnZlibStream4cj()
                } else {
                    this.stream = new FastUnGzipStream4cj()
                }
            }
        }
        // header?: Header | undefined;  // TODO

        public push(data: Uint8Array, mode: boolean): boolean {
            this.stream.push(data)
            if (mode) {
                this.stream.onEnd(0)
                this.result = this.stream.result
            }
            return true
        }
    }
}

export { zlib4cj };