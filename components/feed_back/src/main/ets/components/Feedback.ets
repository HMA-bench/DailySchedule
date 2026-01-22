/*
 * Copyright (c) 2024 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the 'License');
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an 'AS IS' BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations limitations under the License.
 */

import { FeedbackItemType } from '../model/FeedbackRecordModel';
import { fileSelect, getDateStringWithTimeStamp } from '../utils/FileSelect';

// Mock: Feedback, FeedbackBuilder (ninth group: feedback components)
@ComponentV2
export struct Feedback {
  text?: ResourceStr;
  @Param des: number = 100
  @Param num: number = 3
  @Local desLength: number = 0
  @Local phoneLength: number = 0
  @Local stageImageUris: Array<string> = [];
  @Local imageUris: Array<string> = [];
  @Local phoneValue: string = ''
  @Local feedList: FeedbackItemType = {
    description: '',
    stageImageUris: [],
    phone: '',
    time: ''
  }
  @Event butOnClick: (feedList: FeedbackItemType) => void;

  build() {
    Column() {
      Text('Mock Feedback Component')
    }
    .height('100%')
    .width('100%')
    .padding({
      top: 12,
      bottom: 12
    })
    .backgroundColor($r('sys.color.comp_background_gray'))
  }
}

@Builder
export function FeedbackBuilder() {
  Feedback()
}
