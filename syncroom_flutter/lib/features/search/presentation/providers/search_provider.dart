import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/track_search_result.dart';
import '../../data/track_search_service.dart';

final trackSearchServiceProvider = Provider<TrackSearchService>(
  (ref) => TrackSearchService(),
);

/// Keyed by the submitted query text — a new search only runs when the user
/// submits a different query, not on every keystroke.
final trackSearchResultsProvider = AutoDisposeFutureProvider.family<
  List<TrackSearchResult>,
  String
>((ref, query) {
  if (query.trim().isEmpty) return Future.value(const []);
  return ref.read(trackSearchServiceProvider).searchYoutube(query.trim());
});
