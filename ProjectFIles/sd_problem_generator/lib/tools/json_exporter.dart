import 'dart:io';
import 'package:path_provider/path_provider.dart';

class JsonExporter {
  static const String _fileName =
      'problems.json';

  Future<String> exportJson(
    String jsonContent,
  ) async {
    final directory =
        await getApplicationDocumentsDirectory();

    final file = File(
      '${directory.path}/$_fileName',
    );

    await file.writeAsString(
      jsonContent,
    );

    return file.path;
  }

  Future<String> loadJson() async {
    final directory =
        await getApplicationDocumentsDirectory();

    final file = File(
      '${directory.path}/$_fileName',
    );

    if (!await file.exists()) {
      throw Exception(
        'No JSON file found.',
      );
    }

    return await file.readAsString();
  }

  Future<bool> jsonExists() async {
    final directory =
        await getApplicationDocumentsDirectory();

    final file = File(
      '${directory.path}/$_fileName',
    );

    return await file.exists();
  }
}