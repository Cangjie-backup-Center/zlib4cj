## zlib4cj 库

### 介绍
该库提供流式压缩和解压功能、整体压缩和解压功能。
注意：压缩及解压中，wrap 设置需一致。

### 1 zlib 格式支持

前置条件：NA 

场景：
1. 支持zlib文件压缩、解压缩功能。

约束：NA

性能： 支持版本几何性能持平

可靠性： NA

#### 1.1 zlib 压缩功能

##### 1.1.1 主要接口

###### class Zlib

```cangjie
public class Zlib { 
    /*
     * 将数组 inbuf 中的数据，以指定的压缩级别进行压缩
     * 
     * 参数 inbuf - 将数组 inbuf 中的数据进行压缩 
     * 参数 level - 压缩级别 (0-9)，默认值为 LEVEL_DEFAULT_COMPRESSION 
     *              (压缩级别, LEVEL_DEFAULT_COMPRESSION = 6) 
     * 参数 wrap - 压缩文件格式 ZLIB 
     *
     * 返回值 ArrayList<UInt8> - 压缩后的数据封装成 ArrayList<UInt8> 格式返回 
     */
    public static func compress(inbuf: Array<UInt8>, level!: UInt32 = LEVEL_DEFAULT_COMPRESSION, wrap: ZLIB): ArrayList<UInt8> 
}
```

##### 1.1.2 示例

代码如下：

```cangjie
from zlib4cj import zlib.*
from std import collection.* 
from std import io.*
from std import os.posix.*
from std import fs.*

main() { 
    var path: String = getcwd()
    var fileName: String = "${path}/README.md"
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
0
```


#### 1.2 zlib 解压功能

##### 1.2.1 主要接口

###### class Zlib

```cangjie
public class Zlib { 
    /*
     * 将数组 inbuf 中的数据进行解压 
     *
     * 参数 inbuf - 将数组 inbuf 中的数据进行解压 
     * 参数 wrap - 压缩文件格式，ZLIB
     *
     * 返回值 ArrayList<UInt8> - 解压后的数据封装成 ArrayList<UInt8> 格式返回 
     */ 
    public static func uncompress(inbuf: Array<UInt8>, wrap: ZLIB): ArrayList<UInt8>
}
```

##### 1.2.2 示例

代码如下：

```cangjie
from zlib4cj import zlib.*
from std import collection.* 
from std import io.*
from std import os.posix.*
from std import fs.*

main() { 
    var path: String = getcwd()
    var fileName: String = "${path}/README.md"
    var data: Array<UInt8> = readFile(fileName) 

    // wrap: ZLIB success
    if(testCompressAndUncompress(data) != 0) {
        return -1
    } 
    return 0
}

func testCompressAndUncompress(data: Array<UInt8>): Int64 {
    let buf: ArrayList<UInt8> = Zlib.compress(data, wrap: ZLIB)
    let arr: Array<UInt8> = Array<UInt8>(buf.size, { i => buf[i] })
    let result: ArrayList<UInt8> = Zlib.uncompress(arr, wrap: ZLIB)
    return checkResult(data, result, "testCompressAndUncompress")     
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
0
```