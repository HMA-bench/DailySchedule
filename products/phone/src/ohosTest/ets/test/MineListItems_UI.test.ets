import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function MineListItemsUITest() {
  describe('MineListItems_UI_Test', () => {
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

    it('Should_display_contact_item_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('contact_item').clickable(true));
      done();
    });

    it('Should_display_contact_item_text', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('联系客服'));
      done();
    });

    it('Should_open_contact_sheet_when_contact_item_clicked', 0, async (done: () => void) => {
      const contactItem = await driver.waitForComponent(ON.id('contact_item'), 1000);
      await contactItem.click();
      await driver.delayMs(1000);
      await driver.assertComponentExist(ON.text('联系客服'));
      done();
    });

    it('Should_display_phone_number_component_in_sheet', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('customer_phone'));
      done();
    });

    it('Should_display_correct_phone_number_text', 0, async (done: () => void) => {
      const phoneText = await driver.waitForComponent(ON.id('customer_phone'), 1000);
      const text = await phoneText.getText();
      expect(text).assertEqual('000000');
      done();
    });

    it('Should_display_call_button_in_sheet', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('call_button').clickable(true));
      done();
    });

    it('Should_display_call_button_text', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('一键拨号'));
      done();
    });

    it('Should_display_cancel_button_in_sheet', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('cancel_button').clickable(true));
      done();
    });

    it('Should_close_sheet_when_cancel_button_clicked', 0, async (done: () => void) => {
      const cancelButton = await driver.waitForComponent(ON.id('cancel_button'), 1000);
      await cancelButton.click();
      await driver.delayMs(1000);
      await driver.assertComponentExist(ON.id('mine_title'));
      done();
    });
  });
}
