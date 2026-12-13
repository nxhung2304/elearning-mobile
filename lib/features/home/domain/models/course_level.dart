enum CourseLevel {
  beginner('Cơ bản', 0),
  intermediate('Trung cấp', 1),
  advanced('Nâng cao', 2);

  const CourseLevel(this.label, this.apiValue);

  final String label;
  final int apiValue;
}
