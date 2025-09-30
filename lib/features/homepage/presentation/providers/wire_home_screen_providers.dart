// providers.dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hipster_assignment_project/features/homepage/data/model/aws_chime_meeting_info_model.dart';

import '../../data/datasource/meeting_remote_data_source.dart';
import '../../data/repositories/meeting_repository_impl.dart';
import '../../domain/usecases/create_or_join_meeting_use_case.dart';
import 'home_state_notifier.dart';

final dioProvider = Provider((ref) => Dio());

final meetingRemoteDataSourceProvider = Provider(
      (ref) => MeetingRemoteDataSource(ref.read(dioProvider)),
);

final meetingRepositoryProvider = Provider(
      (ref) => MeetingRepositoryImpl(ref.read(meetingRemoteDataSourceProvider)),
);

final createOrJoinMeetingProvider = Provider(
      (ref) => CreateOrJoinMeetingUseCase(ref.read(meetingRepositoryProvider)),
);

final homeNotifierProvider =
StateNotifierProvider<HomeStateNotifier, AsyncValue<AwsChimeMeetingInfoModel?>>(
      (ref) {
    final useCase = ref.read(createOrJoinMeetingProvider);
    return HomeStateNotifier(useCase);
  },
);
