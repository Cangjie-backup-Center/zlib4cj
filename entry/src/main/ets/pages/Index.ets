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
    // RelativeContainer() {
    //   Text(this.message)
    //     .fontSize(40)
    //     .fontWeight(FontWeight.Bold)
    //     .alignRules({
    //       center: { anchor: '__container__', align: VerticalAlign.Center },
    //       middle: { anchor: '__container__', align: HorizontalAlign.Center }
    //     })
    //     .onClick(() => {
    //       const lib = requireCJLib("libohos_app_cangjie_entry.so") as CJLib
    //       this.message = lib.testCJ("Cangjie")
    //     })
    // }
    Row() {
      Column() {
        Text(this.message)
          .fontSize(50)
          .fontWeight(FontWeight.Bold)

        Button($r("app.string.Jump_to_gzip"), { type: ButtonType.Normal, stateEffect: true })
          .borderRadius(8)
          .margin(20)
          .fontSize(15)
          .fontWeight(FontWeight.Bold)
          .margin({ top: 32 })
          .padding({ left: 10 })
          .width('150')
          .height('50')
          .onClick((event?: ClickEvent) => {
            router.pushUrl({ url: "pages/Gzip" })
          })

        Button($r("app.string.Jump_to_deflateDemo"), { type: ButtonType.Normal, stateEffect: true })
          .borderRadius(8)
          .margin(20)
          .fontSize(15)
          .fontWeight(FontWeight.Bold)
          .margin({ top: 32 })
          .padding({ left: 10 })
          .width('150')
          .height('50')
          .onClick((event?: ClickEvent) => {
            router.pushUrl({ url: "pages/DeflateDemo" })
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