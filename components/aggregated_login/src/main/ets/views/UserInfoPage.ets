import { FunctionalButton, functionalButtonComponentManager } from '@kit.ScenarioFusionKit';
import { UserInfo } from '../model/UserInfo';
// Deleted: import { rightArrow } from '../components/RightArrow' (first group: login auxiliary components)
import { AppStorageV2, promptAction } from '@kit.ArkUI';
import {  MainEntryVM } from '@ohos_agcit/daily_schedule_common_lib';
import { AvoidArea } from '@ohos_agcit/daily_schedule_component_lib';

// Mock: rightArrow (first group: login auxiliary components)
@Builder
function rightArrow() {
  SymbolGlyph($r('sys.symbol.chevron_right'))
    .fontColor([$r('sys.color.ohos_id_color_foreground')])
    .opacity(0.3)
    .fontSize('24vp');
}

// Mock: UserInfoPage, UserInfoBuilder (seventh group: user info page)
@Builder
export function UserInfoBuilder() {
  Text('Mock UserInfoPage')
}

@ComponentV2
export struct UserInfoPage {
  vm: MainEntryVM = MainEntryVM.instance;
  @Consumer('appPathStack') appPathStack: NavPathStack = new NavPathStack();
  @Local isShow: boolean = false;
  @Local avoidArea: AvoidArea = AppStorageV2.connect(AvoidArea, () => new AvoidArea(0, 0))!;
  private userInfo : UserInfo = UserInfo.instance;
  @Local nickName: string = this.userInfo.userName;

  build() {
    NavDestination() {
      Column() {
        Text('Mock UserInfoPage Component')
      }
      .height('100%')
      .width('100%')
    }
    .backgroundColor($r('sys.color.background_secondary'))
    .padding({ top: px2vp(this.avoidArea.topRectHeight) })
    .title('个人信息')
    .onBackPressed(() => {
      this.vm.navStack.pop();
      return true;
    });
  }
}
