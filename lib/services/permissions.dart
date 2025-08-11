import 'package:permission_handler/permission_handler.dart';

class AppPermissions {
  static Future<bool> requestCameraAndLocation() async {
    final statuses = await [
      Permission.camera,
      Permission.locationWhenInUse,
    ].request();

    final cam = statuses[Permission.camera]?.isGranted ?? false;
    final loc = statuses[Permission.locationWhenInUse]?.isGranted ?? false;
    return cam && loc;
  }
}
