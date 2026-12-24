import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'data/repositories/refundia_repository.dart';
import 'data/services/local_storage_service.dart';
import 'state/app_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  LocalStorageService? storage;
  try {
    storage = await LocalStorageService.create();
  } catch (_) {
    // Gracefully fall back to in-memory state if local storage is unavailable.
    storage = null;
  }

  final AppController controller = AppController(
    repository: const RefundiaRepository(),
    storage: storage,
  );
  await controller.initialize();

  runApp(RefundiaApp(controller: controller));
}
