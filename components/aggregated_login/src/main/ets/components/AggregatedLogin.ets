import * as wxopensdk from '@tencent/wechat_open_sdk';
import { BusinessError } from '@kit.BasicServicesKit';
import { loginComponentManager, LoginWithHuaweiIDButton } from '@kit.AccountKit';
import { Constants, LoginChannelType } from '../common/Constant';
import { AggregatedLoginVM } from '../viewmodel/AggregatedLoginVM';
import { Channel, PrivacyContent } from '../model/Index';
import { LoginController, ApiController, LoginEventDispatcher } from '../utils/Utils';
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

// Mock: AggregatedLogin, AggregatedLoginBuilder (fourth group: aggregated login core component)
@Builder
export function AggregatedLoginBuilder() {
  Text('Mock AggregatedLogin')
}

@Entry
@ComponentV2
export struct AggregatedLogin {
  @Local vm: AggregatedLoginVM = AggregatedLoginVM.getInstance(false);
  @Param wxApi: wxopensdk.WXApi = wxopensdk.WXAPIFactory.createWXAPI('xxx')
  @Param routerModule: NavPathStack = new NavPathStack()
  @Local avoidArea: AvoidArea = AppStorageV2.connect(AvoidArea, () => new AvoidArea(0, 0))!;
  @Param icon: ResourceStr = '';
  @Param themeColor: ResourceColor = '#0A59F7';
  @Param isSheet: boolean = false;
  @Param privacyContent: PrivacyContent[] = []
  @Param loginTypes: Channel[] = [];
  @Param autoSheet: boolean = false;
  @Param isPersistence: boolean = false;
  @Param apiController: ApiController = new ApiController(
    () => new Promise(() => {
    }), () => new Promise(() => {
  }), () => new Promise(() => {
  })
  )
  @Param loginController: LoginController = new LoginController();
  @Event handleLoginFail: (loginChannelType: LoginChannelType, error: BusinessError | wxopensdk.BaseResp) => void =
    () => {}
  @Event obtainVerifyCode: () => Promise<void> = () => new Promise(() => {
  });

  aboutToAppear(): void {}
  aboutToDisappear(): void {}

  build() {
    NavDestination(){
      Column() {
        Text('Mock AggregatedLogin Component')
      }
      .height(Constants.FULL_PERCENT)
      .width(Constants.FULL_PERCENT)
    }
    .padding({ top: px2vp(this.avoidArea.topRectHeight) })
  }
}
