

import { requireCJLib } from "libark_interop_loader.so";
import { fileIo } from '@kit.CoreFileKit';
import { register_hsp_api } from 'cjhyapiregister';
import {
  CustomLib,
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
  FastUnZlibInputStreamToArkts
} from "./ark_interop_api";

import { mergeArrayBuffers, MAX_LEN } from "./DeflaterStreamArk";

import hilog from '@ohos.hilog';

register_hsp_api()

const prefixPath = "/data/storage/el2/base/haps/entry/temp/"


export const global_cjLib: CustomLib = requireCJLib("libzlib4cj.so") as CustomLib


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


export class FastInflaterOutputStream4cj {
  cj_ptr: FastInflaterOutputStreamToArkts
  writer: fileIo.File
  result: Uint8Array
  inputStr: string
  outStr: string

  public constructor() {
    this.cj_ptr = new global_cjLib.FastInflaterOutputStreamToArkts()
    let name = this.cj_ptr.getRandomString()
    this.inputStr = prefixPath + name + ".temp"
    this.outStr = prefixPath + name
    this.writer = fileIo.openSync(this.inputStr, fileIo.OpenMode.READ_WRITE | fileIo.OpenMode.CREATE);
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

export class FastUnGzipOutputStream4cj {
  cj_ptr: FastUnGzipOutputStreamToArkts
  writer: fileIo.File
  result: Uint8Array
  inputStr: string
  outStr: string

  public constructor() {
    this.cj_ptr = new global_cjLib.FastUnGzipOutputStreamToArkts()
    let name = this.cj_ptr.getRandomString()
    this.inputStr = prefixPath + name + ".temp"
    this.outStr = prefixPath + name
    this.writer = fileIo.openSync(this.inputStr, fileIo.OpenMode.READ_WRITE | fileIo.OpenMode.CREATE);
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

export class FastUnZlibOutputStream4cj {
  cj_ptr: FastUnZlibOutputStreamToArkts
  writer: fileIo.File
  result: Uint8Array
  inputStr: string
  outStr: string

  public constructor() {
    this.cj_ptr = new global_cjLib.FastUnZlibOutputStreamToArkts()
    let name = this.cj_ptr.getRandomString()
    this.inputStr = prefixPath + name + ".temp"
    this.outStr = prefixPath + name
    this.writer = fileIo.openSync(this.inputStr, fileIo.OpenMode.READ_WRITE | fileIo.OpenMode.CREATE);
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

export class FastInflaterInputStream4cj {
  cj_ptr: FastInflaterInputStreamToArkts
  writer: fileIo.File
  result: Uint8Array
  inputStr: string
  outStr: string

  public constructor() {
    this.cj_ptr = new global_cjLib.FastInflaterInputStreamToArkts()
    let name = this.cj_ptr.getRandomString()
    this.inputStr = prefixPath + name + ".temp"
    this.outStr = prefixPath + name
    this.writer = fileIo.openSync(this.inputStr, fileIo.OpenMode.READ_WRITE | fileIo.OpenMode.CREATE);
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

export class FastUnGzipInputStream4cj {
  cj_ptr: FastUnGzipInputStreamToArkts
  writer: fileIo.File
  result: Uint8Array
  inputStr: string
  outStr: string

  public constructor() {
    this.cj_ptr = new global_cjLib.FastUnGzipInputStreamToArkts()
    let name = this.cj_ptr.getRandomString()
    this.inputStr = prefixPath + name + ".temp"
    this.outStr = prefixPath + name
    this.writer = fileIo.openSync(this.inputStr, fileIo.OpenMode.READ_WRITE | fileIo.OpenMode.CREATE);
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

export class FastUnZlibInputStream4cj {
  cj_ptr: FastInflaterInputStreamToArkts
  writer: fileIo.File
  result: Uint8Array
  inputStr: string
  outStr: string

  public constructor() {
    this.cj_ptr = new global_cjLib.FastUnZlibInputStreamToArkts()
    let name = this.cj_ptr.getRandomString()
    this.inputStr = prefixPath + name + ".temp"
    this.outStr = prefixPath + name
    this.writer = fileIo.openSync(this.inputStr, fileIo.OpenMode.READ_WRITE | fileIo.OpenMode.CREATE);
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

