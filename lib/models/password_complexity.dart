import 'package:json_annotation/json_annotation.dart';

part 'password_complexity.g.dart';

@JsonSerializable()
class PasswordComplexitySetting {
  final bool requireDigit;
  final bool requireLowercase;
  final bool requireNonAlphanumeric;
  final bool requireUppercase;
  final int requiredLength;

  PasswordComplexitySetting({
    required this.requireDigit,
    required this.requireLowercase,
    required this.requireNonAlphanumeric,
    required this.requireUppercase,
    required this.requiredLength,
  });

  factory PasswordComplexitySetting.fromJson(Map<String, dynamic> json) =>
      _$PasswordComplexitySettingFromJson(json);

  Map<String, dynamic> toJson() => _$PasswordComplexitySettingToJson(this);
}
