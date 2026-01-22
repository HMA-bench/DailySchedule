import { BreakpointType, GlobalInfoModel, readDataFromRawFile } from '@ohos_agcit/daily_schedule_utils';
import { AppStorageV2 } from '@kit.ArkUI';
// Mock: MergeArrow (fifteenth group: mine page setting components)
import {  MainEntryVM } from '@ohos_agcit/daily_schedule_common_lib';
import { AvoidArea } from '@ohos_agcit/daily_schedule_component_lib';

/**
 * 隐私设置
 */
// Mock: PrivacySetting, PrivacySettingBuilder (eighth group: privacy agreement and privacy setting pages)
@Builder
export function PrivacySettingBuilder() {
  Text('Mock PrivacySetting')
}

@ComponentV2
export struct PrivacySetting {
  vm: MainEntryVM = MainEntryVM.instance;
  @Consumer('appPathStack') appPathStack: NavPathStack = new NavPathStack();
  @Local avoidArea: AvoidArea = AppStorageV2.connect(AvoidArea, () => new AvoidArea(0, 0))!;
  @Local globalInfo: GlobalInfoModel =
    AppStorageV2.connect<GlobalInfoModel>(GlobalInfoModel, () => new GlobalInfoModel())!;

  build() {
    NavDestination(){
      Column() {
        Text('Mock PrivacySetting Component')
      }
      .height('100%')
      .width('100%')
    }
    .backgroundColor($r('sys.color.background_secondary'))
    .padding({ top: px2vp(this.avoidArea.topRectHeight) })
    .title('隐私设置')
  }
}
