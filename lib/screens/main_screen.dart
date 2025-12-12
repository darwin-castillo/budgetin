import 'package:flutter/material.dart';
import '../styles/styles.dart';
import '../widgets/widgets.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.money_outlined, color: AppColors.primary),
        title: Text('CONTROL DE GASTOS', style: AppTextStyles.heading2),
        actions: [Icon(Icons.save_alt_outlined)],
      ),

      body: ListWidget(),
    );
  }
}
