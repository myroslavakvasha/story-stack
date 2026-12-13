import 'package:story_stack/domain/entity/story.dart';

sealed class StoryListState {
  const StoryListState();
}

final class LoadingState extends StoryListState {
  const LoadingState();
}

final class EmptyState extends StoryListState {
  const EmptyState();
}

final class ErrorState extends StoryListState {
  final String message;

  const ErrorState(this.message);
}

final class LoadedState extends StoryListState {
  final List<Story> stories;
  final int nextPage;
  final bool hasMore;

  const LoadedState(this.stories, this.nextPage, this.hasMore);
}

final class LoadingMoreState extends StoryListState {
  final List<Story> stories;

  const LoadingMoreState(this.stories);
}

final class ErrorLoadingMoreState extends StoryListState {
  final List<Story> stories;
  final int nextPage;
  final String message;

  const ErrorLoadingMoreState(this.stories, this.nextPage, this.message);
}
