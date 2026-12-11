import 'package:flutter/material.dart';

import '../../../core/style/text_styles.dart';

class StoryListScreen extends StatelessWidget {
  const StoryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Stories', style: AppTextStyles.titleTextStyle,),);
  }
  
}