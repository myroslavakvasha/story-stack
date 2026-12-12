import 'dart:math' as math;

import 'package:story_stack/data/client/item_http_client.dart';
import 'package:story_stack/domain/entity/result.dart';
import 'package:story_stack/domain/entity/story.dart';
import 'package:story_stack/domain/repository/item_repository.dart';

class ItemRepositoryImpl implements ItemRepository {
  final ItemHttpClient _itemHttpClient;

  ItemRepositoryImpl(this._itemHttpClient);

  final List<int> _topStoryIdList = [];
  final int _pageSize = 10;

  @override
  Future<Result<List<Story>>> getTopStories(int page) async {
    try {
      if (_topStoryIdList.isEmpty || page == 0) {
        _topStoryIdList.clear();
        final allTopStoryIds = await _itemHttpClient.getTopStories();
        _topStoryIdList.addAll(allTopStoryIds);
      }

      final List<int> nextPageIds = _getNextPageStoryIdList(page);
      final List<Story> stories = await nextPageIds
          .map((storyId) async => (await _itemHttpClient.getStory(storyId)).toDomain())
          .wait;

      return Result.ok(stories);
    } catch (e) {
      return Result.error(Exception('There was a network error.'));
    }
  }

  @override
  Future<Result<Story>> getStoryDetails(int id) async {
    try {
      final storyDto = await _itemHttpClient.getStory(id);
      return Result.ok(storyDto.toDomain());
    } catch (_) {
      return Result.error(Exception('There was an error while getting the details.'));
    }
  }

  @override
  bool hasMoreStories(int currentPage) {
    final totalNumberOfStories = _topStoryIdList.length;
    final fetchedStories = (currentPage + 1) * _pageSize;
    return fetchedStories < totalNumberOfStories;
  }

  List<int> _getNextPageStoryIdList(int page) {
    final int startIndex = page * _pageSize;
    final int lastIndex = math.min(startIndex + _pageSize, _topStoryIdList.length);
    return _topStoryIdList.sublist(startIndex, lastIndex);
  }
}
