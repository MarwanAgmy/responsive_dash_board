import 'package:flutter/material.dart';
import 'package:responsive_dash_board/models/income_details_model.dart';

import 'item_details.dart';

class IncomeDetails extends StatelessWidget {
  const IncomeDetails({super.key});
  static const items = [
    IncomeDetailsModel(
      color: Color(0xff208BC7),
      title: 'Desgin service',
      value: '40%',
    ),
    IncomeDetailsModel(
      color: Color(0xff4DB7F2),
      title: 'Desgin product',
      value: '25%',
    ),
    IncomeDetailsModel(
      color: Color(0xff064060),
      title: 'Product royalti',
      value: '20%',
    ),
    IncomeDetailsModel(color: Color(0xffE2DECd), title: 'Other', value: '22%'),
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: items.map((e) => ItemDetails(incomeDetailsModel: e)).toList(),
    );
    return ListView.builder(
      itemCount: items.length,
      shrinkWrap: true,
      itemBuilder: (contex, index) {
        return ItemDetails(incomeDetailsModel: items[index]);
      },
    );
  }
}
