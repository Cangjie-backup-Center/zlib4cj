import { requireCJLib } from "libark_interop_loader.so";
import { register_hsp_api } from 'cjhyapiregister';
import { router } from "@kit.ArkUI";

register_hsp_api()

interface CJLib {
  testCJ(src: string): string
}

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
    Row() {
      Column() {
        Text(this.message)
          .fontSize(50)
          .fontWeight(FontWeight.Bold)

        Button("fflate 一次性测试")
          .borderRadius(8)
          .margin(20)
          .fontSize(15)
          .fontWeight(FontWeight.Bold)
          .margin({ top: 32 })
          .padding({ left: 10 })
          .width('150')
          .height('50')
          .onClick((event?: ClickEvent) => {
            router.pushUrl({url: 'pages/All/fflateAllTest'})
          })

        Button("fflate ArrayBuffer 一次性测试")
          .borderRadius(8)
          .margin(20)
          .fontSize(15)
          .fontWeight(FontWeight.Bold)
          .margin({ top: 32 })
          .padding({ left: 10 })
          .width('150')
          .height('50')
          .onClick((event?: ClickEvent) => {
            router.pushUrl({url: 'pages/All/fflateArrayBufferAllTest'})
          })

        Button("pako测试")
          .borderRadius(8)
          .margin(20)
          .fontSize(15)
          .fontWeight(FontWeight.Bold)
          .margin({ top: 32 })
          .padding({ left: 10 })
          .width('150')
          .height('50')
          .onClick((event?: ClickEvent) => {
            router.pushUrl({url: 'pages/pako'})
          })

        Button("pakoCangjieforArK测试")
          .borderRadius(8)
          .margin(20)
          .fontSize(15)
          .fontWeight(FontWeight.Bold)
          .margin({ top: 32 })
          .padding({ left: 10 })
          .width('150')
          .height('50')
          .onClick((event?: ClickEvent) => {
            router.pushUrl({url: 'pages/pakoHybird'})
          })

        Button("zlib4cj测试")
          .borderRadius(8)
          .margin(20)
          .fontSize(15)
          .fontWeight(FontWeight.Bold)
          .margin({ top: 32 })
          .padding({ left: 10 })
          .width('150')
          .height('50')
          .onClick((event?: ClickEvent) => {
            router.pushUrl({url: 'pages/zlib4cj_page'})
          })

        Button($r("app.string.Jump_to_pakoTes"), { type: ButtonType.Normal, stateEffect: true })
          .borderRadius(8)
          .margin(20)
          .fontSize(15)
          .fontWeight(FontWeight.Bold)
          .margin({ top: 32 })
          .padding({ left: 10 })
          .width('150')
          .height('50')
          .onClick((event?: ClickEvent) => {
            router.pushUrl({ url: "pages/PakoTest" })
          })
      }
      .width('100%')
    }
    .height('100%')
    .width('100%')
  }
}