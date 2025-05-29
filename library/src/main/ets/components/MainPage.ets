import { requireCJLib } from "libark_interop_loader.so";
import { register_hsp_api } from 'cjhyapiregister';

register_hsp_api()

interface CJLib {
  testCJ(src: string): string
}

