import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function AboutUsUITest() {
  describe('AboutUs_UI_Test', () => {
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

    it('Should_navigate_to_setting_page', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('设置'));
      const settingItem = await driver.waitForComponent(ON.text('设置'), 1000);
      await settingItem.click();
      await driver.delayMs(1000);
      done();
    });

    it('Should_click_about_us_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('关于我们'));
      const aboutUsItem = await driver.waitForComponent(ON.text('关于我们'), 1000);
      await aboutUsItem.click();
      await driver.delayMs(1000);
      done();
    });

    it('Should_navigate_to_about_us_page_when_about_us_clicked', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('关于'));
      done();
    });

    it('Should_display_app_icon_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('app_icon'));
      done();
    });

    it('Should_display_app_name_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('app_name'));
      done();
    });

    it('Should_display_version_info_section', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('版本信息'));
      done();
    });

    it('Should_display_new_version_text', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('新版本'));
      done();
    });

    it('Should_display_customer_service_phone_section', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('客服电话'));
      done();
    });

    it('Should_display_customer_service_phone_number', 0, async (done: () => void) => {
      const scrollComponent = await driver.waitForComponent(ON.type('Scroll'), 1000);
      const phoneNumber = await scrollComponent.scrollSearch(ON.text('000000'));
      expect(phoneNumber != null).assertTrue();
      done();
    });

    it('Should_display_icp_license_info', 0, async (done: () => void) => {
      const scrollComponent = await driver.waitForComponent(ON.type('Scroll'), 1000);
      const icpInfo = await scrollComponent.scrollSearch(ON.text('苏ICP备', MatchPattern.CONTAINS));
      expect(icpInfo != null).assertTrue();
      done();
    });

    it('Should_display_copyright_info', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('版权所有', MatchPattern.CONTAINS));
      done();
    });

    it('Should_display_copyright_info_2', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('2019-2025', MatchPattern.CONTAINS));
      done();
    });

    it('Should_display_technical_support_info', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('技术支持', MatchPattern.CONTAINS));
      done();
    });
  });
}
