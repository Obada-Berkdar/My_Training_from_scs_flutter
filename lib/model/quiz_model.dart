// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:meta/meta.dart';

// class QuizModel {
//   final String question;
//   final List<String> answers;
//   final String indexOfCorrect;
//   final String id;

//   QuizModel({
//     required this.question,
//     required this.answers,
//     required this.indexOfCorrect,
//     required this.id,
//   });

//   factory QuizModel.fromRawJson(String str) =>
//       QuizModel.fromJson(json.decode(str));

//   String toRawJson() => json.encode(toJson());

//   factory QuizModel.fromJson(Map<String, dynamic> json) => QuizModel(
//         question: json["question"],
//         answers: List<String>.from(json["answers"].map((x) => x)),
//         indexOfCorrect: json["indexOfCorrect"],
//         id: json["id"],
//       );

//   Map<String, dynamic> toJson() => {
//         "question": question,
//         "answers": List<dynamic>.from(answers.map((x) => x)),
//         "indexOfCorrect": indexOfCorrect,
//         "id": id,
//       };
// }

class QuizModel {
  final String question;
  final List<String> answers;
  final String indexOfCorrect;
  final String id;
  QuizModel({
    required this.question,
    required this.answers,
    required this.indexOfCorrect,
    required this.id,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'question': question,
      'answers': answers,
      'indexOfCorrect': indexOfCorrect,
      'id': id,
    };
  }

  factory QuizModel.fromMap(Map<String, dynamic> map) {
    return QuizModel(
      question: map['question'] as String,
      answers: List<String>.from(map['answers'] as List<dynamic>),
      indexOfCorrect: map['indexOfCorrect'] as String,
      id: map['id'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory QuizModel.fromJson(String source) =>
      QuizModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
