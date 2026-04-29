
part of 'surgeries_cubit.dart';

abstract class SurgeriesState {}

class SurgeriesInitial extends SurgeriesState {}

class SurgeriesLoading extends SurgeriesState {}

class SurgeriesLoaded extends SurgeriesState {
  final List<SurgeryModel> surgeries;
  final List<SurgeryModel> filtered;
  final String searchQuery;

  SurgeriesLoaded({
    required this.surgeries,
    required this.filtered,
    this.searchQuery = '',
  });

  SurgeriesLoaded copyWith({
    List<SurgeryModel>? surgeries,
    List<SurgeryModel>? filtered,
    String? searchQuery,
  }) {
    return SurgeriesLoaded(
      surgeries: surgeries ?? this.surgeries,
      filtered: filtered ?? this.filtered,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class SurgeriesError extends SurgeriesState {
  final String message;

  SurgeriesError(this.message);
}

class SurgeryActionSuccess extends SurgeriesState {
  final String message;

  SurgeryActionSuccess({this.message = "success"});
}



