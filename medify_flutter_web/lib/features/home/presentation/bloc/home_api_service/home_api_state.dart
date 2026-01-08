class HomeApiState {}

class HomeApiInitial extends HomeApiState {}

class HomeApiLoading extends HomeApiState {}

class HomeApiLoaded extends HomeApiState {
  final List<String> states;
  final List<String> cities;
  final String? selectedState;
  final String? selectedCity;
  final List<dynamic>? searchResults;

  HomeApiLoaded({
    required this.states,
    required this.cities,
    this.selectedState,
    this.selectedCity,
    this.searchResults,
  });
}

class HomeApiError extends HomeApiState {
  final String message;
  HomeApiError(this.message);
}
