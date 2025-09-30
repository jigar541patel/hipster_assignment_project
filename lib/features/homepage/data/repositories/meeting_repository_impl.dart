import '../../domain/repositories/meeting_repository.dart';
import '../datasource/meeting_remote_data_source.dart';
import '../model/aws_chime_meeting_info_model.dart';

class MeetingRepositoryImpl implements MeetingRepository {
  final MeetingRemoteDataSource remoteDataSource;

  MeetingRepositoryImpl(this.remoteDataSource);

  @override
  Future<AwsChimeMeetingInfoModel> createMeeting(String userName) {
    return remoteDataSource.createMeeting(userName);
  }

  @override
  Future<AwsChimeMeetingInfoModel> joinMeeting(String meetingId, String userName) {
    return remoteDataSource.joinMeeting(meetingId, userName);
  }
}
