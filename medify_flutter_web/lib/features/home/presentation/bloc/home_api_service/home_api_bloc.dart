import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_api_event.dart';
import 'home_api_state.dart';
import 'home_api.dart';

class HomeApiBloc extends Bloc<HomeApiEvent, HomeApiState> {
  final HomeApi api = HomeApi();

  HomeApiBloc() : super(HomeApiInitial()) {
    on<LoadStatesEvent>(_onLoadStates);
    on<SelectStateEvent>(_onSelectState);
    on<SelectCityEvent>(_onSelectCity);
    on<SearchDataEvent>(_onSearch);
  }

  Future<void> _onLoadStates(
    LoadStatesEvent event,
    Emitter<HomeApiState> emit,
  ) async {
    emit(HomeApiLoading());
    try {
      final states = await api.getStates();
      emit(HomeApiLoaded(states: states, cities: []));
    } catch (e) {
      emit(HomeApiError(e.toString()));
    }
  }

  Future<void> _onSelectState(
    SelectStateEvent event,
    Emitter<HomeApiState> emit,
  ) async {
    final stateNow = state;
    if (stateNow is HomeApiLoaded) {
      emit(
        HomeApiLoaded(
          states: stateNow.states,
          cities: [],
          selectedState: event.state,
        ),
      );

      try {
        final cities = await api.getCities(event.state);
        emit(
          HomeApiLoaded(
            states: stateNow.states,
            cities: cities,
            selectedState: event.state,
          ),
        );
      } catch (e) {
        emit(HomeApiError(e.toString()));
      }
    }
  }

  void _onSelectCity(SelectCityEvent event, Emitter<HomeApiState> emit) {
    final stateNow = state;
    if (stateNow is HomeApiLoaded) {
      emit(
        HomeApiLoaded(
          states: stateNow.states,
          cities: stateNow.cities,
          selectedState: stateNow.selectedState,
          selectedCity: event.city,
        ),
      );
    }
  }

  Future<void> _onSearch(
    SearchDataEvent event,
    Emitter<HomeApiState> emit,
  ) async {
    final stateNow = state;
    if (stateNow is HomeApiLoaded &&
        stateNow.selectedState != null &&
        stateNow.selectedCity != null) {
      emit(HomeApiLoading());
      try {
        final results = await api.getSearchResults(
          stateNow.selectedState!,
          stateNow.selectedCity!,
        );

        emit(
          HomeApiLoaded(
            states: stateNow.states,
            cities: stateNow.cities,
            selectedState: stateNow.selectedState,
            selectedCity: stateNow.selectedCity,
            searchResults: results,
          ),
        );
      } catch (e) {
        emit(HomeApiError(e.toString()));
      }
    }
  }
}
