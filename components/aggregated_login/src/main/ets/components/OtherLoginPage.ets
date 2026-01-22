import { Channel, NavParam, PrivacyContent } from '../model/Index';
import { Constants, LoginType } from '../common/Constant';
import { AggregatedLoginVM } from '../viewmodel/AggregatedLoginVM';
// Deleted: import { AgreePrivacyBox } from './AgreePrivacyBox' (first group: login auxiliary components)
// Deleted: import { LoginSheetUtils } from '../utils/LoginSheetUtils' (second group: login sheet utils and aggregated login page container)
import { AvoidArea } from '@ohos_agcit/daily_schedule_component_lib';
import { AppStorageV2 } from '@kit.ArkUI';

// Mock: LoginSheetUtils (second group: login sheet utils and aggregated login page container)
export class LoginSheetParams {
  height: number = 0;
  sheetType: SheetType = SheetType.BOTTOM;
}

export class LoginSheetUtils {
  static sheetParams: LoginSheetParams = new LoginSheetParams();
  static open() {}
  static close() {}
}

// Mock: AgreePrivacyBox (first group: login auxiliary components)
@ComponentV2
struct AgreePrivacyBox {
  @Param themeColor: ResourceColor = '#0A59F7';
  @Param privacyContent: PrivacyContent[] = []
  @Param routerModule: NavPathStack = new NavPathStack()
  @Param isSheet: boolean = false;
  @Param sheetType: SheetType = SheetType.BOTTOM;

  build() {
    Row({ space: 12 }) {
      Checkbox({ name: 'privacyCheckbox', group: 'privacyCheckboxGroup' })
        .width(20)
        .height(20)
        .selectedColor(this.themeColor)
        .select(true)
        .enabled(false);

      Text('Mock Privacy Agreement')
        .fontSize($r('sys.float.Body_S'))
        .fontColor($r('sys.color.font_secondary'))
    }
  }
}

// Mock: OtherLoginPage, OtherLoginPageBuilder (fifth与其他: other login page)
@Builder
export function OtherLoginPageBuilder() {
  Text('Mock OtherLoginPage')
}

@Entry
@ComponentV2
export struct OtherLoginPage {
  vm: AggregatedLoginVM = AggregatedLoginVM.getInstance(false);
  @Local routerModule: NavPathStack = new NavPathStack();
  @Local avoidArea: AvoidArea = AppStorageV2.connect(AvoidArea, () => new AvoidArea(0, 0))!;
  pageParam: NavParam = new NavParam();

  aboutToAppear(): void {}
  aboutToDisappear(): void {}

  build() {
    NavDestination() {
      Column() {
        Text('Mock OtherLoginPage Component')
      }
      .height(Constants.FULL_PERCENT)
      .width(Constants.FULL_PERCENT)
    }
    .padding({ top: px2vp(this.avoidArea.topRectHeight) })
    .hideTitleBar(true)
  }
}
