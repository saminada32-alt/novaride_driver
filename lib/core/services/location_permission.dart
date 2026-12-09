import 'package:location/location.dart';

/// Safe wrapper around the `location` plugin's permission flow.
///
/// `Location.requestPermission()` stores its pending reply in a plugin-level
/// field. When the permission is already granted it answers immediately but
/// never clears that field, so a later declined "Location Accuracy" dialog
/// replies to the same (already used) result again and the app dies with
/// `IllegalStateException: Reply already submitted`.
///
/// Asking only when the permission is actually missing avoids that stale reply.
extension SafeLocationPermission on Location {
  Future<PermissionStatus> ensurePermission() async {
    final current = await hasPermission();
    if (current != PermissionStatus.denied) return current;
    return requestPermission();
  }
}
