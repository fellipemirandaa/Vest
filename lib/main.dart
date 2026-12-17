import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'logic/progress_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  ProgressStore store;
  try {
    store = await ProgressStore.load(SharedPrefsBackend());
  } catch (_) {
    store = ProgressStore();
  }
  runApp(RumoMedicinaApp(store: store));
}
