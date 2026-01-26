import abilityTest from './Ability.test';
import todoPageUITest from './TodoPage.test';
import todoSectionListUITest from './TodoSectionList.test';
import todoSectionUITest from './TodoSection_UI.test';
import todoTitleBarUITest from './TodoTitleBar_UI.test';
import addTodoTaskUITest from './AddTodoTask_UI.test';
import dateTimePickerUITest from './DateTimePicker_UI.test';
import filterSelectUITest from './FilterSelect_UI.test';
import leftSwipeButtonUITest from './LeftSwipeButton_UI.test';
import menuBuilderUITest from './MenuBuilder_UI.test';
import monthWeekCalendarUITest from './MonthWeekCalendar_UI.test';
import calendarComponentsUITest from './CalendarComponents_UI.test';
import minePageUITest from './MinePage_UI.test';
import mineListItemsUITest from './MineListItems_UI.test';
import settingUITest from './Setting_UI.test';
import aboutUsUITest from './AboutUs_UI.test';
import versionUpdateUITest from './VersionUpdate_UI.test';
import feedbackPagesUITest from './FeedbackPages_UI.test';

export default function testsuite() {
  abilityTest();
  todoPageUITest();
  todoSectionListUITest();
  todoSectionUITest();
  todoTitleBarUITest();
  addTodoTaskUITest();
  dateTimePickerUITest();
  filterSelectUITest();
  leftSwipeButtonUITest();
  menuBuilderUITest();
  monthWeekCalendarUITest();
  calendarComponentsUITest();
  minePageUITest();
  mineListItemsUITest();
  settingUITest();
  aboutUsUITest();
  versionUpdateUITest();
  feedbackPagesUITest();
}