import 'package:flutter/material.dart';
import 'package:responsive_dash_board/utils/app_styles.dart';

import 'range_options.dart';

class AllExpensesHeaders extends StatelessWidget {
  const AllExpensesHeaders({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('All Expanses', style: AppStyles.styleSemiBold20(context)),
        Spacer(),
        RangeOptions(),
      ],
    );
  }
}
