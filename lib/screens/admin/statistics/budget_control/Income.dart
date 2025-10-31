
import 'package:flutter/cupertino.dart';
import 'package:lottie/lottie.dart';

class Income extends StatelessWidget {
  const Income({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Lottie.asset('assets/lottie/under_dev.json'),
      Text('Under development')
    ],);
  }
}

