package ohos_app_cangjie_entry

import ohos.base.*
import ohos.component.Flex
import ohos.component.FlexParams
import ohos.component.FlexWrap
import ohos.component.Text
import ohos.component.Button
import ohos.component.Column
import ohos.component.Row
import ohos.component.Radio
import ohos.component.ForEach
import ohos.component.CustomView
import ohos.state_manage.LocalStorage
import ohos.state_manage.ObservedProperty
import ohos.state_manage.SubscriberManager
import ohos.state_manage.ViewStackProcessor
import ohos.state_macro_manage.State
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.HybridComponentEntry
import ohos.hybrid_base.CJPageEntry
import ohos.hybrid_base.HybridComponentBase
import cj_res_entry.app
import zlib4cj.*
import std.time.*
import std.io.*
import std.fs.*
import compress.zlib
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.ability.getStageContext
import ohos.resource_manager.ResourceManager
import ohos.base.Color
import ohos.hilog.*
import ohos.file_fs

public func uncompress(inbuf: Array<UInt8>, out: File, wrap!: WrapType = ZLIB): Unit {
        var inflate: Inflate = Inflate()
        if (inflate.inflateInit(wrap: wrap) != Z_OK) {
            return
        }

        var outlen: Int64 = inbuf.size
        var outBuf: Array<UInt8> = Array<UInt8>(outlen, item: 0)
        inflate.setInBuf(inbuf)
        inflate.setOutBuf(outBuf)

        var ret: UInt32
//        var retBuf: ArrayList<UInt8> = ArrayList<UInt8>()
        while (true) {
            ret = inflate.inflate(Z_NO_FLUSH)
            match {
                case ret == Z_OK =>
                    if (inflate.isHaveOutData()) {
                        out.write(outBuf[0..inflate.getOutDataLength()])
                        inflate.resetOutBuf()
                    }
                case ret == Z_STREAM_END =>
                    if (inflate.isHaveOutData()) {
                        out.write(outBuf[0..inflate.getOutDataLength()])
                        inflate.resetOutBuf()
                    }
                    break
                case _ =>
                    return
            }
        }

        if (inflate.inflateEnd() != Z_OK) {
            return
        }
        return
    }

func gzipCompress(srcFile: InputStream, out: File): Unit {

    var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
//    let out = ByteArrayStream()
    var compressOutputStream: zlib.CompressOutputStream = zlib.CompressOutputStream(out, wrap: zlib.WrapType.GzipFormat, bufLen: 10000)
    while (true) {
        var readNum = srcFile.read(tempBuf)
        if (readNum > 0) {
            compressOutputStream.write(tempBuf.slice(0, readNum).toArray())
        } else {
            break
        }
    }
    compressOutputStream.flush()
    compressOutputStream.close()
//    out
}


func gzipUncompress(srcFile: InputStream, destFile: OutputStream): Unit {

//    let  destFile = ByteArrayStream()
    var tempBuf: Array<UInt8> = Array<UInt8>(1024, item: 0)
    var decompressInputStream: zlib.DecompressInputStream = zlib.DecompressInputStream(srcFile, wrap: zlib.WrapType.GzipFormat, bufLen: 10000)
    while (true) {
        var readNum = decompressInputStream.read(tempBuf)
        if (readNum <= 0) {
            break
        }
        destFile.write(tempBuf.slice(0, readNum).toArray())
    }
    decompressInputStream.close()
}

@HybridComponentEntry
@Component
class Zlib4cj_page {
    @State var selectedSize = "1MB.txt"
    @State var isTesting = false
    @State var performanceResults = ""
    let sizeOptions: Array<(String, String)> = [
        ( '1MB', '1MB.txt' ),
        ( '10MB', '10MB.txt' ),
        ( '100MB', '100MB.txt' )
    ]
    func build() {
       Flex(FlexParams(wrap: FlexWrap.Wrap)) {
            // 选择文件按钮
            Column() {
                Text('选择测试文件大小：')
                Row{
                    ForEach(this.sizeOptions, itemGeneratorFunc: { ab: (String, String), _: Int64 =>
                        Row(){
                            Radio(group: "radioGroup", value: ab[1]).checked(this.selectedSize == ab[1]).height(50).width(50)
                                .onChange({bool =>
                                    if (bool) {
                                      this.selectedSize = ab[1]
                                    }
                                })
                            Text(ab[0])
                        }
                    })
                }.width(100.percent)
                Button('DEFLATE 性能测试')
                    .fontSize(18)
                    .fontColor(Color.BLACK)
                    .height(30)
                    .width(300)
                    .margin(top: 10)
                    .backgroundColor(0x12939f)
                    .enabled(!this.isTesting)
                    .onClick( {=>
                      this.performanceTest("DEFLATE")
                    })
                Button('inflate 性能测试')
                    .fontSize(18)
                    .fontColor(Color.BLACK)
                    .height(30)
                    .width(300)
                    .margin(top: 10)
                    .backgroundColor(0x12939f)
                    .enabled(!this.isTesting)
                    .onClick( {=>
                      this.performanceTest("INFLATE")
                    })
                Button('GZIP 性能测试')
                    .fontSize(18)
                    .fontColor(Color.BLACK)
                    .height(30)
                    .width(300)
                    .margin(top: 10)
                    .backgroundColor(0x12939f)
                    .enabled(!this.isTesting)
                    .onClick( {=>
                      this.performanceTest("GZIP")
                    })
                Button('UNGZIP 性能测试')
                    .fontSize(18)
                    .fontColor(Color.BLACK)
                    .height(30)
                    .width(300)
                    .margin(top: 10)
                    .backgroundColor(0x12939f)
                    .enabled(!this.isTesting)
                    .onClick( {=>
                      this.performanceTest("UNGZIP")
                    })
                Button('ZLIB 性能测试')
                    .fontSize(18)
                    .fontColor(Color.BLACK)
                    .height(30)
                    .width(300)
                    .margin(top: 10)
                    .backgroundColor(0x12939f)
                    .enabled(!this.isTesting)
                    .onClick( {=>
                      this.performanceTest("ZLIB")
                    })
                Button('UNZLIB 性能测试')
                    .fontSize(18)
                    .fontColor(Color.BLACK)
                    .height(30)
                    .width(300)
                    .margin(top: 10)
                    .backgroundColor(0x12939f)
                    .enabled(!this.isTesting)
                    .onClick( {=>
                      this.performanceTest("UNZLIB")
                    })

                Text(this.performanceResults)
                  .fontSize(16)
                  .margin(top: 20, bottom: 20 )
                  .padding(16)
                  .backgroundColor(0xf5f5f5)
                  .width(90.percent)
            }
       }
    }
    func performanceTest (method: String) {
        this.isTesting = true
        this.performanceResults = '开始性能测试...\n'
        Hilog.error(123, "liyanqing", "this.selectedSize==${this.selectedSize}")
//        let readFile = File("/data/storage/el2/base/haps/entry/files/"+ )
//        let data: Array<Byte> =
//        if (let Some(v) <- globalAbilityContext) {
//            let stageContext = getStageContext(v)
//            let rm: ResourceManager = ResourceManager.getResourceManager(stageContext)
//             rm.getRawFileContent(this.selectedSize)
//        } else {
//            throw Exception()
//        }
//
        for (i in Directory("/data/storage/el2/base/haps/entry/files")) {
            Hilog.error(123, "liyanqing", "${i.path}")
        }

        let that = this
        spawn {=>
            var result: Int64 =
            match(method) {
                case "ZLIB" =>
                    let srcFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}", Open(true, false))
                    let outFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}.ZLIB", OpenOption.CreateOrTruncate(true))
                    let start = DateTime.now().toUnixTimeStamp().toNanoseconds()
                        let arr = Zlib.compress(srcFile.readToEnd(), wrap: WrapType.DEFLATE)
                        outFile.write(arr.toArray())
                    let end = DateTime.now().toUnixTimeStamp().toNanoseconds()
                        srcFile.close()
                        outFile.close()
                    (end- start)
                case "UNZLIB" =>
                    let srcFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}.ZLIB", Open(true, false))
                    let outFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}.ZLIB.cj", OpenOption.CreateOrTruncate(true))
                    let start = DateTime.now().toUnixTimeStamp().toNanoseconds()
                        uncompress(srcFile.readToEnd(), outFile , wrap: WrapType.DEFLATE)
                    let end = DateTime.now().toUnixTimeStamp().toNanoseconds()
                        srcFile.close()
                        outFile.close()
                    (end- start)
                case "DEFLATE" =>
                    let srcFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}", Open(true, false))
                    let outFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}.DEFLATE", OpenOption.CreateOrTruncate(true))
                    let start = DateTime.now().toUnixTimeStamp().toNanoseconds()
                        let arr = Zlib.compress(srcFile.readToEnd(), level: 1, wrap: WrapType.ZLIB)
                    let end = DateTime.now().toUnixTimeStamp().toNanoseconds()
                        outFile.write(arr.toArray())
                        srcFile.close()
                        outFile.close()
                    (end- start)
                case "INFLATE" =>
//                    let array = arr.toArray()
                        let ac = file_fs.FileFs.access("/data/storage/el2/base/haps/entry/files/${selectedSize}.DEFLATE")
                        Hilog.error(123, "liyanqing", "ac==${ac}")
                    let srcFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}.DEFLATE", Open(true, false))
                    let outFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}.DEFLATE.cj", OpenOption.CreateOrTruncate(true))
                    let start = DateTime.now().toUnixTimeStamp().toNanoseconds()
                        uncompress(srcFile.readToEnd(),
                                    outFile,
                                    wrap: WrapType.ZLIB
                                )
                    let end = DateTime.now().toUnixTimeStamp().toNanoseconds()
                        srcFile.close()
                        outFile.close()
                    (end- start)
                    0
                case "GZIP" =>
                    let srcFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}", Open(true, false))
                    let outFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}.GZIP", OpenOption.CreateOrTruncate(true))
                    let start = DateTime.now().toUnixTimeStamp().toNanoseconds()
                        let arr = gzipCompress(srcFile, outFile)
                    let end = DateTime.now().toUnixTimeStamp().toNanoseconds()
                        srcFile.close()
                        outFile.close()
                    (end- start)
                case "UNGZIP" =>
                    let srcFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}.GZIP", Open(true, false))
                    let outFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}.GZIP.cj", OpenOption.CreateOrTruncate(true))
                    let start = DateTime.now().toUnixTimeStamp().toNanoseconds()
                        gzipUncompress(srcFile, outFile)
                    let end = DateTime.now().toUnixTimeStamp().toNanoseconds()
                        srcFile.close()
                        outFile.close()
                    (end- start)

                case _ => 0
            }
            Hilog.error(123, "liyanqing", "method=${method}, result:${result}.")
//            PromptAction.showToast( message: "${method}: success")
            that.performanceResults ="${method}: success"
            that.isTesting = false
        }
    }
}
