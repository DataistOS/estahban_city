// lib/features/feat_search/services/search_history_service.dart

import 'package:flutter/foundation.dart';
import '../../feat_auth/services/auth_service.dart';

class SearchHistoryService {
  final _pb = AuthService.pb;

  Future<void> saveSearchQuery(String query) async {
    try {
      final trimmedQuery = query.trim();
      final userId = _pb.authStore.record?.id;

      if (!_pb.authStore.isValid ||
          userId == null ||
          userId.isEmpty ||
          trimmedQuery.isEmpty) {
        return;
      }

      final formattedQuery = 'دیواراستهبان: $trimmedQuery';

      await _pb
          .collection('search_history')
          .create(body: {'user_id': userId, 'search_query': formattedQuery});
    } catch (e) {
      debugPrint('خطا در ذخیره تاریخچه جستجو: $e');
    }
  }
}
