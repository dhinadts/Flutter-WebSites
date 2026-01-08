abstract class HomeApiEvent {}

class LoadStatesEvent extends HomeApiEvent {}

class SelectStateEvent extends HomeApiEvent {
  final String state;
  SelectStateEvent(this.state);
}

class SelectCityEvent extends HomeApiEvent {
  final String city;
  SelectCityEvent(this.city);
}

class SearchDataEvent extends HomeApiEvent {}
