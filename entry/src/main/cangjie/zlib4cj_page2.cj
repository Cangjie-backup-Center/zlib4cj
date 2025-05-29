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
import std.runtime.*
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

let  Buffer100M = Array<Byte>(1024 * 1024 * 100, item: 0)

func FileCopy(file: File, buffer: Array<Byte>): Int64 {
    let buf = Array<Byte>(1024, item: 0)
    var readSize = file.read(buf)
    var index = 0
    while (readSize > 0) {
        buf.copyTo(buffer, 0, index, readSize)
        index += readSize
        readSize = file.read(buf)
    }
    return index
}

@HybridComponentEntry
@Component
class Zlib4cj_page2 {
//    @State var selectedSize = "1MB.txt"
    @State var isTesting = false
    @State var performanceResults = ""
    @State var printStr = ""
    let sizeOptions: Array<(String, String)> = [
//        ( '100MB', '100MB.txt' ),
        ( '10MB', '10MB.txt' ),
        ( '1MB', '1MB.txt' )
    ]
    func build() {
       Flex(FlexParams(wrap: FlexWrap.Wrap)) {
            // 选择文件按钮
            Column() {
                Button('性能测试')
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

                Text(this.performanceResults)
                  .fontSize(16)
                  .margin(top: 20, bottom: 20 )
                  .padding(16)
                  .backgroundColor(0xf5f5f5)
                  .width(90.percent)
                Text(this.printStr)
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
//        Hilog.error(123, "liyanqing", "this.selectedSize==${this.selectedSize}")

//
        let that = this
        spawn {=>
            let sber = StringBuilder()
            for (ab in sizeOptions) {
                let filename = ab[1]
//                Hilog.error(123, "liyanqing", "start=${filename}")
                sber.append("${ab[1]}(${ab[0]})测试结果\r\n")
                try {
                    that.deflate_test(filename, sber)
                    that.inflate_test(filename, sber)
                    that.zlib_test(filename, sber)
                    that.unzlib_test(filename, sber)
                    that.gzip_test(filename, sber)
                    that.unGzip_test(filename, sber )
                } catch (e: Exception) {
                    Hilog.error(123, "liyanqing", "error")
                }
                sber.append("\r\n")
            }
            that.performanceResults = "zlib4cj: success"
            that.printStr = sber.toString()
            that.isTesting = false
        }
    }

    func deflate_test(selectedSize: String, sber: StringBuilder) {
        let srcFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}", Open(true, false))
        let outFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}.DEFLATE", OpenOption.CreateOrTruncate(true))
        let start = DateTime.now().toUnixTimeStamp().toNanoseconds()
            let size = FileCopy(srcFile, Buffer100M)
            let arr = Zlib.compress(Buffer100M[0..size], wrap: WrapType.DEFLATE)
            outFile.write(arr.toArray())
        let end = DateTime.now().toUnixTimeStamp().toNanoseconds()
        sber.append("deflate:    ${(end- start) / 1000000}ms(压缩率: ${Float64(outFile.length) / Float64(srcFile.length) * 100.0}%)\r\n")
        srcFile.close()
        outFile.close()
    }
    func inflate_test(selectedSize: String, sber: StringBuilder) {
        let srcFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}.DEFLATE", Open(true, false))
        let outFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}.DEFLATE.cj", OpenOption.CreateOrTruncate(true))
        let start = DateTime.now().toUnixTimeStamp().toNanoseconds()
            let size = FileCopy(srcFile, Buffer100M)
            uncompress(Buffer100M[0..size], outFile , wrap: WrapType.DEFLATE)

        let end = DateTime.now().toUnixTimeStamp().toNanoseconds()
            srcFile.close()
            outFile.close()
        sber.append("inflate:     ${(end- start) / 1000000}ms\r\n")
    }
    func zlib_test (selectedSize: String, sber: StringBuilder) {
        let srcFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}", Open(true, false))
        let outFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}.ZLIB", OpenOption.CreateOrTruncate(true))
        let start = DateTime.now().toUnixTimeStamp().toNanoseconds()
            let size = FileCopy(srcFile, Buffer100M)
            let arr = Zlib.compress(Buffer100M[0..size], wrap: WrapType.ZLIB)
        let end = DateTime.now().toUnixTimeStamp().toNanoseconds()
            outFile.write(arr.toArray())
        sber.append("zlib:         ${(end- start) / 1000000}ms(压缩率: ${Float64(outFile.length) / Float64(srcFile.length) * 100.0}%)\r\n")
        srcFile.close()
        outFile.close()
    }
    func unzlib_test(selectedSize: String, sber: StringBuilder) {
        let srcFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}.ZLIB", Open(true, false))
        let outFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}.ZLIB.cj", OpenOption.CreateOrTruncate(true))
        let start = DateTime.now().toUnixTimeStamp().toNanoseconds()
            let size = FileCopy(srcFile, Buffer100M)
            uncompress(Buffer100M[0..size],
                        outFile,
                        wrap: WrapType.ZLIB
                    )
        let end = DateTime.now().toUnixTimeStamp().toNanoseconds()
            srcFile.close()
            outFile.close()
        sber.append("unzlib:     ${(end- start) / 1000000}ms\r\n")
    }
    func gzip_test(selectedSize: String, sber: StringBuilder) {
        let srcFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}", Open(true, false))
        let outFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}.GZIP", OpenOption.CreateOrTruncate(true))
        let start = DateTime.now().toUnixTimeStamp().toNanoseconds()
            let arr = gzipCompress(srcFile, outFile)
        let end = DateTime.now().toUnixTimeStamp().toNanoseconds()
        sber.append("gzip:        ${(end- start) / 1000000}ms(压缩率: ${Float64(outFile.length) / Float64(srcFile.length) * 100.0}%)\r\n")
        srcFile.close()
        outFile.close()
    }
    func unGzip_test(selectedSize: String, sber: StringBuilder) {
        let srcFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}.GZIP", Open(true, false))
        let outFile = File("/data/storage/el2/base/haps/entry/files/${selectedSize}.GZIP.cj", OpenOption.CreateOrTruncate(true))
        let start = DateTime.now().toUnixTimeStamp().toNanoseconds()
            gzipUncompress(srcFile, outFile)
        let end = DateTime.now().toUnixTimeStamp().toNanoseconds()
            srcFile.close()
            outFile.close()
        sber.append("ungzip:    ${(end- start) / 1000000}ms\r\n")
    }

}
