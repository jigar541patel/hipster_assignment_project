import 'package:flutter/material.dart';
import 'package:flutter_aws_chime/models/join_info.model.dart';
import 'package:flutter_aws_chime/views/meeting.view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../shared/common_widgets/common_widgets.dart';
import '../../../../shared/common_widgets/custom_text_form_field.dart';
import '../../../../shared/common_widgets/standard_text.dart';
import '../../../../shared/utils/app_color.dart';
import '../../../../shared/utils/strings.dart';
import '../../domain/mappers/job_info_mapper.dart';
import '../providers/wire_home_screen_providers.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController meetingIdTextController = TextEditingController();
  double currentHeight = 0;
  double currentWidth = 0;

  JoinInfo? joinInfoSdk;

  @override
  void dispose() {
    meetingIdTextController.dispose();
    super.dispose();
  }

  Future<void> _shareMeetingId(String meetingId) async {
    final String message =
        'Join my Amazon Chime meeting! Meeting ID: $meetingId\n'
        'Paste this ID into the "Optional Meeting ID to Join" field.';

    SharePlus.instance
        .share(ShareParams(text: message, title: "Join Video Call Invite"));
  }

  @override
  Widget build(BuildContext context) {
    currentHeight = MediaQuery.sizeOf(context).height;
    currentWidth = MediaQuery.sizeOf(context).width;

    final state = ref.watch(homeNotifierProvider);
    final notifier = ref.read(homeNotifierProvider.notifier);
    final bool isJoining = meetingIdTextController.text.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      appBar: AppBar(
        title: const StandardText(
          label: strAppName,
          fontWeight: FontWeight.bold,
          color: AppColor.whiteColor,
        ),
        backgroundColor: AppColor.primaryColor,
      ),
      body: Padding(
        padding: EdgeInsets.all(currentHeight * 0.024),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const StandardText(
                label: strLabelAmazonChime,
                fontSize: 24,
                fontWeight: FontWeight.bold),
            SizedBox(height: currentHeight * 0.030),
            CustomTextFormField(
              hintText: strLabelEnterMeetingID,
              controller: meetingIdTextController,
              textColor: AppColor.whiteColor,
            ),
            SizedBox(height: currentHeight * 0.020),
            state.when(
              data: (entity) {
                return ElevatedButton(
                  onPressed: () async {
                    // Call create or join
                    await notifier.createOrJoin(
                      isJoining ? meetingIdTextController.text.trim() : null,
                      "FlutterUser",
                    );

                    final joinEntity = notifier.state.value;
                    if (joinEntity != null && context.mounted) {
                      joinInfoSdk = JoinInfoMapper.toSdkModel(joinEntity);

                      final meetingId = joinEntity.meeting?.meetingId;
                      if (meetingId != null) {
                        meetingIdTextController.text = meetingId;
                      }

                      if (isJoining) {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                Scaffold(body: MeetingView(joinInfoSdk!)),
                          ),
                        );
                      }
                    } else {
                      CommonWidgets.showCommonErrorToast(
                        message:
                            "Please type a valid meeting ID or create a new meeting.",
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isJoining ? Colors.green : Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: StandardText(
                      label: isJoining
                          ? strJoinExistingMeeting
                          : strCreateJoinExistingMeeting,
                      fontSize: currentHeight * 0.018,
                      color: Colors.white),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Column(
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      await notifier.createOrJoin(
                        isJoining ? meetingIdTextController.text.trim() : null,
                        "FlutterUser",
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isJoining ? Colors.green : Colors.blue,
                      padding:
                          EdgeInsets.symmetric(vertical: currentHeight * 0.016),
                    ),
                    child: StandardText(
                        label: isJoining
                            ? strJoinExistingMeeting
                            : strCreateJoinExistingMeeting,
                        fontSize: currentHeight * 0.018,
                        color: Colors.white),
                  ),
                  SizedBox(height: currentHeight * 0.020),
                  Text(
                    err.toString(),
                    style: TextStyle(
                      color: AppColor.colorErrorFF3257,
                      fontSize: currentHeight * 0.014,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            SizedBox(height: currentHeight * 0.020),
            state.maybeWhen(
              data: (entity) {
                final meetingId = entity?.meeting?.meetingId;
                if (meetingId == null) return const SizedBox.shrink();

                return OutlinedButton.icon(
                  icon: const Icon(Icons.share, color: Colors.blue),
                  label: const StandardText(label: strShareMeetingID),
                  onPressed: () => _shareMeetingId(meetingId),
                );
              },
              orElse: () => const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
