import { hilog } from '@kit.PerformanceAnalysisKit';
import { authentication, loginComponentManager, LoginWithHuaweiIDButton } from '@kit.AccountKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { connection } from '@kit.NetworkKit';
import { common } from '@kit.AbilityKit';
import { readDataFromRawFile } from '@ohos_agcit/daily_schedule_utils';
import { dealAllError,ErrorCode } from '../common/LoginConstants';
import { AppStorageV2, promptAction } from '@kit.ArkUI';
import { JSON } from '@kit.ArkTS';
import { UserInfo } from '../model/UserInfo';
import {  MainEntryVM } from '@ohos_agcit/daily_schedule_common_lib';
import { AvoidArea } from '@ohos_agcit/daily_schedule_component_lib';
import { NavParam, PrivacyContent } from '../model/Index';


// Mock: QuickLoginPage, QuickLoginPageBuilder (sixth group: quick login page and login VM)
@Builder
export function QuickLoginPageBuilder() {
  Text('Mock QuickLoginPage')
}

@ComponentV2
export struct QuickLoginPage {
  vm: MainEntryVM = MainEntryVM.instance;
  @Local quickLoginAnonymousPhone: string = '';
  @Local avoidArea: AvoidArea = AppStorageV2.connect(AvoidArea, () => new AvoidArea(0, 0))!;
  @Local isSelected: boolean = false;
  @Local showPopUp: boolean = false;
  @Local enableStatus: boolean = true;
  @Consumer('appPathStack') appPathStack: NavPathStack = new NavPathStack();

  build() {
    NavDestination() {
      Column() {
        Text('Mock QuickLoginPage Component')
      }
      .height('100%')
      .width('100%')
    }
    .padding({ top: px2vp(this.avoidArea.topRectHeight) })
    .hideTitleBar(false);
  }
}
