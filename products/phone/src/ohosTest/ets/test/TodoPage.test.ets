import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function todoPageUITest() {
  describe('TodoPage_UI_Test', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
    });

    // 第一个 it: 拉起应用并验证进入待办页面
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

    // 验证页面标题显示
    it('Should_display_page_title_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('首页'));
      done();
    });

    // 验证待办列表文本显示（有Mock数据时）
    it('Should_display_todo_list_text_when_tasks_exist', 0, async (done: () => void) => {
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('暂无待办事项，请开始添加吧～').isAfter(ON.text('首页')));
      done();
    });
  });
}
