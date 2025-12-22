import 'package:flutter/material.dart';

class RevenueChartCard extends StatelessWidget {
  final Widget chart;

  const RevenueChartCard({
    super.key,
    required this.chart,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      switchInCurve: Curves.easeOutCubic,
      child: Card(
        key: const ValueKey('revenue_card'),
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Revenue',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    'This week',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              SizedBox(
                height: 220,
                child: chart,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

