import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/permission_repository.dart';

final permissionRepositoryProvider = Provider<PermissionRepository>(
  (ref) => const PermissionRepository(),
);
