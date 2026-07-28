import 'package:flutter/material.dart';
import 'package:responsive_dash_board/widgets/custom_button.dart';
import 'package:responsive_dash_board/widgets/title_text_filed.dart';

class QuickInvoiceForm extends StatelessWidget {
  const QuickInvoiceForm({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TitleTextFiled(
                title: 'Customer Name',
                hint: 'Type Customer Name',
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: TitleTextFiled(
                title: 'Customer Email',
                hint: 'Type Customer Email',
              ),
            ),
          ],
        ),
        SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: TitleTextFiled(
                title: 'Item Name',
                hint: 'Type Customer Name',
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: TitleTextFiled(title: 'Item Amount', hint: 'USD'),
            ),
          ],
        ),
        SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: CustomButton(
                backgroundColor: Colors.transparent,
                textColor: Color(0xFF4EB7F2),
                title: 'Add more details',
              ),
            ),
            SizedBox(width: 24),
            Expanded(child: CustomButton(title: 'Send Money')),
          ],
        ),
      ],
    );
  }
}
