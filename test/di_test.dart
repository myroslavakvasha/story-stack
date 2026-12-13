import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:story_stack/di.dart';
import 'package:story_stack/domain/entity/result.dart';
import 'package:story_stack/domain/entity/story.dart';
import 'package:story_stack/domain/repository/item_repository.dart';

void main() {
  test('di builds a working repository', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final ItemRepository repository = container.read(itemRepositoryProvider);
    final result = await repository.getTopStories(0);

    expect(result, isA<Ok<List<Story>>>());
    expect(identical(repository, container.read(itemRepositoryProvider)), true);
  });
}
