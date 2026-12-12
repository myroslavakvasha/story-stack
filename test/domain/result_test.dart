import 'package:flutter_test/flutter_test.dart';
import 'package:story_stack/domain/entity/result.dart';
import 'package:story_stack/domain/entity/story.dart';

void main() {
  const story = Story('pg', 3, 1, [2, 3], 100, 1175714200, 'Hello HN', 'story', null);

  test('Result.ok carries the value', () {
    final Result<Story> result = Result.ok(story);

    switch (result) {
      case Ok<Story>():
        expect(result.value.title, 'Hello HN');
      case Error<Story>():
        fail('Expected Ok, got Error');
    }
  });

  test('Result.error carries the exception', () {
    final Result<Story> result = Result.error(Exception('No internet'));

    expect(result, isA<Error<Story>>());
  });
}
