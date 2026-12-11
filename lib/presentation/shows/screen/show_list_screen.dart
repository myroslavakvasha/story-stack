import 'package:flutter/material.dart';

import '../../core/style/text_styles.dart';

class ShowListScreen extends StatelessWidget{
  const ShowListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Show', style: AppTextStyles.titleTextStyle,),);
  }

}
