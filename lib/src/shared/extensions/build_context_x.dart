import 'package:flutter/material.dart';
import 'package:my_app/src/core/utils/app_toast.dart';
import 'package:my_app/src/l10n/generated/app_localizations.dart';

extension BuildContextX on BuildContext {
  ThemeData get theme => Theme.of(this);

  TextTheme get textTheme => theme.textTheme;

  AppLocalizations get l10n => AppLocalizations.of(this);

  Size get screenSize => MediaQuery.sizeOf(this);

  bool get isSmallScreen => screenSize.width < 600;

  bool get isMediumScreen => screenSize.width >= 600 && screenSize.width < 1024;

  bool get isLargeScreen => screenSize.width >= 1024;

  void showToast(String message, {AppToastType type = AppToastType.info}) {
    AppToast.show(this, message, type: type);
  }
}
