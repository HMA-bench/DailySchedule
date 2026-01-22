import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function todoSectionListUITest() {
  describe('TodoSectionList_UI_Test', () => {
    let driver: Driver;
    let scroller: Component

    beforeAll(async () => {
      driver = await Driver.create();
    });

    // 第一个 it: 拉起应用并验证 Ability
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

    // 验证页面有Scroll组件
    it('Should_have_scroll_component_on_page', 0, async (done: () => void) => {
      scroller = await driver.waitForComponent(ON.type("Scroll"), 200)
      expect(scroller !== null).assertTrue()
      done();
    });

    // 验证"今天"标签显示
    it('Should_display_today_label_when_page_loaded', 0, async (done: () => void) => {
      const label = await scroller.scrollSearch(ON.text('今天'))
      expect(label !== null).assertTrue()
      done();
    });

    // 验证"明天"标签显示
    it('Should_display_tomorrow_label_when_page_loaded', 0, async (done: () => void) => {
      const label = await scroller.scrollSearch(ON.text('明天'))
      expect(label !== null).assertTrue()
      done();
    });

    // 验证"全部"标签显示
    it('Should_display_all_label_when_page_loaded', 0, async (done: () => void) => {
      const label = await scroller.scrollSearch(ON.text('全部'))
      expect(label !== null).assertTrue()
      done();
    });

    // 验证"已完成"标签显示
    it('Should_display_completed_label_when_page_loaded', 0, async (done: () => void) => {
      const label = await scroller.scrollSearch(ON.text('已完成'))
      expect(label !== null).assertTrue()
      done();
    });

    // 验证"已过期"标签显示
    it('Should_display_expired_label_when_page_loaded', 0, async (done: () => void) => {
      const label = await scroller.scrollSearch(ON.text('已过期'))
      expect(label !== null).assertTrue()
      done();
    });
  });
}
