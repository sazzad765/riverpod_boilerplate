import 'package:flutter/cupertino.dart';
import 'package:service_app/gen/assets.gen.dart';

class Loading extends StatelessWidget {
  const Loading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Assets.animations.loading.lottie(width: 300),
    );
  }
}
