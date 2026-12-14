import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:story_stack/di.dart';
import 'package:story_stack/domain/entity/result.dart';
import 'package:story_stack/domain/entity/story.dart';
import 'package:story_stack/domain/repository/item_repository.dart';
import 'package:story_stack/presentation/stories/list/controller/state/story_list_state.dart';

class StoryListController extends Notifier<StoryListState> {
  ItemRepository get _repository => ref.read(itemRepositoryProvider);

  @override
  StoryListState build() {
    getFirstPage();
    return const LoadingState();
  }

  Future<void> getFirstPage() async {
    state = const LoadingState();

    final result = await _repository.getTopStories(0);
    if (!ref.mounted) return;

    switch (result) {
      case Ok<List<Story>>():
        final stories = result.value;
        state = stories.isEmpty
            ? const EmptyState()
            : LoadedState(stories, 1, _repository.hasMoreStories(0));
      case Error<List<Story>>():
        state = ErrorState(result.error.toString());
    }
  }

  Future<void> getNextPage() async {
    final currentState = state;

    final List<Story> stories;
    final int page;
    if (currentState is LoadedState && currentState.hasMore) {
      stories = currentState.stories;
      page = currentState.nextPage;
    } else if (currentState is ErrorLoadingMoreState) {
      stories = currentState.stories;
      page = currentState.nextPage;
    } else {
      return;
    }

    state = LoadingMoreState(stories);

    final result = await _repository.getTopStories(page);
    if (!ref.mounted) return;

    switch (result) {
      case Ok<List<Story>>():
        state = LoadedState(
          [...stories, ...result.value],
          page + 1,
          _repository.hasMoreStories(page),
        );
      case Error<List<Story>>():
        state = ErrorLoadingMoreState(stories, page, result.error.toString());
    }
  }
}
