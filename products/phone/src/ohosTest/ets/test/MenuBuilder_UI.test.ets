import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function menuBuilderUITest() {
  describe('MenuBuilder_UI_Test', () => {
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
      const ability: UIAbility = await delegator.getCurrentTopAbility();
      expect(ability.context.abilityInfo.name).assertEqual('EntryAbility');
      done();
    });

    // 导航到待办页面
    it('Should_navigate_to_todo_page', 0, async (done: () => void) => {
      const todoTab = await driver.waitForComponent(ON.text('待办'), 1000);
      await todoTab.click();
      await driver.delayMs(200);
      await driver.assertComponentExist(ON.id('add_todo_button'));
      done();
    });

    // [MB-01] 通过"重复"选项打开菜单并验证基础元素
    it('Should_open_add_todo_sheet_when_add_button_clicked', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('add_todo_button').clickable(true));
      const addButton = await driver.waitForComponent(ON.id('add_todo_button'), 1000);
      await addButton.click();
      await driver.delayMs(500);
      done();
    });

    it('Should_display_add_todo_title_when_sheet_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('添加待办'));
      done();
    });

    it('Should_open_repeat_menu_when_repeat_trigger_clicked', 0, async (done: () => void) => {
      const repeatTrigger = await driver.waitForComponent(ON.id('repeat_menu_trigger'), 1000);
      await repeatTrigger.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('不重复'));
      done();
    });

    it('Should_display_no_repeat_menu_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('不重复'));
      done();
    });

    it('Should_display_every_day_menu_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('每天'));
      done();
    });

    it('Should_display_work_day_menu_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('工作日'));
      done();
    });

    it('Should_display_manual_menu_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('自定义'));
      done();
    });

    it('Should_verify_remind_menu_trigger_exists', 0, async (done: () => void) => {
      // 收起菜单
      const repeatTrigger = await driver.waitForComponent(ON.text('每天'), 1000);
      await repeatTrigger.click();
      await driver.delayMs(500);

      // 断言
      await driver.assertComponentExist(ON.id('remind_menu_trigger'));
      done();
    });

    it('Should_open_remind_menu_when_remind_trigger_clicked', 0, async (done: () => void) => {
      const remindTrigger = await driver.waitForComponent(ON.id('remind_menu_trigger'), 1000);
      await remindTrigger.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('不提醒'));
      done();
    });

    it('Should_show_today', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('当天', MatchPattern.CONTAINS));
      done();
    });

    it('Should_show_one_day_before', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('提前一天', MatchPattern.CONTAINS));
      done();
    });

    it('Should_update_remind_text_after_selection', 0, async (done: () => void) => {
      const oneWeekBeforeOption = await driver.waitForComponent(ON.text('提前一周', MatchPattern.CONTAINS), 1000);
      expect(oneWeekBeforeOption !== null).assertTrue();
      done();
    });

    it('Should_select_week_day_before_remind_option', 0, async (done: () => void) => {
      const oneWeekBeforeOption = await driver.findComponent(ON.text('提前一周', MatchPattern.CONTAINS));
      await oneWeekBeforeOption.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.id('remind_menu_trigger'));
      done();
    });

    it('Should_update_remind_text_after_selection_2', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('提前一周', MatchPattern.CONTAINS));
      done();
    });

    it('Should_not_show_one_day_before', 0, async (done: () => void) => {
      const oneDayBeforeOption = await driver.waitForComponent(ON.text('提前一天', MatchPattern.CONTAINS), 1000);
      expect(oneDayBeforeOption).assertNull();
      done();
    });

    // [MB-03] 通过"优先级"选项打开菜单并验证菜单项
    it('Should_verify_priority_menu_trigger_exists', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('priority_menu_trigger'));
      done();
    });

    it('Should_open_priority_menu_when_priority_trigger_clicked', 0, async (done: () => void) => {
      const priorityTrigger = await driver.waitForComponent(ON.id('priority_menu_trigger'), 1000);
      await priorityTrigger.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('无'));
      done();
    });

    it('Should_display_none_priority_menu_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('无'));
      done();
    });

    it('Should_display_low_priority_menu_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('低优先级'));
      done();
    });

    it('Should_display_medium_priority_menu_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('中优先级'));
      done();
    });

    it('Should_display_high_priority_menu_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('高优先级'));
      done();
    });
  });
}
