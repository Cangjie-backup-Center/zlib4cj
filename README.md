# cj-zlib仓库说明
本仓库是使用仓颉语言重写zlib库，参考https：//github.com/madler/zlib



# 文件目录说明

> src目录：  存放cjzlib库源码
>
> > zlib.cj文件
> >
> > > - 定义解压/压缩通用且外部可见的常量
> > > - 定义`Zlib`类，提供`compress`和`uncompress`压缩/解压接口
> >
> > zutil.cj文件
> >
> > > - 定义解压/压缩通用且仅内部使用的常量
> > > - 定义数据校验函数`ader32`和`crc32`
> > > - 定义`Stream`类，实现流式操作接口：`setIntData`、`getOutData`、`isInbufEmpty`、`getTotalOut`等
> >
> > deflate.cj文件
> >
> > > - 定义Deflate类，实现压缩功能，提供流式压缩接口：`deflateInit`、`deflate`、`deflateEnd`、`deflateBound`、`setGzipHeader`、`setDictionary`等
> >
> > inflate.cj文件
> >
> > > - 定义Inflate类，实现解压功能，提供流式解压接口：`inflateInit`、`inflate`、`inflateEnd`、`getGzipHeader`、`setDictionary`等
>
> test目录：存放测试用例代码



# 类和接口说明

**Zlib**

- compress： 压缩数据
- uncompress： 解压数据

**Stream**

- isInbufEmpty： 判断输入缓冲区的数据是否消耗完
- setInData： 拷贝新数据到输入缓冲区
- getOutData：  从输出缓冲区拷贝出数据
- getTotalOut： 返回总输出数字节数

**Deflate**

- 继承Stream，可直接使用Stream相关接口

- deflateInit： 绑定输入/输出缓冲区，初始化压缩参数、状态、内部缓冲区
- deflate： 执行压缩任务
- deflateEnd： 压缩完成后检查状态
- deflateBound： 根据源数据大小返回压缩数据最大尺寸
- setDictionary： 压缩开始前预设字典（deflateInit之后，deflate之前调用）
- setGzipHeader： 压缩文件类型选择GZIP时，用来设置gzip格式头信息（deflateInit之后，deflate之前调用）

**Inflate**

- 继承Stream，可直接使用Stream相关接口

- inflateInit： 绑定输入/输出缓冲区，初始化解压参数、状态、内部缓冲区
- inflate： 执行解压任务
- inflateEnd： 解压完成后检查状态
- setDictionary： 设置字典，inflateInit之后inflate之前调用  或  inflate返回Z_NEED_DICT后调用
- getGzipHeader： 解压gzip格式文件数据后，调用此接口获取gzip格式信息

