import 'package:flutter/material.dart';

import 'package:sd_problem_generator/problem.dart';
import 'package:sd_problem_generator/problem_manager.dart';



class ProblemGeneratorPage extends StatefulWidget {

  final ProblemManager manager;

  const ProblemGeneratorPage({super.key,
    required this.manager,});


  @override
  State<ProblemGeneratorPage> createState() => _ProblemGeneratorPageState();
}

class _ProblemGeneratorPageState extends State<ProblemGeneratorPage> {
  

  
  Map<String, bool> objectives = {
    'Structure Chart': false,
    'Data Flow Diagram': false,
    'Pseudocode for the most important function': false,
    'Algorithmic Efficiency calculation on one function': false,
    'Maintainability determination': false,
    'Cohesion and Coupling determination on every function': false,
    'Program Trace': false,
    'Test Cases': false,
    'Component Diagram': false,
    'Class Diagram for one class': false,
  };
  


  Future<void> _generateRequest() async {
  final selectedObjectives = objectives.entries
      .where((entry) => entry.value)
      .map((entry) => entry.key)
      .toList();

  await widget.manager.useGenerator(
    selectedObjectives,
  );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary
      ),
      body: SingleChildScrollView(
        child: Padding(
        padding: const EdgeInsets.all(16.0),

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Select Assignment Definition objectives from the list below and then press the Generate button to recieve a custom problem from our trained AI model. The Problem will be displayed at the bottom of the page.',
                textAlign: TextAlign.center,          // Aligns text to the center
              ),

              Text("Select Objectives:", style: TextStyle(fontSize: 12)),
            ...objectives.keys.map((genre) {
              return CheckboxListTile(
                title: Text(genre),
                value: objectives[genre],
                onChanged: (bool? value) {
                  setState(() {
                    objectives[genre] = value!;
                  });
                },
              );
            }),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,       // Button background color
                  foregroundColor: Colors.white,      // Text and icon color
                ),
                onPressed: _generateRequest,
              child: const Text('Generate Problem'),
              ),
              const SizedBox(height: 16),
              Text(
              'Generated Problem',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ), // Adds space between the buttons
              ValueListenableBuilder<Problem?>(
                valueListenable: widget.manager.result,
                builder: (context, problem, child) {
                if (problem == null) {
                  return const Text(
                    'No problem generated yet.',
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
      ),
    );
  }
}