import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function filterSelectUITest() {
  describe('FilterSelect_UI_Test', () => {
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

    // FS-01-1: 打开筛选面板
    it('Should_open_filter_panel_when_filter_icon_clicked', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('icon_filter_button'));
      const filterIcon = await driver.findComponent(ON.id('icon_filter_button'));
      await driver.delayMs(500);
      await filterIcon.click();
      await driver.delayMs(200);
      done();
    });

    // FS-01-2: 验证筛选面板标题
    it('Should_display_filter_title_when_panel_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('筛选'));
      done();
    });

    // FS-01-3: 验证关闭按钮存在
    it('Should_display_close_button_when_panel_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('filter_close_button'));
      done();
    });

    // FS-01-4: 验证确认按钮存在
    it('Should_display_confirm_button_when_panel_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('filter_confirm_button'));
      done();
    });

    // FS-01-5: 验证"状态"标签
    it('Should_display_status_label_when_panel_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('状态'));
      done();
    });

    // FS-01-6: 验证"优先级"标签
    it('Should_display_priority_label_when_panel_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('优先级'));
      done();
    });

    // FS-02-7: 验证"全部"状态按钮存在
    it('Should_display_status_all_button_when_panel_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('status_button_全部'));
      done();
    });

    // FS-02-8: 验证"已完成"状态按钮存在
    it('Should_display_status_completed_button_when_panel_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('status_button_已完成'));
      done();
    });

    // FS-02-9: 验证"已过期"状态按钮存在
    it('Should_display_status_expired_button_when_panel_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('status_button_已过期'));
      done();
    });

    // FS-03-10: 验证"全部"优先级按钮存在
    it('Should_display_priority_all_button_when_panel_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('priority_button_全部'));
      done();
    });

    // FS-03-11: 验证"无"优先级按钮存在
    it('Should_display_priority_none_button_when_panel_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('priority_button_无'));
      done();
    });

    // FS-03-12: 验证"低优先级"按钮存在
    it('Should_display_priority_low_button_when_panel_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('priority_button_低优先级'));
      done();
    });

    // FS-03-13: 验证"中优先级"按钮存在
    it('Should_display_priority_medium_button_when_panel_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('priority_button_中优先级'));
      done();
    });

    // FS-03-14: 验证"高优先级"按钮存在
    it('Should_display_priority_high_button_when_panel_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('priority_button_高优先级'));
      done();
    });

    // FS-04-15: 点击关闭按钮，验证筛选面板已关闭
    it('Should_close_filter_panel_when_close_button_clicked', 0, async (done: () => void) => {
      const closeButton = await driver.findComponent(ON.id('filter_close_button'));
      await driver.delayMs(500);
      await closeButton.click();
      await driver.delayMs(500);
      // 验证筛选面板已关闭
      const filterTitle = await driver.findComponent(ON.text('筛选'));
      expect(filterTitle).assertNull();
      done();
    });

    // FS-04-16: 验证关闭筛选面板后"今天"section仍然存在（筛选未应用）
    it('Should_keep_today_section_when_filter_not_applied', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('今天'));
      done();
    });

    // FS-04-17: 重新打开筛选面板，选择"已过期"后点击确认，验证筛选面板已关闭
    it('Should_close_panel_after_expired_filter_confirmed', 0, async (done: () => void) => {
      // 重新打开筛选面板
      const filterIcon = await driver.findComponent(ON.id('icon_filter_button'));
      await driver.delayMs(500);
      await filterIcon.click();
      await driver.delayMs(500);

      // 选择"已过期"状态
      const expiredButton = await driver.findComponent(ON.id('status_button_已过期'));
      await driver.delayMs(500);
      await expiredButton.click();
      await driver.delayMs(200);

      // 点击确认按钮
      const confirmButton = await driver.findComponent(ON.id('filter_confirm_button'));
      await driver.delayMs(500);
      await confirmButton.click();
      await driver.delayMs(500);

      // 验证筛选面板已关闭
      const filterTitle = await driver.findComponent(ON.text('筛选'));
      expect(filterTitle).assertNull();
      done();
    });

    // FS-04-18: 验证筛选生效，显示"已过期"section
    it('Should_display_expired_section_when_expired_filter_applied', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('已过期'));
      done();
    });

    // FS-04-19: 验证筛选生效，"今天"section不再显示
    it('Should_hide_today_section_when_expired_filter_applied', 0, async (done: () => void) => {
      const todaySection = await driver.findComponent(ON.text('今天'));
      expect(todaySection).assertNull();
      done();
    });

    // FS-04-20: 重新打开筛选面板，选择"高优先级"后点击确认，验证筛选面板已关闭
    it('Should_close_panel_after_high_priority_filter_confirmed', 0, async (done: () => void) => {
      // 重新打开筛选面板
      const filterIcon = await driver.findComponent(ON.id('icon_filter_button'));
      await driver.delayMs(500);
      await filterIcon.click();
      await driver.delayMs(500);

      // 选择"全部"状态（重置状态筛选）
      const allStatusButton = await driver.findComponent(ON.id('status_button_全部'));
      await driver.delayMs(500);
      await allStatusButton.click();
      await driver.delayMs(200);

      // 选择"高优先级"
      const highPriorityButton = await driver.findComponent(ON.id('priority_button_高优先级'));
      await driver.delayMs(500);
      await highPriorityButton.click();
      await driver.delayMs(200);

      // 点击确认按钮
      const confirmButton = await driver.findComponent(ON.id('filter_confirm_button'));
      await driver.delayMs(500);
      await confirmButton.click();
      await driver.delayMs(500);

      // 验证筛选面板已关闭
      const filterTitle = await driver.findComponent(ON.text('筛选'));
      expect(filterTitle).assertNull();
      done();
    });

    // FS-04-21: 验证高优先级筛选生效，显示"睡觉"待办事项
    it('Should_display_sleep_task_when_high_priority_filter_applied', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('睡觉'));
      done();
    });
  });
}
