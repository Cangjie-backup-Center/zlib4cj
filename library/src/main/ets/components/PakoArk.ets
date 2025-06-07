import { requireCJLib } from "libark_interop_loader.so";
import { CustomLib, GzipOuputStreamToArkts, UnGzipOuputStreamToArkts } from "./pako_cj_ark";
import hilog from "@ohos.hilog";

const global_cjLib = requireCJLib("libzlib4cj.so") as CustomLib

const CJ_ARRAY_SIZE_COMPRESS = 4096;
const CJ_ARRAY_SIZE_UNCOMPRESS = 2048;

export class GzipOutputStream4cj {
    cj_ptr: GzipOuputStreamToArkts
    err: number;
    msg: string;
    result: Uint8Array
    resultArr: Uint8Array[]

    public constructor(level: number) {
        this.cj_ptr = new global_cjLib.GzipOuputStreamToArkts(level)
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

export class UnGzipOutputStream4cj {
    cj_ptr: UnGzipOuputStreamToArkts
    err: number;
    msg: string;
    result: Uint8Array
    resultArr: Uint8Array[]

    public constructor() {
        this.cj_ptr = new global_cjLib.UnGzipOuputStreamToArkts()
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

namespace pako4cj {

    const array_size_compress_threshold = 1024 * 1024 * 10
    const array_size_uncompress_threshold = 1024 * 1024

    export function deflate(data: Uint8Array, level?: number | undefined): Uint8Array {
        return global_cjLib.deflate(data, level);
    }

    export function deflateRaw(data: Uint8Array, level?: number | undefined): Uint8Array {
        return global_cjLib.deflateRaw(data, level);
    }

    export function gzip(data: Uint8Array, level?: number | undefined): Uint8Array {
        if (data.byteLength > array_size_compress_threshold) {
            let gzipout = new GzipOutputStream4cj(level ?? 6);
            gzipout.push(data)
            gzipout.onEnd(0)
            return gzipout.result;
        } else {
            return global_cjLib.gzip(data)
        }
    }

    export function inflate(data: Uint8Array): Uint8Array {
        return global_cjLib.inflate(data)
    }

    export function inflateRaw(data: Uint8Array): Uint8Array {
        return global_cjLib.inflateRaw(data)
    }

    export function ungzip(data: Uint8Array): Uint8Array {
        if (data.byteLength > array_size_uncompress_threshold) {
            let ungzipout = new UnGzipOutputStream4cj();
            ungzipout.push(data)
            ungzipout.onEnd(0)
            return ungzipout.result
        } else {
            return global_cjLib.ungzip(data)
        }
    }
}

export { pako4cj };







