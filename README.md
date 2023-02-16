<div align="center">
<h1>zlib4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.0.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.36.4-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-91%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

## <img alt="" src="./doc/assets/readme-icon-introduction.png" style="display: inline-block;" width=3%/>简介

本仓库是使用仓颉语言重写 zlib 库，参考 https://github.com/madler/zlib，目前标准库已经提供了相关功能，停止维护。

### 特性

- 🚀 支持压缩和解压功能

- 💪 支持流式压缩

- 🛠️ 支持设置压缩头信息（仅支持 GZIP 压缩文件类型）

- 🌍 支持压缩开始前预设字典

## <img alt="" src="./doc/assets/readme-icon-framework.png" style="display: inline-block;" width=3%/> 架构

### 源码目录：

```shell
.
├── README.md
├── doc
│   ├── assets     
│   ├── cjcov
│   ├── design.md
│   ├── feature_api.md
├── src
│   └── deflate.cj
│   └── inflate.cj
│   └── stream.cj
│   └── zlib.cj
│   └── zutil.cj
└── test   
    ├── HLT
    ├── LLT
    └── UT
```

- `doc` 存放库的设计文档、提案、库的使用文档、LLT 用例覆盖报告
- `src` 存放库源码的目录
- `test` 存放测试用例，包括 HLT 用例、LLT 用例和 UT 用例

### 类和接口说明：

详情见 [API](./doc/feature_api.md)

## <img alt="" src="./doc/assets/readme-icon-compile.png" style="display: inline-block;" width=3%/> 使用说明

### 编译

```shell
git clone https://gitee.com/HW-PLLab/zlib4cj.git     ---> 拉取代码
git clone https://gitee.com/HW-PLLab/testJekins.git  ---> 拉取编译脚本
cd zlib4cj;   进入到zlib4cj目录下
cp -r ../testJekins/src/ci_test .   ---> 将ci_test 复制到zlib4cj的根目录下

python3 ci_test/main.py build   ---> 编译
python3 ci_test/main.py test   ---> 执行 test/LLT 用例 
cpm build
```
test/LLT 用例书写参考：https://gitee.com/HW-PLLab/cangjie-library-pages/wikis 的门禁测试脚本使用方式

### 功能示例

#### zlib 使用示例

```cangjie

from zlib4cj import zlib.*
from std import collection.* 
from std import io.*
from std import os.posix.*
from std import fs.*

main() { 
    var path: String = getcwd()
    var fileName: String = "${path}/zlib_01_test.md"
    var data: Array<UInt8> = readFile(fileName) 
    // level: 0-9 success
    for(j in 0..9) {
        let buf: ArrayList<UInt8> = Zlib.compress(data, level: UInt32(j))
        let arr: Array<UInt8> = Array<UInt8>(buf.size, { i => buf[i] })
        let result: ArrayList<UInt8> = Zlib.uncompress(arr)
        
        if(checkResult(data, result, "testCompressAndUncompress") != 0) {
            return -1
        }
        return 0
    }  
    return 0
}

func readFile(path: String): Array<UInt8> { 
    var data = Array<UInt8>()
    var fs = File(path, OpenOption.Open(true, false) )
    var readnum: Int64 = 0
    if (fs.canRead()) {
        data = fs.readToEnd()
    }
    return data
}   
func compareBuffer(input: Array<UInt8>, uncompr: ArrayList<UInt8>): Bool {
    if (input.size != uncompr.size) {
        return false
    }
    for (i in 0..input.size) {
        if (input[i] != uncompr[i]) {
            return false
        }
    }
    return true
}
func checkResult(input: Array<UInt8>, uncompr: ArrayList<UInt8>, desc: String): Int64 {
    if (compareBuffer(input, uncompr)) {
        return 0
    } else {
        return -1
    }
}
```

运行结果如下：

```cangjie
successed: testCompressAndUncompress
```

madler@alumni.caltech.edu

## <img alt="" src="./doc/assets/readme-icon-contribute.png" style="display: inline-block;" width=3%/>参与贡献

欢迎给我们提交 PR，欢迎给我们提交 issue，欢迎参与任何形式的贡献。
