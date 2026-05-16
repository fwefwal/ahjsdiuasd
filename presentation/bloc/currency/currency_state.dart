import 'package:equatable/equatable.dart';
import '../../../data/models/currency_model.dart';

class CurrencyState extends Equatable {
  final CurrencyModel? currencyModel;
  final bool isLoading;
  final String? error;

  const CurrencyState({
    this.currencyModel,
    this.isLoading = false,
    this.error,
  });

  CurrencyState copyWith({
    CurrencyModel? currencyModel,
    bool? isLoading,
    String? error,
  }) {
    return CurrencyState(
      currencyModel: currencyModel ?? this.currencyModel,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [currencyModel, isLoading, error];
}