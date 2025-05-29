import { CJHybridComponentV2 } from 'cjhybridview';
import { register_hsp_api } from 'cjhyapiregister';
import taskpool from '@ohos.taskpool';
import {
  CopyRawFilesTask,
} from '../utils/pakoTask';
import { GlobalContext } from '../entryability/GlobalContext';

register_hsp_api()

@Entry
@Component
struct Zlib4cj_page {
  @State message: string = 'Hello World';

  async copyRawFile() {
    await taskpool.execute(new taskpool.Task(CopyRawFilesTask, "1MB.txt", GlobalContext.getContext().getObject("context") as Context, getContext() ));
    await taskpool.execute(new taskpool.Task(CopyRawFilesTask, "10MB.txt", GlobalContext.getContext().getObject("context") as Context, getContext() ));
    await taskpool.execute(new taskpool.Task(CopyRawFilesTask, "100MB.txt", GlobalContext.getContext().getObject("context") as Context, getContext() ))
  }

  aboutToAppear(): void {
    this.copyRawFile()
    return;
  }
  build() {
    Column() {
      CJHybridComponentV2({
        library: 'ohos_app_cangjie_entry',
        component: 'Zlib4cj_page2'
      })
    }
    .height('100%')
    .width('100%')
  }
}
