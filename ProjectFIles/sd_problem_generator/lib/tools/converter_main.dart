import 'dart:convert';
import 'package:sd_problem_generator/ollama_manager.dart';
import 'package:sd_problem_generator/tools/problem_converter.dart';
import 'package:sd_problem_generator/tools/json_exporter.dart';
import 'package:sd_problem_generator/problem.dart';

Future<void> main() async {
  try {
    print('Starting conversion process...');

    final ollama = OllamaManager();
    final converter = ProblemConverter(ollama);
    final exporter = JsonExporter();

    print('Loading and converting problems...');

    final List<Problem> convertedProblems =
        await converter.convertFolder();

    print(
      'Successfully converted '
      '${convertedProblems.length} problems.',
    );

    final jsonString =
        const JsonEncoder.withIndent('  ').convert(
      convertedProblems
          .map((problem) => problem.toJson())
          .toList(),
    );

    final savePath = await exporter.exportJson(
      jsonString,
    );

    print('Conversion complete.');
    print('JSON saved to: $savePath');
  } catch (e, stackTrace) {
  print('Conversion failed.');
  print(e);
  print(stackTrace);
}
}