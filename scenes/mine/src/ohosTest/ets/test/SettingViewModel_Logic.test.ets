import { describe, it, expect, beforeAll, afterAll } from '@ohos/hypium';
import { MockKit, when, ArgumentMatchers } from '@ohos/hypium';
import { SettingViewModel } from '../../../main/ets/mine/SettingViewModel';
import { FileUtils } from '@ohos_agcit/daily_schedule_common_lib';

export default function SettingViewModelLogicTest() {
  describe('SettingViewModel_Logic_Test', () => {
    let viewModel: SettingViewModel;
    let mocker: MockKit;

    beforeAll(() => {
      viewModel = new SettingViewModel();
      mocker = new MockKit();
    });

    it('Should_initialize_with_zero_cache_size', 0, (done: () => void) => {
      expect(viewModel.cacheSize).assertEqual('0');
      done();
    });

    it('Should_initialize_with_loading_false', 0, (done: () => void) => {
      expect(viewModel.isLoading).assertEqual(false);
      done();
    });

    it('Should_update_cache_size_when_get_cache_succeeds', 0, async (done: () => void) => {
      const mockGetCache = mocker.mockFunc(FileUtils, FileUtils.getCache);
      when(mockGetCache)().afterReturn(Promise.resolve(2097152));

      await viewModel.getCacheSize();

      setTimeout(() => {
        expect(viewModel.cacheSize).assertEqual('2.00');
        mocker.verify('getCache', []).once();
        done();
      }, 100);
    });

    it('Should_set_cache_size_to_zero_when_get_cache_fails', 0, async (done: () => void) => {
      const mockGetCache = mocker.mockFunc(FileUtils, FileUtils.getCache);
      when(mockGetCache)().afterReturn(Promise.reject(new Error('获取失败')));

      await viewModel.getCacheSize();

      setTimeout(() => {
        expect(viewModel.cacheSize).assertEqual('0');
        done();
      }, 100);
    });

    afterAll(() => {
      mocker.clearAll();
    });
  });
}
