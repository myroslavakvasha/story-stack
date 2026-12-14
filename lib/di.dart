import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:story_stack/data/client/item_http_client.dart';
import 'package:story_stack/presentation/stories/list/controller/state/story_list_state.dart';
import 'package:story_stack/presentation/stories/list/controller/story_list_controller.dart';

import 'data/repository/item_repository_impl.dart';
import 'domain/repository/item_repository.dart';

final dioProvider = Provider<Dio>((ref) => Dio());

final itemHttpClientProvider = Provider<ItemHttpClient>((ref) => ItemHttpClient(ref.watch(dioProvider)));
final itemRepositoryProvider = Provider<ItemRepository>((ref) => ItemRepositoryImpl(ref.watch(itemHttpClientProvider)),);
final storyListControllerProvider = NotifierProvider<StoryListController, StoryListState>(StoryListController.new,);
