import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/presentation/collection/widget/collection_body.dart';

@RoutePage()
class CollectionPage extends StatelessWidget {
  final String collectionId;
  const CollectionPage({super.key, required this.collectionId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("collection.title".tr())),
      body: SafeArea(
        child: Padding(
          padding: AppSizes.collectionScreenPadding,
          child: CollectionBody(collectionId:collectionId),
        ),
      ),
    );
  }
}
