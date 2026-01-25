import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';
import { UserInfo } from 'aggregated_login';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function userInfoPageUITest() {
  describe('UserInfoPage_UI_Test', () => {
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

      // 模拟用户登录
      UserInfo.instance.logIn();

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

    it('Should_navigate_to_setting_page', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('设置'));
      const settingItem = await driver.waitForComponent(ON.text('设置'), 1000);
      await driver.delayMs(500);
      await settingItem.click();
      await driver.delayMs(1000);
      done();
    });

    it('Should_navigate_to_user_info_page', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('个人信息'));
      const userInfoItem = await driver.waitForComponent(ON.text('个人信息'), 1000);
      await driver.delayMs(500);
      await userInfoItem.click();
      await driver.delayMs(1000);
      done();
    });

    it('Should_display_page_title_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('个人信息'));
      done();
    });

    it('Should_display_avatar_label_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('头像'));
      done();
    });

    it('Should_display_nickname_label_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('昵称'));
      done();
    });

    it('Should_display_current_nickname_when_page_loaded', 0, async (done: () => void) => {
      const nicknameText = await driver.waitForComponent(ON.text('昵称'), 1000);
      expect(nicknameText !== null).assertTrue();
      done();
    });

    it('Should_display_edit_button_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('edit_nickname_button'));
      done();
    });

    it('Should_open_nickname_edit_sheet_when_edit_button_clicked', 0, async (done: () => void) => {
      const editButton = await driver.waitForComponent(ON.id('edit_nickname_button'), 1000);
      await driver.delayMs(500);
      await editButton.click();
      await driver.delayMs(1000);
      await driver.assertComponentExist(ON.text('设置昵称'));
      done();
    });

    it('Should_display_sheet_title_when_sheet_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('设置昵称'));
      done();
    });

    it('Should_display_nickname_input_when_sheet_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('nickname_input'));
      done();
    });

    it('Should_display_confirm_button_when_sheet_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('确定'));
      done();
    });

    it('Should_input_new_nickname_successfully', 0, async (done: () => void) => {
      const nicknameInput = await driver.waitForComponent(ON.id('nickname_input'), 1000);
      await driver.delayMs(500);
      await nicknameInput.inputText('测试用户');
      await driver.delayMs(500);
      await driver.pressBack();
      await driver.delayMs(500);
      const inputText = await nicknameInput.getText();
      expect(inputText).assertEqual('测试用户');
      done();
    });

    it('Should_close_sheet_and_update_nickname_when_confirm_clicked', 0, async (done: () => void) => {
      const confirmButton = await driver.waitForComponent(ON.text('确定'), 1000);
      await driver.delayMs(500);
      await confirmButton.click();
      await driver.delayMs(1000);
      await driver.assertComponentExist(ON.text('测试用户'));
      done();
    });

    it('Should_reopen_nickname_edit_sheet_for_validation_test', 0, async (done: () => void) => {
      const editButton = await driver.waitForComponent(ON.id('edit_nickname_button'), 1000);
      await driver.delayMs(500);
      await editButton.click();
      await driver.delayMs(1000);
      await driver.assertComponentExist(ON.text('设置昵称'));
      done();
    });

    it('Should_show_toast_when_empty_nickname_submitted', 0, async (done: () => void) => {
      const nicknameInput = await driver.waitForComponent(ON.id('nickname_input'), 1000);
      await driver.delayMs(500);
      await nicknameInput.clearText();
      await driver.delayMs(500);
      await nicknameInput.inputText('   ');
      await driver.delayMs(500);
      await driver.pressBack();
      await driver.delayMs(500);
      const confirmButton = await driver.waitForComponent(ON.text('确定'), 1000);
      await driver.delayMs(500);
      await confirmButton.click();
      await driver.delayMs(1000);
      await driver.assertComponentExist(ON.text('昵称不能为空或空格'));
      done();
    });

    it('Should_limit_nickname_length_to_10_characters', 0, async (done: () => void) => {
      const nicknameInput = await driver.waitForComponent(ON.id('nickname_input'), 1000);
      await driver.delayMs(500);
      await nicknameInput.clearText();
      await driver.delayMs(500);
      await nicknameInput.inputText('12345678901234567890');
      await driver.delayMs(500);
      await driver.pressBack();
      await driver.delayMs(500);
      const inputText = await nicknameInput.getText();
      expect(inputText.length <= 10).assertTrue();
      done();
    });
  });
}
