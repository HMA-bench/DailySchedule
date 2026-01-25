import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';
import { UserInfo } from 'aggregated_login';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function SettingUITest() {
  describe('Setting_UI_Test', () => {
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
      await mineTab.click();
      await driver.delayMs(1000);
      done();
    });

    it('Should_display_setting_item_in_mine_page', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('设置'));
      done();
    });

    it('Should_navigate_to_setting_page_when_setting_item_clicked', 0, async (done: () => void) => {
      const settingItem = await driver.waitForComponent(ON.text('设置'), 1000);
      await settingItem.click();
      await driver.delayMs(1000);
      await driver.assertComponentExist(ON.text('设置'));
      done();
    });

    it('Should_display_personal_info_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('个人信息'));
      done();
    });

    it('Should_display_privacy_setting_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('隐私设置'));
      done();
    });

    it('Should_display_check_version_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('检测版本'));
      done();
    });

    it('Should_display_clear_cache_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('清除缓存'));
      done();
    });

    it('Should_display_about_us_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('关于我们'));
      done();
    });

    it('Should_display_logout_button_when_user_is_logged_in', 0, async (done: () => void) => {
      // Log in the user before checking for logout button
      UserInfo.instance.logIn();
      // Wait for UI to refresh after login state change
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.id('logout_button').clickable(true));
      done();
    });
  });
}
