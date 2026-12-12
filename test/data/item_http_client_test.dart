import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:story_stack/data/client/item_http_client.dart';

void main() {
  test('fetches top stories from Hacker News', () async {
    final client = ItemHttpClient(Dio());

    final ids = await client.getTopStories();
    print('Got ${ids.length} story ids');

    final story = await client.getStory(ids.first);
    print('#1: ${story.title} by ${story.by}');

    expect(ids, isNotEmpty);
  });
}
