import '../repositories/meeting_repository.dart';
import '../../data/model/aws_chime_meeting_info_model.dart';

class CreateOrJoinMeetingUseCase {
  final MeetingRepository repository;

  CreateOrJoinMeetingUseCase(this.repository);

  Future<AwsChimeMeetingInfoModel> call({
    String? meetingId,
    required String userName,
  }) async {
    AwsChimeMeetingInfoModel model;

    if (meetingId == null || meetingId.isEmpty) {
      model = await repository.createMeeting(userName);
    } else {
      model = await repository.joinMeeting(meetingId, userName);
    }

    return model;
  }
}
