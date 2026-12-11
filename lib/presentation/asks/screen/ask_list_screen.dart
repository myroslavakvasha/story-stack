import 'package:flutter/material.dart';

import '../../core/style/text_styles.dart';

class AskListScreen extends StatelessWidget{
  const AskListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Ask', style: AppTextStyles.titleTextStyle,),);
  }
}
