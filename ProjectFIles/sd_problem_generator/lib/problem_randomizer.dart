import 'package:flutter/material.dart';
import 'dart:math';
import 'package:sd_problem_generator/problem_manager.dart';
import 'package:sd_problem_generator/problem_repository.dart';
import 'package:sd_problem_generator/problem.dart';



class ProblemRandomizerPage extends StatefulWidget {

  final ProblemManager manager;

  const ProblemRandomizerPage({super.key,
    required this.manager,});


  @override
  State<ProblemRandomizerPage> createState() => _ProblemRandomizerPageState();
}

class _ProblemRandomizerPageState extends State<ProblemRandomizerPage> {



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Press the Randomize button below to receive a random Practice Problem from the database.',
              textAlign: TextAlign.center,
            ),

            ElevatedButton(
              onPressed: () {
              widget.manager.useRandomizer();
            },
              child: const Text('Randomize'),
            ),

            const SizedBox(height: 16),

            ValueListenableBuilder<Problem?>(
            valueListenable: widget.manager.result,
            builder: (context, problem, child) {
              if (problem == null) {
                return const Text(
                  'No problem selected yet.',
                );
              }

              return Column(
                children: [
                  Text(
                    problem.problemTitle,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      problem.problemDescription,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      problem.assignmentDefinition,
                      textAlign: TextAlign.center,
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}



class ProblemRandomizer {
  final ProblemRepository problemRepo;
  final Random _random = Random();

  ProblemRandomizer(this.problemRepo);

  Problem selectRandomProblem(){
    final problems = problemRepo.getProblems();

    if(problems.isEmpty){
      throw Exception('No problems to randomize');
    }

    final randomIndex = _random.nextInt(problems.length);

    return problems[randomIndex];
  }
}