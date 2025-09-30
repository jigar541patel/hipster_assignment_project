import 'package:json_annotation/json_annotation.dart';

part 'aws_chime_meeting_info_model.g.dart';

@JsonSerializable()
class AwsChimeMeetingInfoModel {
  AwsChimeMeetingInfoModel({
    required this.meeting,
    required this.attendee,
  });

  @JsonKey(name: 'Meeting')
  final Meeting? meeting;

  @JsonKey(name: 'Attendee')
  final Attendee? attendee;

  factory AwsChimeMeetingInfoModel.fromJson(Map<String, dynamic> json) => _$AwsChimeMeetingInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$AwsChimeMeetingInfoModelToJson(this);

}

@JsonSerializable()
class Attendee {
  Attendee({
    required this.attendeeId,
    required this.capabilities,
    required this.externalUserId,
    required this.joinToken,
  });

  @JsonKey(name: 'AttendeeId')
  final String? attendeeId;

  @JsonKey(name: 'Capabilities')
  final Capabilities? capabilities;

  @JsonKey(name: 'ExternalUserId')
  final String? externalUserId;

  @JsonKey(name: 'JoinToken')
  final String? joinToken;

  factory Attendee.fromJson(Map<String, dynamic> json) => _$AttendeeFromJson(json);

  Map<String, dynamic> toJson() => _$AttendeeToJson(this);

}

@JsonSerializable()
class Capabilities {
  Capabilities({
    required this.audio,
    required this.content,
    required this.video,
  });

  @JsonKey(name: 'Audio')
  final String? audio;

  @JsonKey(name: 'Content')
  final String? content;

  @JsonKey(name: 'Video')
  final String? video;

  factory Capabilities.fromJson(Map<String, dynamic> json) => _$CapabilitiesFromJson(json);

  Map<String, dynamic> toJson() => _$CapabilitiesToJson(this);

}

@JsonSerializable()
class Meeting {
  Meeting({
    required this.externalMeetingId,
    required this.mediaPlacement,
    required this.mediaRegion,
    required this.meetingArn,
    required this.meetingId,
    required this.tenantIds,
  });

  @JsonKey(name: 'ExternalMeetingId')
  final String? externalMeetingId;

  @JsonKey(name: 'MediaPlacement')
  final MediaPlacement? mediaPlacement;

  @JsonKey(name: 'MediaRegion')
  final String? mediaRegion;

  @JsonKey(name: 'MeetingArn')
  final String? meetingArn;

  @JsonKey(name: 'MeetingId')
  final String? meetingId;

  @JsonKey(name: 'TenantIds')
  final List<dynamic>? tenantIds;

  factory Meeting.fromJson(Map<String, dynamic> json) => _$MeetingFromJson(json);

  Map<String, dynamic> toJson() => _$MeetingToJson(this);

}

@JsonSerializable()
class MediaPlacement {
  MediaPlacement({
    required this.audioFallbackUrl,
    required this.audioHostUrl,
    required this.eventIngestionUrl,
    required this.screenDataUrl,
    required this.screenSharingUrl,
    required this.screenViewingUrl,
    required this.signalingUrl,
    required this.turnControlUrl,
  });

  @JsonKey(name: 'AudioFallbackUrl')
  final String? audioFallbackUrl;

  @JsonKey(name: 'AudioHostUrl')
  final String? audioHostUrl;

  @JsonKey(name: 'EventIngestionUrl')
  final String? eventIngestionUrl;

  @JsonKey(name: 'ScreenDataUrl')
  final String? screenDataUrl;

  @JsonKey(name: 'ScreenSharingUrl')
  final String? screenSharingUrl;

  @JsonKey(name: 'ScreenViewingUrl')
  final String? screenViewingUrl;

  @JsonKey(name: 'SignalingUrl')
  final String? signalingUrl;

  @JsonKey(name: 'TurnControlUrl')
  final String? turnControlUrl;

  factory MediaPlacement.fromJson(Map<String, dynamic> json) => _$MediaPlacementFromJson(json);

  Map<String, dynamic> toJson() => _$MediaPlacementToJson(this);

}
