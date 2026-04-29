import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'search_ssn_state.dart';

class SearchSsnCubit extends Cubit<SearchSsnState> {
  static const _key = 'last_search_ssn';

  SearchSsnCubit() : super(SearchSsnEmpty());

  Future<void> loadSavedSsn() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key);
    if (saved != null && saved.isNotEmpty) {
      emit(SearchSsnSet(saved));
    }
  }

  Future<void> setSsn(String ssn) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, ssn);
    emit(SearchSsnSet(ssn));
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
    emit(SearchSsnEmpty());
  }
}