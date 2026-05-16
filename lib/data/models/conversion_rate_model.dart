class ConversionRateModel {
  const ConversionRateModel({
    this.currencyCode,
    this.rate,
  });

  final String? currencyCode;
  final double? rate;

  factory ConversionRateModel.fromMapEntry(String key, dynamic value) {
    return ConversionRateModel(
      currencyCode: key,
      rate: (value as num?)?.toDouble(),
    );
  }
}
