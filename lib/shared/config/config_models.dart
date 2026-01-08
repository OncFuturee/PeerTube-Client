import 'package:json_annotation/json_annotation.dart';

import 'package:peertube/shared/actor/actor_image_model.dart';

part 'config_models.g.dart';

@JsonSerializable()
class ConfigServer {
  final String serverVersion;
  final ConfigClient client;
  final ConfigInstance instance;
  final ConfigSearch search;
  final ConfigAvatar avatar;
  final ConfigBanner banner;
  final ConfigVideo video;
  final ConfigVideoCaption videoCaption;
  final ConfigUser user;
  final ConfigImport import;
  final ConfigLive live;
  final ConfigSignup signup;
  final ConfigViews views;
  final ConfigPlugin plugin;

  ConfigServer({
    required this.serverVersion,
    required this.client,
    required this.instance,
    required this.search,
    required this.avatar,
    required this.banner,
    required this.video,
    required this.videoCaption,
    required this.user,
    required this.import,
    required this.live,
    required this.signup,
    required this.views,
    required this.plugin,
  });

  factory ConfigServer.fromJson(Map<String, dynamic> json) =>
      _$ConfigServerFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigServerToJson(this);
}

@JsonSerializable()
class ConfigVideo {
  final ConfigFile image;
  final ConfigVideoFile file;

  ConfigVideo({required this.image, required this.file});

  factory ConfigVideo.fromJson(Map<String, dynamic> json) =>
      _$ConfigVideoFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigVideoToJson(this);
}

@JsonSerializable()
class ConfigVideoFile {
  final List<String> extensions;

  ConfigVideoFile({required this.extensions});

  factory ConfigVideoFile.fromJson(Map<String, dynamic> json) =>
      _$ConfigVideoFileFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigVideoFileToJson(this);
}

@JsonSerializable()
class ConfigVideoCaption {
  final ConfigFile file;

  ConfigVideoCaption({required this.file});

  factory ConfigVideoCaption.fromJson(Map<String, dynamic> json) =>
      _$ConfigVideoCaptionFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigVideoCaptionToJson(this);
}

@JsonSerializable()
class ConfigUser {
  final int videoQuota;
  final int videoQuotaDaily;

  ConfigUser({required this.videoQuota, required this.videoQuotaDaily});

  factory ConfigUser.fromJson(Map<String, dynamic> json) =>
      _$ConfigUserFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigUserToJson(this);
}

@JsonSerializable()
class ConfigImport {
  final ConfigImportVideos videos;
  final ConfigVideoChannelSynchronization videoChannelSynchronization;
  final ConfigImportUsers users;

  ConfigImport({
    required this.videos,
    required this.videoChannelSynchronization,
    required this.users,
  });

  factory ConfigImport.fromJson(Map<String, dynamic> json) =>
      _$ConfigImportFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigImportToJson(this);
}

@JsonSerializable()
class ConfigImportVideos {
  final ConfigImportHttp http;
  final ConfigImportTorrent torrent;

  ConfigImportVideos({required this.http, required this.torrent});

  factory ConfigImportVideos.fromJson(Map<String, dynamic> json) =>
      _$ConfigImportVideosFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigImportVideosToJson(this);
}

@JsonSerializable()
class ConfigImportHttp {
  final bool enabled;

  ConfigImportHttp({required this.enabled});

  factory ConfigImportHttp.fromJson(Map<String, dynamic> json) =>
      _$ConfigImportHttpFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigImportHttpToJson(this);
}

@JsonSerializable()
class ConfigImportTorrent {
  final bool enabled;

  ConfigImportTorrent({required this.enabled});

  factory ConfigImportTorrent.fromJson(Map<String, dynamic> json) =>
      _$ConfigImportTorrentFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigImportTorrentToJson(this);
}

@JsonSerializable()
class ConfigVideoChannelSynchronization {
  final bool enabled;

  ConfigVideoChannelSynchronization({required this.enabled});

  factory ConfigVideoChannelSynchronization.fromJson(
    Map<String, dynamic> json,
  ) => _$ConfigVideoChannelSynchronizationFromJson(json);
  Map<String, dynamic> toJson() =>
      _$ConfigVideoChannelSynchronizationToJson(this);
}

@JsonSerializable()
class ConfigImportUsers {
  final bool enabled;

  ConfigImportUsers({required this.enabled});

  factory ConfigImportUsers.fromJson(Map<String, dynamic> json) =>
      _$ConfigImportUsersFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigImportUsersToJson(this);
}

@JsonSerializable()
class ConfigLive {
  final bool enabled;
  final bool allowReplay;
  final ConfigLatencySetting latencySetting;
  final int maxDuration;
  final int maxInstanceLives;
  final int maxUserLives;
  final ConfigLiveTranscoding transcoding;
  final ConfigRtmp rtmp;

  ConfigLive({
    required this.enabled,
    required this.allowReplay,
    required this.latencySetting,
    required this.maxDuration,
    required this.maxInstanceLives,
    required this.maxUserLives,
    required this.transcoding,
    required this.rtmp,
  });

  factory ConfigLive.fromJson(Map<String, dynamic> json) =>
      _$ConfigLiveFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigLiveToJson(this);
}

@JsonSerializable()
class ConfigLatencySetting {
  final bool enabled;

  ConfigLatencySetting({required this.enabled});

  factory ConfigLatencySetting.fromJson(Map<String, dynamic> json) =>
      _$ConfigLatencySettingFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigLatencySettingToJson(this);
}

@JsonSerializable()
class ConfigLiveTranscoding {
  final bool enabled;
  final ConfigRemoteRunners remoteRunners;
  final List<int> enabledResolutions;
  final String profile;
  final List<String> availableProfiles;

  ConfigLiveTranscoding({
    required this.enabled,
    required this.remoteRunners,
    required this.enabledResolutions,
    required this.profile,
    required this.availableProfiles,
  });

  factory ConfigLiveTranscoding.fromJson(Map<String, dynamic> json) =>
      _$ConfigLiveTranscodingFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigLiveTranscodingToJson(this);
}

@JsonSerializable()
class ConfigRemoteRunners {
  final bool enabled;

  ConfigRemoteRunners({required this.enabled});

  factory ConfigRemoteRunners.fromJson(Map<String, dynamic> json) =>
      _$ConfigRemoteRunnersFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigRemoteRunnersToJson(this);
}

@JsonSerializable()
class ConfigRtmp {
  final int port;

  ConfigRtmp({required this.port});

  factory ConfigRtmp.fromJson(Map<String, dynamic> json) =>
      _$ConfigRtmpFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigRtmpToJson(this);
}

@JsonSerializable()
class ConfigClient {
  final ConfigVideos videos;
  final ConfigMenu menu;

  ConfigClient({required this.videos, required this.menu});

  factory ConfigClient.fromJson(Map<String, dynamic> json) =>
      _$ConfigClientFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigClientToJson(this);
}

@JsonSerializable()
class ConfigVideos {
  final ConfigMiniature miniature;
  final ConfigResumableUpload resumableUpload;

  ConfigVideos({required this.miniature, required this.resumableUpload});

  factory ConfigVideos.fromJson(Map<String, dynamic> json) =>
      _$ConfigVideosFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigVideosToJson(this);
}

@JsonSerializable()
class ConfigMiniature {
  final bool preferAuthorDisplayName;

  ConfigMiniature({required this.preferAuthorDisplayName});

  factory ConfigMiniature.fromJson(Map<String, dynamic> json) =>
      _$ConfigMiniatureFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigMiniatureToJson(this);
}

@JsonSerializable()
class ConfigResumableUpload {
  final int maxChunkSize;

  ConfigResumableUpload({required this.maxChunkSize});

  factory ConfigResumableUpload.fromJson(Map<String, dynamic> json) =>
      _$ConfigResumableUploadFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigResumableUploadToJson(this);
}

@JsonSerializable()
class ConfigMenu {
  final ConfigLogin login;

  ConfigMenu({required this.login});

  factory ConfigMenu.fromJson(Map<String, dynamic> json) =>
      _$ConfigMenuFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigMenuToJson(this);
}

@JsonSerializable()
class ConfigLogin {
  final bool redirectOnSingleExternalAuth;

  ConfigLogin({required this.redirectOnSingleExternalAuth});

  factory ConfigLogin.fromJson(Map<String, dynamic> json) =>
      _$ConfigLoginFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigLoginToJson(this);
}

@JsonSerializable()
class ConfigInstance {
  final String name;
  final String shortDescription;
  final bool isNSFW;
  final String defaultNSFWPolicy;
  final String defaultClientRoute;
  final List<ActorImage>? avatars;
  final List<ActorImage>? banners;

  ConfigInstance({
    required this.name,
    required this.shortDescription,
    required this.isNSFW,
    required this.defaultNSFWPolicy,
    required this.defaultClientRoute,
    this.avatars,
    this.banners,
  });

  factory ConfigInstance.fromJson(Map<String, dynamic> json) =>
      _$ConfigInstanceFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigInstanceToJson(this);
}

@JsonSerializable()
class ConfigSearch {
  final ConfigRemoteUri remoteUri;
  final ConfigSearchIndex searchIndex;

  ConfigSearch({required this.remoteUri, required this.searchIndex});

  factory ConfigSearch.fromJson(Map<String, dynamic> json) =>
      _$ConfigSearchFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigSearchToJson(this);
}

@JsonSerializable()
class ConfigRemoteUri {
  final bool users;
  final bool anonymous;

  ConfigRemoteUri({required this.users, required this.anonymous});

  factory ConfigRemoteUri.fromJson(Map<String, dynamic> json) =>
      _$ConfigRemoteUriFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigRemoteUriToJson(this);
}

@JsonSerializable()
class ConfigSearchIndex {
  final bool enabled;
  final String url;
  final bool disableLocalSearch;
  final bool isDefaultSearch;

  ConfigSearchIndex({
    required this.enabled,
    required this.url,
    required this.disableLocalSearch,
    required this.isDefaultSearch,
  });

  factory ConfigSearchIndex.fromJson(Map<String, dynamic> json) =>
      _$ConfigSearchIndexFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigSearchIndexToJson(this);
}

@JsonSerializable()
class ConfigEmail {
  final bool enabled;

  ConfigEmail({required this.enabled});

  factory ConfigEmail.fromJson(Map<String, dynamic> json) =>
      _$ConfigEmailFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigEmailToJson(this);
}

@JsonSerializable()
class ConfigContactForm {
  final bool enabled;

  ConfigContactForm({required this.enabled});

  factory ConfigContactForm.fromJson(Map<String, dynamic> json) =>
      _$ConfigContactFormFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigContactFormToJson(this);
}

@JsonSerializable()
class ConfigSignup {
  final bool allowed;
  final bool allowedForCurrentIP;
  final bool requiresEmailVerification;
  final bool? requiresApproval;
  final int minimumAge;

  ConfigSignup({
    required this.allowed,
    required this.allowedForCurrentIP,
    required this.requiresEmailVerification,
    this.requiresApproval,
    required this.minimumAge,
  });

  factory ConfigSignup.fromJson(Map<String, dynamic> json) =>
      _$ConfigSignupFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigSignupToJson(this);
}

@JsonSerializable()
class ConfigAutoBlacklist {
  final ConfigVideosBlacklist videos;

  ConfigAutoBlacklist({required this.videos});

  factory ConfigAutoBlacklist.fromJson(Map<String, dynamic> json) =>
      _$ConfigAutoBlacklistFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigAutoBlacklistToJson(this);
}

@JsonSerializable()
class ConfigVideosBlacklist {
  final ConfigOfUsers ofUsers;

  ConfigVideosBlacklist({required this.ofUsers});

  factory ConfigVideosBlacklist.fromJson(Map<String, dynamic> json) =>
      _$ConfigVideosBlacklistFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigVideosBlacklistToJson(this);
}

@JsonSerializable()
class ConfigOfUsers {
  final bool enabled;

  ConfigOfUsers({required this.enabled});

  factory ConfigOfUsers.fromJson(Map<String, dynamic> json) =>
      _$ConfigOfUsersFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigOfUsersToJson(this);
}

@JsonSerializable()
class ConfigAvatar {
  final ConfigFile file;

  ConfigAvatar({required this.file});

  factory ConfigAvatar.fromJson(Map<String, dynamic> json) =>
      _$ConfigAvatarFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigAvatarToJson(this);
}

@JsonSerializable()
class ConfigFile {
  final ConfigFileSize size;
  final List<String> extensions;

  ConfigFile({required this.size, required this.extensions});

  factory ConfigFile.fromJson(Map<String, dynamic> json) =>
      _$ConfigFileFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigFileToJson(this);
}

@JsonSerializable()
class ConfigFileSize {
  final int max;

  ConfigFileSize({required this.max});

  factory ConfigFileSize.fromJson(Map<String, dynamic> json) =>
      _$ConfigFileSizeFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigFileSizeToJson(this);
}

@JsonSerializable()
class ConfigBanner {
  final ConfigFile file;

  ConfigBanner({required this.file});

  factory ConfigBanner.fromJson(Map<String, dynamic> json) =>
      _$ConfigBannerFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigBannerToJson(this);
}

@JsonSerializable()
class ConfigTrending {
  final ConfigTrendingVideos videos;

  ConfigTrending({required this.videos});

  factory ConfigTrending.fromJson(Map<String, dynamic> json) =>
      _$ConfigTrendingFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigTrendingToJson(this);
}

@JsonSerializable()
class ConfigTrendingVideos {
  final int intervalDays;
  final ConfigAlgorithms algorithms;

  ConfigTrendingVideos({required this.intervalDays, required this.algorithms});

  factory ConfigTrendingVideos.fromJson(Map<String, dynamic> json) =>
      _$ConfigTrendingVideosFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigTrendingVideosToJson(this);
}

@JsonSerializable()
class ConfigAlgorithms {
  final List<String> enabled;
  final String defaultAlgorithm;

  ConfigAlgorithms({required this.enabled, required this.defaultAlgorithm});

  factory ConfigAlgorithms.fromJson(Map<String, dynamic> json) =>
      _$ConfigAlgorithmsFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigAlgorithmsToJson(this);
}

@JsonSerializable()
class ConfigTracker {
  final bool enabled;

  ConfigTracker({required this.enabled});

  factory ConfigTracker.fromJson(Map<String, dynamic> json) =>
      _$ConfigTrackerFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigTrackerToJson(this);
}

@JsonSerializable()
class ConfigBroadcastMessage {
  final bool enabled;
  final String message;
  final String level;
  final bool dismissable;

  ConfigBroadcastMessage({
    required this.enabled,
    required this.message,
    required this.level,
    required this.dismissable,
  });

  factory ConfigBroadcastMessage.fromJson(Map<String, dynamic> json) =>
      _$ConfigBroadcastMessageFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigBroadcastMessageToJson(this);
}

@JsonSerializable()
class ConfigViews {
  final ConfigVideoViews videos;

  ConfigViews({required this.videos});

  factory ConfigViews.fromJson(Map<String, dynamic> json) =>
      _$ConfigViewsFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigViewsToJson(this);
}

@JsonSerializable()
class ConfigVideoViews {
  final ConfigWatchingInterval watchingInterval;

  ConfigVideoViews({required this.watchingInterval});

  factory ConfigVideoViews.fromJson(Map<String, dynamic> json) =>
      _$ConfigVideoViewsFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigVideoViewsToJson(this);
}

@JsonSerializable()
class ConfigWatchingInterval {
  final int anonymous;
  final int users;

  ConfigWatchingInterval({required this.anonymous, required this.users});

  factory ConfigWatchingInterval.fromJson(Map<String, dynamic> json) =>
      _$ConfigWatchingIntervalFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigWatchingIntervalToJson(this);
}

// @JsonSerializable()
// class ConfigStoryboards {
//   final bool enabled;

//   ConfigStoryboards({
//     required this.enabled,
//   });

//   factory ConfigStoryboards.fromJson(Map<String, dynamic> json) =>
//       _$ConfigStoryboardsFromJson(json);
//   Map<String, dynamic> toJson() => _$ConfigStoryboardsToJson(this);
// }

@JsonSerializable()
class ConfigPlugin {
  final List<ServerConfigPlugin> registered;
  final List<RegisteredExternalAuthConfig> registeredExternalAuths;
  final List<RegisteredIdAndPassAuthConfig> registeredIdAndPassAuths;

  ConfigPlugin({
    required this.registered,
    required this.registeredExternalAuths,
    required this.registeredIdAndPassAuths,
  });

  factory ConfigPlugin.fromJson(Map<String, dynamic> json) =>
      _$ConfigPluginFromJson(json);
  Map<String, dynamic> toJson() => _$ConfigPluginToJson(this);
}

@JsonSerializable()
class ServerConfigPlugin {
  final String name;
  final String npmName;
  final String version;
  final String description;
  final Map<String, ClientScriptJSON> clientScripts;

  ServerConfigPlugin({
    required this.name,
    required this.npmName,
    required this.version,
    required this.description,
    required this.clientScripts,
  });

  factory ServerConfigPlugin.fromJson(Map<String, dynamic> json) =>
      _$ServerConfigPluginFromJson(json);
  Map<String, dynamic> toJson() => _$ServerConfigPluginToJson(this);
}

@JsonSerializable()
class ClientScriptJSON {
  final String script;
  final List<PluginClientScope> scopes;

  ClientScriptJSON({required this.script, required this.scopes});

  factory ClientScriptJSON.fromJson(Map<String, dynamic> json) =>
      _$ClientScriptJSONFromJson(json);
  Map<String, dynamic> toJson() => _$ClientScriptJSONToJson(this);
}

enum PluginClientScope {
  @JsonValue('common')
  common,
  @JsonValue('video-watch')
  videoWatch,
  @JsonValue('search')
  search,
  @JsonValue('signup')
  signup,
  @JsonValue('login')
  login,
  @JsonValue('embed')
  embed,
  @JsonValue('video-edit')
  videoEdit,
  @JsonValue('admin-plugin')
  adminPlugin,
  @JsonValue('my-library')
  myLibrary,
  @JsonValue('video-channel')
  videoChannel,
  @JsonValue('my-account')
  myAccount,
  @JsonValue('admin-users')
  adminUsers,
  @JsonValue('admin-comments')
  adminComments,
  @JsonValue('moderation')
  moderation,
}

@JsonSerializable()
class RegisteredExternalAuthConfig {
  final String npmName;
  final String name;
  final String version;
  final String authName;
  final String authDisplayName;

  RegisteredExternalAuthConfig({
    required this.npmName,
    required this.name,
    required this.version,
    required this.authName,
    required this.authDisplayName,
  });

  factory RegisteredExternalAuthConfig.fromJson(Map<String, dynamic> json) =>
      _$RegisteredExternalAuthConfigFromJson(json);
  Map<String, dynamic> toJson() => _$RegisteredExternalAuthConfigToJson(this);
}

@JsonSerializable()
class RegisteredIdAndPassAuthConfig {
  final String npmName;
  final String name;
  final String version;
  final String authName;
  final int weight;

  RegisteredIdAndPassAuthConfig({
    required this.npmName,
    required this.name,
    required this.version,
    required this.authName,
    required this.weight,
  });

  factory RegisteredIdAndPassAuthConfig.fromJson(Map<String, dynamic> json) =>
      _$RegisteredIdAndPassAuthConfigFromJson(json);
  Map<String, dynamic> toJson() => _$RegisteredIdAndPassAuthConfigToJson(this);
}
