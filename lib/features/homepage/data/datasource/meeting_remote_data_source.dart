import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../shared/utils/strings.dart';
import '../model/aws_chime_meeting_info_model.dart';

class MeetingRemoteDataSource {
  final Dio dio;

  MeetingRemoteDataSource(this.dio);

  Future<AwsChimeMeetingInfoModel> createMeeting(String userName) async {
    final response = await dio.post(
      chimeSdkApiUrl,
      data: jsonEncode({'userName': userName}),
    );
    final Map<String, dynamic> data =
    response.data is String ? jsonDecode(response.data) : response.data;
    return AwsChimeMeetingInfoModel.fromJson(data);
  }

  Future<AwsChimeMeetingInfoModel> joinMeeting(String meetingId, String userName) async {
    final response = await dio.post(
      chimeSdkApiUrl,
      data: jsonEncode({'userName': userName, 'externalMeetingId': meetingId}),
    );
    final Map<String, dynamic> data =
    response.data is String ? jsonDecode(response.data) : response.data;
    return AwsChimeMeetingInfoModel.fromJson(data);
  }
}
