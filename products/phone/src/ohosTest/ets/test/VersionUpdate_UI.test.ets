import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function VersionUpdateUITest() {
  describe('VersionUpdate_UI_Test', () => {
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
      await driver.delayMs(500);
      const ability: UIAbility = await delegator.getCurrentTopAbility();
      expect(ability.context.abilityInfo.name).assertEqual('EntryAbility');
      done();
    });

    it('Should_navigate_to_mine_page', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('我的'));
      const mineTab = await driver.waitForComponent(ON.text('我的'), 1000);
      await mineTab.click();
      await driver.delayMs(500);
      done();
    });

    it('Should_navigate_to_setting_page', 0, async (done: () => void) => {
      const settingItem = await driver.waitForComponent(ON.text('设置'), 1000);
      await settingItem.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('设置'));
      done();
    });

    it('Should_display_check_version_option', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('检测版本'));
      done();
    });

    it('Should_trigger_version_check', 0, async (done: () => void) => {
      const checkVersionOption = await driver.waitForComponent(ON.text('检测版本'), 1000);
      await checkVersionOption.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('发现新版本'));
      done();
    });

    it('Should_display_app_name_in_update_dialog', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('日历日程'));
      done();
    });

    it('Should_display_version_number_in_update_dialog', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('1.0.2.303'));
      done();
    });

    it('Should_display_app_size_in_update_dialog', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('50MB'));
      done();
    });

    it('Should_display_update_details_in_update_dialog', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('详情'));
      done();
    });

    it('Should_close_dialog_when_click_later_button', 0, async (done: () => void) => {
      const laterButton = await driver.waitForComponent(ON.text('以后再说'), 1000);
      await laterButton.click();
      await driver.delayMs(500);
      // 验证弹窗关闭，返回Setting页面
      await driver.assertComponentExist(ON.text('设置'));
      done();
    });

    it('Should_trigger_version_check_again', 0, async (done: () => void) => {
      const checkVersionOption = await driver.waitForComponent(ON.text('检测版本'), 1000);
      await checkVersionOption.click();
      await driver.delayMs(500);
      // 等待弹窗再次出现
      const hasNewVersion = await driver.findComponent(ON.text('发现新版本'));
      expect(hasNewVersion !== null).assertTrue();
      done();
    });

    it('Should_display_update_now_button', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('立即更新'));
      done();
    });

    it('Should_verify_update_now_button_clickable', 0, async (done: () => void) => {
      // 验证"立即更新"按钮存在且可点击
      // 注：不实际点击，因为会调用系统API
      const updateNowButton = await driver.waitForComponent(ON.text('立即更新').clickable(true), 1000);
      expect(updateNowButton !== null).assertTrue();
      done();
    });

    it('Should_close_dialog_with_press_back', 0, async (done: () => void) => {
      await driver.pressBack();
      await driver.delayMs(500);
      // 验证返回Setting页面
      await driver.assertComponentExist(ON.text('设置'));
      done();
    });
  });
}
