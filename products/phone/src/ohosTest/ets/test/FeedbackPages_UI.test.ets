import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function feedbackPagesUITest() {
  describe('FeedbackPages_UI_Test', () => {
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

    it('Should_display_feedback_entry_in_mine_page', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('意见反馈'));
      done();
    });

    it('Should_navigate_to_feedback_choose_page', 0, async (done: () => void) => {
      const feedbackEntry = await driver.waitForComponent(ON.text('意见反馈'), 1000);
      await feedbackEntry.click();
      await driver.delayMs(1000);
      await driver.assertComponentExist(ON.text('意见反馈'));
      done();
    });

    it('Should_display_feedback_problem_option', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('反馈问题'));
      done();
    });

    it('Should_display_feedback_record_option', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('反馈记录'));
      done();
    });

    it('Should_navigate_to_feedback_page', 0, async (done: () => void) => {
      const feedbackProblem = await driver.waitForComponent(ON.text('反馈问题'), 1000);
      await feedbackProblem.click();
      await driver.delayMs(1000);
      await driver.assertComponentExist(ON.text('反馈问题'));
      done();
    });

    it('Should_display_mock_feedback_component', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('Mock Feedback Component'));
      done();
    });

    it('Should_return_to_feedback_choose_page', 0, async (done: () => void) => {
      await driver.pressBack();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('意见反馈'));
      done();
    });
  });
}
