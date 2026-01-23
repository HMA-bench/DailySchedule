import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function dateTimePickerUITest() {
  describe('DateTimePicker_UI_Test', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
    });

    // 第一个 it：拉起应用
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

    // 第二个 it：点击添加待办按钮打开AddTodoTaskSheet并验证标题
    it('Should_open_add_todo_sheet_when_add_button_clicked', 0, async (done: () => void) => {
      const addButton = await driver.waitForComponent(ON.id('add_todo_button'), 2000);
      await addButton.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('添加待办'));
      done();
    });

    // 功能1：验证DatePickerComponent基本元素
    it('Should_display_time_label', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('时间'));
      done();
    });

    it('Should_display_date_button', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('date_button_picker'));
      done();
    });

    it('Should_display_time_button', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('time_button_picker'));
      done();
    });

    // 功能2：点击日期按钮展开DatePicker
    it('Should_expand_date_picker_when_date_button_clicked', 0, async (done: () => void) => {
      const dateButton = await driver.waitForComponent(ON.id('date_button_picker'), 1000);
      await dateButton.click();
      await driver.delayMs(200);
      await driver.assertComponentExist(ON.type('DatePicker'));
      done();
    });

    // 功能3：点击时间按钮展开TimePicker
    it('Should_expand_time_picker_when_time_button_clicked', 0, async (done: () => void) => {
      const timeButton = await driver.waitForComponent(ON.id('time_button_picker'), 1000);
      await timeButton.click();
      await driver.delayMs(200);
      await driver.assertComponentExist(ON.type('TimePicker'));
      done();
    });

    // 功能4：验证互斥展开行为 - 先确保DatePicker展开
    it('Should_expand_date_picker_for_exclusive_test', 0, async (done: () => void) => {
      const dateButton = await driver.waitForComponent(ON.id('date_button_picker'), 1000);
      await dateButton.click();
      await driver.delayMs(200);
      await driver.assertComponentExist(ON.type('DatePicker'));
      done();
    });

    it('Should_switch_to_time_picker_and_collapse_date_picker', 0, async (done: () => void) => {
      const timeButton = await driver.waitForComponent(ON.id('time_button_picker'), 1000);
      await timeButton.click();
      await driver.delayMs(200);
      await driver.assertComponentExist(ON.type('TimePicker'));
      done();
    });

    it('Should_not_display_date_picker_anymore', 0, async (done: () => void) => {
      await driver.delayMs(200);
      const datePickers = await driver.findComponents(ON.type('DatePicker'));
      expect(datePickers).assertNull();
      done();
    });

    // 功能5：验证按钮重复点击收起选择器
    it('Should_expand_date_picker_before_collapse_test', 0, async (done: () => void) => {
      const dateButton = await driver.waitForComponent(ON.id('date_button_picker'), 1000);
      await dateButton.click();
      await driver.delayMs(200);
      await driver.assertComponentExist(ON.type('DatePicker'));
      done();
    });

    it('Should_collapse_date_picker_when_date_button_clicked_again', 0, async (done: () => void) => {
      const dateButton = await driver.waitForComponent(ON.id('date_button_picker'), 1000);
      await dateButton.click();
      await driver.delayMs(200);
      const datePickers = await driver.findComponents(ON.type('DatePicker'));
      expect(datePickers).assertNull();
      done();
    });

    it('Should_not_display_time_picker_after_collapse', 0, async (done: () => void) => {
      await driver.delayMs(200);
      const timePickers = await driver.findComponents(ON.type('TimePicker'));
      expect(timePickers).assertNull();
      done();
    });
  });
}
