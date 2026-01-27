import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function otherLoginPageUITest() {
  describe('OtherLoginPage_UI_Test', () => {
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
      await driver.delayMs(1000);
      done();
    });

    it('Should_navigate_to_quick_login_page', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('点击登录'));
      const quickLoginEntry = await driver.waitForComponent(ON.text('点击登录'), 1000);
      await driver.delayMs(500);
      await quickLoginEntry.click();
      await driver.delayMs(1000);
      done();
    });

    it('Should_navigate_to_other_login_page', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('其他方式登录'));
      const otherLoginButton = await driver.waitForComponent(ON.text('其他方式登录'), 1000);
      await driver.delayMs(500);
      await otherLoginButton.click();
      await driver.delayMs(1000);
      done();
    });

    it('Should_display_phone_number_input_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('phone_number_input'));
      done();
    });

    it('Should_display_verify_code_input_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('verify_code_input'));
      done();
    });

    it('Should_display_get_verify_code_button_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('get_verify_code_button'));
      done();
    });

    it('Should_display_login_button_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('login_button'));
      done();
    });

    it('Should_display_other_login_methods_title_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('其他方式登录'));
      done();
    });

    it('Should_display_quick_login_option_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('quick_login_option'));
      done();
    });

    it('Should_display_wechat_login_option_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('wechat_login_option'));
      done();
    });

    it('Should_display_privacy_agreement_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('Mock Privacy Agreement'));
      done();
    });

    it('Should_input_phone_number_successfully', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('phone_number_input'));
      const phoneInput = await driver.waitForComponent(ON.id('phone_number_input'), 1000);
      await driver.delayMs(500);
      await phoneInput.inputText('13800138000');
      await driver.delayMs(500);
      await driver.pressBack();
      await driver.delayMs(500);
      done();
    });

    it('Should_click_get_verify_code_button', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('get_verify_code_button'));
      const getCodeButton = await driver.waitForComponent(ON.id('get_verify_code_button'), 1000);
      await driver.delayMs(500);
      await getCodeButton.click();
      await driver.delayMs(1000);
      done();
    });

    it('Should_display_countdown_after_get_verify_code', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('verify_code_countdown'));
      done();
    });

    it('Should_input_verify_code_successfully', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('verify_code_input'));
      const verifyCodeInput = await driver.waitForComponent(ON.id('verify_code_input'), 1000);
      await driver.delayMs(500);
      await verifyCodeInput.inputText('123456');
      await driver.delayMs(500);
      await driver.pressBack();
      await driver.delayMs(500);
      done();
    });

    it('Should_display_privacy_checkbox_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('privacy_checkbox'));
      done();
    });

    it('Should_click_privacy_checkbox_to_agree', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('privacy_checkbox'));
      const privacyCheckbox = await driver.waitForComponent(ON.id('privacy_checkbox'), 1000);
      await driver.delayMs(500);
      await privacyCheckbox.click();
      await driver.delayMs(500);
      done();
    });

    it('Should_click_login_button', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('login_button'));
      const loginButton = await driver.waitForComponent(ON.id('login_button'), 1000);
      await driver.delayMs(500);
      await loginButton.click();
      await driver.delayMs(1000);
      done();
    });

    it('Should_verify_login_success_and_navigate_back', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('设置'));
      done();
    });
  });
}
