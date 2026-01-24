import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function monthWeekCalendarUITest() {
  describe('MonthWeekCalendar_UI_Test', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
    });

    // 第一个 it:拉起应用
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

    // 第二个 it:在首页添加待办任务 - 点击添加按钮
    it('Should_click_add_todo_button_on_homepage', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('add_todo_button').clickable(true));
      const addButton = await driver.waitForComponent(ON.id('add_todo_button'), 1000);
      await addButton.click();
      await driver.delayMs(500);
      done();
    });

    // 第三个 it:输入待办内容
    it('Should_input_todo_content', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.hint('请输入待办内容'));
      const inputField = await driver.waitForComponent(ON.hint('请输入待办内容'), 1000);
      await inputField.inputText('今日测试待办');
      await driver.delayMs(500);
      await driver.pressBack();
      done();
    });

    // 第四个 it:保存待办任务
    it('Should_save_todo_task', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('confirm_button'));
      const confirmButton = await driver.waitForComponent(ON.id('confirm_button'), 1000);
      await confirmButton.click();
      await driver.delayMs(500);
      done();
    });

    // 第五个 it:导航到日历页面
    it('Should_navigate_to_calendar_page', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('日历'));
      const calendarTab = await driver.waitForComponent(ON.text('日历'), 1000);
      await driver.delayMs(500);
      await calendarTab.click();
      await driver.delayMs(1000);
      done();
    });

    // 功能1:日历组件基本展示
    it('Should_display_calendar_header_with_current_month', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('calendar_header_title'));
      done();
    });

    it('Should_display_weekday_row', 0, async (done: () => void) => {
      await driver.waitForComponent(ON.text('日'), 1000);
      const sunday = await driver.findComponent(ON.text('日'));
      expect(sunday !== null).assertTrue();
      done();
    });

    it('Should_display_today_marker', 0, async (done: () => void) => {
      await driver.waitForComponent(ON.text('今'), 1000);
      const todayMarker = await driver.findComponent(ON.text('今'));
      expect(todayMarker !== null).assertTrue();
      done();
    });

    // 功能2:日期选择器弹窗
    it('Should_open_date_picker_dialog_when_header_clicked', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('calendar_header_title').clickable(true));
      const header = await driver.waitForComponent(ON.id('calendar_header_title'), 1000);
      await header.click();
      await driver.delayMs(500);
      done();
    });

    it('Should_display_date_picker_component', 0, async (done: () => void) => {
      await driver.waitForComponent(ON.type('DatePicker'), 1000);
      await driver.assertComponentExist(ON.type('DatePicker'));
      done();
    });

    it('Should_display_cancel_button_in_dialog', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('date_picker_cancel').clickable(true));
      done();
    });

    it('Should_display_confirm_button_in_dialog', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('date_picker_confirm').clickable(true));
      done();
    });

    it('Should_close_dialog_when_cancel_clicked', 0, async (done: () => void) => {
      const cancelButton = await driver.waitForComponent(ON.id('date_picker_cancel'), 1000);
      await cancelButton.click();
      await driver.delayMs(500);
      // 验证弹窗关闭,DatePicker不再存在
      const datePicker = await driver.findComponent(ON.type('DatePicker'));
      expect(datePicker === null).assertTrue();
      done();
    });

    // 功能3:日期点击选择
    it('Should_display_date_grid', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('calendar_date_grid'));
      done();
    });

    it('Should_select_date_when_date_clicked', 0, async (done: () => void) => {
      // 点击"今"日期
      await driver.assertComponentExist(ON.text('今'));
      const todayDate = await driver.waitForComponent(ON.text('今'), 1000);
      await todayDate.click();
      await driver.delayMs(500);
      done();
    });

    it('Should_display_todo_name_when_today_selected', 0, async (done: () => void) => {
      // 验证日期被选中(通过断言今天的待办名称被显示)
      await driver.waitForComponent(ON.text('今日测试待办'), 1000);
      await driver.assertComponentExist(ON.text('今日测试待办'));
      done();
    });

    it('Should_display_lunar_date_chusan', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('初三'));
      done();
    });

    it('Should_display_lunar_date_shiwu', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('十五'));
      done();
    });
  });
}
