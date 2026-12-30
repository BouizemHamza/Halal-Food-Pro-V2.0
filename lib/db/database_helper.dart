import 'package:halal_food/l10n/app_languages.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:io';

class DBHelper {
  static Database? _database;
  static const String additivesTable = 'additives';
  static const String ingredientsTable = 'ingredients';

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await initDB();
    return _database!;
  }

  Future<Database> initDB() async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, 'app_database.db');
    Database database = await openDatabase(path, version: 1);
    return database;
  }

  Map<String, dynamic> _extractLocalizedMap(
    Map<String, dynamic> row,
    String prefix,
  ) {
    final fallback = row['${prefix}_en'];
    return {
      for (final code in AppLanguages.codes)
        code: row['${prefix}_$code'] ?? fallback,
    };
  }

  Future<List<AdditiveData>> getAdditives() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(additivesTable);

    List<AdditiveData> additives = List.generate(maps.length, (i) {
      return AdditiveData(
        eNumber: maps[i]['e_number'],
        description: _extractLocalizedMap(maps[i], 'description'),
        status: maps[i]['status'],
      );
    });

    additives.sort((a, b) {
      int? aNumber = _extractNumber(a.eNumber);
      int? bNumber = _extractNumber(b.eNumber);

      aNumber = aNumber == 14 ? 1399 : aNumber;
      bNumber = bNumber == 14 ? 1399 : bNumber;

      int numComparison = aNumber!.compareTo(bNumber!);

      if (numComparison != 0) {
        return numComparison;
      }

      return a.eNumber.compareTo(b.eNumber);
    });

    return additives;
  }

  Future<AdditiveData?> getAdditiveByENumber(String eNumber) async {
    final db = await database;
    List<Map<String, dynamic>> maps = await db.query(
      additivesTable,
      where: 'e_number = ?',
      whereArgs: [eNumber],
    );

    if (maps.isNotEmpty) {
      return AdditiveData(
        eNumber: maps[0]['e_number'],
        description: _extractLocalizedMap(maps[0], 'description'),
        status: maps[0]['status'],
      );
    } else {
      return null;
    }
  }

  Future<IngredientData?> getIngredientByTag(String tag) async {
    final db = await database;
    List<Map<String, dynamic>> maps = await db.query(
      ingredientsTable,
      where: 'tag = ?',
      whereArgs: [tag],
    );

    if (maps.isNotEmpty) {
      return IngredientData(
        tag: maps[0]['tag'],
        name: _extractLocalizedMap(maps[0], 'name'),
        description: _extractLocalizedMap(maps[0], 'description'),
        status: maps[0]['status'],
      );
    } else {
      return null;
    }
  }

  int? _extractNumber(String eNumber) {
    RegExp regex = RegExp(r'E(\d+)');
    Match? match = regex.firstMatch(eNumber);
    String numberStr = match!.group(1)!;
    return int.tryParse(numberStr);
  }
}

class AdditiveData {
  final String eNumber;
  final Map<String, dynamic> description;
  final int status;

  AdditiveData({
    required this.eNumber,
    required this.description,
    required this.status,
  });
}

class IngredientData {
  final String tag;
  final Map<String, dynamic> name;
  final Map<String, dynamic> description;
  final int status;

  IngredientData({
    required this.tag,
    required this.name,
    required this.description,
    required this.status,
  });
}
