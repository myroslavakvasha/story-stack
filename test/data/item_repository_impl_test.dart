import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:story_stack/data/client/item_http_client.dart';
import 'package:story_stack/data/repository/item_repository_impl.dart';
import 'package:story_stack/domain/entity/result.dart';
import 'package:story_stack/domain/entity/story.dart';

void main() {
  test('loads pages of 10 stories', () async {
    final repository = ItemRepositoryImpl(ItemHttpClient(Dio()));

    final page0 = await repository.getTopStories(0);
    final page1 = await repository.getTopStories(1);

    switch (page0) {
      case Ok<List<Story>>():
        print('Page 0: ${page0.value.map((s) => s.title).toList()}');
        expect(page0.value.length, 10);
      case Error<List<Story>>():
        fail('Page 0 failed: ${page0.error}');
    }

    expect(page1, isA<Ok<List<Story>>>());
    expect(repository.hasMoreStories(1), true);
  });
}
