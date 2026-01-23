import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function todoTitleBarUITest() {
  describe('TodoTitleBar_UI_Test', () => {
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

    it('Should_verify_main_page_after_sheet_closed', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('icon_more_button'));
      done();
    });

    it('Should_open_more_menu_when_more_button_clicked', 0, async (done: () => void) => {
      const moreButton = await driver.waitForComponent(ON.id('icon_more_button'), 1000);
      await moreButton.click();
      await driver.delayMs(500);
      expect(moreButton !== null).assertTrue();
      done();
    });

    it('Should_display_all_tasks_menu_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('显示已完成'));
      done();
    });

    it('Should_hide_finish_section', 0, async (done: () => void) => {
      const button = await driver.findComponent(ON.text('显示已完成'));
      await button.click();
      await driver.delayMs(500);

      // 滚动到临近的”已过期“
      await scroller.scrollSearch(ON.text('已过期'));
      // 验证"已完成"不可见
      const finish = await driver.findComponent(ON.text('已完成'));
      expect(finish).assertEqual(null);
      done();
    });

    it('Should_enable_to_hide_finish_section', 0, async (done: () => void) => {
      const moreButton = await driver.waitForComponent(ON.id('icon_more_button'), 1000);
      await moreButton.click();
      await driver.delayMs(500);
      const hide = await driver.waitForComponent(ON.text('隐藏已完成'), 1000);
      await hide.click();
      expect(hide !== null).assertTrue();
      done();
    });

    it('Should_show_finish_section', 0, async (done: () => void) => {
      const finish = await scroller.scrollSearch(ON.text('已完成'));
      // 验证"已完成"可见
      expect(finish !== null).assertTrue();
      done();
    });

    it('Should_display_sort', 0, async (done: () => void) => {
      await driver.delayMs(500);
      const moreButton = await driver.waitForComponent(ON.id('icon_more_button'), 1000);
      await moreButton.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('排序方式'));
      done();
    });

    it('Should_display_sort_inv', 0, async (done: () => void) => {
      const sort = await driver.waitForComponent(ON.text('排序方式'), 1000);
      await sort.click();
      await driver.delayMs(500);
      const moreButton = await driver.waitForComponent(ON.id('icon_more_button'), 1000);
      await moreButton.click();
      await driver.assertComponentExist(ON.text('排序方式（升序）'));
      done();
    });
  });
}
