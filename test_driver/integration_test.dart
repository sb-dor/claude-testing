// Host driver for `flutter drive` runs of the integration_test/ suite.
//
// The tests can also run headless on the host VM with plain
// `flutter test integration_test/<feature>_test.dart`; this driver is only
// needed for on-device runs:
//   flutter drive \
//     --driver=test_driver/integration_test.dart \
//     --target=integration_test/notes_test.dart
import 'package:integration_test/integration_test_driver.dart';

Future<void> main() => integrationDriver();
