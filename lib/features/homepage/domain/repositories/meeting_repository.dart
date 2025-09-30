import '../../data/model/aws_chime_meeting_info_model.dart';

abstract class MeetingRepository {
  Future<AwsChimeMeetingInfoModel> createMeeting(String userName);

  Future<AwsChimeMeetingInfoModel> joinMeeting(
      String meetingId, String userName);
}
