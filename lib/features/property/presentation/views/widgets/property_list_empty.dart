import 'package:flutter/material.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';

class PropertyListEmpty extends StatelessWidget {
  const PropertyListEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.7,
          child: Center(
            child: Text(
              'No properties found.',
              style: Styles.styleSemiBold18.copyWith(color: red),
            ),
          ),
        ),
      ],
    );
  }
}
