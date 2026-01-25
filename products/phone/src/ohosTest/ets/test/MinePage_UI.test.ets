import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function MinePageUITest() {
  describe('MinePage_UI_Test', () => {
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

    it('Should_display_mine_title_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('mine_title'));
      done();
    });

    it('Should_display_mine_title_text_as_expected', 0, async (done: () => void) => {
      const titleText = await driver.waitForComponent(ON.id('mine_title'), 1000);
      const text = await titleText.getText();
      expect(text).assertEqual('我的');
      done();
    });

    it('Should_display_user_info_card_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('user_info_card'));
      done();
    });

    it('Should_display_user_name_text_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('user_name_text'));
      done();
    });

    it('Should_user_info_card_be_clickable', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('user_info_card').clickable(true));
      done();
    });
    
  });
}
