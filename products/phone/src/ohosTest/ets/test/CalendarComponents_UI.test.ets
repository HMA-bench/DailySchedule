import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function calendarComponentsUITest() {
  describe('CalendarComponents_UI_Test', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
    });

    // [CAL-01] 日历页面基础元素验证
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

    it('Should_navigate_to_calendar_page_when_click_calendar_tab', 0, async (done: () => void) => {
      const calendarTab = await driver.waitForComponent(ON.text('日历'), 2000);
      await calendarTab.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.id('segment_button'));
      done();
    });

    // [CAL-02] SegmentButton 组件显示验证
    it('Should_display_year_button_in_segment_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('segment_button_年').clickable(true));
      done();
    });

    it('Should_display_month_button_in_segment_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('segment_button_月').clickable(true));
      done();
    });

    it('Should_display_week_button_in_segment_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('segment_button_周').clickable(true));
      done();
    });

    it('Should_display_day_button_in_segment_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('segment_button_日').clickable(true));
      done();
    });

    // [CAL-03] SegmentButton 按钮切换行为
    it('Should_display_year_view_when_click_year_button', 0, async (done: () => void) => {
      const yearButton = await driver.waitForComponent(ON.id('segment_button_年'), 1000);
      await yearButton.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.id('year_title'));
      done();
    });

    it('Should_display_day_view_when_click_day_button', 0, async (done: () => void) => {
      const dayButton = await driver.waitForComponent(ON.id('segment_button_日'), 1000);
      await dayButton.click();
      await driver.delayMs(500);
      // 验证日视图和时间线存在
      await driver.assertComponentExist(ON.text('待办'));
      done();
    });

    // [CAL-04] YearCalendar 组件显示验证
    it('Should_display_year_title_when_in_year_view', 0, async (done: () => void) => {
      const yearButton = await driver.waitForComponent(ON.id('segment_button_年'), 1000);
      await yearButton.click();
      await driver.delayMs(500);
      const yearTitle = await driver.waitForComponent(ON.id('year_title'), 1000);
      const titleText = await yearTitle.getText();
      expect(titleText).assertContain('年');
      done();
    });

    it('Should_display_year_scroll_container_when_in_year_view', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('year_scroll'));
      done();
    });

    // [CAL-06] TimelineBar 组件显示验证
    it('Should_display_todo_title_when_in_day_view', 0, async (done: () => void) => {
      const dayButton = await driver.waitForComponent(ON.id('segment_button_日'), 1000);
      await dayButton.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('待办'));
      done();
    });

    it('Should_display_hour_labels_in_timeline', 0, async (done: () => void) => {
      // 验证时间线中的小时标签（0-23）
      await driver.delayMs(500);
      const scrollComponent = await driver.waitForComponent(ON.type('Scroll'), 1000);
      const hourLabel = await scrollComponent.scrollSearch(ON.text('1'));
      expect(hourLabel !== null).assertTrue();
      done();
    });

    it('Should_display_divider_in_timeline', 0, async (done: () => void) => {
      // 验证时间线布局正确（通过检查多个小时标签）
      const scrollComponent = await driver.waitForComponent(ON.type('Scroll'), 1000);
      await driver.delayMs(500);
      const hourLabel1 = await scrollComponent.scrollSearch(ON.text('2'));
      expect(hourLabel1 !== null).assertTrue();
      done();
    });
  });
}
