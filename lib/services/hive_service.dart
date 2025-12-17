import 'package:hive_flutter/hive_flutter.dart';
import 'package:hive/hive.dart';

class HiveService {
  static const String boxName = 'forestpro_box';

  static Future<Box> initAndOpenBox() async {
    await Hive.initFlutter();
    return Hive.openBox(boxName);
  }
}