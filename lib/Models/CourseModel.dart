class CourseModel {
  List<Courses>? courses;
  CourseModel({this.courses});
  CourseModel.fromJson(Map<String, dynamic> json) {
    if (json['courses'] != null) {
      courses = <Courses>[];
      json['courses'].forEach((v) {
        courses!.add(new Courses.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    if (this.courses != null) {
      data['courses'] = this.courses!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class Courses {
  int? id;

  String? title;

  String? description;

  String? thumbnail;

  List<Quiz>? quiz;

  Courses({this.id, this.title, this.description, this.thumbnail, this.quiz});

  Courses.fromJson(Map<String, dynamic> json) {
    id = json['id'];

    title = json['title'];

    description = json['description'];

    thumbnail = json['thumbnail'];

    if (json['quiz'] != null) {
      quiz = <Quiz>[];

      json['quiz'].forEach((v) {
        quiz!.add(new Quiz.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['id'] = this.id;

    data['title'] = this.title;

    data['description'] = this.description;

    data['thumbnail'] = this.thumbnail;

    if (this.quiz != null) {
      data['quiz'] = this.quiz!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class Quiz {
  int? id;

  String? question;

  List<String>? options;

  String? answer;

  Quiz({this.id, this.question, this.options, this.answer});

  Quiz.fromJson(Map<String, dynamic> json) {
    id = json['id'];

    question = json['question'];

    options = json['options'].cast<String>();

    answer = json['answer'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['id'] = this.id;

    data['question'] = this.question;

    data['options'] = this.options;

    data['answer'] = this.answer;

    return data;
  }
}
