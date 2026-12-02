import 'dart:convert';

class OnboardingScreenData {
  final String title;
  final String subTitle;
  final String imagePath;
  OnboardingScreenData({
    required this.title,
    required this.subTitle,
    required this.imagePath,
  });

  OnboardingScreenData copyWith({
    String? title,
    String? subTitle,
    String? imagePath,
  }) {
    return OnboardingScreenData(
      title: title ?? this.title,
      subTitle: subTitle ?? this.subTitle,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'title': title,
      'subTitle': subTitle,
      'imagePath': imagePath,
    };
  }

  factory OnboardingScreenData.fromMap(Map<String, dynamic> map) {
    return OnboardingScreenData(
      title: map['title'] as String,
      subTitle: map['subTitle'] as String,
      imagePath: map['imagePath'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory OnboardingScreenData.fromJson(String source) =>
      OnboardingScreenData.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'OnboardingScreenData(title: $title, subTitle: $subTitle, imagePath: $imagePath)';
}
