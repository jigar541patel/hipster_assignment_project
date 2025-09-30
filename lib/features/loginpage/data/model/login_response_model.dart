import 'package:json_annotation/json_annotation.dart';

part 'login_response_model.g.dart';

@JsonSerializable(createToJson: false)
class LoginResponseModel {
  LoginResponseModel({
    required this.token,
    required this.error,
  });

  @JsonKey(name: 'token')
  final String? token;
  final String? error;

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseModelFromJson(json);
}
