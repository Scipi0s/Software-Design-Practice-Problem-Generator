//import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:sd_problem_generator/main.dart';
import 'package:sd_problem_generator/problem.dart';
import 'package:sd_problem_generator/problem_manager.dart';
import 'package:sd_problem_generator/problem_repository.dart';
import 'package:sd_problem_generator/problem_generator.dart';
import 'package:sd_problem_generator/problem_randomizer.dart';
import 'package:sd_problem_generator/ollama_manager.dart';

void main() {

  group('Problem Serialization Tests', () {

    test(
      'Problem converts to and from JSON correctly',
      () {

        final originalProblem = Problem(
          problemTitle: 'Test Problem',
          problemDescription:
              'Test Description',
          assignmentDefinition:
              'Test Assignment',
        );

        final json =
            originalProblem.toJson();

        final restoredProblem =
            Problem.fromJson(json);

        expect(
          restoredProblem.problemTitle,
          originalProblem.problemTitle,
        );

        expect(
          restoredProblem.problemDescription,
          originalProblem.problemDescription,
        );

        expect(
          restoredProblem.assignmentDefinition,
          originalProblem.assignmentDefinition,
        );
      },
    );
  });

  group('Application Widget Tests', () {

    testWidgets(
      'Home page displays navigation buttons',
      (WidgetTester tester) async {

        final repository =
            ProblemRepository();

        final manager =
            ProblemManager(
          generator: ProblemGenerator(
            OllamaManager(),
            repository,
          ),
          randomizer: ProblemRandomizer(
            repository,
          ),
        );

        await tester.pumpWidget(
          MyApp(
            manager: manager,
          ),
        );

        expect(
          find.text(
            'Practice Problem Randomizer',
          ),
          findsOneWidget,
        );

        expect(
          find.text(
            'Practice Problem Generator',
          ),
          findsOneWidget,
        );

        expect(
          find.textContaining(
            'Software Design Problem Generator',
          ),
          findsOneWidget,
        );
      },
    );
  });
}