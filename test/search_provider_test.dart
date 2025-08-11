import 'package:flutter_test/flutter_test.dart';
import 'package:mumbai_heritage_walk/presentation/providers/search_provider.dart';

void main() {
  late SearchProvider searchProvider;

  setUp(() {
    searchProvider = SearchProvider();
  });

  test('Initial state is correct', () {
    expect(searchProvider.isLoading, false);
    expect(searchProvider.error, null);
    expect(searchProvider.tourResults, isEmpty);
  });

  test('Search sets loading and clears error', () async {
    // Mock or simulate search: If your search is async, you might want to mock http calls.
    // Here we call search with dummy data and wait.

    const query = 'Mumbai';

    // Trigger search (assuming it is async)
    final future = searchProvider.search(query);

    // Immediately after calling search, loading should be true
    expect(searchProvider.isLoading, true);

    await future;

    // After completion, loading should be false
    expect(searchProvider.isLoading, false);

    // Error should be null or empty (depends on implementation)
    expect(searchProvider.error, isNull);

    // tourResults should not be empty if search works (depends on your mock/data)
    expect(searchProvider.tourResults, isNotEmpty);
  });
}
