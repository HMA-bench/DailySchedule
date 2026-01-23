// Mock: SegmentButton 和 TimelineBar 组件已被删除（第十八组）
// Mock: YearCalendar 组件已删除（第十九组）
// Mock: MonthWeekCalendar 组件已删除（第二十组）
// Mock: CalendarVM 已删除（第二十一组）
import { CalendarButtonType } from '../types/Types';
// import { CalendarVM, MockViewTypeEnum } from 'calendar_component';
import { LayoutUtil } from '../utils/LayoutUtil';
import { TimeLineConstants } from '../constant/CalendarConstant';
import { TodoDataManager, TodoSectionList } from '@ohos_agcit/daily_schedule_todo';
import { AvoidArea, TodoCard, TodoItem } from '@ohos_agcit/daily_schedule_component_lib';
import { AppStorageV2, curves } from '@kit.ArkUI';
import { ThemeController } from '@ohos_agcit/daily_schedule_common_lib';
import { DataPreferencesUtils } from '../utils/DataPreferencesUtils';
import { Utils } from '../utils/Utils';
import { ConfigurationConstant } from '@kit.AbilityKit';
import { BreakpointType, GlobalInfoModel } from '@ohos_agcit/daily_schedule_utils';
import dayjs from 'dayjs';

// Mock: CalendarVM - 已删除（第二十一组）
enum MockViewTypeEnum {
  MONTH = 0,
  WEEK = 1,
  DAY = 2,
  YEAR = 3,
  MONTH_DETAIL = 4
}

// Mock: CalendarVM - 已删除（第二十一组）
@ObservedV2
class MockCalendarVM {
  @Trace selectDate: dayjs.Dayjs = dayjs()
  @Trace viewType: number = MockViewTypeEnum.MONTH
  static _instance: MockCalendarVM | null = null

  static get instance() {
    if (!MockCalendarVM._instance) {
      MockCalendarVM._instance = new MockCalendarVM()
    }
    return MockCalendarVM._instance
  }
}

// Mock: SegmentController - 原组件已删除（第十八组）
@ObservedV2
class SegmentController {
  @Trace activeIndex: number;
  @Trace callback: Function | null;

  constructor(activeIndex: number = 0, callback?: Function) {
    this.activeIndex = activeIndex;
    this.callback = callback || null;
  }

  updateActiveIndex(index: number) {
    this.activeIndex = index;
    this.callback && this.callback(index)
  }
}

@ComponentV2
export struct CalendarPage {
  buttons: string[] = ['年', '月', '周', '日'];
  dataManager: TodoDataManager = TodoDataManager.instance
  controller: Scroller = new Scroller()
  themeController: ThemeController = ThemeController.instance;
  vm: MockCalendarVM = MockCalendarVM.instance;
  // 避让区域
  @Local avoidArea: AvoidArea = AppStorageV2.connect(AvoidArea, () => new AvoidArea(0, 0))!;
  // 断点控制器 
  @Local globalInfo: GlobalInfoModel =
    AppStorageV2.connect<GlobalInfoModel>(GlobalInfoModel, () => new GlobalInfoModel())!;
  // 分段式按钮控制器
  @Local segmentController: SegmentController = new SegmentController(0, this.onButtonChange.bind(this));
  // 视图模式按钮
  @Local viewButtonType: CalendarButtonType = CalendarButtonType.MONTH
  // 所有今日待办
  @Local allTodayTodoItems: TodoItem[] = []
  // 时间线中展示的今日待办
  @Local todayTodoItemsInTimeline: TodoItem[] = []
  // 是否展示农历
  @Local isShowLunar: boolean = true
  // 待办信息
  @Local todoData: Map<string, TodoItem[]> = new Map()

  aboutToAppear(): void {
    this.isShowLunar = this.isSettingLunar()
    this.segmentController.updateActiveIndex(1)
    this.refreshAllTodoCard();
    this.refreshTodayTodoData(new Date());
  }

  /**
   * 监听待办数据变化
   */
  @Monitor('dataManager.refreshNum')
  onTaskMapChange() {
    if (this.dataManager.refreshNum) {
      this.dataManager.refreshNum = 0
      this.refreshAllTodoCard();
      this.refreshTodayTodoData(this.vm.selectDate.toDate());
    }
  }

  /**
   * 监听视图模式变化
   */
  @Monitor('vm.viewType')
  onViewTypeChange() {
    if (this.vm.viewType === MockViewTypeEnum.MONTH) {
      this.segmentController.updateActiveIndex(CalendarButtonType.MONTH)
      return;
    }
    if (this.vm.viewType === MockViewTypeEnum.WEEK) {
      this.segmentController.updateActiveIndex(CalendarButtonType.WEEK)
      return;
    }
  }

  /**
   * 监听断点变化
   * @param index
   */
  @Monitor('globalInfo.currentBreakpoint')
  onCurrentBreakpointChange() {
    this.refreshTodayTodoData(this.vm.selectDate.toDate())
  }
  
  /**
   * 分段式按钮回调函数
   * @param index
   */
  onButtonChange(index: number) {
    console.log(String(index))
    if (this.segmentController.activeIndex === CalendarButtonType.YEAR &&
      this.vm.viewType !== MockViewTypeEnum.YEAR) {
      getContext(this).eventHub.emit('viewTypeChange', MockViewTypeEnum.YEAR);
      return
    }
    if (this.segmentController.activeIndex === CalendarButtonType.MONTH &&
      this.vm.viewType !== MockViewTypeEnum.MONTH) {
      getContext(this).eventHub.emit('viewTypeChange', MockViewTypeEnum.MONTH);
      return
    }
    if (this.segmentController.activeIndex === CalendarButtonType.WEEK &&
      this.vm.viewType !== MockViewTypeEnum.WEEK) {
      getContext(this).eventHub.emit('viewTypeChange', MockViewTypeEnum.WEEK);
      return
    }
    if (this.segmentController.activeIndex === CalendarButtonType.DAY &&
      this.vm.viewType !== MockViewTypeEnum.DAY) {
      getContext(this).eventHub.emit('viewTypeChange', MockViewTypeEnum.DAY);
      return
    }
  }

  /**
   * 刷新待办数据
   */
  refreshTodayTodoData(date: Date) {
    this.allTodayTodoItems = Utils.filterTodayTasks(this.dataManager.allTasks, date)


    // 1. 按小时分组
    const groupedByHour = new Map<number, TodoItem[]>();

    this.allTodayTodoItems.forEach(item => {
      const hour = item.planTime.getHours();
      if (!groupedByHour.has(hour)) {
        groupedByHour.set(hour, []);
      }
      groupedByHour.get(hour)?.push(item);
    });

    // 2. 每组内按时间排序
    groupedByHour.forEach(items => {
      items.sort((a, b) => a.planTime.getTime() - b.planTime.getTime());
    });

    // 3. 取每组前N个并合并
    this.todayTodoItemsInTimeline = Array.from(groupedByHour.values())
      .flatMap(items => items.slice(0, new BreakpointType<number>({
        sm: 4,
        md: 8,
        lg: 12,
      }).getValue(this.globalInfo.currentBreakpoint)))
      .sort((a, b) => a.planTime.getTime() - b.planTime.getTime());
  }

  /**
   * 刷新卡片数据
   */
  refreshAllTodoCard() {
    this.todoData = Utils.getAllCard(this.dataManager.taskMap);
  }

  @Builder
  titleBar() {
    Row() {
      Text($r('app.string.title_calendar'))
        .fontSize(26)
        .fontWeight(FontWeight.Bold)
        .width('100%')
        .textAlign(TextAlign.Start)
    }
    .height(35)
    .width('100%')
    .padding({ left: '5%', right: '5%' })
  }

  @Builder
  segmentButton() {
    // Mock: SegmentButton 组件已删除（第十八组），使用 Text 占位
    Text('分段按钮（已删除）')
      .width('90%')
      .height(40)
      .textAlign(TextAlign.Center)
      .fontSize(14)
      .fontColor($r('sys.color.font_secondary'))
      .backgroundColor($r('sys.color.interactive_pressed'))
      .borderRadius(24)
  }

  isSettingLunar() {
    return DataPreferencesUtils.LUNAR_SETTING_OFF !==
    DataPreferencesUtils.getSync(DataPreferencesUtils.LUNAR_SETTING, DataPreferencesUtils.LUNAR_SETTING_ON)
  }

  build() {
    Column() {
      // 标题
      this.titleBar()
      Blank().height(10)

      // 分段式按钮
      this.segmentButton()
      Blank().height(18)

      Column() {
        // 年视图
        // Mock: YearCalendar 组件已删除（第十九组），使用 Text 占位
        Text('年历组件（已删除）')
          .width('100%')
          .height(300)
          .textAlign(TextAlign.Center)
          .fontSize(14)
          .fontColor($r('sys.color.font_secondary'))
          .backgroundColor($r('sys.color.interactive_pressed'))
          .visibility(this.vm.viewType === MockViewTypeEnum.YEAR ? Visibility.Visible : Visibility.None)

        // 月周视图
        // Mock: MonthWeekCalendar 组件已删除（第二十组），使用 Text 占位
        Text('月周日历组件（已删除）')
          .width('100%')
          .height(300)
          .textAlign(TextAlign.Center)
          .fontSize(14)
          .fontColor($r('sys.color.font_secondary'))
          .backgroundColor($r('sys.color.interactive_pressed'))
          .visibility(this.vm.viewType !== MockViewTypeEnum.YEAR ? Visibility.Visible : Visibility.None)
      }
      .padding({
        left: 16,
        right: 16
      })
      .justifyContent(FlexAlign.Start)

      // 待办列表
      if ((this.segmentController.activeIndex === CalendarButtonType.MONTH ||
        this.segmentController.activeIndex === CalendarButtonType.WEEK) &&
        this.vm.viewType !== MockViewTypeEnum.MONTH_DETAIL) {
        TodoSectionList({
          params: [
            {
              label: $r('app.string.title_today'),
              data: this.allTodayTodoItems,
              isShow: true,
              sectionKind: 'today'
            }
          ]
        })
          .layoutWeight(1)
      }

      // 日程卡片
      if (this.segmentController.activeIndex === CalendarButtonType.DAY) {
        Column() {
          Text('待办').width('100%').textAlign(TextAlign.Start).height(50).padding({ left: 20 })
          Column() {
            Scroll(this.controller) {
              Column() {
                Stack({ alignContent: Alignment.TopStart }) {
                  // Mock: TimelineBar 组件已删除（第十八组），使用 Text 占位
                  Text('时间线组件（已删除）')
                    .width('100%')
                    .height(200)
                    .textAlign(TextAlign.Center)
                    .fontSize(14)
                    .fontColor($r('sys.color.font_secondary'))
                  Column() {
                    ForEach(this.todayTodoItemsInTimeline, (item: TodoItem, index: number) => {
                      TodoCard({
                        title: item.title,
                        cardHeight: TimeLineConstants.TODO_CARD_HEIGHT,
                        cardWidth: TimeLineConstants.TODO_CARD_WIDTH,
                        color: Utils.chooseCardColor(item)
                      })
                        .position({
                          x: LayoutUtil.getXPosition(this.todayTodoItemsInTimeline, index),
                          y: LayoutUtil.getYPosition(item)
                        })
                    }, (item: TodoItem) => JSON.stringify(item))
                  }
                }
              }
            }
          }
          .layoutWeight(1)
          .width('100%')
        }
        .layoutWeight(1)
        .transition(TransitionEffect.OPACITY
          .combine(TransitionEffect.scale({ x: 0.9, y: 0.9 }).animation({ curve: curves.springMotion() })))
      }
    }
    .width('100%')
    .height('100%')
    .padding({ top: px2vp(this.avoidArea.topRectHeight) })
    .backgroundColor($r('sys.color.background_secondary'))
    .justifyContent(FlexAlign.Start)
  }
}