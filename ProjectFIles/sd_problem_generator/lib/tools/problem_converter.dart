//imports
import 'package:sd_problem_generator/ollama_manager.dart';
import 'package:sd_problem_generator/problem.dart';
import 'dart:io';



class ProblemConverter{
  final OllamaManager _ollama;

  ProblemConverter(this._ollama);

  static const List<String> _problemFiles = [
    'assets/problems/problem1.txt',
    'assets/problems/problem2.txt',
    'assets/problems/problem3.txt',
    'assets/problems/problem4.txt',
    'assets/problems/problem5.txt',
  ];

  Future<List<String>> extractProblems() async{
    final List<String> extractedProblems = [];

    for(final filepath in _problemFiles){
      try{
        final text = await File(filepath).readAsString();
        final cleanedText = _normalizeText(text);

        if (cleanedText.isNotEmpty){
          extractedProblems.add(cleanedText);
        }
      }
      catch (e) {
        throw Exception(
          'Failed to load $filepath \n $e'
        );
      }
    }

    return extractedProblems;
  }

  String _normalizeText(String text){

    return text.replaceAll('\r\n', '\n')
               .replaceAll('\r', '\n')
               .replaceAll(RegExp(r'\n{3,}'), '\n\n')
               .trim();
  }

  String buildPrompt(String problemText){
    
    final prompt = StringBuffer();

    prompt.writeln(
      'Analyze the following text extracted from a software design problem text file. '
      'Extract the relevant details and map them to the required fields. '
      'Return ONLY a valid JSON object matching this exact schema: '
      '{ "problem_title": "string", '
      '"problem_description": "string", '
      '"assignment_definition": "string" } '
      'Do not include markdown formatting or conversational filler.'
    );

    prompt.writeln('Problem: $problemText');

    return prompt.toString();
  }

  Future<Problem> convertToProblem(String problemText) async{
    final prompt = buildPrompt(problemText);
    final response = await _ollama.generateText(prompt);

    try{
      final problem = Problem.fromJson(response);
      return problem;
    }
    catch (parseError){
      throw Exception(
          'Failed to parse Ollama output into Problem object: $parseError'
        );
    }
  }

  Future<List<Problem>> convertFolder() async{
    final extractedProblems = await extractProblems();

    List<Problem> convertedProblems = [];

    for(final problem in extractedProblems){

      final object = convertToProblem(problem);

      convertedProblems.add(await object);
    }

    return convertedProblems;
  }

}