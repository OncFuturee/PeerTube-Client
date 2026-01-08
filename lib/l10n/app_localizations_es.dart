// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get abkhazian => 'Abkhazian';

  @override
  String get about => 'About';

  @override
  String aboutInstanceName(String instanceName) {
    return 'About $instanceName';
  }

  @override
  String get aboutPeertube => 'About PeerTube';

  @override
  String get accessAccountSettings => 'Access account settings';

  @override
  String get accountAlreadyLoggedIn =>
      'This account is already logged in on this device.';

  @override
  String get accountFederatedFromThisPlatform =>
      'Account federated from this platform:';

  @override
  String get accountManagement => 'Account management';

  @override
  String get accountsDescription =>
      'You can also connect to your platform. Connected accounts allow you to synchronise with other devices and the web, ensuring consistent access to your content. What\'s more, you can connect to a platform and benefit from other features, such as subscription management and the ability to leave comments.';

  @override
  String get activeAccount => 'Active account';

  @override
  String get activePlatform => 'Active platform';

  @override
  String get activism => 'Activism';

  @override
  String get add => 'Add';

  @override
  String get addACaption => 'Add a caption';

  @override
  String get addAChapter => 'Add a chapter';

  @override
  String get addAnAccount => 'Add an account';

  @override
  String get addAnotherPlatform => 'Add another platform';

  @override
  String get addAPlatform => 'Add a platform';

  @override
  String get addAPlatformWithItsUrl => 'Add a platform with its URL';

  @override
  String get addComment => 'Add comment...';

  @override
  String get addEditor => 'Add editor';

  @override
  String get advancedSettings => 'Advanced Settings';

  @override
  String get afar => 'Afar';

  @override
  String get afrikaans => 'Afrikaans';

  @override
  String get akan => 'Akan';

  @override
  String get albanian => 'Albanian';

  @override
  String allowedExtensions(String authorizedExtensions) {
    return 'Allowed extensions: $authorizedExtensions';
  }

  @override
  String get americanSignLanguage => 'American Sign Language';

  @override
  String get amharic => 'Amharic';

  @override
  String anEmailHasBeenSent(String email) {
    return 'An email has been sent to $email with instructions to reset your password.';
  }

  @override
  String get animals => 'Animals';

  @override
  String get apply => 'Apply';

  @override
  String get arabic => 'Arabic';

  @override
  String get aragonese => 'Aragonese';

  @override
  String get armenian => 'Armenian';

  @override
  String get art => 'Art';

  @override
  String get assamese => 'Assamese';

  @override
  String get audioOnly => 'Audio only';

  @override
  String get austrianSignLanguage => 'Austrian Sign Language';

  @override
  String get auto => 'Auto';

  @override
  String get automaticallyPlayVideos => 'Automatically play videos';

  @override
  String get automaticallyPlayVideosDescription =>
      'When on a video page, directly start playing the video.';

  @override
  String get autoPlayVideoSettingUpdated => 'Auto play video setting updated';

  @override
  String get avaric => 'Avaric';

  @override
  String get avatar => 'Avatar';

  @override
  String get avatarDeleted => 'Avatar deleted';

  @override
  String get avatarUploadedSuccessfully => 'Avatar uploaded successfully!';

  @override
  String get aymara => 'Aymara';

  @override
  String get azerbaijani => 'Azerbaijani';

  @override
  String get back => 'Back';

  @override
  String get backToExplore => 'Back to Explore';

  @override
  String get bambara => 'Bambara';

  @override
  String get banner => 'Banner';

  @override
  String get bannerUploadedSuccessfully => 'Banner uploaded successfully';

  @override
  String get bashkir => 'Bashkir';

  @override
  String get basque => 'Basque';

  @override
  String get belarusian => 'Belarusian';

  @override
  String get bengali => 'Bengali';

  @override
  String get bestMatch => 'Best Match';

  @override
  String get bislama => 'Bislama';

  @override
  String get bookmarkedPlatforms => 'Bookmarked platforms';

  @override
  String get bosnian => 'Bosnian';

  @override
  String get brazilianSignLanguage => 'Brazilian Sign Language';

  @override
  String get breaksServerRules => 'Breaks server rules';

  @override
  String get breaksServerRulesDescription =>
      'Anything not included in the above that breaks the terms of service, code of conduct, or general rules in place on the server.';

  @override
  String get breton => 'Breton';

  @override
  String get brightness => 'Brightness';

  @override
  String get britishSignLanguage => 'British Sign Language';

  @override
  String get bulgarian => 'Bulgarian';

  @override
  String get burmese => 'Burmese';

  @override
  String get cancel => 'Cancel';

  @override
  String get cancelUpload => 'Cancel upload';

  @override
  String get cancelUploadDescription =>
      'This will stop the upload and delete all progress.';

  @override
  String get cannotSetPublicOrUnlistedAPlaylistThatIsNotAssignedToAChannel =>
      'Cannot set \"public\" or \"unlisted\" a playlist that is not assigned to a channel.';

  @override
  String get captionReportDescription =>
      'The above can only be seen in captions (please describe which).';

  @override
  String get captions => 'Captions';

  @override
  String captionsCount(int captionsLength) {
    return '$captionsLength captions';
  }

  @override
  String get catalan => 'Catalan';

  @override
  String get categories => 'Categories';

  @override
  String get chamorro => 'Chamorro';

  @override
  String get changeEmail => 'Change email';

  @override
  String get changeOwnership => 'Change ownership';

  @override
  String get changePassword => 'Change password';

  @override
  String get channelCreatedSuccessfully => 'Channel created successfully';

  @override
  String channelDeletionDescription(String videochannelName) {
    return 'It will delete videos uploaded in this channel, and you will not be able to create another channel or account with the same name ($videochannelName)!';
  }

  @override
  String channelDeletionHint(String channelName) {
    return 'Please type the name of the video channel ($channelName) to confirm';
  }

  @override
  String get channelName => 'Channel name';

  @override
  String channelNameAlreadyExistsOnThisPlatform(String name) {
    return 'Channel name \"$name\" already exists on this platform.';
  }

  @override
  String get channels => 'Channels';

  @override
  String chapterDeletionDescription(String chapterTitle) {
    return 'Do you really want to delete the chapter \"$chapterTitle\"?';
  }

  @override
  String get chapters => 'Chapters';

  @override
  String chaptersCount(int chaptersLength) {
    return '$chaptersLength chapters';
  }

  @override
  String get chechen => 'Chechen';

  @override
  String get chinese => 'Chinese';

  @override
  String get chineseSignLanguage => 'Chinese Sign Language';

  @override
  String get chooseAFile => 'Choose a file';

  @override
  String get chooseFromGallery => 'Choose from gallery';

  @override
  String get chuvash => 'Chuvash';

  @override
  String get close => 'Close';

  @override
  String get closeVideo => 'Close video';

  @override
  String get comedy => 'Comedy';

  @override
  String get comment => 'Comment';

  @override
  String get comments => 'Comments';

  @override
  String get confirm => 'Confirm';

  @override
  String get confirmation => 'Confirmation';

  @override
  String confirmDeleteCaption(String languagename) {
    return 'Are you sure you want to delete the caption \'$languagename\'';
  }

  @override
  String get confirmNewPassword => 'Confirm new password';

  @override
  String get connect => 'Connect';

  @override
  String get connectedAccountDescriptionAppbarDialog =>
      'Want to subscribe to a channel? Access your history from your computer? Create an account on the PeerTube platform of your choice!';

  @override
  String get connectionSettings => 'Connection settings';

  @override
  String get content => 'Content';

  @override
  String get contentLanguages => 'Content languages';

  @override
  String get contentLanguagesDescription =>
      'Only display videos in the following languages/subtitles';

  @override
  String get contentSettings => 'Content settings';

  @override
  String get copyright => 'Copyright';

  @override
  String get copyrightDescription =>
      'Infringes your copyright wrt. the regional laws with which the server must comply.';

  @override
  String get cornish => 'Cornish';

  @override
  String get corsican => 'Corsican';

  @override
  String get create => 'Create';

  @override
  String get createAPlaylist => 'Create a playlist';

  @override
  String get createChannel => 'Create channel';

  @override
  String get createVideosLocalAccountMessage =>
      'To create videos on PeerTube, you need to connect to a platform.';

  @override
  String get creator => 'Creator';

  @override
  String get cree => 'Cree';

  @override
  String get croatian => 'Croatian';

  @override
  String get currentEditors => 'Current editors';

  @override
  String get currentFile => 'Current file';

  @override
  String get currentLives => 'Current lives';

  @override
  String get currentPassword => 'Current password';

  @override
  String get czech => 'Czech';

  @override
  String get czechSignLanguage => 'Czech Sign Language';

  @override
  String get danish => 'Danish';

  @override
  String get danishSignLanguage => 'Danish Sign Language';

  @override
  String get darkTheme => 'Dark';

  @override
  String daysAgo(int number) {
    return '$number days ago';
  }

  @override
  String get defaultPath => 'Default path';

  @override
  String get defineMyInterests => 'Define my interests';

  @override
  String get delete => 'Delete';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAll => 'Delete all?';

  @override
  String get deleteAllConfirmation =>
      'Do you really want to delete all the elements?';

  @override
  String get deleted => 'Deleted';

  @override
  String deleteElement(String elementName) {
    return 'Delete $elementName?';
  }

  @override
  String get deleteElementConfirmation =>
      'Do you really want to remove this element?';

  @override
  String get deleteFromDownloads => 'Delete from downloads';

  @override
  String get deleteFromHistory => 'Delete from history';

  @override
  String get deletePlaylist => 'Delete playlist';

  @override
  String get deletePlaylistConfirmation =>
      'Do you really want to delete this playlist?';

  @override
  String get deleteTheChannel => 'Delete the channel';

  @override
  String get deleteTheVideo => 'Delete the video';

  @override
  String get deleteThisAccount => 'Delete this account';

  @override
  String get deleteVideoConfirmation =>
      'Are you sure you want to delete this video? This action cannot be undone.';

  @override
  String get description => 'Description';

  @override
  String get descriptionIsRequired => 'Description is required';

  @override
  String get deselectAll => 'Deselect All';

  @override
  String get dhivehi => 'Dhivehi';

  @override
  String get disableClosedCaptions => 'Disable closed captions';

  @override
  String get discoverContent => 'Discover content';

  @override
  String get discoverPlatforms => 'discover platforms';

  @override
  String get display => 'Display';

  @override
  String get displayName => 'Display Name';

  @override
  String get displayOnly => 'Display only:';

  @override
  String get done => 'Done';

  @override
  String get downloadFailed => 'Download failed';

  @override
  String downloadHasCompletedSuccessfully(String videoName) {
    return 'The download of \"$videoName\" has completed successfully.';
  }

  @override
  String get downloading => 'Downloading...';

  @override
  String downloadingWithProgress(String progress) {
    return 'Downloading... $progress%';
  }

  @override
  String get downloadIsNotEnabledForThisVideo =>
      'Download is not enabled for this video.';

  @override
  String get downloadPath => 'Download path';

  @override
  String get downloads => 'Downloads';

  @override
  String get downloadSettings => 'Download settings';

  @override
  String get downloadTheVideo => 'Download the video';

  @override
  String get doYouReallyWantToDeleteThisComment =>
      'Do you really want to delete this comment?';

  @override
  String get duration => 'Duration';

  @override
  String get dutch => 'Dutch';

  @override
  String get dzongkha => 'Dzongkha';

  @override
  String get edit => 'Edit';

  @override
  String get editChapter => 'Edit chapter';

  @override
  String get editors => 'Editors';

  @override
  String get editorsCan => 'Editors can:';

  @override
  String editTitle(String title) {
    return 'Edit $title';
  }

  @override
  String get education => 'Education';

  @override
  String get email => 'Email';

  @override
  String emailIsAwaitingEmailVerification(String email) {
    return '$email is awaiting email verification';
  }

  @override
  String get emailUpdatedSuccessfully =>
      'Email updated successfully: Please check your emails to verify your new email.';

  @override
  String get enableClosedCaptions => 'Enable closed captions';

  @override
  String get endOfPlaylist => 'End of playlist';

  @override
  String get english => 'English';

  @override
  String get enterADescriptionAboutYourself =>
      'Enter a description about yourself';

  @override
  String get enterAUrl =>
      'Enter a host or a URL (e.g. peertube.example.com or https://peertube.example.com)';

  @override
  String get enterFullScreen => 'Enter full screen';

  @override
  String get entertainment => 'Entertainment';

  @override
  String get enterYourCurrentPassword => 'Enter your current password';

  @override
  String get enterYourDisplayName => 'Enter your display name';

  @override
  String get enterYourNewEmail => 'Enter your new email';

  @override
  String get enterYourNewPassword => 'Enter your new password';

  @override
  String entitynameFederatedFromThisPlatform(String entityname) {
    return '$entityname federated from this platform:';
  }

  @override
  String error(String errorContent) {
    return 'Error';
  }

  @override
  String errorCommentNotPublished(String error) {
    return 'Error. The comment has not been published: $error';
  }

  @override
  String errorCommentNotRemoved(String error) {
    return 'Error. The comment has not been removed: $error';
  }

  @override
  String get errorWhileLoadingPlaylist => 'Error while loading playlist.';

  @override
  String get errorWord => 'Error';

  @override
  String get esperanto => 'Esperanto';

  @override
  String get estonian => 'Estonian';

  @override
  String get ewe => 'Ewe';

  @override
  String get exampleMyChannel => 'Example: my_channel';

  @override
  String exceededDailyQuotaMessage(String filesize, String storageRemaining) {
    return 'This file is $filesize but you only have $storageRemaining remaining today.';
  }

  @override
  String exceededQuotaMessage(String filesize, String storageRemaining) {
    return 'This file is $filesize but you only have $storageRemaining remaining.';
  }

  @override
  String get exitFullScreen => 'Exit full screen';

  @override
  String get explore => 'Explore';

  @override
  String get explorePeertube => 'Explore PeerTube';

  @override
  String failedToCaptureImage(String error) {
    return 'Failed to capture image: $error';
  }

  @override
  String failedToPickImage(String error) {
    return 'Failed to pick image: $error';
  }

  @override
  String get failedToSubscribe => 'Failed to subscribe. Please try again.';

  @override
  String get failedToUnsubscribe => 'Failed to unsubscribe. Please try again.';

  @override
  String get failedToUpdateAutoPlayVideoSetting =>
      'Failed to update auto play video setting';

  @override
  String failedToUploadAvatar(String error) {
    return 'Failed to upload avatar: $error';
  }

  @override
  String failedToUploadBanner(String error) {
    return 'Failed to upload banner: $error';
  }

  @override
  String get faroese => 'Faroese';

  @override
  String get favoriteAccount => 'Favorite account';

  @override
  String get favoriteAccountDescription =>
      'The Favorite account is the one that opens by default when you launch the application.';

  @override
  String get featuresFoundOnThisPlatform => 'Features found on this platform';

  @override
  String get featureUnavailable => 'Feature unavailable';

  @override
  String federationInformationDescription(
    String entityname,
    String instanceName1,
    String instanceName2,
  ) {
    return 'This $entityname is federated from another platform ($instanceName1 within the PeerTube network. Its content is shared across the federated platforms, making it accessible on the current instance, $instanceName2, while respecting the principles of decentralisation.';
  }

  @override
  String get federationInformationTitle => 'Federation information';

  @override
  String get fewestLikes => 'Fewest Likes';

  @override
  String get fewestViews => 'Fewest Views';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get fijian => 'Fijian';

  @override
  String fileIsTooLarge(double size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'File is too large : max size is $sizeString KB';
  }

  @override
  String fileTooLarge(String fileSize) {
    return 'File too large: $fileSize.';
  }

  @override
  String get films => 'Films';

  @override
  String get filterByMyInterests => 'Filter by \"my interests\"';

  @override
  String filterByMyInterestsWithCount(int count) {
    return 'Filter by my interests ($count)';
  }

  @override
  String get findNewVideos => 'Find new videos';

  @override
  String get finnish => 'Finnish';

  @override
  String get finnishSignLanguage => 'Finnish Sign Language';

  @override
  String get food => 'Food';

  @override
  String get forgotMyPassword => 'I\'ve forgotten my password';

  @override
  String get forgotYourPassword => 'Forgot your password';

  @override
  String get forgotYourPasswordDescription =>
      'Enter your email address and we will send you a link to reset your password.';

  @override
  String get french => 'French';

  @override
  String get frenchSignLanguage => 'French Sign Language';

  @override
  String get fulah => 'Fulah';

  @override
  String get galician => 'Galician';

  @override
  String get gaming => 'Gaming';

  @override
  String get ganda => 'Ganda';

  @override
  String get georgian => 'Georgian';

  @override
  String get german => 'German';

  @override
  String get germanSignLanguage => 'German Sign Language';

  @override
  String get giveMyOpinion => 'I give my opinion about the application';

  @override
  String get goLive => 'Go live';

  @override
  String get goToThisPlatform => 'Go to this platform';

  @override
  String get greek => 'Greek';

  @override
  String get guadeloupeanCreoleFrench => 'Guadeloupean Creole French';

  @override
  String get guarani => 'Guarani';

  @override
  String get gujarati => 'Gujarati';

  @override
  String get h1080p => '1080p';

  @override
  String get h1440p => '1440p';

  @override
  String get h144p => '144p';

  @override
  String get h240p => '240p';

  @override
  String get h360p => '360p';

  @override
  String get h480p => '480p';

  @override
  String get h4k => '4k';

  @override
  String get h720p => '720p';

  @override
  String get haitian => 'Haitian';

  @override
  String get hatefulOrAbusive => 'Hateful or abusive';

  @override
  String get hatefulOrAbusiveDescription =>
      'Contains abusive, racist or sexist language or iconography.';

  @override
  String get hausa => 'Hausa';

  @override
  String get hebrew => 'Hebrew';

  @override
  String get helperTextLogin => 'Or e-mail address. Example: mail@exemple.fr';

  @override
  String get herero => 'Herero';

  @override
  String get hide => 'Hide';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get hindi => 'Hindi';

  @override
  String get hiriMotu => 'Hiri Motu';

  @override
  String get history => 'History';

  @override
  String get hottest => 'Hottest';

  @override
  String hoursAgo(int number) {
    return '$number hours ago';
  }

  @override
  String get howTo => 'How To';

  @override
  String get hungarian => 'Hungarian';

  @override
  String get icelandic => 'Icelandic';

  @override
  String get igbo => 'Igbo';

  @override
  String get iKnowWhereToGo => 'I know where to go';

  @override
  String get illustrationOfDifferentPeertubePlatforms =>
      'Illustration of different peertube platforms';

  @override
  String get imageDeletedSuccessfully => 'Image deleted successfully';

  @override
  String get imageDeletionFailed => 'Image deletion failed';

  @override
  String get images => 'Images';

  @override
  String get importFromUrl => 'Import from URL';

  @override
  String get incorrectUsernameOrPassword => 'Incorrect username or password.';

  @override
  String get indexUsedToDisplayTheListOfPeertubePlatforms =>
      'Index used to display the list of PeerTube platforms.';

  @override
  String get indonesian => 'Indonesian';

  @override
  String get infiniteScrollingDescription1 =>
      'Some apps use infinite scrolling to keep you on the screen longer. ';

  @override
  String get infiniteScrollingDescription2 =>
      'We have replaced this “dark pattern” (“tricky interface”) with clear pagination. This makes the number of videos already displayed more visible. It helps you stop using the app if you prefer to do something else instead.';

  @override
  String get infiniteScrollingTitle => 'PeerTube respects your attention';

  @override
  String get informations => 'Informations';

  @override
  String get inuktitut => 'Inuktitut';

  @override
  String get inupiaq => 'Inupiaq';

  @override
  String get invalidFormatVideoChannelName =>
      'Name should be lowercase alphanumeric; dots and underscores are allowed.';

  @override
  String get irish => 'Irish';

  @override
  String get italian => 'Italian';

  @override
  String get japanese => 'Japanese';

  @override
  String get japaneseSignLanguage => 'Japanese Sign Language';

  @override
  String get javanese => 'Javanese';

  @override
  String get justNow => 'just now';

  @override
  String get kabyle => 'Kabyle';

  @override
  String get kalaallisut => 'Kalaallisut';

  @override
  String get kannada => 'Kannada';

  @override
  String get kanuri => 'Kanuri';

  @override
  String get kashmiri => 'Kashmiri';

  @override
  String get kazakh => 'Kazakh';

  @override
  String get keepControlOverYourVideos => 'Keep control over your videos';

  @override
  String get khmer => 'Khmer';

  @override
  String get kids => 'Kids';

  @override
  String get kikuyu => 'Kikuyu';

  @override
  String get kinyarwanda => 'Kinyarwanda';

  @override
  String get kirghiz => 'Kirghiz';

  @override
  String get klingon => 'Klingon';

  @override
  String get komi => 'Komi';

  @override
  String get kongo => 'Kongo';

  @override
  String get korean => 'Korean';

  @override
  String get kotava => 'Kotava';

  @override
  String get kuanyama => 'Kuanyama';

  @override
  String get kurdish => 'Kurdish';

  @override
  String get language => 'English';

  @override
  String get languageOfTheApp => 'Language of the app';

  @override
  String get languagesSettings => 'Languages settings';

  @override
  String get lao => 'Lao';

  @override
  String get lastChannelDeletionError =>
      'It is not possible to delete your last channel.';

  @override
  String get latin => 'Latin';

  @override
  String get latvian => 'Latvian';

  @override
  String get leastRecent => 'Least Recent';

  @override
  String get leastRelevant => 'Least Relevant';

  @override
  String get library => 'Library';

  @override
  String get lightTheme => 'Light';

  @override
  String get limburgan => 'Limburgan';

  @override
  String get lingala => 'Lingala';

  @override
  String linkedToAccountAccountName(String accountName) {
    return 'Linked to account : $accountName';
  }

  @override
  String linkedToThePlatform(String platformHost) {
    return 'Linked to the $platformHost platform';
  }

  @override
  String get linkedToThisDevice => 'Linked to this device';

  @override
  String get lithuanian => 'Lithuanian';

  @override
  String get live => 'Live';

  @override
  String get liveVideos => 'Live videos';

  @override
  String get localAccount => 'Local account';

  @override
  String get localAccountDescription =>
      'By default, a local account is created for you, which stores data only on your phone. This local account allows you to discover content and gives you access to features such as viewing history and the Watch Later playlist.';

  @override
  String get localAccountShortDescription =>
      'Your local account lets you manage your history and your ‘watch later’ playlist from your phone.';

  @override
  String get localVideos => 'Local videos';

  @override
  String get login => 'Login';

  @override
  String get loginFailedPleaseCheckYourCredentialsAndTryAgain =>
      'Login failed. Please check your credentials and try again.';

  @override
  String get loginInProgress => 'Login in progress...';

  @override
  String get loginRequired => 'Login required';

  @override
  String get logInToAPlatform => 'Log in to a platform';

  @override
  String loginToPlatformName(String platformName) {
    return 'Login to $platformName';
  }

  @override
  String get logOut => 'Log out';

  @override
  String get lojban => 'Lojban';

  @override
  String get longestDuration => 'Longest Duration';

  @override
  String get lubaKatanga => 'Luba-Katanga';

  @override
  String get luxembourgish => 'Luxembourgish';

  @override
  String get macedonian => 'Macedonian';

  @override
  String get malagasy => 'Malagasy';

  @override
  String get malayalam => 'Malayalam';

  @override
  String get malaymacrolanguage => 'Malay (macrolanguage)';

  @override
  String get maltese => 'Maltese';

  @override
  String get manage => 'Manage';

  @override
  String get manageAccounts => 'Manage accounts';

  @override
  String get manageChannel => 'Manage channel';

  @override
  String get manageTheChannel => 'Manage the channel';

  @override
  String get manageTwoFactorAuthentication =>
      'Manage two-factor authentication';

  @override
  String get manx => 'Manx';

  @override
  String get maori => 'Maori';

  @override
  String get marathi => 'Marathi';

  @override
  String get marshallese => 'Marshallese';

  @override
  String maximumAllowedSize(String maxSize) {
    return 'Maximum allowed size: $maxSize';
  }

  @override
  String get mfaToken => 'Two factor authentication token';

  @override
  String get mfaTokenDescription =>
      'Enter the two-factor code generated by your phone app';

  @override
  String minAgo(int number) {
    return '$number min ago';
  }

  @override
  String get mongolian => 'Mongolian';

  @override
  String monthsAgo(int number) {
    return '$number months ago';
  }

  @override
  String get moreFilters => 'More filters';

  @override
  String get mostLikes => 'Most Likes';

  @override
  String get mostRecent => 'Most Recent';

  @override
  String get mostViews => 'Most Views';

  @override
  String get music => 'Music';

  @override
  String get myAccount => 'My account';

  @override
  String get myAccounts => 'My accounts';

  @override
  String get myChannels => 'My channels';

  @override
  String get myInterests => 'My interests';

  @override
  String get myOtherPlatforms => 'My other platforms';

  @override
  String get myPlatforms => 'My platforms';

  @override
  String get myPlaylists => 'My playlists';

  @override
  String get mySubscriptions => 'My subscriptions';

  @override
  String get myVideos => 'My videos';

  @override
  String get name => 'Name';

  @override
  String get nameAZ => 'Name (A-Z)';

  @override
  String get nameDoesNotMatch => 'The name does not match.';

  @override
  String get nameZA => 'Name (Z-A)';

  @override
  String get nauru => 'Nauru';

  @override
  String get navajo => 'Navajo';

  @override
  String get navigateToAccount => 'Navigate to account';

  @override
  String get navigateToChannel => 'Navigate to channel';

  @override
  String get ndonga => 'Ndonga';

  @override
  String get nepalimacrolanguage => 'Nepali (macrolanguage)';

  @override
  String get newEmail => 'New email';

  @override
  String get newest => 'Newest';

  @override
  String get newPassword => 'New password';

  @override
  String get newPasswordsDoNotCorrespond =>
      'The new password and the confirmed password do not correspond.';

  @override
  String get newPlaylist => 'New playlist';

  @override
  String get newsPolitics => 'News & Politics';

  @override
  String get newVideo => 'New video';

  @override
  String get newVideoChannel => 'New video channel';

  @override
  String get next => 'Next';

  @override
  String nextInPlaylist(String element) {
    return 'Next: $element';
  }

  @override
  String get noBannerSet => 'No banner set';

  @override
  String get noCaptionAdded => 'No caption added';

  @override
  String get noChaptersAdded => 'No chapters added';

  @override
  String get noComments => 'No comments.';

  @override
  String get noDataAvailable => 'No data available.';

  @override
  String get noEditorsAtTheMoment => 'No editors at the moment';

  @override
  String get noFileFound => 'No file found';

  @override
  String get noInterestsDescription =>
      'Please select at least one interest in the settings.';

  @override
  String get noInterestsTitle => 'No interests have been set yet';

  @override
  String get noInternetConnection => 'No internet connection';

  @override
  String get nolinguisticcontent => 'No linguistic content';

  @override
  String get noneChannel => 'None';

  @override
  String get noPlatformSelected => 'No platform selected';

  @override
  String get noPlatformsFound => 'No platforms found';

  @override
  String get noResult => 'No result.';

  @override
  String get normal => 'Normal';

  @override
  String get northernSami => 'Northern Sami';

  @override
  String get northNdebele => 'North Ndebele';

  @override
  String get norwegian => 'Norwegian';

  @override
  String get norwegianBokmal => 'Norwegian Bokmål';

  @override
  String get norwegianNynorsk => 'Norwegian Nynorsk';

  @override
  String get notNow => 'Not now';

  @override
  String get notSet => 'Not set';

  @override
  String get noUploadLimits => 'No upload limits.';

  @override
  String get noUserFound => 'No user found';

  @override
  String get noVideoSelected => 'No video selected';

  @override
  String get noVideosHaveBeenUploadedYet => 'No videos have been uploaded yet.';

  @override
  String get noVideosInHistoryYet => 'No videos in history yet';

  @override
  String get noVideosInWatchLaterPlaylist =>
      'No videos in Watch Later playlist';

  @override
  String get nyanja => 'Nyanja';

  @override
  String get occitan => 'Occitan';

  @override
  String get off => 'Off';

  @override
  String get ojibwa => 'Ojibwa';

  @override
  String get oldest => 'Oldest';

  @override
  String onDate(String date) {
    return 'On $date';
  }

  @override
  String get oneDayAgo => '1 day ago';

  @override
  String get oneHourAgo => '1 hour ago';

  @override
  String get oneMonthAgo => '1 month ago';

  @override
  String get onePlaylist => '1 playlist';

  @override
  String get oneReply => '1 reply';

  @override
  String get oneWeekAgo => '1 week ago';

  @override
  String get oneYearAgo => '1 year ago';

  @override
  String onHostPlatform(String platformHost) {
    return 'On $platformHost platform';
  }

  @override
  String get onlineVideos => 'Online videos';

  @override
  String get onlyHttpsUrls => 'Only HTTPS URLs are allowed.';

  @override
  String onThePlatform(String instanceName) {
    return 'On the platform $instanceName';
  }

  @override
  String get oriyamacrolanguage => 'Oriya (macrolanguage)';

  @override
  String get oromo => 'Oromo';

  @override
  String get orSignInWith => 'Or sign in with';

  @override
  String get ossetian => 'Ossetian';

  @override
  String get owner => 'Owner';

  @override
  String get pakistanSignLanguage => 'Pakistan Sign Language';

  @override
  String get panjabi => 'Panjabi';

  @override
  String get password => 'Password';

  @override
  String get passwordUpdatedSuccessfully => 'Password updated successfully';

  @override
  String get pauseUpload => 'Pause upload';

  @override
  String get pauseVideo => 'Pause video';

  @override
  String get peertubeOnBoardingDescription =>
      'With PeerTube, you have chosen independence from the big tech! More than 1,700 independent video platforms await you.';

  @override
  String get peertubePlatforms => 'PeerTube platforms';

  @override
  String get people => 'People';

  @override
  String peopleCanFindYouUsingUsername(String username, String host) {
    return 'People can find you using @$username@$host';
  }

  @override
  String get persian => 'Persian';

  @override
  String get phoneSettings => 'Phone settings';

  @override
  String get pin => 'Pin';

  @override
  String get plateformsHistory => 'Platforms history';

  @override
  String get platformBanner => 'Platform banner';

  @override
  String platformDeletionConfirmation(String instanceName) {
    return 'Are you sure you want to remove $instanceName from your list of platforms? To access it again, you will have to search for it manually via the application.';
  }

  @override
  String get platformDoesNotAllowRemoteContent =>
      'Your platform does not allow you to watch content from other platforms.';

  @override
  String get platformHistory => 'Platform history';

  @override
  String get platformIndex => 'Platform index';

  @override
  String get platformIndexHost => 'Platform index host';

  @override
  String platformInstanceName(String platformName) {
    return 'Platform $platformName';
  }

  @override
  String platformIsNotResponding(String platformName) {
    return 'The platform $platformName is not responding, please try again later.';
  }

  @override
  String get platformKeepItInMyList => 'No, keep it in my list';

  @override
  String get platformRemove => 'Yes, remove the platform';

  @override
  String get platforms => 'Platforms';

  @override
  String get platformUrl => 'Platform host or URL';

  @override
  String get playAll => 'Play all';

  @override
  String get playbackSettings => 'Playback settings';

  @override
  String get playlists => 'Playlists';

  @override
  String get playlistThumbnail => 'Playlist thumbnail';

  @override
  String get playVideo => 'Play video';

  @override
  String get pleaseChooseAPlatform =>
      'Please choose a platform to access its home page.';

  @override
  String get pleaseContactYourPlatformAdministrator =>
      'Please contact your platform administrator for more information about the options available.';

  @override
  String get pleaseDescribeTheIssue => 'Please describe the issue...';

  @override
  String get pleaseEnterAUrl => 'Please enter a URL or a host';

  @override
  String get pleaseEnterYourPassword => 'Please enter your password.';

  @override
  String get pleaseEnterYourUsername => 'Please enter your username.';

  @override
  String get polish => 'Polish';

  @override
  String get portugueseBrazilian => 'Portuguese (Brazilian)';

  @override
  String get portuguesePortugal => 'Portuguese (Portugal)';

  @override
  String get presentation => 'Presentation';

  @override
  String get preview => 'Preview';

  @override
  String get privacy => 'Privacy';

  @override
  String get privacyBreachOrDoxxing => 'Privacy breach or doxxing';

  @override
  String get privacyBreachOrDoxxingDescription =>
      'Contains personal information that could be used to track, identify, contact or impersonate someone (e.g. name, address, phone number, email, or credit card details).';

  @override
  String get private => 'Private';

  @override
  String get profileSettings => 'Profile settings';

  @override
  String get public => 'Public';

  @override
  String get publish => 'Publish';

  @override
  String get publishVideosInThisChannel => '• Publish videos in this channel';

  @override
  String get pushto => 'Pushto';

  @override
  String get quechua => 'Quechua';

  @override
  String get quotaExceeded => 'Quota exceeded';

  @override
  String get recentlyAdded => 'Recently added';

  @override
  String get recordAVideo => 'Record a video';

  @override
  String redirection(String platformName) {
    return 'Accessing $platformName Platform';
  }

  @override
  String redirectionPlatform(String platformName) {
    return 'You will access the $platformName platform page and exit Explore.';
  }

  @override
  String get reEnterYourNewPassword => 'Re-enter your new password';

  @override
  String get refreshList => 'Refresh list';

  @override
  String get relevance => 'Relevance';

  @override
  String get removeAvatar => 'Remove avatar';

  @override
  String get removeBanner => 'Remove banner';

  @override
  String removeInstanceDialog(String instanceName) {
    return 'Are you sure you want to remove $instanceName from your list of platforms? It will still appear in your history.';
  }

  @override
  String get removeInstanceDialogCancel => 'Cancel and return to my list';

  @override
  String get removeInstanceDialogConfirm => 'Yes, remove the platform';

  @override
  String get removeInstanceDialogHeader => 'Confirmation';

  @override
  String get replace => 'Replace';

  @override
  String get report => 'Report';

  @override
  String get reportAComment => 'Report a comment';

  @override
  String get reportAnAccount => 'Report an account';

  @override
  String get reportAVideo => 'Report a video';

  @override
  String get reportBug => 'Report a bug';

  @override
  String reportVideo(String videoName) {
    return 'Report video \"$videoName\"';
  }

  @override
  String get reset => 'Reset';

  @override
  String get resetFilters => 'Reset filters';

  @override
  String get resumeUpload => 'Resume upload';

  @override
  String get retry => 'Retry';

  @override
  String get returnToHome => 'Return to Home';

  @override
  String get romanian => 'Romanian';

  @override
  String get romansh => 'Romansh';

  @override
  String get rundi => 'Rundi';

  @override
  String get runningPlatform => 'Running platform';

  @override
  String get russian => 'Russian';

  @override
  String get russianSignLanguage => 'Russian Sign Language';

  @override
  String get samoan => 'Samoan';

  @override
  String get sango => 'Sango';

  @override
  String get sardinian => 'Sardinian';

  @override
  String get saudiArabianSignLanguage => 'Saudi Arabian Sign Language';

  @override
  String get save => 'Save';

  @override
  String get saveProfile => 'Save profile';

  @override
  String get saveToPlaylist => 'Save to playlist';

  @override
  String get saveVideoTo => 'Save video to...';

  @override
  String saveVideoToPlaylistDisplayname(String playlistDisplayname) {
    return 'Save video to $playlistDisplayname';
  }

  @override
  String get scienceTechnology => 'Science & Technology';

  @override
  String get scottishGaelic => 'Scottish Gaelic';

  @override
  String get search => 'Search';

  @override
  String get searchForAnotherPlatform => 'Search for another platform';

  @override
  String get searchIndex => 'Search index';

  @override
  String get searchIndexHost => 'Search index host';

  @override
  String
  get searchIndexUsedToDisplayVideosInTheExploreSectionOfTheLocalAccount =>
      'Search index used to display videos in the Explore section of the local account.';

  @override
  String get searchLanguage => 'Search language';

  @override
  String get searchPeertubeContent => 'Search PeerTube content';

  @override
  String get searchPeertubePlatforms => 'Search PeerTube platforms';

  @override
  String get seeAll => 'See\nAll';

  @override
  String get selectAll => 'Select all';

  @override
  String get selectContentLanguages => 'Select content languages';

  @override
  String get selectDownloadDirectory => 'Select download directory';

  @override
  String get selectionOfPopularContent =>
      'Here\'s a selection of popular content.';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get selectPlaybackSpeed => 'Select playback speed';

  @override
  String get selectTheme => 'Select theme';

  @override
  String get sentryIsNotActivatedPleaseTryAgainLater =>
      'Sentry is not activated. Please try again later.';

  @override
  String get sepiaDefeated => 'Sepia defeated';

  @override
  String get sepiaPeertubeMascot => 'Sepia, PeerTube\'s mascot';

  @override
  String get sepiaPointing => 'Peertube\'s mascott, Sepia, pointing';

  @override
  String get sepiaTheCuttlefish => 'Sepia the cuttlefish';

  @override
  String get serbian => 'Serbian';

  @override
  String get serboCroatian => 'Serbo-Croatian';

  @override
  String get setAsFavoriteAccount => 'Set as favorite account';

  @override
  String get settings => 'Settings';

  @override
  String get setYourPreferences =>
      'Set your preferences to display content that suits your tastes!';

  @override
  String get share => 'Share';

  @override
  String get shona => 'Shona';

  @override
  String get shortestDuration => 'Shortest Duration';

  @override
  String get show => 'Show';

  @override
  String get showFullHistory => 'Show full history';

  @override
  String get showInformation => 'Show information';

  @override
  String get showLess => 'Show Less';

  @override
  String get showMeThisAgain => 'Show me this again';

  @override
  String get showMore => 'Show more';

  @override
  String get showMorePlatforms => 'Show more platforms';

  @override
  String get showMoreVideos => 'Show more videos';

  @override
  String get showPassword => 'Show password';

  @override
  String get showPlatformFeatures => 'Show platform features';

  @override
  String get sichuanYi => 'Sichuan Yi';

  @override
  String get similarVideos => 'Similar videos';

  @override
  String get simplifiedChinese => 'Simplified Chinese';

  @override
  String get sindhi => 'Sindhi';

  @override
  String get sinhala => 'Sinhala';

  @override
  String get slovak => 'Slovak';

  @override
  String get slovenian => 'Slovenian';

  @override
  String get somali => 'Somali';

  @override
  String get southAfricanSignLanguage => 'South African Sign Language';

  @override
  String get southernSotho => 'Southern Sotho';

  @override
  String get southNdebele => 'South Ndebele';

  @override
  String get spamAdOrFalseNews => 'Spam, ad or false news';

  @override
  String get spamAdOrFalseNewsDescription =>
      'Contains marketing, spam, purposefully deceitful news, or otherwise misleading thumbnail/text/tags. Please provide reputable sources to report hoaxes.';

  @override
  String get spanishLatinAmerica => 'Spanish (Latin America)';

  @override
  String get spanishSpain => 'Spanish (Spain)';

  @override
  String get speed => 'Speed';

  @override
  String get sports => 'Sports';

  @override
  String get startAt => 'Start at';

  @override
  String get startDownload => 'Start download';

  @override
  String startsAt(String duration) {
    return 'Starts at $duration';
  }

  @override
  String startsAtAndStopsAt(String startDuration, String stopTime) {
    return 'Starts at $startDuration and stops at $stopTime';
  }

  @override
  String get stopAt => 'Stop at';

  @override
  String stopsAt(String duration) {
    return 'Stops at $duration';
  }

  @override
  String get submit => 'Submit';

  @override
  String get subscribe => 'Subscribe';

  @override
  String get subtitlesCc => 'Subtitles/CC';

  @override
  String get success => 'Success';

  @override
  String get sundanese => 'Sundanese';

  @override
  String get support => 'Support';

  @override
  String get swahilimacrolanguage => 'Swahili (macrolanguage)';

  @override
  String get swati => 'Swati';

  @override
  String get swedish => 'Swedish';

  @override
  String get swedishSignLanguage => 'Swedish Sign Language';

  @override
  String switchToPlatformInstanceName(String platformName) {
    return 'Switch to platform $platformName';
  }

  @override
  String get switchToThisAccount => 'Switch to this account';

  @override
  String get systemTheme => 'System';

  @override
  String get tagalog => 'Tagalog';

  @override
  String get tags => 'Tags';

  @override
  String get tahitian => 'Tahitian';

  @override
  String get tajik => 'Tajik';

  @override
  String get takeAPhoto => 'Take a photo';

  @override
  String get tamil => 'Tamil';

  @override
  String get tatar => 'Tatar';

  @override
  String get telugu => 'Telugu';

  @override
  String get thai => 'Thai';

  @override
  String get thankYouForYourReport => 'Thank you for your report!';

  @override
  String get theme => 'Theme';

  @override
  String get themeMode => 'Choose your theme';

  @override
  String get theVerificationCodeIsNotValid =>
      'The verification code is not valid.';

  @override
  String get thisChannelDoesNotHavePlaylists =>
      'This channel does not have playlists.';

  @override
  String get thisCommentHasBeenDeleted => 'This comment has been deleted';

  @override
  String get thisDataIsOnlyStoredOnYourPhone =>
      'This data is only stored on your phone.';

  @override
  String get thisFeatureIsNotAvailableYet =>
      'This feature is not available yet.';

  @override
  String get thisFileTypeIsNotAllowed => 'This file type is not allowed.';

  @override
  String get thisTimecodeAlreadyExists => 'This timecode already exists';

  @override
  String thisUrlDoesNotWork(String error) {
    return 'This URL does not work : $error';
  }

  @override
  String get thumbnails => 'Thumbnails';

  @override
  String get thumbnailsReportDescription =>
      'The above can only be seen in thumbnails.';

  @override
  String get tibetan => 'Tibetan';

  @override
  String get tigrinya => 'Tigrinya';

  @override
  String get timecodeExceedsVideoDuration => 'Timecode exceeds video duration';

  @override
  String get title => 'Title';

  @override
  String toInstanceName(String instanceName) {
    return 'to $instanceName';
  }

  @override
  String get tokiPona => 'Toki Pona';

  @override
  String get tongaTongaIslands => 'Tonga (Tonga Islands)';

  @override
  String totalChannels(String channelscount) {
    return '$channelscount channels';
  }

  @override
  String totalComments(String commentsCount) {
    return '$commentsCount Comments';
  }

  @override
  String totalFollowers(String followerscount) {
    return '$followerscount followers';
  }

  @override
  String totalPlaylists(String count) {
    return '$count playlists';
  }

  @override
  String totalReplies(int count) {
    return '$count replies';
  }

  @override
  String totalUsers(String usersCount) {
    return '$usersCount users';
  }

  @override
  String totalVideos(String total) {
    return '$total videos';
  }

  @override
  String totalVideosDisplayed(String totalVideos) {
    return '$totalVideos videos displayed';
  }

  @override
  String totalViewers(String viewers) {
    return '$viewers viewers';
  }

  @override
  String totalViews(String viewsCount) {
    return '$viewsCount views';
  }

  @override
  String get toUseThisFeatureGoToThePeertubeWebApplication =>
      'To use this feature, go to the Peertube web application.';

  @override
  String get traditionalChinese => 'Traditional Chinese';

  @override
  String get travels => 'Travels';

  @override
  String get trending => 'Trending';

  @override
  String get tsonga => 'Tsonga';

  @override
  String get tswana => 'Tswana';

  @override
  String get turkish => 'Turkish';

  @override
  String get turkmen => 'Turkmen';

  @override
  String get twi => 'Twi';

  @override
  String get twoFactorAuthentication => 'Two-factor authentication';

  @override
  String get twoFactorAuthenticationDescription =>
      'Two factor authentication adds an additional layer of security to your account by requiring a numeric code from another device (most commonly mobile phones) when you log in.';

  @override
  String get uighur => 'Uighur';

  @override
  String get ukrainian => 'Ukrainian';

  @override
  String get unableToConnect => 'Unable to connect';

  @override
  String get unauthorizedAction => 'Unauthorized action';

  @override
  String get unbookmarkedPlatforms => 'Unbookmarked platforms';

  @override
  String get unknownLanguage => 'Unknown language';

  @override
  String get unknownVersion => 'Unknown version';

  @override
  String get unlisted => 'Unlisted';

  @override
  String get unpin => 'Unpin';

  @override
  String get unsubscribe => 'Unsubscribe';

  @override
  String get unsupportedVersion => 'Unsupported version';

  @override
  String get update => 'Update';

  @override
  String get updateAvatar => 'Update avatar';

  @override
  String get updateBanner => 'Update banner';

  @override
  String get updateMyInterests => 'Update my interests';

  @override
  String get updatePlaylist => 'Update playlist';

  @override
  String get uplaodANewBanner => 'Upload a new banner';

  @override
  String get uploadANewAvatar => 'Upload a new avatar';

  @override
  String get uploadCanceled => 'Upload canceled';

  @override
  String get uploadFailed => 'Upload failed';

  @override
  String get uploadFile => 'Upload file';

  @override
  String uploadInProgress(String progress) {
    return 'Upload in progress ⋅ $progress%';
  }

  @override
  String get uploadInProgressError =>
      'There is at least one upload in progress on the current account. You cannot switch accounts until all uploads have been completed, paused or cancelled.';

  @override
  String get uploadPaused => 'Upload paused';

  @override
  String get urdu => 'Urdu';

  @override
  String get username => 'Username';

  @override
  String get uzbek => 'Uzbek';

  @override
  String get valencian => 'Valencian';

  @override
  String get vehicles => 'Vehicles';

  @override
  String get venda => 'Venda';

  @override
  String get version => 'Version';

  @override
  String get versionTooOld => 'The version of this platform is too old.';

  @override
  String videoAddedInPlaylist(String displayname) {
    return 'Video added in $displayname';
  }

  @override
  String get videoChannel => 'Video channel';

  @override
  String get videoChannelBanner => 'Video channel banner';

  @override
  String get videoChannelFederatedFromThisPlatform =>
      'Video channel federated from this platform:';

  @override
  String videochannelFollowersCount(String followersCount) {
    return '$followersCount followers';
  }

  @override
  String get videoChannelManagedBy => 'Video channel managed by';

  @override
  String get videoDeletedFromDownloads => 'Video deleted from downloads';

  @override
  String get videoDeletedSuccessfully => 'Video deleted successfully';

  @override
  String get videoFilters => 'Video Filters';

  @override
  String get videoItem => 'Video item';

  @override
  String get videoList => 'Video list';

  @override
  String get videoProgressIndicator => 'Video progress indicator';

  @override
  String videoRemovedFromPlaylist(String displayname) {
    return 'Video removed from $displayname';
  }

  @override
  String get videos => 'Videos';

  @override
  String get videoSettings => 'Video settings';

  @override
  String get vietnamese => 'Vietnamese';

  @override
  String get viewAllMyChannels => 'View all my channels';

  @override
  String get viewChannelActivity => 'View channel activity';

  @override
  String get views => 'views';

  @override
  String get viewVideoActivity => 'View video activity';

  @override
  String get violentOrRepulsive => 'Violent or repulsive';

  @override
  String get violentOrRepulsiveDescription =>
      'Contains offensive, violent, or coarse language or iconography.';

  @override
  String get vodVideos => 'VOD videos';

  @override
  String get volume => 'Volume';

  @override
  String get walloon => 'Walloon';

  @override
  String get watchLater => 'Watch later';

  @override
  String get watchThisVideo => 'Watch this video';

  @override
  String weeksAgo(int number) {
    return '$number weeks ago';
  }

  @override
  String get welcomeOnPeertube => 'Welcome on PeerTube!';

  @override
  String get welsh => 'Welsh';

  @override
  String weRecommendUsingAndroidMinVersion(String androidMinVersion) {
    return 'Your device is running an older version of Android. We recommend using Android $androidMinVersion or higher for the best experience.';
  }

  @override
  String weRecommendUsingiOSMinVersion(String iosMinVersion) {
    return 'Your device is running an older version of iOS. We recommend using iOS $iosMinVersion or higher for the best experience.';
  }

  @override
  String get westernFrisian => 'Western Frisian';

  @override
  String get whatIsALocalAccount => 'What is a local account?';

  @override
  String get wolof => 'Wolof';

  @override
  String get wordSeparator => ' ';

  @override
  String get worstMatch => 'Worst Match';

  @override
  String get xhosa => 'Xhosa';

  @override
  String yearsAgo(int number) {
    return '$number years ago';
  }

  @override
  String get yiddish => 'Yiddish';

  @override
  String get yoruba => 'Yoruba';

  @override
  String get youAreAboutToDeleteThisAccount =>
      'You are about to delete this account. This will end the session for this account.';

  @override
  String get youAreAboutToLogOut =>
      'You are about to log out. This will end the session for this account.';

  @override
  String get youAreCurrentlyOnThePlatform =>
      'You are currently on the platform:';

  @override
  String get youCanTSelectMoreThan20Items =>
      'You can\'t select more than 20 items unless you select all.';

  @override
  String get youHaveBeenDisconnectedFromYourAccountPleaseLogInAgain =>
      'You have been disconnected from your account. Please log in again.';

  @override
  String youHaveRemainingToday(String storageInBytes) {
    return 'You have $storageInBytes remaining today.';
  }

  @override
  String youHaveStorageRemaining(String storageInBytes) {
    return 'You have $storageInBytes remaining.';
  }

  @override
  String youHaveTotalRemainingIncludingDailyToday(
    String totalStorageInBytes,
    String dailyStorageInBytes,
  ) {
    return 'You have $totalStorageInBytes remaining, including $dailyStorageInBytes today.';
  }

  @override
  String yourCurrentEmailIs(String userEmail) {
    return 'Your current email is $userEmail. It is never shown to the public.';
  }

  @override
  String get yourDeviceIsNotOfficiallySupported =>
      'Your device is not officially supported.';

  @override
  String get yourLocalAccountAllowsYouTo => 'Your local account allows you to:';

  @override
  String get yourLocalAccountAllowsYouTo1 => 'discover new videos';

  @override
  String get yourLocalAccountAllowsYouTo2 => 'view your history';

  @override
  String get yourLocalAccountAllowsYouTo3 => 'add videos to watch later';

  @override
  String get yourOtherAccounts => 'Your other accounts';

  @override
  String get yourQuotaIsExhausted => 'Your quota is exhausted.';

  @override
  String yourReportWillBeSentToModeratorsOfCurrenthost(String currenthost) {
    return 'Your report will be sent to moderators of $currenthost.';
  }

  @override
  String
  yourReportWillBeSentToModeratorsOfCurrenthostAndWillBeForwardedToTheVideoOriginVideodetailsAccountHostToo(
    String currenthost,
    String otherHost,
  ) {
    return 'Your report will be sent to moderators of $currenthost and will be forwarded to the video origin ($otherHost) too.';
  }

  @override
  String get youWillNoLongerBeAbleToWatchThisVideoOffline =>
      'You will no longer be able to watch this video offline.';

  @override
  String get zhuang => 'Zhuang';

  @override
  String get zulu => 'Zulu';

  @override
  String get manageUpdateOrDeleteVideosCommentsPlaylistsOfThisChannel =>
      '• Manage, update or delete videos, comments, playlists of this channel';

  @override
  String get addOrDeleteChannelSynchronization =>
      '• Add or delete channel synchronization';

  @override
  String get updateInformationOfThisChannelTitleDescriptionBanner =>
      '• Update information of this channel (title, description, banner...)';

  @override
  String get butEditorsCannot => 'But editors cannot:';

  @override
  String get deleteTheChannelEditor => '• Delete the channel';

  @override
  String get addOrRemoveOtherEditors => '• Add or remove other editors';

  @override
  String get selectAVideoChannel => 'Select a video channel';

  @override
  String get startUpload => 'Start upload';

  @override
  String get channelSelection => 'Channel selection';

  @override
  String get publishMyVideo => 'Publish my video';

  @override
  String get noThumbnailSet => 'No thumbnail set';

  @override
  String get deleteImage => 'Delete image';

  @override
  String get uploadImage => 'Upload image';

  @override
  String get changeImage => 'Change image';

  @override
  String get willBeCreatedOnSave => 'Will be created on save';

  @override
  String get willBeDeletedOnSave => 'Will be deleted on save';

  @override
  String get willBeUpdatedOnSave => 'Will be updated on save';

  @override
  String get timecodeMmSsOrHhMmSs => 'Timecode (MM:SS or HH:MM:SS)';

  @override
  String get updateVideo => 'Update video';

  @override
  String get noTags => 'No tags';

  @override
  String get manageTags => 'Manage tags';

  @override
  String get twoTo30Characters => '2-30 characters';

  @override
  String get maximumOf5TagsReached => 'Maximum of 5 tags reached';

  @override
  String get tagMustBeBetween2And30CharactersLong =>
      'Tag must be between 2 and 30 characters long';

  @override
  String get thisTagHasAlreadyBeenAdded => 'This tag has already been added';

  @override
  String addedTags(int totalTags) {
    return 'Added tags ($totalTags/5):';
  }

  @override
  String get videoPassword => 'Video Password';

  @override
  String get enterAPasswordToProtectYourVideo =>
      'Enter a password to protect your video';

  @override
  String get thePasswordMustContainAtLeast2Characters =>
      'The password must contain at least 2 characters.';

  @override
  String get enterTheVideoTitle => 'Enter the video title';

  @override
  String get theTitleMustBeBetween3And120CharactersLong =>
      'The title must be between 3 and 120 characters long.';

  @override
  String get enterADescription => 'Enter a description';

  @override
  String get licence => 'Licence';

  @override
  String get noLicence => 'No licence';

  @override
  String get noPrivacy => 'No privacy';

  @override
  String get category => 'Category';

  @override
  String get noCategory => 'No category';

  @override
  String get noLanguage => 'No language';

  @override
  String get theVideoFileNoLongerExists => 'The video file no longer exists';

  @override
  String get loadingVideo => 'Loading video...';

  @override
  String get unvailableStudioDescription =>
      'Want to trim this video? Add an intro? Use PeerTube in your browser in the meantime while you wait for these features to be released in the app.';

  @override
  String get newEditor => 'New editor';

  @override
  String get removeCollaborator => 'Remove collaborator';

  @override
  String confirmColabDeletionPending(String collaboratorName) {
    return 'Are you sure you want to remove $collaboratorName as a collaborator?';
  }

  @override
  String get invitationSent => 'Invitation sent';

  @override
  String get editor => 'Editor';

  @override
  String get languageWord => 'Language';
}

/// The translations for Spanish Castilian, as used in Latin America and the Caribbean (`es_419`).
class AppLocalizationsEs419 extends AppLocalizationsEs {
  AppLocalizationsEs419() : super('es_419');

  @override
  String get about => 'Acerca de';

  @override
  String aboutInstanceName(String instanceName) {
    return 'Acerca de $instanceName';
  }

  @override
  String get aboutPeertube => 'Sobre Peertube';

  @override
  String get accessAccountSettings => 'Acceder a la configuración de la cuenta';

  @override
  String get accountAlreadyLoggedIn =>
      'Esta cuenta ya esta logueada en este dispositivo.';

  @override
  String get accountFederatedFromThisPlatform =>
      'Cuenta federada a partir de esta plataforma:';

  @override
  String get accountManagement => 'Gestión de cuentas';

  @override
  String get accountsDescription =>
      'También puedes conectarte a tu plataforma. Las cuentas conectadas te permiten sincronizar con otros dispositivos y la web, lo que garantiza un acceso constante a tu contenido. Además, puedes conectarte a una plataforma y beneficiarte de otras funciones, como la gestión de suscripciones y la posibilidad de dejar comentarios.';

  @override
  String get activeAccount => 'Cuenta activa';

  @override
  String get activePlatform => 'Plataforma activa';

  @override
  String get activism => 'Activismo';

  @override
  String get addAnAccount => 'Añadir una cuenta';

  @override
  String get addAnotherPlatform => 'Añadir otra plataforma';

  @override
  String get addAPlatform => 'Añadir una plataforma';

  @override
  String get addAPlatformWithItsUrl => 'Añadir una plataforma con su URL';

  @override
  String get addComment => 'Añadir comentario...';

  @override
  String get advancedSettings => 'Configuración avanzada';

  @override
  String get afar => 'Lejos';

  @override
  String get afrikaans => 'Afrikáans';

  @override
  String get akan => 'Akan';
}
