import 'package:flutter/material.dart';
import '../../utils/theme.dart';

class WaterLogButton extends StatelessWidget {
  final int amount;
  final VoidCallback onPressed;
  final bool isLoading;

  const WaterLogButton({
    super.key,
    required this.amount,
    required this.onPressed,
    this.isLoading = false,
  });

  String get _displayAmount {
    if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(amount % 1000 == 0 ? 0 : 1)}L';
    }
    return '${amount}ml';
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isLoading ? null : onPressed,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
          decoration: BoxDecoration(
            gradient: AppTheme.primaryGradient,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryBlue.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.water_drop,
                color: Colors.white,
                size: 32,
              ),
              const SizedBox(height: 8),
              Text(
                _displayAmount,
                style: AppTheme.headingSmall.copyWith(
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
