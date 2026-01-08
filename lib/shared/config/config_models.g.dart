// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConfigServer _$ConfigServerFromJson(Map<String, dynamic> json) => ConfigServer(
  serverVersion: json['serverVersion'] as String,
  client: ConfigClient.fromJson(json['client'] as Map<String, dynamic>),
  instance: ConfigInstance.fromJson(json['instance'] as Map<String, dynamic>),
  search: ConfigSearch.fromJson(json['search'] as Map<String, dynamic>),
  avatar: ConfigAvatar.fromJson(json['avatar'] as Map<String, dynamic>),
  banner: ConfigBanner.fromJson(json['banner'] as Map<String, dynamic>),
  video: ConfigVideo.fromJson(json['video'] as Map<String, dynamic>),
  videoCaption: ConfigVideoCaption.fromJson(
    json['videoCaption'] as Map<String, dynamic>,
  ),
  user: ConfigUser.fromJson(json['user'] as Map<String, dynamic>),
  import: ConfigImport.fromJson(json['import'] as Map<String, dynamic>),
  live: ConfigLive.fromJson(json['live'] as Map<String, dynamic>),
  signup: ConfigSignup.fromJson(json['signup'] as Map<String, dynamic>),
  views: ConfigViews.fromJson(json['views'] as Map<String, dynamic>),
  plugin: ConfigPlugin.fromJson(json['plugin'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ConfigServerToJson(ConfigServer instance) =>
    <String, dynamic>{
      'serverVersion': instance.serverVersion,
      'client': instance.client,
      'instance': instance.instance,
      'search': instance.search,
      'avatar': instance.avatar,
      'banner': instance.banner,
      'video': instance.video,
      'videoCaption': instance.videoCaption,
      'user': instance.user,
      'import': instance.import,
      'live': instance.live,
      'signup': instance.signup,
      'views': instance.views,
      'plugin': instance.plugin,
    };

ConfigVideo _$ConfigVideoFromJson(Map<String, dynamic> json) => ConfigVideo(
  image: ConfigFile.fromJson(json['image'] as Map<String, dynamic>),
  file: ConfigVideoFile.fromJson(json['file'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ConfigVideoToJson(ConfigVideo instance) =>
    <String, dynamic>{'image': instance.image, 'file': instance.file};

ConfigVideoFile _$ConfigVideoFileFromJson(Map<String, dynamic> json) =>
    ConfigVideoFile(
      extensions: (json['extensions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ConfigVideoFileToJson(ConfigVideoFile instance) =>
    <String, dynamic>{'extensions': instance.extensions};

ConfigVideoCaption _$ConfigVideoCaptionFromJson(Map<String, dynamic> json) =>
    ConfigVideoCaption(
      file: ConfigFile.fromJson(json['file'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ConfigVideoCaptionToJson(ConfigVideoCaption instance) =>
    <String, dynamic>{'file': instance.file};

ConfigUser _$ConfigUserFromJson(Map<String, dynamic> json) => ConfigUser(
  videoQuota: (json['videoQuota'] as num).toInt(),
  videoQuotaDaily: (json['videoQuotaDaily'] as num).toInt(),
);

Map<String, dynamic> _$ConfigUserToJson(ConfigUser instance) =>
    <String, dynamic>{
      'videoQuota': instance.videoQuota,
      'videoQuotaDaily': instance.videoQuotaDaily,
    };

ConfigImport _$ConfigImportFromJson(Map<String, dynamic> json) => ConfigImport(
  videos: ConfigImportVideos.fromJson(json['videos'] as Map<String, dynamic>),
  videoChannelSynchronization: ConfigVideoChannelSynchronization.fromJson(
    json['videoChannelSynchronization'] as Map<String, dynamic>,
  ),
  users: ConfigImportUsers.fromJson(json['users'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ConfigImportToJson(ConfigImport instance) =>
    <String, dynamic>{
      'videos': instance.videos,
      'videoChannelSynchronization': instance.videoChannelSynchronization,
      'users': instance.users,
    };

ConfigImportVideos _$ConfigImportVideosFromJson(Map<String, dynamic> json) =>
    ConfigImportVideos(
      http: ConfigImportHttp.fromJson(json['http'] as Map<String, dynamic>),
      torrent: ConfigImportTorrent.fromJson(
        json['torrent'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$ConfigImportVideosToJson(ConfigImportVideos instance) =>
    <String, dynamic>{'http': instance.http, 'torrent': instance.torrent};

ConfigImportHttp _$ConfigImportHttpFromJson(Map<String, dynamic> json) =>
    ConfigImportHttp(enabled: json['enabled'] as bool);

Map<String, dynamic> _$ConfigImportHttpToJson(ConfigImportHttp instance) =>
    <String, dynamic>{'enabled': instance.enabled};

ConfigImportTorrent _$ConfigImportTorrentFromJson(Map<String, dynamic> json) =>
    ConfigImportTorrent(enabled: json['enabled'] as bool);

Map<String, dynamic> _$ConfigImportTorrentToJson(
  ConfigImportTorrent instance,
) => <String, dynamic>{'enabled': instance.enabled};

ConfigVideoChannelSynchronization _$ConfigVideoChannelSynchronizationFromJson(
  Map<String, dynamic> json,
) => ConfigVideoChannelSynchronization(enabled: json['enabled'] as bool);

Map<String, dynamic> _$ConfigVideoChannelSynchronizationToJson(
  ConfigVideoChannelSynchronization instance,
) => <String, dynamic>{'enabled': instance.enabled};

ConfigImportUsers _$ConfigImportUsersFromJson(Map<String, dynamic> json) =>
    ConfigImportUsers(enabled: json['enabled'] as bool);

Map<String, dynamic> _$ConfigImportUsersToJson(ConfigImportUsers instance) =>
    <String, dynamic>{'enabled': instance.enabled};

ConfigLive _$ConfigLiveFromJson(Map<String, dynamic> json) => ConfigLive(
  enabled: json['enabled'] as bool,
  allowReplay: json['allowReplay'] as bool,
  latencySetting: ConfigLatencySetting.fromJson(
    json['latencySetting'] as Map<String, dynamic>,
  ),
  maxDuration: (json['maxDuration'] as num).toInt(),
  maxInstanceLives: (json['maxInstanceLives'] as num).toInt(),
  maxUserLives: (json['maxUserLives'] as num).toInt(),
  transcoding: ConfigLiveTranscoding.fromJson(
    json['transcoding'] as Map<String, dynamic>,
  ),
  rtmp: ConfigRtmp.fromJson(json['rtmp'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ConfigLiveToJson(ConfigLive instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'allowReplay': instance.allowReplay,
      'latencySetting': instance.latencySetting,
      'maxDuration': instance.maxDuration,
      'maxInstanceLives': instance.maxInstanceLives,
      'maxUserLives': instance.maxUserLives,
      'transcoding': instance.transcoding,
      'rtmp': instance.rtmp,
    };

ConfigLatencySetting _$ConfigLatencySettingFromJson(
  Map<String, dynamic> json,
) => ConfigLatencySetting(enabled: json['enabled'] as bool);

Map<String, dynamic> _$ConfigLatencySettingToJson(
  ConfigLatencySetting instance,
) => <String, dynamic>{'enabled': instance.enabled};

ConfigLiveTranscoding _$ConfigLiveTranscodingFromJson(
  Map<String, dynamic> json,
) => ConfigLiveTranscoding(
  enabled: json['enabled'] as bool,
  remoteRunners: ConfigRemoteRunners.fromJson(
    json['remoteRunners'] as Map<String, dynamic>,
  ),
  enabledResolutions: (json['enabledResolutions'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
  profile: json['profile'] as String,
  availableProfiles: (json['availableProfiles'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$ConfigLiveTranscodingToJson(
  ConfigLiveTranscoding instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'remoteRunners': instance.remoteRunners,
  'enabledResolutions': instance.enabledResolutions,
  'profile': instance.profile,
  'availableProfiles': instance.availableProfiles,
};

ConfigRemoteRunners _$ConfigRemoteRunnersFromJson(Map<String, dynamic> json) =>
    ConfigRemoteRunners(enabled: json['enabled'] as bool);

Map<String, dynamic> _$ConfigRemoteRunnersToJson(
  ConfigRemoteRunners instance,
) => <String, dynamic>{'enabled': instance.enabled};

ConfigRtmp _$ConfigRtmpFromJson(Map<String, dynamic> json) =>
    ConfigRtmp(port: (json['port'] as num).toInt());

Map<String, dynamic> _$ConfigRtmpToJson(ConfigRtmp instance) =>
    <String, dynamic>{'port': instance.port};

ConfigClient _$ConfigClientFromJson(Map<String, dynamic> json) => ConfigClient(
  videos: ConfigVideos.fromJson(json['videos'] as Map<String, dynamic>),
  menu: ConfigMenu.fromJson(json['menu'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ConfigClientToJson(ConfigClient instance) =>
    <String, dynamic>{'videos': instance.videos, 'menu': instance.menu};

ConfigVideos _$ConfigVideosFromJson(Map<String, dynamic> json) => ConfigVideos(
  miniature: ConfigMiniature.fromJson(
    json['miniature'] as Map<String, dynamic>,
  ),
  resumableUpload: ConfigResumableUpload.fromJson(
    json['resumableUpload'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$ConfigVideosToJson(ConfigVideos instance) =>
    <String, dynamic>{
      'miniature': instance.miniature,
      'resumableUpload': instance.resumableUpload,
    };

ConfigMiniature _$ConfigMiniatureFromJson(Map<String, dynamic> json) =>
    ConfigMiniature(
      preferAuthorDisplayName: json['preferAuthorDisplayName'] as bool,
    );

Map<String, dynamic> _$ConfigMiniatureToJson(ConfigMiniature instance) =>
    <String, dynamic>{
      'preferAuthorDisplayName': instance.preferAuthorDisplayName,
    };

ConfigResumableUpload _$ConfigResumableUploadFromJson(
  Map<String, dynamic> json,
) => ConfigResumableUpload(maxChunkSize: (json['maxChunkSize'] as num).toInt());

Map<String, dynamic> _$ConfigResumableUploadToJson(
  ConfigResumableUpload instance,
) => <String, dynamic>{'maxChunkSize': instance.maxChunkSize};

ConfigMenu _$ConfigMenuFromJson(Map<String, dynamic> json) => ConfigMenu(
  login: ConfigLogin.fromJson(json['login'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ConfigMenuToJson(ConfigMenu instance) =>
    <String, dynamic>{'login': instance.login};

ConfigLogin _$ConfigLoginFromJson(Map<String, dynamic> json) => ConfigLogin(
  redirectOnSingleExternalAuth: json['redirectOnSingleExternalAuth'] as bool,
);

Map<String, dynamic> _$ConfigLoginToJson(ConfigLogin instance) =>
    <String, dynamic>{
      'redirectOnSingleExternalAuth': instance.redirectOnSingleExternalAuth,
    };

ConfigInstance _$ConfigInstanceFromJson(Map<String, dynamic> json) =>
    ConfigInstance(
      name: json['name'] as String,
      shortDescription: json['shortDescription'] as String,
      isNSFW: json['isNSFW'] as bool,
      defaultNSFWPolicy: json['defaultNSFWPolicy'] as String,
      defaultClientRoute: json['defaultClientRoute'] as String,
      avatars: (json['avatars'] as List<dynamic>?)
          ?.map((e) => ActorImage.fromJson(e as Map<String, dynamic>))
          .toList(),
      banners: (json['banners'] as List<dynamic>?)
          ?.map((e) => ActorImage.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ConfigInstanceToJson(ConfigInstance instance) =>
    <String, dynamic>{
      'name': instance.name,
      'shortDescription': instance.shortDescription,
      'isNSFW': instance.isNSFW,
      'defaultNSFWPolicy': instance.defaultNSFWPolicy,
      'defaultClientRoute': instance.defaultClientRoute,
      'avatars': instance.avatars,
      'banners': instance.banners,
    };

ConfigSearch _$ConfigSearchFromJson(Map<String, dynamic> json) => ConfigSearch(
  remoteUri: ConfigRemoteUri.fromJson(
    json['remoteUri'] as Map<String, dynamic>,
  ),
  searchIndex: ConfigSearchIndex.fromJson(
    json['searchIndex'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$ConfigSearchToJson(ConfigSearch instance) =>
    <String, dynamic>{
      'remoteUri': instance.remoteUri,
      'searchIndex': instance.searchIndex,
    };

ConfigRemoteUri _$ConfigRemoteUriFromJson(Map<String, dynamic> json) =>
    ConfigRemoteUri(
      users: json['users'] as bool,
      anonymous: json['anonymous'] as bool,
    );

Map<String, dynamic> _$ConfigRemoteUriToJson(ConfigRemoteUri instance) =>
    <String, dynamic>{'users': instance.users, 'anonymous': instance.anonymous};

ConfigSearchIndex _$ConfigSearchIndexFromJson(Map<String, dynamic> json) =>
    ConfigSearchIndex(
      enabled: json['enabled'] as bool,
      url: json['url'] as String,
      disableLocalSearch: json['disableLocalSearch'] as bool,
      isDefaultSearch: json['isDefaultSearch'] as bool,
    );

Map<String, dynamic> _$ConfigSearchIndexToJson(ConfigSearchIndex instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'url': instance.url,
      'disableLocalSearch': instance.disableLocalSearch,
      'isDefaultSearch': instance.isDefaultSearch,
    };

ConfigEmail _$ConfigEmailFromJson(Map<String, dynamic> json) =>
    ConfigEmail(enabled: json['enabled'] as bool);

Map<String, dynamic> _$ConfigEmailToJson(ConfigEmail instance) =>
    <String, dynamic>{'enabled': instance.enabled};

ConfigContactForm _$ConfigContactFormFromJson(Map<String, dynamic> json) =>
    ConfigContactForm(enabled: json['enabled'] as bool);

Map<String, dynamic> _$ConfigContactFormToJson(ConfigContactForm instance) =>
    <String, dynamic>{'enabled': instance.enabled};

ConfigSignup _$ConfigSignupFromJson(Map<String, dynamic> json) => ConfigSignup(
  allowed: json['allowed'] as bool,
  allowedForCurrentIP: json['allowedForCurrentIP'] as bool,
  requiresEmailVerification: json['requiresEmailVerification'] as bool,
  requiresApproval: json['requiresApproval'] as bool?,
  minimumAge: (json['minimumAge'] as num).toInt(),
);

Map<String, dynamic> _$ConfigSignupToJson(ConfigSignup instance) =>
    <String, dynamic>{
      'allowed': instance.allowed,
      'allowedForCurrentIP': instance.allowedForCurrentIP,
      'requiresEmailVerification': instance.requiresEmailVerification,
      'requiresApproval': instance.requiresApproval,
      'minimumAge': instance.minimumAge,
    };

ConfigAutoBlacklist _$ConfigAutoBlacklistFromJson(Map<String, dynamic> json) =>
    ConfigAutoBlacklist(
      videos: ConfigVideosBlacklist.fromJson(
        json['videos'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$ConfigAutoBlacklistToJson(
  ConfigAutoBlacklist instance,
) => <String, dynamic>{'videos': instance.videos};

ConfigVideosBlacklist _$ConfigVideosBlacklistFromJson(
  Map<String, dynamic> json,
) => ConfigVideosBlacklist(
  ofUsers: ConfigOfUsers.fromJson(json['ofUsers'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ConfigVideosBlacklistToJson(
  ConfigVideosBlacklist instance,
) => <String, dynamic>{'ofUsers': instance.ofUsers};

ConfigOfUsers _$ConfigOfUsersFromJson(Map<String, dynamic> json) =>
    ConfigOfUsers(enabled: json['enabled'] as bool);

Map<String, dynamic> _$ConfigOfUsersToJson(ConfigOfUsers instance) =>
    <String, dynamic>{'enabled': instance.enabled};

ConfigAvatar _$ConfigAvatarFromJson(Map<String, dynamic> json) => ConfigAvatar(
  file: ConfigFile.fromJson(json['file'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ConfigAvatarToJson(ConfigAvatar instance) =>
    <String, dynamic>{'file': instance.file};

ConfigFile _$ConfigFileFromJson(Map<String, dynamic> json) => ConfigFile(
  size: ConfigFileSize.fromJson(json['size'] as Map<String, dynamic>),
  extensions: (json['extensions'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$ConfigFileToJson(ConfigFile instance) =>
    <String, dynamic>{'size': instance.size, 'extensions': instance.extensions};

ConfigFileSize _$ConfigFileSizeFromJson(Map<String, dynamic> json) =>
    ConfigFileSize(max: (json['max'] as num).toInt());

Map<String, dynamic> _$ConfigFileSizeToJson(ConfigFileSize instance) =>
    <String, dynamic>{'max': instance.max};

ConfigBanner _$ConfigBannerFromJson(Map<String, dynamic> json) => ConfigBanner(
  file: ConfigFile.fromJson(json['file'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ConfigBannerToJson(ConfigBanner instance) =>
    <String, dynamic>{'file': instance.file};

ConfigTrending _$ConfigTrendingFromJson(Map<String, dynamic> json) =>
    ConfigTrending(
      videos: ConfigTrendingVideos.fromJson(
        json['videos'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$ConfigTrendingToJson(ConfigTrending instance) =>
    <String, dynamic>{'videos': instance.videos};

ConfigTrendingVideos _$ConfigTrendingVideosFromJson(
  Map<String, dynamic> json,
) => ConfigTrendingVideos(
  intervalDays: (json['intervalDays'] as num).toInt(),
  algorithms: ConfigAlgorithms.fromJson(
    json['algorithms'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$ConfigTrendingVideosToJson(
  ConfigTrendingVideos instance,
) => <String, dynamic>{
  'intervalDays': instance.intervalDays,
  'algorithms': instance.algorithms,
};

ConfigAlgorithms _$ConfigAlgorithmsFromJson(Map<String, dynamic> json) =>
    ConfigAlgorithms(
      enabled: (json['enabled'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      defaultAlgorithm: json['defaultAlgorithm'] as String,
    );

Map<String, dynamic> _$ConfigAlgorithmsToJson(ConfigAlgorithms instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'defaultAlgorithm': instance.defaultAlgorithm,
    };

ConfigTracker _$ConfigTrackerFromJson(Map<String, dynamic> json) =>
    ConfigTracker(enabled: json['enabled'] as bool);

Map<String, dynamic> _$ConfigTrackerToJson(ConfigTracker instance) =>
    <String, dynamic>{'enabled': instance.enabled};

ConfigBroadcastMessage _$ConfigBroadcastMessageFromJson(
  Map<String, dynamic> json,
) => ConfigBroadcastMessage(
  enabled: json['enabled'] as bool,
  message: json['message'] as String,
  level: json['level'] as String,
  dismissable: json['dismissable'] as bool,
);

Map<String, dynamic> _$ConfigBroadcastMessageToJson(
  ConfigBroadcastMessage instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'message': instance.message,
  'level': instance.level,
  'dismissable': instance.dismissable,
};

ConfigViews _$ConfigViewsFromJson(Map<String, dynamic> json) => ConfigViews(
  videos: ConfigVideoViews.fromJson(json['videos'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ConfigViewsToJson(ConfigViews instance) =>
    <String, dynamic>{'videos': instance.videos};

ConfigVideoViews _$ConfigVideoViewsFromJson(Map<String, dynamic> json) =>
    ConfigVideoViews(
      watchingInterval: ConfigWatchingInterval.fromJson(
        json['watchingInterval'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$ConfigVideoViewsToJson(ConfigVideoViews instance) =>
    <String, dynamic>{'watchingInterval': instance.watchingInterval};

ConfigWatchingInterval _$ConfigWatchingIntervalFromJson(
  Map<String, dynamic> json,
) => ConfigWatchingInterval(
  anonymous: (json['anonymous'] as num).toInt(),
  users: (json['users'] as num).toInt(),
);

Map<String, dynamic> _$ConfigWatchingIntervalToJson(
  ConfigWatchingInterval instance,
) => <String, dynamic>{
  'anonymous': instance.anonymous,
  'users': instance.users,
};

ConfigPlugin _$ConfigPluginFromJson(Map<String, dynamic> json) => ConfigPlugin(
  registered: (json['registered'] as List<dynamic>)
      .map((e) => ServerConfigPlugin.fromJson(e as Map<String, dynamic>))
      .toList(),
  registeredExternalAuths: (json['registeredExternalAuths'] as List<dynamic>)
      .map(
        (e) => RegisteredExternalAuthConfig.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  registeredIdAndPassAuths: (json['registeredIdAndPassAuths'] as List<dynamic>)
      .map(
        (e) =>
            RegisteredIdAndPassAuthConfig.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$ConfigPluginToJson(ConfigPlugin instance) =>
    <String, dynamic>{
      'registered': instance.registered,
      'registeredExternalAuths': instance.registeredExternalAuths,
      'registeredIdAndPassAuths': instance.registeredIdAndPassAuths,
    };

ServerConfigPlugin _$ServerConfigPluginFromJson(Map<String, dynamic> json) =>
    ServerConfigPlugin(
      name: json['name'] as String,
      npmName: json['npmName'] as String,
      version: json['version'] as String,
      description: json['description'] as String,
      clientScripts: (json['clientScripts'] as Map<String, dynamic>).map(
        (k, e) =>
            MapEntry(k, ClientScriptJSON.fromJson(e as Map<String, dynamic>)),
      ),
    );

Map<String, dynamic> _$ServerConfigPluginToJson(ServerConfigPlugin instance) =>
    <String, dynamic>{
      'name': instance.name,
      'npmName': instance.npmName,
      'version': instance.version,
      'description': instance.description,
      'clientScripts': instance.clientScripts,
    };

ClientScriptJSON _$ClientScriptJSONFromJson(Map<String, dynamic> json) =>
    ClientScriptJSON(
      script: json['script'] as String,
      scopes: (json['scopes'] as List<dynamic>)
          .map((e) => $enumDecode(_$PluginClientScopeEnumMap, e))
          .toList(),
    );

Map<String, dynamic> _$ClientScriptJSONToJson(
  ClientScriptJSON instance,
) => <String, dynamic>{
  'script': instance.script,
  'scopes': instance.scopes.map((e) => _$PluginClientScopeEnumMap[e]!).toList(),
};

const _$PluginClientScopeEnumMap = {
  PluginClientScope.common: 'common',
  PluginClientScope.videoWatch: 'video-watch',
  PluginClientScope.search: 'search',
  PluginClientScope.signup: 'signup',
  PluginClientScope.login: 'login',
  PluginClientScope.embed: 'embed',
  PluginClientScope.videoEdit: 'video-edit',
  PluginClientScope.adminPlugin: 'admin-plugin',
  PluginClientScope.myLibrary: 'my-library',
  PluginClientScope.videoChannel: 'video-channel',
  PluginClientScope.myAccount: 'my-account',
  PluginClientScope.adminUsers: 'admin-users',
  PluginClientScope.adminComments: 'admin-comments',
  PluginClientScope.moderation: 'moderation',
};

RegisteredExternalAuthConfig _$RegisteredExternalAuthConfigFromJson(
  Map<String, dynamic> json,
) => RegisteredExternalAuthConfig(
  npmName: json['npmName'] as String,
  name: json['name'] as String,
  version: json['version'] as String,
  authName: json['authName'] as String,
  authDisplayName: json['authDisplayName'] as String,
);

Map<String, dynamic> _$RegisteredExternalAuthConfigToJson(
  RegisteredExternalAuthConfig instance,
) => <String, dynamic>{
  'npmName': instance.npmName,
  'name': instance.name,
  'version': instance.version,
  'authName': instance.authName,
  'authDisplayName': instance.authDisplayName,
};

RegisteredIdAndPassAuthConfig _$RegisteredIdAndPassAuthConfigFromJson(
  Map<String, dynamic> json,
) => RegisteredIdAndPassAuthConfig(
  npmName: json['npmName'] as String,
  name: json['name'] as String,
  version: json['version'] as String,
  authName: json['authName'] as String,
  weight: (json['weight'] as num).toInt(),
);

Map<String, dynamic> _$RegisteredIdAndPassAuthConfigToJson(
  RegisteredIdAndPassAuthConfig instance,
) => <String, dynamic>{
  'npmName': instance.npmName,
  'name': instance.name,
  'version': instance.version,
  'authName': instance.authName,
  'weight': instance.weight,
};
