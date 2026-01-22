import { webview } from '@kit.ArkWeb';
import { ObjectUtil } from '@ohos_agcit/daily_schedule_utils';
import {  MainEntryVM } from '@ohos_agcit/daily_schedule_common_lib';

// Mock: PrivacyAgreement, PrivacyAgreementBuilder (eighth group: privacy agreement and privacy setting pages)
@Builder
export function PrivacyAgreementBuilder() {
  Text('Mock PrivacyAgreement')
}

@ComponentV2
export struct PrivacyAgreement {
  vm: MainEntryVM = MainEntryVM.instance;
  @Consumer('appPathStack') appPathStack: NavPathStack = new NavPathStack()
  controller: webview.WebviewController = new webview.WebviewController();

  build() {
    NavDestination() {
      Column() {
        Text('Mock PrivacyAgreement Component')
      }
      .height('100%')
      .width('100%')
    }
    .hideTitleBar(true)
    .onBackPressed(() => {
      this.vm.navStack.pop();
      return true;
    })
  }
}
