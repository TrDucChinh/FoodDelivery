import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';
import '../data/search_repository.dart';
import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchRepository _searchRepository;

  SearchBloc({required SearchRepository searchRepository})
      : _searchRepository = searchRepository,
        super(const SearchState()) {
    on<LoadInitialData>(_onLoadInitialData);
    on<SearchQueryChanged>(
      _onSearchQueryChanged,
      transformer: debounce(
        const Duration(milliseconds: 300),
      ),
    );
    on<AddRecentKeyword>(_onAddRecentKeyword);
  }

  EventTransformer<T> debounce<T>(Duration duration) {
    return (events, mapper) => events.debounceTime(duration).flatMap(mapper);
  }

  Future<void> _onLoadInitialData(
    LoadInitialData event,
    Emitter<SearchState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));

      final recentKeywords = await _searchRepository.getRecentKeywords();
      final suggestedRestaurants =
          await _searchRepository.getSuggestedRestaurants();
      final popularFoodItems = await _searchRepository.getPopularFoodItems();

      emit(
        state.copyWith(
          isLoading: false,
          recentKeywords: recentKeywords,
          suggestedRestaurants: suggestedRestaurants,
          popularFoodItems: popularFoodItems,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isLoading: false,
          error: error.toString(),
        ),
      );
    }
  }

  Future<void> _onSearchQueryChanged(
    SearchQueryChanged event,
    Emitter<SearchState> emit,
  ) async {
    emit(
      state.copyWith(
        searchQuery: event.query,
        isLoading: true,
      ),
    );

    try {
      if (event.query.isEmpty) {
        // If query is empty, load initial data
        final suggestedRestaurants =
            await _searchRepository.getSuggestedRestaurants();
        emit(
          state.copyWith(
            isLoading: false,
            suggestedRestaurants: suggestedRestaurants,
          ),
        );
      } else {
        // Get all restaurants and filter based on query
        final allRestaurants =
            await _searchRepository.getSuggestedRestaurants();
        final filteredRestaurants = allRestaurants
            .where(
              (restaurant) => restaurant.name
                  .toLowerCase()
                  .contains(event.query.toLowerCase()),
            )
            .toList();

        emit(
          state.copyWith(
            isLoading: false,
            suggestedRestaurants: filteredRestaurants,
          ),
        );

        // Add to recent keywords if we have results
        if (filteredRestaurants.isNotEmpty) {
          add(AddRecentKeyword(event.query));
        }
      }
    } catch (error) {
      emit(
        state.copyWith(
          isLoading: false,
          error: error.toString(),
        ),
      );
    }
  }

  Future<void> _onAddRecentKeyword(
    AddRecentKeyword event,
    Emitter<SearchState> emit,
  ) async {
    final updatedKeywords = List<String>.from(state.recentKeywords)
      ..insert(0, event.keyword);
    if (updatedKeywords.length > 10) {
      updatedKeywords.removeLast();
    }
    emit(state.copyWith(recentKeywords: updatedKeywords));
  }
}
