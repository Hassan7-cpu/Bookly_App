// ignore_for_file: non_constant_identifier_names, use_build_context_synchronously

import 'package:bookly_app/core/utils/function/custom_snack_bar.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/material.dart';

Future<void> CustomLaunchUrl(BuildContext context, String? url) async {
  if (url != null) {
    final Uri uri = Uri.parse(fixUrl(url));
    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication, // يفتح في المتصفح الخارجي
      );
    } else {
      CustomSnackBar(context, 'Cannot launch $url');
    }
  } else {
    CustomSnackBar(context, 'No preview link available');
  }
}

/// دالة بتعدل أي لينك يبدأ بـ http إلى https
String fixUrl(String url) {
  if (url.startsWith("http://")) {
    return url.replaceFirst("http://", "https://");
  }
  return url;
}
