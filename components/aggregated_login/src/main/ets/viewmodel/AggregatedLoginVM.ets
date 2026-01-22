import * as wxopensdk from '@tencent/wechat_open_sdk';
import { common, Want } from '@kit.AbilityKit';
import { PersistenceV2, promptAction } from '@kit.ArkUI';
import { util } from '@kit.ArkTS';
import { authentication, loginComponentManager } from '@kit.AccountKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { LoginChannelType, LoginErrorCode, LoginType } from '../common/Constant';
import { Channel, ExtraInfo, LoginParams, NavParam, PrivacyContent } from '../model/Index';
import { ApiController, LoginEventDispatcher } from '../utils/Utils';
// Deleted: import { LoginSheetUtils } from '../utils/LoginSheetUtils' (second group: login sheet utils and aggregated login page container)
import { OnWXResp, wxEventHandler } from '../utils/WXApiUtils';
import { UserInfo } from '../model/UserInfo';
import { MainEntryVM } from '@ohos_agcit/daily_schedule_common_lib';

// Mock: LoginSheetUtils (second group: login sheet utils and aggregated login page container)
export class LoginSheetUtils {
  static close() {}
}

// Mock: AggregatedLoginVM (sixth group: quick login page and login VM)
@ObservedV2
export class AggregatedLoginVM {
  vm: MainEntryVM = MainEntryVM.instance;

  private static _instance: AggregatedLoginVM | null;
  @Trace isSelected: boolean = false;
  @Trace enableStatus: boolean = true;
  @Trace unionID: string = '';
  @Trace openID: string = '';
  @Trace authorizationCode: string | undefined = '';
  @Trace anonymousPhone: string = '';
  @Trace persistenceData: PersistenceData =
    PersistenceV2.connect(PersistenceData, 'PhoneData', () => new PersistenceData())!
  @Trace phoneNum: string = ''
  @Trace verifyCode: string = '';
  @Trace verifyCodeTime: number = 0;
  @Trace isLoading: boolean = false;
  @Trace timer: number = 0;
  isSheet: boolean = false;
  autoSheet: boolean = false;
  isPersistence: boolean = false;
  loginTypes: Channel[] = [];
  wxApi: wxopensdk.WXApi = wxopensdk.WXAPIFactory.createWXAPI('xxx')
  @Trace apiController: ApiController = new ApiController(
    () => new Promise(() => {
    }), () => new Promise(() => {
  }), () => new Promise(() => {
  }));
  logTag: string = 'QuickLoginButtonComponent';
  domainId: number = 0x0000;
  obtainVerifyCode: () => Promise<void> = () => new Promise(() => {
  });

  controller: loginComponentManager.LoginWithHuaweiIDButtonController =
    new loginComponentManager.LoginWithHuaweiIDButtonController()
      .setAgreementStatus(loginComponentManager.AgreementStatus.NOT_ACCEPTED)
      .onClickLoginWithHuaweiIDButton((error: BusinessError | undefined,
        response: loginComponentManager.HuaweiIDCredential) => {
      });

  fixedTexts: loginComponentManager.PrivacyText[] = [
    {
      text: '已同意并阅读 ',
      type: loginComponentManager.TextType.PLAIN_TEXT,
    },
    {
      text: ' 和 ',
      type: loginComponentManager.TextType.PLAIN_TEXT,
    }
  ];

  public static getInstance(reCreate: boolean = false) {
    if (!AggregatedLoginVM._instance || reCreate) {
      AggregatedLoginVM._instance = new AggregatedLoginVM();
    }
    return AggregatedLoginVM._instance;
  }

  public static clearInstance() {
    AggregatedLoginVM._instance = null;
  }

  public resetInstance() {}

  setValue(wxApi: wxopensdk.WXApi, isSheet: boolean, autoSheet: boolean,
    loginTypes: Channel[], isPersistence: boolean, apiController: ApiController,
    obtainVerifyCode: () => Promise<void>) {}

  async wxLogin() {}

  wechatLogin(extraInfo: ExtraInfo) {}

  public handleWeChatCallIfNeed(want: Want) {}

  registerOnWXRespCallback() {}

  unregisterOnWXRespCallback() {}

  phoneLogin(pathStack: NavPathStack, paraPram: NavParam) {}

  validateLogin(): boolean { return false }

  clickLogInButton(): void {}

  getVerifyCode(): void {}

  agreePrivacyChange(value: boolean) {}

  getQuickLoginAnonymousPhone() {}

  generatePrivacyText(dynamicContents: PrivacyContent[]): loginComponentManager.PrivacyText[] { return [] }

  resetParam() {}
}

@ObservedV2
class PersistenceData {
  @Trace phoneNumber: string = ''
}
