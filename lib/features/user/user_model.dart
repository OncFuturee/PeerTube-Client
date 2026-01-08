import 'package:json_annotation/json_annotation.dart';

import 'package:peertube/features/account/account.dart';
import 'package:peertube/features/channel/channel.dart';
import 'package:peertube/features/user/models/role_model.dart';

part 'user_model.g.dart';

@JsonSerializable()
class User {
  final AccountDetails account;
  final bool autoPlayNextVideo;
  final bool autoPlayNextVideoPlaylist;
  final bool autoPlayVideo;
  final bool blocked;
  final String? blockedReason;
  final String createdAt;
  final String email;
  final String? pendingEmail;
  final bool? emailVerified;
  final int id;
  final String? pluginAuth;
  final String lastLoginDate;
  final bool noInstanceConfigWarningModal;
  final bool noAccountSetupWarningModal;
  final bool noWelcomeModal;
  // final NsfwPolicy nsfwPolicy;
  final Role role;
  final String theme;
  final String username;
  final List<VideoChannelDetails> videoChannels;
  final int videoQuota;
  final int videoQuotaDaily;
  final List<String>? videoLanguages;
  final bool p2pEnabled;

  User({
    required this.account,
    required this.autoPlayNextVideo,
    required this.autoPlayNextVideoPlaylist,
    required this.autoPlayVideo,
    required this.blocked,
    this.blockedReason,
    required this.createdAt,
    required this.email,
    this.pendingEmail,
    this.emailVerified,
    required this.id,
    this.pluginAuth,
    required this.lastLoginDate,
    required this.noInstanceConfigWarningModal,
    required this.noAccountSetupWarningModal,
    required this.noWelcomeModal,
    // required this.nsfwPolicy,
    required this.role,
    required this.theme,
    required this.username,
    required this.videoChannels,
    required this.videoQuota,
    required this.videoQuotaDaily,
    this.videoLanguages,
    required this.p2pEnabled,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);

  bool isMyChannel(String channelHandle) =>
      videoChannels.any((e) => '${e.name}@${e.host}' == channelHandle);
}
