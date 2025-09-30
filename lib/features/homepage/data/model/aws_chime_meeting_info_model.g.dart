// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'aws_chime_meeting_info_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AwsChimeMeetingInfoModel _$AwsChimeMeetingInfoModelFromJson(
        Map<String, dynamic> json) =>
    AwsChimeMeetingInfoModel(
      meeting: json['Meeting'] == null
          ? null
          : Meeting.fromJson(json['Meeting'] as Map<String, dynamic>),
      attendee: json['Attendee'] == null
          ? null
          : Attendee.fromJson(json['Attendee'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AwsChimeMeetingInfoModelToJson(
        AwsChimeMeetingInfoModel instance) =>
    <String, dynamic>{
      'Meeting': instance.meeting,
      'Attendee': instance.attendee,
    };

Attendee _$AttendeeFromJson(Map<String, dynamic> json) => Attendee(
      attendeeId: json['AttendeeId'] as String?,
      capabilities: json['Capabilities'] == null
          ? null
          : Capabilities.fromJson(json['Capabilities'] as Map<String, dynamic>),
      externalUserId: json['ExternalUserId'] as String?,
      joinToken: json['JoinToken'] as String?,
    );

Map<String, dynamic> _$AttendeeToJson(Attendee instance) => <String, dynamic>{
      'AttendeeId': instance.attendeeId,
      'Capabilities': instance.capabilities,
      'ExternalUserId': instance.externalUserId,
      'JoinToken': instance.joinToken,
    };

Capabilities _$CapabilitiesFromJson(Map<String, dynamic> json) => Capabilities(
      audio: json['Audio'] as String?,
      content: json['Content'] as String?,
      video: json['Video'] as String?,
    );

Map<String, dynamic> _$CapabilitiesToJson(Capabilities instance) =>
    <String, dynamic>{
      'Audio': instance.audio,
      'Content': instance.content,
      'Video': instance.video,
    };

Meeting _$MeetingFromJson(Map<String, dynamic> json) => Meeting(
      externalMeetingId: json['ExternalMeetingId'] as String?,
      mediaPlacement: json['MediaPlacement'] == null
          ? null
          : MediaPlacement.fromJson(
              json['MediaPlacement'] as Map<String, dynamic>),
      mediaRegion: json['MediaRegion'] as String?,
      meetingArn: json['MeetingArn'] as String?,
      meetingId: json['MeetingId'] as String?,
      tenantIds: json['TenantIds'] as List<dynamic>?,
    );

Map<String, dynamic> _$MeetingToJson(Meeting instance) => <String, dynamic>{
      'ExternalMeetingId': instance.externalMeetingId,
      'MediaPlacement': instance.mediaPlacement,
      'MediaRegion': instance.mediaRegion,
      'MeetingArn': instance.meetingArn,
      'MeetingId': instance.meetingId,
      'TenantIds': instance.tenantIds,
    };

MediaPlacement _$MediaPlacementFromJson(Map<String, dynamic> json) =>
    MediaPlacement(
      audioFallbackUrl: json['AudioFallbackUrl'] as String?,
      audioHostUrl: json['AudioHostUrl'] as String?,
      eventIngestionUrl: json['EventIngestionUrl'] as String?,
      screenDataUrl: json['ScreenDataUrl'] as String?,
      screenSharingUrl: json['ScreenSharingUrl'] as String?,
      screenViewingUrl: json['ScreenViewingUrl'] as String?,
      signalingUrl: json['SignalingUrl'] as String?,
      turnControlUrl: json['TurnControlUrl'] as String?,
    );

Map<String, dynamic> _$MediaPlacementToJson(MediaPlacement instance) =>
    <String, dynamic>{
      'AudioFallbackUrl': instance.audioFallbackUrl,
      'AudioHostUrl': instance.audioHostUrl,
      'EventIngestionUrl': instance.eventIngestionUrl,
      'ScreenDataUrl': instance.screenDataUrl,
      'ScreenSharingUrl': instance.screenSharingUrl,
      'ScreenViewingUrl': instance.screenViewingUrl,
      'SignalingUrl': instance.signalingUrl,
      'TurnControlUrl': instance.turnControlUrl,
    };
