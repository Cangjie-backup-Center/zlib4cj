<div align="center">
<h1>zlib4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v1.1.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.53.20-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-91%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

## <img alt="" src="./doc/assets/readme-icon-introduction.png" style="display: inline-block;" width=3%/>简介

本项目是arkts和仓颉混合工程项目, 支持zlib,DEFLATE,gzip格式压缩和解压缩

### 特性

- 🚀 支持DEFLATE、zlib、gzip格式压缩方式
- 💪 支持DEFLATE、zlib、gzip流式压缩和解压
- 🚀 支持DEFLATE、zlib设置字典压缩和解压
- 🚀 支持解压时自动识别格式解压
- 🚀 支持arkts和仓颉互操作混合工程

## <img alt="" src="./doc/assets/readme-icon-framework.png" style="display: inline-block;" width=3%/> 架构

### 源码目录

```shell
├─AppScope
├─doc
├─entry
│  └─src
│      └─main
│          ├─cangjie
│          └─resources
├─library
│  └─src
│      └─main
│          ├─cangjie
│          │  └─src
│          └─resources
└─hvigor

```


### 类和接口说明：

详情见 [API](https://gitcode.com/Cangjie-TPC/zlib4cj/blob/develop/doc/feature_api.md)

## <img alt="" src="https://raw.gitcode.com/Cangjie-TPC/zlib4cj/files/develop/doc/assets/readme-icon-compile.png" style="display: inline-block;" width=3%/> 使用说明

### 编译构建

1. 通过中心仓下载安装
   ```
   ohpm install @cangjie-tpc/zlib4cj
   ```

2. 通过module引入
   1. 克隆下载项目
   2. 将library模块拷贝到应用项目下
   3. 将library模块当module引用，修改项目下的 build-profile.json5 文件，在 modules 字段添加下面代码
      ```json
      {
      "name": "library",
      "srcPath": "./library"
      }
      ```
   4. 修改自身应用 entry 下的 oh-package.json5 文件，在 dependencies 字段添加 "@cangjie-tpc/zlib4cj": "file:../library"
      ```json
      {
         "name": "entry",
         "version": "1.0.0",
         "description": "Please describe the basic information.",
         "main": "",
         "author": "",
         "license": "",
        "dependencies": {
            "@cangjie-tpc/zlib4cj": "file:../library"
        }
      }
      ```
   5. 修改自身应用 entry/src/main/cangjie 下的 cjpm.toml 文件，在 [dependencies] 字段下添加
      ```toml
      [dependencies.zlib4cj]
      path = "../../../../library/src/main/cangjie"
      ```
   6. 在项目中使用 import zlib4cj.* 引用zlib4cj项目
      ```cangjie
      import zlib4cj.*

## 约束与限制

    在下述版本验证通过：  
        IDE: DevEco Studio 5.0.5 Release(Build Version:5.0.13.200)  
        Cangjie Plugin: DevEco Studio-Cangjie Plugin 5.0.13.200 Canary (Build Version:5.0.13.200)

## 开源协议

本项目基于 [个人：(C) 1995-2022 Jean-loup Gailly and Mark Adler](https://gitcode.com/Cangjie-TPC/zlib4cj/blob/develop/LICENSE) ，请自由的享受和参与开源。

## <img alt="" src="https://raw.gitcode.com/Cangjie-TPC/zlib4cj/files/develop/doc/assets/readme-icon-contribute.png" style="display: inline-block;" width=3%/>参与贡献

欢迎给我们提交 PR，欢迎给我们提交 issue，欢迎参与任何形式的贡献。
