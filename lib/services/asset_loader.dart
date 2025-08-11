import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/atm_location.dart';

class AssetLoader {
  static Future<List<AtmLocation>> loadAtmData() async {
    final data = await rootBundle.loadString('assets/atms.json');
    final List list = json.decode(data) as List;
    return list.map((e) => AtmLocation.fromJson(e as Map<String, dynamic>)).toList();
  }
}
