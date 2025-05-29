package zlib4cj

internal import ohos.ark_interop.JSModule
internal import ohos.ark_interop.JSContext
internal import ohos.ark_interop.JSCallInfo
internal import ohos.ark_interop.JSValue
internal import cj_res_library.app


let EXPORT_MODULE = JSModule.registerModule {
    runtime, exports =>
        exports["deflate"] = runtime.function(deflate).toJSValue()
        exports["deflateRaw"] = runtime.function(deflateRaw).toJSValue()
        exports["gzip"] = runtime.function(gzip).toJSValue()
        exports["inflate"] = runtime.function(inflate).toJSValue()
        exports["inflateRaw"] = runtime.function(inflateRaw).toJSValue()
        exports["ungzip"] = runtime.function(ungzip).toJSValue()

}
