import 'package:flutter/material.dart';

import '../theme/app_font.dart';

class WidgetHelper {
  static AppBar appBar({
    required BuildContext context,
    Function()? onTap,
    Function()? onTapTitle,
    required String title,
    Widget? icon,
    Widget? iconTitle,
    Color? color,
    double? fontSize,
    bool isCanBack = true,
  }) {
    return AppBar(
      elevation: 0.1,
      title: Row(
        children: [
          isCanBack
              ? InkWell(
                  onTap:
                      onTap ??
                      () {
                        Navigator.of(context).pop();
                      },
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: Theme.of(context).colorScheme.onSurface,
                    size: 20,
                  ),
                )
              : const SizedBox(),
          SizedBox(width: isCanBack ? 12 : 0),
          InkWell(
            onTap: onTapTitle ?? () {},
            child: iconTitle != null
                ? Expanded(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          title,
                          style: AppFont.medium16.copyWith(fontSize: fontSize ?? 16),
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                        ),
                        iconTitle,
                      ],
                    ),
                  )
                : Text(
                    title,
                    style: AppFont.medium16.copyWith(fontSize: fontSize ?? 16),
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
          ),
          const SizedBox(width: 16),
          icon ?? const SizedBox(),
        ],
      ),
      automaticallyImplyLeading: false,
      backgroundColor: color ?? Theme.of(context).colorScheme.surface,
      surfaceTintColor: color ?? Theme.of(context).colorScheme.surface,
      shadowColor: Theme.of(context).canvasColor,
      // toolbarHeight: 60,
    );
  }
}
