import 'package:sd_problem_generator/problem.dart';
import 'package:sd_problem_generator/problem_randomizer.dart';
import 'package:sd_problem_generator/problem_generator.dart';
import 'package:flutter/foundation.dart';

class ProblemManager {
  final ValueNotifier<Problem?> result = ValueNotifier(null);

  final ProblemRandomizer _randomizer;
  final ProblemGenerator _generator;

  ProblemManager({
    required this._generator,
    required this._randomizer,
  });

  Future<void> useGenerator(List<String> objectives) async {
   try {
    result.value =
        await _generator.generateProblem(objectives);
  } catch (e) {
    print(
      'Failed to generate problem: $e',
    );
  }
  }

  void useRandomizer() {
    
    result.value = _randomizer.selectRandomProblem();

  }

  void dispose() {
    result.dispose();
  }

}