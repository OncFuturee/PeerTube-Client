import 'package:flutter/material.dart';
import 'package:peertube/shared/utils/translate.dart';
import 'package:peertube/shared/widgets/widgets.dart';

void showUnavailableFeatureDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => TitleContentDialog(
      title: t(context)!.featureUnavailable,
      content: t(context)!.thisFeatureIsNotAvailableYet,
      secondContent: t(context)!.toUseThisFeatureGoToThePeertubeWebApplication,
    ),
  );
}
