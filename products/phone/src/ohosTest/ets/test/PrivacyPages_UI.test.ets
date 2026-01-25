import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function PrivacyPagesUITest() {
  describe('PrivacyPages_UI_Test', () => {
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

    it('Should_navigate_to_privacy_setting_page_when_privacy_setting_clicked', 0, async (done: () => void) => {
      const privacySettingItem = await driver.waitForComponent(ON.text('隐私设置'), 1000);
      await privacySettingItem.click();
      await driver.delayMs(1000);
      await driver.assertComponentExist(ON.text('隐私设置'));
      done();
    });

    it('Should_display_user_agreement_option', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('用户协议'));
      done();
    });

    it('Should_display_privacy_policy_option', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('隐私政策'));
      done();
    });

    it('Should_display_third_party_info_sharing_option', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('第三方信息共享清单'));
      done();
    });

    it('Should_display_personal_info_collection_option', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('个人信息收集清单'));
      done();
    });

    it('Should_navigate_to_privacy_agreement_page_when_user_agreement_clicked', 0, async (done: () => void) => {
      const userAgreement = await driver.waitForComponent(ON.text('用户协议'), 1000);
      await userAgreement.click();
      await driver.delayMs(1000);
      await driver.assertComponentExist(ON.type('Web'));
      done();
    });
  });
}
