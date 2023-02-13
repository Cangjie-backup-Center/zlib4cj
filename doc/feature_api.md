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

main() { 
    var fileName: String = "../../../../README.md"
    var data: Array<UInt8> = readFile(fileName) 
    // wrap: ZLIB success
    testCompressAndUncompress(data)     
}

func testCompressAndUncompress(data: Array<UInt8>): Unit {
    let buf: ArrayList<UInt8> = Zlib.compress(data，wrap: ZLIB)
    let arr: Array<UInt8> = Array<UInt8>(buf.size(), { i => buf[i] })
    let result: ArrayList<UInt8> = Zlib.uncompress(arr，wrap: ZLIB)
    checkResult(data, result, "testCompressAndUncompress")     
}
func readFile(path: String): Array<UInt8> { 
    var data = Array<UInt8>()
    var fs = FileStream(path)
    var readnum: Int64 = 0
    if (fs.openFile()) {
        data = fs.readAllBytes()
    }
    return data
}   
func compareBuffer(input: Array<UInt8>, uncompr: ArrayList<UInt8>): Bool {
    if (input.size() != uncompr.size()) {
        return false
    }
    for (i in 0..input.size()) {
        if (input[i] != uncompr[i]) {
            return false
        }
    }
    return true
}
func checkResult(input: Array<UInt8>, uncompr: ArrayList<UInt8>, desc: String): Unit {
    if (compareBuffer(input, uncompr)) {
        print("successed: ${desc}\n")
    } else {
        print("failed: ${desc}\n")
    }
}
```

运行结果如下：

```cangjie
successed: testCompressAndUncompress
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

main() { 
    var fileName: String = "../../../../README.md"
    var data: Array<UInt8> = readFile(fileName) 
    // wrap: ZLIB success
    testCompressAndUncompress(data)     
}

func testCompressAndUncompress(data: Array<UInt8>): Unit {
    let buf: ArrayList<UInt8> = Zlib.compress(data，wrap: ZLIB)
    let arr: Array<UInt8> = Array<UInt8>(buf.size(), { i => buf[i] })
    let result: ArrayList<UInt8> = Zlib.uncompress(arr，wrap: ZLIB)
    checkResult(data, result, "testCompressAndUncompress")     
}
func readFile(path: String): Array<UInt8> { 
    var data = Array<UInt8>()
    var fs = FileStream(path)
    var readnum: Int64 = 0
    if (fs.openFile()) {
        data = fs.readAllBytes()
    }
    return data
}   
func compareBuffer(input: Array<UInt8>, uncompr: ArrayList<UInt8>): Bool {
    if (input.size() != uncompr.size()) {
        return false
    }
    for (i in 0..input.size()) {
        if (input[i] != uncompr[i]) {
            return false
        }
    }
    return true
}
func checkResult(input: Array<UInt8>, uncompr: ArrayList<UInt8>, desc: String): Unit {
    if (compareBuffer(input, uncompr)) {
        print("successed: ${desc}\n")
    } else {
        print("failed: ${desc}\n")
    }
}
```

运行结果如下：

```cangjie
successed: testCompressAndUncompress
```

### 2 DEFLATE 格式支持

前置条件：NA 

场景：
1. 支持三种格式的文件压缩，解压缩功能。

约束：

性能： 支持版本几何性能持平

可靠性： NA

#### 2.1 DEFLATE 压缩功能

##### 2.1.1 主要接口

###### class Zlib

```cangjie
public class Zlib { 
    /*
     * 将数组 inbuf 中的数据，以指定的压缩级别进行压缩
     * 
     * 参数 inbuf - 将数组 inbuf 中的数据进行压缩 
     * 参数 level - 压缩级别 (0-9)，默认值为 LEVEL_DEFAULT_COMPRESSION 
     *              (压缩级别, LEVEL_DEFAULT_COMPRESSION = 6) 
     * 参数 wrap - 压缩文件格式 DEFLATE 
     *
     * 返回值 ArrayList<UInt8> - 压缩后的数据封装成 ArrayList<UInt8> 格式返回 
     */
    public static func compress(inbuf: Array<UInt8>, level!: UInt32 = LEVEL_DEFAULT_COMPRESSION, wrap: DEFLATE): ArrayList<UInt8> 
}
```

##### 2.1.2 示例

代码如下：

```cangjie
from zlib4cj import zlib.*
from std import collection.* 
from std import io.*

main() { 
    var fileName: String = "../../../../README.md"
    var data: Array<UInt8> = readFile(fileName) 
    // wrap: ZLIB success
    testCompressAndUncompress(data)     
}

func testCompressAndUncompress(data: Array<UInt8>): Unit {
    let buf: ArrayList<UInt8> = Zlib.compress(data，wrap: DEFLATE)
    let arr: Array<UInt8> = Array<UInt8>(buf.size(), { i => buf[i] })
    let result: ArrayList<UInt8> = Zlib.uncompress(arr，wrap: DEFLATE)
    checkResult(data, result, "testCompressAndUncompress")     
}
func readFile(path: String): Array<UInt8> { 
    var data = Array<UInt8>()
    var fs = FileStream(path)
    var readnum: Int64 = 0
    if (fs.openFile()) {
        data = fs.readAllBytes()
    }
    return data
}   
func compareBuffer(input: Array<UInt8>, uncompr: ArrayList<UInt8>): Bool {
    if (input.size() != uncompr.size()) {
        return false
    }
    for (i in 0..input.size()) {
        if (input[i] != uncompr[i]) {
            return false
        }
    }
    return true
}
func checkResult(input: Array<UInt8>, uncompr: ArrayList<UInt8>, desc: String): Unit {
    if (compareBuffer(input, uncompr)) {
        print("successed: ${desc}\n")
    } else {
        print("failed: ${desc}\n")
    }
}
```

运行结果如下：

```cangjie
successed: testCompressAndUncompress
```


#### 2.2 DEFLATE 解压功能

##### 2.2.1 主要接口

###### class Zlib

```cangjie
public class Zlib { 

    /*
     * 将数组 inbuf 中的数据进行解压 
     *
     * 参数 inbuf - 将数组 inbuf 中的数据进行解压 
     * 参数 wrap - 压缩文件格式，DEFLATE
     *
     * 返回值 ArrayList<UInt8> - 解压后的数据封装成 ArrayList<UInt8> 格式返回 
     */ 
    public static func uncompress(inbuf: Array<UInt8>, wrap: DEFLATE): ArrayList<UInt8>
}

```

##### 2.2.2 示例

代码如下：

```cangjie
from zlib4cj import zlib.*
from std import collection.* 
from std import io.*

main() { 
    var fileName: String = "../../../../README.md"
    var data: Array<UInt8> = readFile(fileName) 
    // wrap: ZLIB success
    testCompressAndUncompress(data)     
}

func testCompressAndUncompress(data: Array<UInt8>): Unit {
    let buf: ArrayList<UInt8> = Zlib.compress(data，wrap: DEFLATE)
    let arr: Array<UInt8> = Array<UInt8>(buf.size(), { i => buf[i] })
    let result: ArrayList<UInt8> = Zlib.uncompress(arr，wrap: DEFLATE)
    checkResult(data, result, "testCompressAndUncompress")     
}
func readFile(path: String): Array<UInt8> { 
    var data = Array<UInt8>()
    var fs = FileStream(path)
    var readnum: Int64 = 0
    if (fs.openFile()) {
        data = fs.readAllBytes()
    }
    return data
}   
func compareBuffer(input: Array<UInt8>, uncompr: ArrayList<UInt8>): Bool {
    if (input.size() != uncompr.size()) {
        return false
    }
    for (i in 0..input.size()) {
        if (input[i] != uncompr[i]) {
            return false
        }
    }
    return true
}
func checkResult(input: Array<UInt8>, uncompr: ArrayList<UInt8>, desc: String): Unit {
    if (compareBuffer(input, uncompr)) {
        print("successed: ${desc}\n")
    } else {
        print("failed: ${desc}\n")
    }
}
```

运行结果如下：

```cangjie
successed: testCompressAndUncompress
```

### 3 GZIP 格式支持

前置条件：NA 

场景：
1. 支持GZIP格式的文件压缩，解压缩功能。

约束：

性能： 与对标库指定接口持平

可靠性： NA

#### 3.1 GZIP 压缩功能

##### 3.1.1 主要接口

###### class Zlib

```cangjie
public class Zlib { 
    /*
     * 将数组 inbuf 中的数据，以指定的压缩级别进行压缩
     * 
     * 参数 inbuf - 将数组 inbuf 中的数据进行压缩 
     * 参数 level - 压缩级别 (0-9)，默认值为 LEVEL_DEFAULT_COMPRESSION 
     *              (压缩级别, LEVEL_DEFAULT_COMPRESSION = 6) 
     * 参数 wrap - 压缩文件格式 GZIP 
     *
     * 返回值 ArrayList<UInt8> - 压缩后的数据封装成 ArrayList<UInt8> 格式返回 
     */
    public static func compress(inbuf: Array<UInt8>, level!: UInt32 = LEVEL_DEFAULT_COMPRESSION, wrap: GZIP): ArrayList<UInt8> 
}
```

##### 3.1.2 示例

代码如下：

```cangjie
from zlib4cj import zlib.*
from std import collection.* 
from std import io.*

main() { 
    var fileName: String = "../../../../README.md"
    var data: Array<UInt8> = readFile(fileName) 
    // wrap: ZLIB success
    testCompressAndUncompress(data)     
}

func testCompressAndUncompress(data: Array<UInt8>): Unit {
    let buf: ArrayList<UInt8> = Zlib.compress(data，wrap: GZIP)
    let arr: Array<UInt8> = Array<UInt8>(buf.size(), { i => buf[i] })
    let result: ArrayList<UInt8> = Zlib.uncompress(arr，wrap: GZIP)
    checkResult(data, result, "testCompressAndUncompress")     
}
func readFile(path: String): Array<UInt8> { 
    var data = Array<UInt8>()
    var fs = FileStream(path)
    var readnum: Int64 = 0
    if (fs.openFile()) {
        data = fs.readAllBytes()
    }
    return data
}   
func compareBuffer(input: Array<UInt8>, uncompr: ArrayList<UInt8>): Bool {
    if (input.size() != uncompr.size()) {
        return false
    }
    for (i in 0..input.size()) {
        if (input[i] != uncompr[i]) {
            return false
        }
    }
    return true
}
func checkResult(input: Array<UInt8>, uncompr: ArrayList<UInt8>, desc: String): Unit {
    if (compareBuffer(input, uncompr)) {
        print("successed: ${desc}\n")
    } else {
        print("failed: ${desc}\n")
    }
}
```

运行结果如下：

```cangjie
successed: testCompressAndUncompress
```

#### 3.2 GZIP 解压功能

##### 3.2.1 主要接口

###### class Zlib

```cangjie
public class Zlib { 
    /*
     * 将数组 inbuf 中的数据进行解压 
     *
     * 参数 inbuf - 将数组 inbuf 中的数据进行解压 
     * 参数 wrap - GZIP
     *
     * 返回值 ArrayList<UInt8> - 解压后的数据封装成 ArrayList<UInt8> 格式返回 
     */ 
    public static func uncompress(inbuf: Array<UInt8>, wrap: GZIP): ArrayList<UInt8>
}
```

##### 3.2.2 示例

代码如下：

```cangjie
from zlib4cj import zlib.*
from std import collection.* 
from std import io.*

main() { 
    var fileName: String = "../../../../README.md"
    var data: Array<UInt8> = readFile(fileName) 
    // wrap: ZLIB success
    testCompressAndUncompress(data)     
}

func testCompressAndUncompress(data: Array<UInt8>): Unit {
    let buf: ArrayList<UInt8> = Zlib.compress(data，wrap: GZIP)
    let arr: Array<UInt8> = Array<UInt8>(buf.size(), { i => buf[i] })
    let result: ArrayList<UInt8> = Zlib.uncompress(arr，wrap: GZIP)
    checkResult(data, result, "testCompressAndUncompress")     
}
func readFile(path: String): Array<UInt8> { 
    var data = Array<UInt8>()
    var fs = FileStream(path)
    var readnum: Int64 = 0
    if (fs.openFile()) {
        data = fs.readAllBytes()
    }
    return data
}   
func compareBuffer(input: Array<UInt8>, uncompr: ArrayList<UInt8>): Bool {
    if (input.size() != uncompr.size()) {
        return false
    }
    for (i in 0..input.size()) {
        if (input[i] != uncompr[i]) {
            return false
        }
    }
    return true
}
func checkResult(input: Array<UInt8>, uncompr: ArrayList<UInt8>, desc: String): Unit {
    if (compareBuffer(input, uncompr)) {
        print("successed: ${desc}\n")
    } else {
        print("failed: ${desc}\n")
    }
}
```

运行结果如下：

```cangjie
successed: testCompressAndUncompress
```
