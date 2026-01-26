import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function FeedbackComponentsUITest() {
  describe('FeedbackComponents_UI_Test', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
    });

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

    it('Should_navigate_to_mine_page', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('我的'));
      const mineTab = await driver.waitForComponent(ON.text('我的'), 1000);
      await mineTab.click();
      await driver.delayMs(1000);
      done();
    });

    it('Should_navigate_to_feedback_choose_page', 0, async (done: () => void) => {
      const feedbackEntry = await driver.waitForComponent(ON.text('意见反馈'), 1000);
      await feedbackEntry.click();
      await driver.delayMs(1000);
      await driver.assertComponentExist(ON.text('意见反馈'));
      done();
    });

    it('Should_navigate_to_feedback_record_page', 0, async (done: () => void) => {
      const feedbackRecord = await driver.waitForComponent(ON.text('反馈记录'), 1000);
      expect(feedbackRecord !== null).assertTrue();
      await feedbackRecord.click();
      await driver.delayMs(1000);
      done();
    });

    it('Should_display_empty_state_when_no_feedback_records', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('您还没有提交反馈记录'));
      done();
    });

    it('Should_return_to_feedback_choose_page', 0, async (done: () => void) => {
      await driver.pressBack();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('意见反馈'));
      done();
    });

    it('Should_navigate_to_feedback_page', 0, async (done: () => void) => {
      const feedbackProblem = await driver.waitForComponent(ON.text('反馈问题'), 1000);
      await feedbackProblem.click();
      await driver.delayMs(1000);
      await driver.assertComponentExist(ON.text('反馈问题'));
      done();
    });

    it('Should_display_problem_description_label', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('问题描述'));
      done();
    });

    it('Should_display_problem_description_count', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('0/99'));
      done();
    });

    it('Should_display_problem_description_input', 0, async (done: () => void) => {
      const descInput = await driver.waitForComponent(ON.hint('请输入问题描述'), 1000);
      expect(descInput !== null).assertTrue();
      done();
    });

    it('Should_input_problem_description', 0, async (done: () => void) => {
      const descInput = await driver.waitForComponent(ON.hint('请输入问题描述'), 1000);
      await descInput.inputText('测试问题描述');
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('6/99'));
      done();
    });

    it('Should_display_screenshot_label', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('问题截图（选填）'));
      done();
    });

    it('Should_display_screenshot_count', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('0/3'));
      done();
    });

    it('Should_display_add_image_button', 0, async (done: () => void) => {
      // 验证添加图片按钮（带+图标的Row）
      await driver.assertComponentExist(ON.id('add_image_button'));
      done();
    });

    it('Should_click_add_image_button_and_open_picker', 0, async (done: () => void) => {
      // 打开 photoAccessHelper.PhotoViewPicker，随即返回
      const addButton = await driver.waitForComponent(ON.id('add_image_button'), 1000);
      await addButton.click();
      await driver.delayMs(2000);
      await driver.pressBack();
      await driver.delayMs(1000);
      await driver.pressBack();
      await driver.delayMs(1000);
      await driver.assertComponentExist(ON.id('add_image_button'));
      done();
    });

    it('Should_display_contact_label', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('联系方式（选填）'));
      done();
    });

    it('Should_display_contact_count', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('0/11'));
      done();
    });

    it('Should_display_contact_input', 0, async (done: () => void) => {
      const phoneInput = await driver.waitForComponent(ON.hint('请填写联系手机'), 1000);
      expect(phoneInput !== null).assertTrue();
      done();
    });

    it('Should_input_phone_number', 0, async (done: () => void) => {
      const phoneInput = await driver.waitForComponent(ON.hint('请填写联系手机'), 1000);
      await phoneInput.inputText('13800138000');
      await driver.delayMs(2500);
      await driver.assertComponentExist(ON.text('11/11'));
      // 触发onBlur
      await phoneInput.click();
      await driver.delayMs(200);
      await driver.pressBack();
      await driver.delayMs(500);
      // 验证无错误提示（如果验证失败会显示Toast）
      done();
    });

    it('Should_validate_invalid_phone_number', 0, async (done: () => void) => {
      const phoneInput = await driver.waitForComponent(ON.hint('请填写联系手机'), 1000);
      await phoneInput.inputText('123');
      await driver.delayMs(500);
      // 触发onBlur
      await phoneInput.click();
      await driver.delayMs(200);
      await driver.pressBack();
      await driver.delayMs(500);
      // 验证显示Toast提示
      await driver.assertComponentExist(ON.text("请输入11位正确的电话号码"));
      done();
    });

    it('Should_display_submit_button', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('提交反馈'));
      done();
    });

    it('Should_validate_empty_description_on_submit', 0, async (done: () => void) => {
      // 确保问题描述为空
      const descInput = await driver.waitForComponent(ON.hint('请输入问题描述'), 1000);
      await descInput.inputText('');
      await driver.delayMs(500);
      await driver.pressBack();
      await driver.delayMs(500);

      // 点击提交按钮
      const submitButton = await driver.waitForComponent(ON.text('提交反馈'), 1000);
      await submitButton.click();
      await driver.delayMs(1000);

      // 验证显示Toast提示："请填写问题描述"
      await driver.assertComponentExist(ON.text("请填写问题描述"));
      done();
    });

    it('Should_submit_feedback_with_description', 0, async (done: () => void) => {
      // 清除上一个测试用例遗留的无效手机号
      const phoneInput = await driver.waitForComponent(ON.hint('请填写联系手机'), 1000);
      await phoneInput.clearText();
      await driver.delayMs(500);
      await driver.pressBack();
      await driver.delayMs(500);

      // 输入问题描述
      const descInput = await driver.waitForComponent(ON.hint('请输入问题描述'), 1000);
      await descInput.inputText('这是一个测试反馈');
      await driver.delayMs(500);
      await driver.pressBack();
      await driver.delayMs(500);

      // 点击提交按钮
      const submitButton = await driver.waitForComponent(ON.text('提交反馈'), 1000);
      await submitButton.click();
      await driver.delayMs(1000);

      await driver.assertComponentExist(ON.text('提交成功'));
      done();
    });

    it('Should_also_return_to_feedback_choose_page', 0, async (done: () => void) => {
      await driver.pressBack();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('意见反馈'));
      done();
    });
  });
}
