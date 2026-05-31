import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wust_os_digital/app.dart';
import 'package:wust_os_digital/core/api/api_client.dart';
import 'package:wust_os_digital/core/fakes/fake_providers.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    ProviderScope(
      overrides: kFakeMode ? FakeProviders.overrides : [],
      child: const WustApp(),
    ),
  );
}
