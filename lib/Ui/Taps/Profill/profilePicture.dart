import 'package:flutter/material.dart';
import '../../../generated/assets.dart';

class Profilepicture extends StatelessWidget {
  const Profilepicture({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 150,
      width: 150,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
          image: DecorationImage(
            image:AssetImage(Assets.imageRoute,
            ),
            fit: BoxFit.contain,
          ),
          shape: BoxShape.circle
      ),
    );
  }
}
