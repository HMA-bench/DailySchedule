import { AvoidArea, TodoItem } from '@ohos_agcit/daily_schedule_component_lib';
// Mock: AddTodoTaskBuilder 已删除（第二十六组）
// import { addTodoTaskBuilder } from './builder/AddTodoTaskBuilder';
import { TodoDataManager } from '../mock/TodoDataManager';
import { ExtInfo, FilterInfo, TodoListTabInfo } from '../mock/TitleDataManager';
// Mock: TodoTitleBar 已删除（第二十七组）
// import { TodoTitleBar } from './components/TodoTitleBar';
// Mock: TodoInfoVM 已删除（第二十六组）
// import { AddTodoVM, UpdateTodoPlanTimeVM } from '../mock/TodoInfoVM';
import { TodoSectionList } from './components/TodoSectionList';
import { StatusFilterEnum } from '../enum/FilterEnum';
import { AppStorageV2 } from '@kit.ArkUI';

@ComponentV2
export struct TodoPage {
  // Mock: AddTodoVM 已删除（第二十六组）
  // addVM: AddTodoVM = AddTodoVM.instance
  dataManager: TodoDataManager = TodoDataManager.instance
  statusManager: FilterInfo = FilterInfo.instance
  // Mock: UpdateTodoPlanTimeVM 已删除（第二十六组）
  // updateTodoInfo: UpdateTodoPlanTimeVM = UpdateTodoPlanTimeVM.instance
  todoListTabInfo: TodoListTabInfo = TodoListTabInfo.instance
  extInfo: ExtInfo = ExtInfo.instance
  @Local avoidArea: AvoidArea = AppStorageV2.connect(AvoidArea, () => new AvoidArea(0, 0))!;
  @Local isShowAddTodoSheet: boolean = false;
  @Local deleteTaskID: string = '';

  aboutToAppear(): void {
    // Mock: AddTodoVM 已删除（第二十六组）
    // this.restoreData()
    // 为测试加载 Mock 数据
    if (this.dataManager.allTasks.length === 0) {
      const mockTodos = this.dataManager.loadMockTodos();
      mockTodos.forEach(item => this.dataManager.addTask(item));
    }
  }
  
  // Mock: AddTodoVM 已删除（第二十六组）
  // save() {
  //   this.dataManager.addTask(
  //     new TodoItem(
  //       '',
  //       this.addVM.title,
  //       this.addVM.selectedTime,
  //       this.addVM.repetitionType,
  //       this.addVM.reminderType,
  //       this.addVM.priorityType,
  //       false))
  // }

  // Mock: AddTodoVM 已删除（第二十六组）
  // restoreData() {
  //   this.addVM.title = ''
  //   this.addVM.selectedTime = new Date()
  //   this.addVM.repetitionType = 0
  //   this.addVM.reminderType = 0
  //   this.addVM.priorityType = 0
  // }

  build() {
    Column() {
      // Mock: TodoTitleBar 已删除（第二十七组），使用空Row代替
      Row() {
        Text($r('app.string.page_todo_title')).fontSize(26).fontWeight(FontWeight.Bolder)
      }
      .padding({ 'left': '5%', right: '5%' })
      .height('7%')
      .width('100%')
      .align(Alignment.Center)

      Stack() {
        if (this.dataManager.allTasks.length !== 0) {
          TodoSectionList({
            params: [
              {
                label: $r('app.string.todo_section_today'),
                data: this.dataManager.todayTasks,
                sectionKind: 'today',
                isShow:
                [StatusFilterEnum.ALL].indexOf(this.todoListTabInfo.statusIndex) !== -1
              },
              {
                label: $r('app.string.todo_section_tomorrow'),
                data: this.dataManager.tomorrowTasks,
                sectionKind: 'tomorrow',
                isShow:
                [StatusFilterEnum.ALL].indexOf(this.todoListTabInfo.statusIndex) !== -1
              },
              {
                label: $r('app.string.todo_section_all'),
                data: this.dataManager.allNotCompleteTasks,
                sectionKind: 'all',
                isShow:
                [StatusFilterEnum.ALL].indexOf(this.todoListTabInfo.statusIndex) !== -1
              },
              {
                label: $r('app.string.todo_section_complete'),
                data: this.dataManager.finishedTasks,
                sectionKind: 'complete',
                isShow:
                this.extInfo.isShowFinished &&
                  [StatusFilterEnum.ALL, StatusFilterEnum.FINISHED].indexOf(this.todoListTabInfo.statusIndex) !== -1
              },
              {
                label: $r('app.string.todo_section_expire'),
                data: this.dataManager.expiredTasks,
                sectionKind: 'expire',
                isShow:
                [StatusFilterEnum.ALL, StatusFilterEnum.EXPIRED].indexOf(this.todoListTabInfo.statusIndex) !== -1
              }
            ]
          })
        } else {
          Column() {
            Column() {
              Image($r('app.media.todo_bg'))
                .width(100)
                .height(150)
              Text('暂无待办事项，请开始添加吧～').fontWeight(FontWeight.Normal).fontColor($r('sys.color.font_tertiary'))
            }
          }
          .justifyContent(FlexAlign.Center)
          .height('60%')
          .width('100%')
        }

        // Mock: AddTodoTaskBuilder 已删除（第二十六组），移除添加功能
        // Image($r('app.media.icon_add'))
        //   .height(44)
        //   .width(44)
        //   .onClick(() => {
        //     this.restoreData()
        //     this.isShowAddTodoSheet = !this.isShowAddTodoSheet
        //   })
        //   .zIndex(2)
        //   .position({ x: '80%', y: '85%' })
        //   .bindSheet($$this.isShowAddTodoSheet, addTodoTaskBuilder({
        //     onConfirm: () => {
        //       if (this.addVM.title === '') {
        //         this.getUIContext().getPromptAction().showToast({
        //           message: '内容不能为空',
        //           alignment: Alignment.Bottom
        //         })
        //         return
        //       }
        //       this.save()
        //       this.isShowAddTodoSheet = !this.isShowAddTodoSheet;
        //     },
        //     onClose: () => {
        //       this.isShowAddTodoSheet = !this.isShowAddTodoSheet;
        //     }
        //   }), {
        //     height: SheetSize.LARGE,
        //     preferType: SheetType.BOTTOM,
        //     showClose: false
        //   })
      }
      .align(Alignment.TopStart)
      .height('90%')
      .width('100%')
    }
    .height('100%')
    .width('100%')
    .padding({ top: px2vp(this.avoidArea.topRectHeight) })
    .backgroundColor($r('sys.color.background_secondary'))
  }
}
