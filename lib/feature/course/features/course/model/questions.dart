class CourseQuestionModel {
  CourseQuestionModel({
    required this.id,
    required this.qNum,
    required this.question,
    required this.questionAudio,
    required this.questionImage,
    required this.answer,
    required this.correct,
    required this.questionAudioUrl,
    required this.hint,
    required this.questionImageUrl, 
    required this.options,
  });

  final int? id;
  final String? qNum;
  final String? question;
  final String? questionAudio;
  final dynamic questionImage;
  final String? answer;
  final dynamic correct;
  final dynamic questionAudioUrl;
  final String? hint;
  final String? questionImageUrl;
  final List<Option> options;

  factory CourseQuestionModel.fromJson(Map<String, dynamic> json){
    return CourseQuestionModel(
      id: json["id"],
      qNum: json["q_num"],
      question: json["question"],
      questionAudio: json["question_audio"],
      questionImage: json["question_image"],
      answer: json["answer"],
      correct: json["correct"],
      questionAudioUrl: json["question_audio_url"],
      questionImageUrl: json["question_image_url"],
      hint: json["hint"],
      options: json["options"] == null ? [] : List<Option>.from(json["options"]!.map((x) => Option.fromJson(x))),
    );
  }

}

class Option {
  Option({
    required this.optionId,
    required this.option,
    required this.courseQuestionId,
    required this.isAnswer,
  });

  final int? optionId;
  final String? option;
  final int? courseQuestionId;
  final dynamic isAnswer;

  factory Option.fromJson(Map<String, dynamic> json){
    return Option(
      optionId: json["option_id"],
      option: json["option"],
      courseQuestionId: json["course_question_id"],
      isAnswer: json["is_answer"],
    );
  }

}
