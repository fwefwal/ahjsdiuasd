import 'package:flutter/material.dart';
import 'package:repository_template/common/typography/app_typography.dart';
import 'package:repository_template/data/models/conversion_rate_model.dart';

class CurrencyWidget extends StatelessWidget {
  const CurrencyWidget({super.key, required this.conversionRate});

  final ConversionRateModel conversionRate;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.white.withAlpha(50), borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      constraints: const BoxConstraints(minWidth: 100, minHeight: 40),
      child: Column(
        children: [
          Text(conversionRate.currencyCode ?? '', style: AppTypography.bold16),
          Text(conversionRate.rate?.toStringAsFixed(2) ?? '', style: AppTypography.regular14),
        ],
      ),
    );
  }
}
