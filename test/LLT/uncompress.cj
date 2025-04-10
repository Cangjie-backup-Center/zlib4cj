// DEPENDENCE: zlib_01_test.md
// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import zlib4cj.*

import std.process.*
import std.fs.*
import std.time.*
import std.collection.ArrayList

func runBench():Unit{
    var path: String = Process.current.workingDirectory.toString()
    var fileName: String = "${path}/zlib_01_test.md"
    var data: Array<UInt8> = Array<UInt8>()

    data = File.readFrom(fileName)
    let compressAfterData_9 = Zlib.compress(data, level: UInt32(9), wrap: ZLIB)
    let arr_9 = Array<UInt8>(compressAfterData_9.size, { i => compressAfterData_9[i]})

    let compressAfterData_1 = Zlib.compress(data, level: UInt32(0), wrap: ZLIB)
    let arr_1 = Array<UInt8>(compressAfterData_1.size, { i => compressAfterData_1[i]})

    var n = 10000
	var s = DateTime.now().nanosecond
	for (i in 0..n){
		Zlib.uncompress(arr_1, wrap: ZLIB)
	}
	var e = DateTime.now().nanosecond
    print("[ PASSED ] CASE: zlib_uncompress_10K_level0_${n} (${e-s} ns, ${Float64(e-s)/Float64(n)} ns/op)\n", flush:true)

    var s1 = DateTime.now().nanosecond
	for (i in 0..n){
		Zlib.uncompress(arr_9, wrap: ZLIB)
	}
	var e1 = DateTime.now().nanosecond
    print("[ PASSED ] CASE: zlib_uncompress_10K_level9_${n} (${e1-s1} ns, ${Float64(e1-s1)/Float64(n)} ns/op)\n", flush:true)


    data = Array<UInt8>(1024*1024*100,repeat:UInt8(49))
    let compressAfterData100M_9 = Zlib.compress(data, level: UInt32(9), wrap: ZLIB)
    let arr100M_9 = Array<UInt8>(compressAfterData100M_9.size, { i => compressAfterData100M_9[i]})

    let compressAfterData100M_1 = Zlib.compress(data, level: UInt32(0), wrap: ZLIB)
    let arr100M_1 = Array<UInt8>(compressAfterData100M_1.size, { i => compressAfterData100M_1[i]})

    n = 10
	s = DateTime.now().nanosecond
	for (i in 0..n){
		Zlib.uncompress(arr100M_1, wrap: ZLIB)
	}

	e = DateTime.now().nanosecond
    print("[ PASSED ] CASE: zlib_uncompress_100M_level0_${n} (${e-s} ns, ${Float64(e-s)/Float64(n)} ns/op)\n", flush:true)

    s1 = DateTime.now().nanosecond
	for (i in 0..n){
		Zlib.uncompress(arr100M_9, wrap: ZLIB)
	}
	e1 = DateTime.now().nanosecond
    print("[ PASSED ] CASE: zlib_uncompress_100M_level9_${n} (${e1-s1} ns, ${Float64(e1-s1)/Float64(n)} ns/op)\n", flush:true)

}

main(){
	println("TCS: zlib_uncompress, time elapsed: 1 ns, RESULT:")
    runBench()
}