import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:story_stack/data/client/item_http_client.dart';

import 'data/repository/item_repository_impl.dart';
import 'domain/repository/item_repository.dart';

final dioProvider = Provider<Dio>((ref) => Dio());

final itemHttpClientProvider = Provider<ItemHttpClient>((ref) => ItemHttpClient(ref.watch(dioProvider)));
final itemRepositoryProvider = Provider<ItemRepository>((ref) => ItemRepositoryImpl(ref.watch(itemHttpClientProvider)),);
