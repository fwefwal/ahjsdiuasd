import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/remote_datasource/remote_datasource.dart';
import 'currency_event.dart';
import 'currency_state.dart';

class CurrencyBloc extends Bloc<CurrencyEvent, CurrencyState> {
  CurrencyBloc() : super(const CurrencyState()) {
    on<FetchCurrency>(_onFetchCurrency);
  }

  Future<void> _onFetchCurrency(
      FetchCurrency event, Emitter<CurrencyState> emit) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final data = await RemoteDataSource.fetchCurrencyCourse();
      emit(state.copyWith(currencyModel: data, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}