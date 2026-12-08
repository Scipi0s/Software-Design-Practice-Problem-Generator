import 'dart:convert';
import 'package:sd_problem_generator/problem.dart';
import 'package:flutter/services.dart';

class ProblemRepository {
  List<Problem> _problems = [];

  Future<List<Problem>> loadProblems() async {
    try{
    final jsonString =
    await rootBundle.loadString(
        'assets/problems.json');

    final List<dynamic> data =
    jsonDecode(jsonString);

    _problems = data
    .map((entry) => Problem.fromJson(entry))
    .toList();

    return _problems;
    } catch (e) {
      throw Exception(
      'Failed to load problems: $e',
      );
    }
  }

  List<Problem> getProblems(){
    return List.unmodifiable(_problems);
  }
}