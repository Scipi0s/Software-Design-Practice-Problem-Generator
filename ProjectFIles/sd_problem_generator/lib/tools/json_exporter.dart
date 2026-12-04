import 'dart:io';


class JsonExporter {
  static const String _fileName =
      'assets/problems.json';

  Future<String> exportJson(
    String jsonContent,
  ) async {
    final file = File(_fileName);

    await file.writeAsString(
      jsonContent,
    );

    return file.path;
  }

  Future<String> loadJson() async {
    final file = File(_fileName);

    if (!await file.exists()) {
      throw Exception(
        'No JSON file found.',
      );
    }

    return await file.readAsString();
  }

  Future<bool> jsonExists() async {
    final file = File(_fileName);

    return await file.exists();
  }
}