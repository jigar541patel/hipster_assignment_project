class JoinInfoEntity {
  final MeetingEntity meeting;
  final AttendeeEntity attendee;

  JoinInfoEntity({
    required this.meeting,
    required this.attendee,
  });
}

class MeetingEntity {
  final String externalMeetingId;
  final String mediaRegion;
  final String meetingArn;
  final String meetingId;
  final List<dynamic> tenantIds;
  final MediaPlacementEntity mediaPlacement;

  MeetingEntity({
    required this.externalMeetingId,
    required this.mediaRegion,
    required this.meetingArn,
    required this.meetingId,
    required this.tenantIds,
    required this.mediaPlacement,
  });
}

class MediaPlacementEntity {
  final String audioFallbackUrl;
  final String audioHostUrl;
  final String eventIngestionUrl;
  final String screenDataUrl;
  final String screenSharingUrl;
  final String screenViewingUrl;
  final String signalingUrl;
  final String turnControlUrl;

  MediaPlacementEntity({
    required this.audioFallbackUrl,
    required this.audioHostUrl,
    required this.eventIngestionUrl,
    required this.screenDataUrl,
    required this.screenSharingUrl,
    required this.screenViewingUrl,
    required this.signalingUrl,
    required this.turnControlUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      "AudioHostUrl": audioHostUrl,
      "AudioFallbackUrl": audioFallbackUrl,
      "ScreenDataUrl": screenDataUrl,
      "ScreenSharingUrl": screenSharingUrl,
      "ScreenViewingUrl": screenViewingUrl,
      "SignalingUrl": signalingUrl,
      "TurnControlUrl": turnControlUrl,
      "EventIngestionUrl": eventIngestionUrl,
    };
  }
}

class AttendeeEntity {
  final String attendeeId;
  final String externalUserId;
  final String joinToken;
  final CapabilitiesEntity capabilities;

  AttendeeEntity({
    required this.attendeeId,
    required this.externalUserId,
    required this.joinToken,
    required this.capabilities,
  });
}

class CapabilitiesEntity {
  final String audio;
  final String content;
  final String video;

  CapabilitiesEntity({
    required this.audio,
    required this.content,
    required this.video,
  });
}
