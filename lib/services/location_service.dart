import 'package:geolocator/geolocator.dart';
import '../models/atm_location.dart';

class LocationService {
  static Future<bool> ensureLocationEnabled() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return false;
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return permission == LocationPermission.always || permission == LocationPermission.whileInUse;
  }

  static Future<Position> currentPosition() async {
    return Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
  }

  static AtmLocation? findNearestAtm(Position pos, List<AtmLocation> atms, {double radiusMeters = 50}) {
    double bestDist = double.infinity;
    AtmLocation? best;
    for (final a in atms) {
      final d = Geolocator.distanceBetween(pos.latitude, pos.longitude, a.latitude, a.longitude);
      if (d < bestDist) {
        bestDist = d;
        best = a;
      }
    }
    if (bestDist <= radiusMeters) return best;
    return null;
  }
}
