import 'package:_12_ui_to_sevices/model/quiz_model.dart';
import 'package:dio/dio.dart';

class QuizService {
  Dio dio = Dio();
  String baseUrl = "https://682b3419d29df7a95be27be0.mockapi.io/quiz";
  late Response response;

  Future<QuizModel> getquiz() async {
    response = await dio.get("${baseUrl}/1");
    QuizModel quiz = QuizModel.fromMap(response.data);
    return quiz;
  }

  Future<List<QuizModel>> getquizs() async {
    response = await dio.get(baseUrl);
    List<QuizModel> quizes = [];
    for (var i = 1; i < response.data.length; i++) {
      QuizModel quiz = QuizModel.fromMap(response.data[i]);
      quizes.add(quiz);
    }
    return quizes;
  }
}
