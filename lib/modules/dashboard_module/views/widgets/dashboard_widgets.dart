import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> showHealthKitEntitlementDialog(BuildContext context) async {
  await showDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.health_and_safety, color: Colors.teal),
            SizedBox(width: 8),
            Expanded(
              child: Text('Health Access Not Enabled', maxLines: 2, textAlign: TextAlign.center),
            ),
          ],
        ),
        content: const Text(
          'This build of the app is not configured with Apple Health (HealthKit) '
          'entitlements, so health data cannot be read.\n\n'
          'The app needs to be rebuilt with the HealthKit capability enabled '
          'in Xcode before these features will work.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('OK')),
        ],
      );
    },
  );
}

Future<void> showHealthConnectDialog(BuildContext context) async {
  await showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.health_and_safety, color: Colors.teal),
            SizedBox(width: 8),
            Expanded(
              child: Text('Health Connect Required', maxLines: 2, textAlign: TextAlign.center),
            ),
          ],
        ),
        content: const Text(
          'Health Connect app is not installed on your device. '
          'Please install it from the Google Play Store to use this feature.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              const playStoreUrl =
                  'https://play.google.com/store/apps/details?id=com.google.android.apps.healthdata';
              final uri = Uri.parse(playStoreUrl);

              try {
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                } else {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('Could not open Play Store')));
                }
              } catch (e) {
                log('Error launching Play Store: $e');

                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Error opening Play Store')));
              }

              Navigator.of(context).pop();
            },
            child: const Text('Install from Play Store'),
          ),
        ],
      );
    },
  );
}
