import { TodoDataManager } from '../../mock/TodoDataManager';
import { TodoSection } from '../components/TodoSection';
import { ExtInfo, FilterInfo } from '../../mock/TitleDataManager';
import { SectionParam } from '../../types/Types';
import { AppStorageV2 } from '@kit.ArkUI';
import { BreakpointType, GlobalInfoModel } from '@ohos_agcit/daily_schedule_utils';

@ComponentV2
export struct TodoSectionList {
  @Local maxLen: number = 16
  @Local globalInfo: GlobalInfoModel =
    AppStorageV2.connect<GlobalInfoModel>(GlobalInfoModel, () => new GlobalInfoModel())!;
  @Param labels: string[] = []
  @Param params: SectionParam[] = []
  @Param onScrollStartInvoke: () => void = () => {
  }
  @Param onScrollEdgeInvoke: () => void = () => {
  }
  scroller: Scroller = new Scroller()
  dataManager: TodoDataManager = TodoDataManager.instance
  statusManager: FilterInfo = FilterInfo.instance
  extInfo: ExtInfo = ExtInfo.instance

  /**
   * 监听断点变化
   * @param index
   */
  @Monitor('globalInfo.currentBreakpoint')
  onCurrentBreakpointChange() {
    this.maxLen = new BreakpointType<number>({
      sm: 16,
      md: 32,
      lg: 48,
    }).getValue(this.globalInfo.currentBreakpoint)
  }

  build() {
    Scroll(this.scroller) {
      Column() {
        ForEach(this.params, (item: SectionParam, index: number) => {
          if (item.isShow) {
            TodoSection({
              label: item.label,
              todoItems: item.data,
              sectionKind: item.sectionKind,
              maxLen: this.maxLen,
              // Mock: UpdateTodoPlanTimeVM 已删除（第二十六组），移除修改功能
            }).id(`todo_section_${item.sectionKind}`)
          }
        }, (item: SectionParam) => JSON.stringify(item))
      }
      .zIndex(1)
    }
    .onDidScroll((xOffset: number, yOffset: number, scrollState: ScrollState) => {
      if (yOffset > 0) {
        this.onScrollStartInvoke()
      }
    })
    .onScrollEdge((side: Edge) => {
      if (side === Edge.Top) {
        this.onScrollEdgeInvoke()
      }
    })
    .width('100%')
    .height('100%')
    .align(Alignment.TopStart)
  }
}
