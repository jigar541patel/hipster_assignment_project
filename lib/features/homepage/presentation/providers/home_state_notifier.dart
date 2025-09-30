import 'package:flutter_aws_chime/models/join_info.model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../homepage/domain/usecases/create_or_join_meeting_use_case.dart';
import '../../../homepage/data/model/aws_chime_meeting_info_model.dart';
import '../../../homepage/domain/mappers/job_info_mapper.dart';

class HomeStateNotifier extends StateNotifier<AsyncValue<AwsChimeMeetingInfoModel?>> {
  final CreateOrJoinMeetingUseCase createOrJoinMeeting;


  AwsChimeMeetingInfoModel? lastRawModel;

  HomeStateNotifier(this.createOrJoinMeeting)
      : super(const AsyncValue.data(null));

  Future<void> createOrJoin(String? meetingId, String userName) async {
    state = const AsyncValue.loading();

    try {

      final AwsChimeMeetingInfoModel resultModel = await createOrJoinMeeting(
        meetingId: meetingId,
        userName: userName,
      );

      lastRawModel = resultModel;


      state = AsyncValue.data(lastRawModel);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  JoinInfo? get joinInfoSdk {
    if (lastRawModel == null) return null;
    return JoinInfoMapper.toSdkModel(lastRawModel!);
  }
}
