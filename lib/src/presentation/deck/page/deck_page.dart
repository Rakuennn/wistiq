import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/presentation/deck/widget/deck_body.dart';

@RoutePage()
class DeckPage extends StatelessWidget {
  const DeckPage({super.key, required this.deckId});
  final String deckId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("deck.title".tr())),
      body: SafeArea(
        child: Padding(padding: AppSizes.deckScreenPadding, child: DeckBody()),
      ),
    );
  }
}