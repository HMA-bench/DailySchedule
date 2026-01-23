import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';
import { hilog } from '@kit.PerformanceAnalysisKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function leftSwipeButtonUITest() {
  describe('LeftSwipeButton_UI_Test', () => {
    let driver: Driver;
    let startX: number;
    let startY: number;
    let endX: number;
    let endY: number;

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

    // LSB-01-1: 左滑待办事项
    it('Should_display_swipe_buttons_when_todo_item_swiped', 0, async (done: () => void) => {
      // 定位整个待办事项卡片（而不是内部的文本）
      await driver.assertComponentExist(ON.id('todo_item_起床'));
      const todoCard = await driver.findComponent(ON.id('todo_item_起床')); // 定位到外层组件
      await driver.delayMs(500);
      // 在卡片边界内部执行左滑（从右侧向左滑动200px）
      const bounds = await todoCard.getBounds();
      const center = await todoCard.getBoundsCenter();
      startX = bounds.right - 20;  // 从卡片右边界内侧开始
      startY = center.y;  // 卡片中心Y坐标
      endX = center.x;  // 向左滑动200px，保证在卡片内部
      endY = startY;
      hilog.info(0, "AppTest", `startX: ${startX}, endX: ${endX}, startY: ${startY}, endY: ${endY}`)
      await driver.swipe(startX, startY, endX, endY, 300);
      await driver.delayMs(200);
      done();
    });

    // LSB-01-2: 验证修改按钮显示
    it('Should_display_modify_button_after_swipe', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('swipe_modify_button'));
      done();
    });

    // LSB-01-3: 验证删除按钮显示
    it('Should_display_delete_button_after_swipe', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('swipe_delete_button'));
      done();
    });

    // LSB-01-4: 点击修改按钮，验证对话框中"取消"按钮存在
    it('Should_display_cancel_button_when_modify_dialog_opened', 0, async (done: () => void) => {
      const modifyButton = await driver.findComponent(ON.id('swipe_modify_button'));
      await driver.delayMs(500);
      await modifyButton.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('取消'));
      done();
    });

    // LSB-01-5: 验证对话框中"确定"按钮存在
    it('Should_display_confirm_button_when_modify_dialog_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('确定'));
      done();
    });

    // LSB-01-6: 点击对话框"取消"按钮，关闭对话框
    it('Should_close_dialog_when_cancel_button_clicked', 0, async (done: () => void) => {
      const cancelButton = await driver.findComponent(ON.text('取消'));
      await driver.delayMs(500);
      await cancelButton.click();
      await driver.delayMs(500);
      // 验证对话框已关闭（"取消"按钮不再存在）
      const cancelBtn = await driver.findComponent(ON.text('取消'));
      expect(cancelBtn).assertNull();
      // 反向滑动
      await driver.swipe(endX, endY, startX, startY, 300);
      done();
    });

    // LSB-01-7: 重新左滑，点击删除按钮，验证删除确认对话框显示
    it('Should_display_delete_confirm_text_when_delete_button_clicked', 0, async (done: () => void) => {
      // 重新左滑待办事项卡片
      const todoCard = await driver.waitForComponent(ON.id('todo_item_起床'), 500);
      await driver.delayMs(500);
      const bounds = await todoCard.getBounds();
      const center = await todoCard.getBoundsCenter();
      startX = bounds.right - 20;
      startY = center.y;
      endX = center.x;
      endY = startY;
      await driver.swipe(startX, startY, endX, endY, 300);
      await driver.delayMs(200);

      // 点击删除按钮
      const deleteButton = await driver.findComponent(ON.id('swipe_delete_button'));
      await driver.delayMs(500);
      await deleteButton.click();
      await driver.delayMs(500);

      // 验证删除确认对话框显示
      await driver.assertComponentExist(ON.text('是否确认删除？'));
      done();
    });

    // LSB-01-8: 验证删除确认对话框中"取消"按钮存在
    it('Should_display_cancel_button_when_delete_dialog_opened', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('取消'));
      done();
    });

    // LSB-01-9: 点击对话框"取消"按钮，验证对话框已关闭
    it('Should_close_delete_dialog_when_cancel_button_clicked', 0, async (done: () => void) => {
      const cancelButton = await driver.findComponent(ON.text('取消'));
      await driver.delayMs(500);
      await cancelButton.click();
      await driver.delayMs(500);
      // 反向滑动恢复卡片状态
      await driver.swipe(endX, endY, startX, startY, 300);
      // 验证对话框已关闭
      const deleteConfirm = await driver.findComponent(ON.text('是否确认删除？'));
      expect(deleteConfirm).assertNull();
      done();
    });

    // LSB-01-10: 验证取消删除后待办事项卡片仍然存在
    it('Should_keep_todo_item_after_cancel_deletion', 0, async (done: () => void) => {
      const todoCard = await driver.waitForComponent(ON.id('todo_item_起床'), 500);
      expect(todoCard).not().assertNull();
      done();
    });
  });
}
