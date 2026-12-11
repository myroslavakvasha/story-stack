import 'package:flutter/cupertino.dart';

import '../../core/style/text_styles.dart';

class JobListScreen extends StatelessWidget{
  const JobListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Jobs', style: AppTextStyles.titleTextStyle,),);
  }

}
