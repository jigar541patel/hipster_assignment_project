import 'package:json_annotation/json_annotation.dart';

part 'api_common_response_model.g.dart';

@JsonSerializable(createToJson: false)
class ApiCommonResponseModel {
  ApiCommonResponseModel({
    required this.status,
    required this.message,
  });

  final bool? status;
  final String? message;

  factory ApiCommonResponseModel.fromJson(Map<String, dynamic> json) => _$ApiCommonResponseModelFromJson(json);

}
