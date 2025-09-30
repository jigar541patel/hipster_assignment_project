import '../../data/model/aws_chime_meeting_info_model.dart';
import '../../domain/entities/join_info_entity.dart';

class AwsChimeMeetingInfoMapper {
  static JoinInfoEntity toEntity(AwsChimeMeetingInfoModel model) {
    return JoinInfoEntity(
      meeting: MeetingEntity(
        externalMeetingId: model.meeting?.externalMeetingId ?? '',
        mediaRegion: model.meeting?.mediaRegion ?? '',
        meetingId: model.meeting?.meetingId ?? '',
        meetingArn: model.meeting?.meetingArn ?? '',
        tenantIds: model.meeting?.tenantIds ?? [],
        mediaPlacement: MediaPlacementEntity(
          audioHostUrl: model.meeting?.mediaPlacement?.audioHostUrl ?? '',
          audioFallbackUrl: model.meeting?.mediaPlacement?.audioFallbackUrl ?? '',
          screenDataUrl: model.meeting?.mediaPlacement?.screenDataUrl ?? '',
          screenSharingUrl: model.meeting?.mediaPlacement?.screenSharingUrl ?? '',
          screenViewingUrl: model.meeting?.mediaPlacement?.screenViewingUrl ?? '',
          signalingUrl: model.meeting?.mediaPlacement?.signalingUrl ?? '',
          turnControlUrl: model.meeting?.mediaPlacement?.turnControlUrl ?? '',
          eventIngestionUrl: model.meeting?.mediaPlacement?.eventIngestionUrl ?? '',
        ),
      ),
      attendee: AttendeeEntity(
        attendeeId: model.attendee?.attendeeId ?? '',
        externalUserId: model.attendee?.externalUserId ?? '',
        joinToken: model.attendee?.joinToken ?? '',
        capabilities: CapabilitiesEntity(
          audio: model.attendee?.capabilities?.audio ?? '',
          content: model.attendee?.capabilities?.content ?? '',
          video: model.attendee?.capabilities?.video ?? '',
        ),
      ),
    );
  }
}
