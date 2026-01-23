import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function todoSectionUITest() {
  describe('TodoSection_UI_Test', () => {
    let driver: Driver;
    let scroller: Component;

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

    // 第二个 it：获取 Scroll 容器
    it('Should_have_scroll_component_on_page', 0, async (done: () => void) => {
      scroller = await driver.waitForComponent(ON.type('Scroll'), 200);
      expect(scroller !== null).assertTrue();
      done();
    });

    // 验证"all"分组标签显示
    it('Should_display_section_label_all_when_loaded', 0, async (done: () => void) => {
      const allLabel = await scroller.scrollSearch(ON.text('全部').within(ON.id('todo_section_all')));
      expect(allLabel !== null).assertTrue();
      done();
    });

    // 验证待办数量显示
    it('Should_display_todo_count_when_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('4').within(ON.id("todo_section_all")));
      done();
    });

    // 验证展开/收起箭头显示
    it('Should_display_expand_arrow_when_loaded', 0, async (done: () => void) => {
      const arrow = await driver.findComponent(ON.id('section_expand_arrow_all'));
      expect(arrow !== null).assertTrue();
      done();
    });

    // 验证待办项标题"起床"显示
    it('Should_display_todo_item_title_when_loaded', 0, async (done: () => void) => {
      const todoTitle = await scroller.scrollSearch(ON.text('起床').within(ON.id("todo_section_all")));
      expect(todoTitle !== null).assertTrue();
      done();
    });

    // 验证待办项计划时间显示
    it('Should_display_todo_item_time_when_loaded', 0, async (done: () => void) => {
      const todoTime = await driver.findComponent(ON.text('12:00', MatchPattern.CONTAINS).within(ON.id("todo_section_all")));
      expect(todoTime !== null).assertTrue();
      done();
    });

    // 验证待办项Checkbox显示
    it('Should_display_todo_item_checkbox_when_loaded', 0, async (done: () => void) => {
      const checkbox = await driver.findComponent(ON.id('todo_checkbox_起床').within(ON.id("todo_section_all")));
      expect(checkbox !== null).assertTrue();
      done();
    });

    // 点击箭头收起列表
    it('Should_collapse_section_when_arrow_clicked', 0, async (done: () => void) => {
      const arrow = await scroller.scrollSearch(ON.id('section_expand_arrow_all'));
      await driver.delayMs(500);
      await arrow.click();
      await driver.delayMs(500);
      // 验证待办项"起床"不可见（列表已收起）
      const todoItem = await driver.findComponent(ON.text('起床').within(ON.id('todo_section_all')));
      expect(todoItem).assertEqual(null);
      done();
    });

    // 再次点击箭头展开列表
    it('Should_expand_section_when_arrow_clicked_again', 0, async (done: () => void) => {
      const arrow = await scroller.scrollSearch(ON.id('section_expand_arrow_all'));
      await driver.delayMs(500);
      await arrow.click();
      await driver.delayMs(500);
      // 验证待办项"起床"重新可见
      const todoItem = await scroller.scrollSearch(ON.text('起床').within(ON.id('todo_section_all')));
      expect(todoItem !== null).assertTrue();
      done();
    });

    // 点击Checkbox勾选待办项
    it('Should_mark_todo_as_finished_when_checkbox_clicked', 0, async (done: () => void) => {
      const checkbox = await scroller.scrollSearch(ON.id('todo_checkbox_起床').within(ON.id("todo_section_all")));
      await checkbox.click();
      await driver.delayMs(500);
      const updatedCheckbox = await driver.findComponent(ON.text('起床').within(ON.id("todo_section_all")));
      expect(updatedCheckbox == null).assertTrue();
      done();
    });

    it('Should_mark_todo_as_finished_when_checkbox_clicked_2', 0, async (done: () => void) => {
      const updatedCheckbox2 = await scroller.scrollSearch(ON.text('起床').within(ON.id("todo_section_complete")));
      expect(updatedCheckbox2 !== null).assertTrue();
      done();
    });
  });
}
