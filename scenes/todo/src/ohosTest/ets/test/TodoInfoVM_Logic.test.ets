import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { AddTodoVM, UpdateTodoPlanTimeVM } from '../../../main/ets/mock/TodoInfoVM';

export default function todoInfoVMLogicTest() {
  describe('AddTodoVM_Logic_Test', () => {
    let vm1: AddTodoVM;
    let vm2: AddTodoVM;

    beforeAll(() => {
      vm1 = AddTodoVM.instance;
      vm2 = AddTodoVM.instance;
    });

    // 验证单例模式：两次获取的实例应该是同一个对象
    it('Should_return_same_instance_when_call_instance_twice', 0, () => {
      expect(vm1).assertEqual(vm2);
    });

    // 验证初始值：title为空字符串
    it('Should_have_empty_title_when_initialized', 0, () => {
      expect(vm1.title).assertEqual('');
    });

    // 验证初始值：repetitionType为0
    it('Should_have_repetition_type_zero_when_initialized', 0, () => {
      expect(vm1.repetitionType).assertEqual(0);
    });

    // 验证初始值：reminderType为0
    it('Should_have_reminder_type_zero_when_initialized', 0, () => {
      expect(vm1.reminderType).assertEqual(0);
    });

    // 验证初始值：repetitionMultiType为空数组
    it('Should_have_empty_repetition_multi_type_when_initialized', 0, () => {
      expect(vm1.repetitionMultiType.length).assertEqual(0);
    });

    // 验证初始值：priorityType为0
    it('Should_have_priority_type_zero_when_initialized', 0, () => {
      expect(vm1.priorityType).assertEqual(0);
    });
  });

  describe('AddTodoVM_Property_Update_Logic_Test', () => {
    let vm: AddTodoVM;

    beforeAll(() => {
      vm = AddTodoVM.instance;
    });

    // 设置title并验证
    it('Should_update_title_when_set_new_value', 0, () => {
      vm.title = '测试待办';
      expect(vm.title).assertEqual('测试待办');
    });

    // 设置repetitionType并验证
    it('Should_update_repetition_type_when_set_new_value', 0, () => {
      vm.repetitionType = 2;
      expect(vm.repetitionType).assertEqual(2);
    });

    // 设置reminderType并验证
    it('Should_update_reminder_type_when_set_new_value', 0, () => {
      vm.reminderType = 1;
      expect(vm.reminderType).assertEqual(1);
    });

    // 设置priorityType并验证
    it('Should_update_priority_type_when_set_new_value', 0, () => {
      vm.priorityType = 3;
      expect(vm.priorityType).assertEqual(3);
    });

    // 向repetitionMultiType添加元素并验证长度
    it('Should_set_repetition_multi_type_with_correct_length', 0, () => {
      vm.repetitionMultiType = [0, 2, 4];
      expect(vm.repetitionMultiType.length).assertEqual(3);
    });

    // 验证repetitionMultiType第一个元素
    it('Should_have_correct_first_element_in_repetition_multi_type', 0, () => {
      expect(vm.repetitionMultiType[0]).assertEqual(0);
    });

    // 验证repetitionMultiType第二个元素
    it('Should_have_correct_second_element_in_repetition_multi_type', 0, () => {
      expect(vm.repetitionMultiType[1]).assertEqual(2);
    });

    // 验证repetitionMultiType第三个元素
    it('Should_have_correct_third_element_in_repetition_multi_type', 0, () => {
      expect(vm.repetitionMultiType[2]).assertEqual(4);
    });
  });

  describe('UpdateTodoPlanTimeVM_Logic_Test', () => {
    let vm1: UpdateTodoPlanTimeVM;
    let vm2: UpdateTodoPlanTimeVM;

    beforeAll(() => {
      vm1 = UpdateTodoPlanTimeVM.instance;
      vm2 = UpdateTodoPlanTimeVM.instance;
    });

    // 验证单例模式：两次获取的实例应该是同一个对象
    it('Should_return_same_instance_when_call_instance_twice', 0, () => {
      expect(vm1).assertEqual(vm2);
    });

    // 验证初始值：deleteTaskID为空字符串
    it('Should_have_empty_delete_task_id_when_initialized', 0, () => {
      expect(vm1.deleteTaskID).assertEqual('');
    });

    // 验证初始值：modifyTaskID为空字符串
    it('Should_have_empty_modify_task_id_when_initialized', 0, () => {
      expect(vm1.modifyTaskID).assertEqual('');
    });
  });

  describe('UpdateTodoPlanTimeVM_Property_Update_Logic_Test', () => {
    let vm: UpdateTodoPlanTimeVM;

    beforeAll(() => {
      vm = UpdateTodoPlanTimeVM.instance;
    });

    // 设置deleteTaskID并验证
    it('Should_update_delete_task_id_when_set_new_value', 0, () => {
      vm.deleteTaskID = 'task_001';
      expect(vm.deleteTaskID).assertEqual('task_001');
    });

    // 设置modifyTaskID并验证
    it('Should_update_modify_task_id_when_set_new_value', 0, () => {
      vm.modifyTaskID = 'task_002';
      expect(vm.modifyTaskID).assertEqual('task_002');
    });

    // 设置modifyPlanTime并验证年份
    it('Should_update_modify_plan_time_year_when_set_new_value', 0, () => {
      const testDate = new Date('2025-12-31');
      vm.modifyPlanTime = testDate;
      expect(vm.modifyPlanTime.getFullYear()).assertEqual(2025);
    });

    // 验证modifyPlanTime月份
    it('Should_have_correct_month_in_modify_plan_time', 0, () => {
      expect(vm.modifyPlanTime.getMonth()).assertEqual(11); // 月份从0开始，11表示12月
    });

    // 验证modifyPlanTime日期
    it('Should_have_correct_date_in_modify_plan_time', 0, () => {
      expect(vm.modifyPlanTime.getDate()).assertEqual(31);
    });
  });
}
