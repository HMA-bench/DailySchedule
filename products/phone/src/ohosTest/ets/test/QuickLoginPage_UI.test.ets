import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function quickLoginPageUITest() {
  describe('QuickLoginPage_UI_Test', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
    });

    it('Should_launch_application_successfully', 0, async (done: () => void) => {
      const bundleName: string = abilityDelegatorRegistry.getArguments().bundleName;
      const want: Want = {
        bundleName: bundleName,
        abilityName: 'EntryAbility'
      };
      await delegator.startAbility(want);
      await driver.delayMs(2000);
      const ability: UIAbility = await delegator.getCurrentTopAbility();
      expect(ability.context.abilityInfo.name).assertEqual('EntryAbility');
      done();
    });

    it('Should_navigate_to_mine_page', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('我的'));
      const mineTab = await driver.waitForComponent(ON.text('我的'), 1000);
      await driver.delayMs(500);
      await mineTab.click();
      await driver.delayMs(500);
      done();
    });

    it('Should_navigate_to_quick_login_page', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('点击登录'));
      const quickLoginEntry = await driver.waitForComponent(ON.text('点击登录'), 1000);
      await driver.delayMs(500);
      await quickLoginEntry.click();
      await driver.delayMs(500);
      done();
    });

    it('Should_display_text_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('一键登录', MatchPattern.CONTAINS));
      done();
    });

    it('Should_display_login_with_huaweiId_button_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('login_with_huaweiId_button'));
      done();
    });

    it('Should_display_other_login_method_button_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('其他方式登录'));
      done();
    });

    it('Should_display_privacy_agreement_text_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('已阅读并同意', MatchPattern.CONTAINS));
      done();
    });

    it('Should_display_user_agreement_link_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('用户协议', MatchPattern.CONTAINS));
      done();
    });

    it('Should_display_privacy_policy_link_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('隐私政策', MatchPattern.CONTAINS));
      done();
    });

    it('Should_refuse_quick_login', 0, async (done: () => void) => {
      const otherLoginButton = await driver.waitForComponent(ON.id('login_with_huaweiId_button'), 1000);
      await otherLoginButton.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('请先阅读并同意协议'));
      done();
    });

    it('Should_have_agree_button', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('agree_protocol'));
      done();
    });

    it('Should_quick_login', 0, async (done: () => void) => {
      // 勾选协议
      const agree = await driver.findComponent(ON.id('agree_protocol'));
      await agree.click();
      // 点击登录
      const login = await driver.findComponent(ON.text('一键登录', MatchPattern.CONTAINS));
      await login.click();
      await driver.delayMs(500);
      // 自动退出到Settings页面
      const title = await driver.waitForComponent(ON.text('设置'), 1000);
      expect(title !== null).assertTrue()
      done();
    });
  });
}
