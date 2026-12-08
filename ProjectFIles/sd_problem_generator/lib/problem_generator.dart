import 'package:sd_problem_generator/ollama_manager.dart';
import 'package:sd_problem_generator/problem.dart';
import 'package:sd_problem_generator/problem_repository.dart';
import 'dart:math';

class ProblemGenerator {
  final OllamaManager _ollama;
  final ProblemRepository _problemRepository;
  final Random _random = Random();

  ProblemGenerator(this._ollama, this._problemRepository);

  List<Problem> selectContextProblems(){
    List<Problem> examples = [];

    List<Problem> problems = _problemRepository.getProblems();

    int randomIndex1 = _random.nextInt(problems.length);
    Problem example1 = problems[randomIndex1];
    examples.add(example1);
    int randomIndex2 = _random.nextInt(problems.length);
    Problem example2 = problems[randomIndex2];
    examples.add(example2);
    int randomIndex3 = _random.nextInt(problems.length);
    Problem example3 = problems[randomIndex3];
    examples.add(example3);

    return examples;
  }

  String buildPrompt(List<String> objectives){
    List<Problem> examples = selectContextProblems();
    final objectiveText =
      objectives.join(', ');

    final prompt = StringBuffer();

    prompt.writeln('You are a software design specialist creating design problems to train college students on.' 
      'Study the following JSON examples and generate a new problem mapping the result to the required fields. '
    );

    

    for (var entry in examples) {
      prompt.writeln('$entry');
    }

    prompt.writeln(
      'Return ONLY a valid JSON object matching this exact schema: '
      '{ "problem_title": "string", '
      '"problem_description": "string", '
      '"assignment_definition": "string" } '
      'Do not include markdown formatting or conversational filler.'
    );

    prompt.writeln('The result must include the following objectives in its assignment_definition: ');

    prompt.writeln(objectiveText);

    return prompt.toString();
  }

  Future<Problem> generateProblem(List<String> objectives) async {
    final prompt = buildPrompt(objectives);

    final response = await _ollama.generateText(prompt);

    final generatedProblem = Problem.fromJson(response);

    return generatedProblem;
  }
}