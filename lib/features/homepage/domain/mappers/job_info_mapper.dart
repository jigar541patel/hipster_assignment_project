import 'package:flutter_aws_chime/models/join_info.model.dart' as chime_sdk;
import 'package:flutter_aws_chime/models/join_info.model.dart';

import '../../data/model/aws_chime_meeting_info_model.dart';

//
class JoinInfoMapper {
  static JoinInfo toSdkModel(AwsChimeMeetingInfoModel model) {
    final meeting = model.meeting!;
    final attendee = model.attendee!;

    final sdkMediaPlacement = chime_sdk.MediaPlacement(
      meeting.mediaPlacement?.audioHostUrl ?? '',
      meeting.mediaPlacement?.audioFallbackUrl ?? '',
      meeting.mediaPlacement?.signalingUrl ?? '',
      meeting.mediaPlacement?.turnControlUrl ?? '',
    );

    final sdkMeeting = MeetingInfo(
      meeting.meetingId ?? '',
      meeting.externalMeetingId ?? '',
      meeting.mediaRegion ?? '',
      sdkMediaPlacement,
    );

    final sdkAttendee = AttendeeInfo(
      attendee.externalUserId ?? '',
      attendee.attendeeId ?? '',
      attendee.joinToken ?? '',
    );

    return JoinInfo(sdkMeeting, sdkAttendee);
  }
}
