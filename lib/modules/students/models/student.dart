class Student {
  const Student({
    required this.name,
    required this.universityId,
    required this.average,
  });

  final String name;
  final String universityId;
  final double average;

  String get formattedAverage => average == average.roundToDouble()
      ? average.toStringAsFixed(0)
      : average.toStringAsFixed(1);
}
