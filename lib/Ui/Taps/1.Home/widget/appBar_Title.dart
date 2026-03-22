  import 'package:evently/providers/User_Provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../providers/theme_providers.dart';

class AppbarTitle extends StatelessWidget {
    const AppbarTitle({super.key});

    @override
    Widget build(BuildContext context) {
      final theme =  Theme.of(context);
      final userpovider = context.read<UserProvider>();
      return  Row(

        children: [ Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Welcom Back ✨",style:theme.textTheme.bodyMedium ,),
              Text(userpovider.currentUser?.email ?? "",style:theme.textTheme.titleLarge,)
            ],
          ),
        ),]
      );
    }
  }
