import 'package:duration_picker/duration_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/moderation/moderation.dart';
import 'package:peertube/features/video/video.dart';
import 'package:peertube/shared/shared.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

enum ReportType { video, account, comment }

class ReportAbuseScreen extends ConsumerStatefulWidget {
  final int reportId;
  final ReportType reportType;
  final int? videoId;
  final String? accountName;
  final String host;

  const ReportAbuseScreen({
    super.key,
    required this.reportId,
    required this.reportType,
    this.videoId,
    required this.host,
    this.accountName,
  }) : assert(
         reportType != ReportType.comment || videoId != null,
         'videoId is required when reportType is comment',
       ),
       assert(
         reportType != ReportType.account || accountName != null,
         'accountName is required when reportType is account',
       );

  @override
  ConsumerState<ReportAbuseScreen> createState() => _ReportAbuseScreenState();
}

class _ReportAbuseScreenState extends ConsumerState<ReportAbuseScreen> {
  int _currentStep = 0;

  Duration _startDuration = const Duration();
  Duration _endDuration = const Duration();

  final TextEditingController _descriptionController = TextEditingController();

  final List<PredefinedReasons> _selectedCategories = [];
  bool _isStartChecked = false;
  bool _isEndChecked = false;

  final int _totalSteps = 3;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      setState(() {
        widget.reportType == ReportType.video
            ? _currentStep++
            : _currentStep = _totalSteps - 1;
      });
    } else {
      _submitReport();
    }
  }

  void _submitReport() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    ref.invalidate(selectedVideoProvider);
    final abuseService = ref.read(abuseServiceProvider);
    String reason = _descriptionController.text;
    List<PredefinedReasons> predefinedReasons = _selectedCategories;

    final account = await ref.read(currentConnectedAccountProvider.future);

    try {
      if (account.isLocal) {
        final sentryId = await Sentry.captureMessage('Abuse Report Submission');
        final userReport = SentryFeedback(
          associatedEventId: sentryId,
          message:
              '''
Report Info:
  - Check platform: https://instances.joinpeertube.org/instances?search=${widget.host}
  - URL: ${widget.reportType == ReportType.account
                  ? 'https://${widget.host}/a/${widget.accountName}'
                  : widget.reportType == ReportType.video
                  ? 'https://${widget.host}/w/${widget.reportId}'
                  : 'https://${widget.host}/w/${widget.videoId};threadId=${widget.reportId}'} 
  - Report ID: ${widget.reportId}
  - Report Type: ${widget.reportType}
  - Host: ${widget.host}
  - Video ID (only for comment): ${widget.videoId ?? 'N/A'}

Submission Details:
  - Start Time: ${_isStartChecked ? _startDuration.toString() : 'Not specified'}
  - End Time: ${_isEndChecked ? _endDuration.toString() : 'Not specified'}
  - Description: ${_descriptionController.text.isEmpty ? 'Empty' : _descriptionController.text}
  - Selected Categories: ${_selectedCategories.map((e) => e.toString()).join(', ')}
''',
          contactEmail: '',
          name: '',
        );

        await Sentry.captureFeedback(userReport);
      } else {
        switch (widget.reportType) {
          case ReportType.video:
            await abuseService.reportVideo(
              reason: reason,
              videoId: widget.reportId,
              predefinedReasons: predefinedReasons,
            );
            break;
          case ReportType.account:
            await abuseService.reportAccount(
              reason: reason,
              accountId: widget.reportId,
              predefinedReasons: predefinedReasons,
            );
            break;
          case ReportType.comment:
            await abuseService.reportComment(
              reason: reason,
              commentId: widget.reportId,
              videoId: widget.videoId!,
              predefinedReasons: predefinedReasons,
            );
            break;
        }
      }
      if (mounted) GoRouter.of(context).replace('/report/confirmation');
    } catch (error) {
      if (mounted) {
        CustomSnackbar.show(
          context,
          message: error.toString(),
          isSuccess: false,
        );
      }
    }
  }

  Map<String, String> _getReasonStrings(
    PredefinedReasons reason,
    BuildContext context,
  ) {
    switch (reason) {
      case PredefinedReasons.violentOrAbusive:
        return {
          'title': t(context)!.violentOrRepulsive,
          'description': t(context)!.violentOrRepulsiveDescription,
        };
      case PredefinedReasons.hatefulOrAbusive:
        return {
          'title': t(context)!.hatefulOrAbusive,
          'description': t(context)!.hatefulOrAbusiveDescription,
        };
      case PredefinedReasons.spamOrMisleading:
        return {
          'title': t(context)!.spamAdOrFalseNews,
          'description': t(context)!.spamAdOrFalseNewsDescription,
        };
      case PredefinedReasons.privacy:
        return {
          'title': t(context)!.privacyBreachOrDoxxing,
          'description': t(context)!.privacyBreachOrDoxxingDescription,
        };
      case PredefinedReasons.rights:
        return {
          'title': t(context)!.copyright,
          'description': t(context)!.copyrightDescription,
        };
      case PredefinedReasons.serverRules:
        return {
          'title': t(context)!.breaksServerRules,
          'description': t(context)!.breaksServerRulesDescription,
        };
      case PredefinedReasons.thumbnails:
        return {
          'title': t(context)!.thumbnails,
          'description': t(context)!.thumbnailsReportDescription,
        };
      case PredefinedReasons.captions:
        return {
          'title': t(context)!.captions,
          'description': t(context)!.captionReportDescription,
        };
    }
  }

  Widget _buildCategoryTile(PredefinedReasons reason) {
    final reasonDetails = _getReasonStrings(reason, context);
    return CheckboxListTile(
      controlAffinity: ListTileControlAffinity.leading,
      value: _selectedCategories.contains(reason),
      onChanged: (bool? value) {
        setState(() {
          if (value == true) {
            _selectedCategories.add(reason);
          } else {
            _selectedCategories.remove(reason);
          }
        });
      },
      title: Text(reasonDetails['title']!),
      subtitle: Text(reasonDetails['description']!),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return ListView(
          children: PredefinedReasons.values
              .map(
                (reason) =>
                    (widget.reportType != ReportType.video &&
                        (reason == PredefinedReasons.thumbnails ||
                            reason == PredefinedReasons.captions))
                    ? const SizedBox.shrink()
                    : _buildCategoryTile(reason),
              )
              .toList(),
        );

      case 1:
        return Column(
          children: [
            CheckboxListTile(
              controlAffinity: ListTileControlAffinity.leading,
              value: _isStartChecked,
              onChanged: (bool? value) {
                setState(() {
                  _isStartChecked = value ?? false;
                  if (!_isStartChecked) {
                    _isEndChecked = false;
                  }
                });
              },
              title: Text(t(context)!.startAt),
              secondary: _isStartChecked
                  ? IconButton(
                      icon: const Icon(Icons.timer),
                      onPressed: () async {
                        final resultingDuration = await showDurationPicker(
                          context: context,
                          initialTime: _startDuration,
                          baseUnit: BaseUnit.second,
                          upperBound: const Duration(minutes: 5),
                          lowerBound: const Duration(seconds: 10),
                        );
                        if (resultingDuration != null) {
                          setState(() {
                            _startDuration = resultingDuration;
                          });
                        }
                      },
                    )
                  : null,
            ),
            if (_isStartChecked) ...[
              CheckboxListTile(
                controlAffinity: ListTileControlAffinity.leading,
                value: _isEndChecked,
                onChanged: _isStartChecked
                    ? (bool? value) {
                        setState(() {
                          _isEndChecked = value ?? false;
                        });
                      }
                    : null,
                title: Text(t(context)!.stopAt),
                secondary: _isEndChecked
                    ? IconButton(
                        icon: const Icon(Icons.timer),
                        onPressed: () async {
                          final resultingDuration = await showDurationPicker(
                            context: context,
                            initialTime: _endDuration,
                            baseUnit: BaseUnit.second,
                            upperBound: const Duration(minutes: 5),
                            lowerBound: const Duration(seconds: 10),
                          );
                          if (resultingDuration != null) {
                            setState(() {
                              _endDuration = resultingDuration;
                            });
                          }
                        },
                      )
                    : null,
              ),
            ],
          ],
        );
      case 2:
        return Column(
          children: [
            AsyncValueWidget(
              value: ref.read(currentConnectedAccountProvider),
              dataBuilder: (account) {
                final isLocal = account.host == widget.host;
                return Text(
                  account.isLocal
                      ? t(
                          context,
                        )!.yourReportWillBeSentToModeratorsOfCurrenthost(
                          'Framasoft',
                        )
                      : isLocal || widget.host == 'framasoft.org'
                      ? t(
                          context,
                        )!.yourReportWillBeSentToModeratorsOfCurrenthost(
                          account.host,
                        )
                      : t(
                          context,
                        )!.yourReportWillBeSentToModeratorsOfCurrenthostAndWillBeForwardedToTheVideoOriginVideodetailsAccountHostToo(
                          account.host,
                          widget.host,
                        ),
                );
              },
            ),
            const SizedBox(height: 16),
            CustomTextFormField(
              controller: _descriptionController,
              hintText: t(context)!.pleaseDescribeTheIssue,
              maxLines: 5,
              isRequired: true,
            ),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }

  String _getReportString(
    BuildContext context,
    ReportType reportType,
    String? name,
  ) {
    final hasName = (name != null && name.trim().isNotEmpty);

    switch (reportType) {
      case ReportType.video:
        return hasName
            ? t(context)!.reportVideo(name)
            : t(context)!.reportAVideo;
      case ReportType.account:
        return t(context)!.reportAnAccount;
      case ReportType.comment:
        return t(context)!.reportAComment;
    }
  }

  @override
  Widget build(BuildContext context) {
    double progress = (_currentStep + 0.1) / (_totalSteps - 1);
    final video = ref.watch(selectedVideoProvider);

    return ((widget.reportType == ReportType.video ||
                widget.reportType == ReportType.comment) &&
            video == null)
        ? const Scaffold(body: Center(child: CircularProgressIndicator()))
        : Scaffold(
            appBar: AppBar(
              title: Text(
                _getReportString(context, widget.reportType, video?.name),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LinearProgressIndicator(value: progress),
                  const SizedBox(height: 20),
                  Expanded(
                    child: Form(key: _formKey, child: _buildStepContent()),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextButton(
                            onPressed: () {
                              setState(() {
                                _currentStep == 0
                                    ? GoRouter.of(context).pop()
                                    : widget.reportType != ReportType.video &&
                                          _currentStep == _totalSteps - 1
                                    ? _currentStep = _currentStep - 2
                                    : _currentStep--;
                              });
                            },
                            child: Text(
                              _currentStep == 0
                                  ? t(context)!.cancel
                                  : t(context)!.back,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ElevatedButton(
                            onPressed: _nextStep,
                            child: Text(
                              _currentStep == _totalSteps - 1
                                  ? t(context)!.submit
                                  : t(context)!.next,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
  }
}

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t(context)!.confirmation)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(t(context)!.thankYouForYourReport),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                GoRouter.of(context).pop();
              },
              child: Text(t(context)!.returnToHome),
            ),
          ],
        ),
      ),
    );
  }
}
