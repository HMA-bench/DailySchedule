import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function addTodoTaskUITest() {
  describe('AddTodoTask_UI_Test', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
    });

    // 第一个 it: 拉起应用
    it('Should_launch_application_successfully', 0, async (done: () => void) => {
      const bundleName: string = abilityDelegatorRegistry.getArguments().bundleName;
      const want: Want = {
        bundleName: bundleName,
        abilityName: 'EntryAbility'
      };
      await delegator.startAbility(want);
      await driver.delayMs(2000);
      // 确认当前应用顶部的Ability为指定的ability
      const ability: UIAbility = await delegator.getCurrentTopAbility();
      expect(ability.context.abilityInfo.name).assertEqual('EntryAbility');
      done();
    });

    // 验证待办页面标题存在
    it('Should_display_todo_page_title_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('首页'));
      done();
    });

    // 验证添加按钮存在
    it('Should_display_add_button', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('add_todo_button').clickable(true));
      done();
    });

    // 点击添加按钮打开面板
    it('Should_open_add_todo_sheet_when_click_add_button', 0, async (done: () => void) => {
      const addButton = await driver.waitForComponent(ON.id('add_todo_button'), 1000);
      await addButton.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('添加待办'));
      done();
    });

    // 验证添加待办标题显示
    it('Should_display_add_todo_title_in_sheet', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('添加待办'));
      done();
    });

    // 验证关闭按钮存在
    it('Should_display_close_button', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('close_button'));
      done();
    });

    // 验证确认按钮存在
    it('Should_display_confirm_button', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('confirm_button'));
      done();
    });

    // 验证待办内容输入框存在
    it('Should_display_content_input_field', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.hint('请输入待办内容'));
      done();
    });

    // 验证输入框可输入文字
    it('Should_input_text_in_content_field', 0, async (done: () => void) => {
      const inputField = await driver.waitForComponent(ON.hint('请输入待办内容'), 1000);
      await inputField.inputText('测试待办任务');
      await driver.delayMs(500);
      await driver.pressBack();
      await driver.assertComponentExist(ON.text('测试待办任务'));
      done();
    });

    // 验证"重复"标签存在
    it('Should_display_repeat_label', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('重复'));
      done();
    });

    // 验证重复选项默认值为"不重复"
    it('Should_display_default_repeat_value_as_no_repeat', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('不重复'));
      done();
    });

    // 验证"优先级"标签存在
    it('Should_display_priority_label', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('优先级'));
      done();
    });

    // 验证优先级选项默认值为"无"
    it('Should_display_default_priority_value_as_none', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('无'));
      done();
    });

    // 关闭添加待办面板
    it('Should_close_add_todo_sheet_when_click_close_button', 0, async (done: () => void) => {
      const closeButton = await driver.waitForComponent(ON.id('close_button'), 1000);
      await closeButton.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.id('add_todo_button'));
      done();
    });
  });
}
