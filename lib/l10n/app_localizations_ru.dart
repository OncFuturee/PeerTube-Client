// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get abkhazian => 'Абхазский';

  @override
  String get about => 'Подробнее';

  @override
  String aboutInstanceName(String instanceName) {
    return 'Подробнее об $instanceName';
  }

  @override
  String get aboutPeertube => 'О PeerTube';

  @override
  String get accessAccountSettings => 'Перейти к настройкам аккаунта';

  @override
  String get accountAlreadyLoggedIn =>
      'Данная учетная запись уже вошла в систему на этом устройстве.';

  @override
  String get accountFederatedFromThisPlatform =>
      'Учетная запись, объединенная с этой платформой:';

  @override
  String get accountManagement => 'Управление аккаунтом';

  @override
  String get accountsDescription =>
      'Вы также можете подключиться к своей платформе. Подключенные аккаунты позволяют синхронизироваться с другими устройствами и Интернетом, обеспечивая постоянный доступ к вашему содержимому. Более того, вы можете подключиться к платформе и воспользоваться другими функциями, такими как управление подписками и возможность оставлять комментарии.';

  @override
  String get activeAccount => 'Активный аккаунт';

  @override
  String get activePlatform => 'Активная платформа';

  @override
  String get activism => 'Активизм';

  @override
  String get add => 'Add';

  @override
  String get addACaption => 'Add a caption';

  @override
  String get addAChapter => 'Add a chapter';

  @override
  String get addAnAccount => 'Добавить аккаунт';

  @override
  String get addAnotherPlatform => 'Добавить другую платформу';

  @override
  String get addAPlatform => 'Добавить платформу';

  @override
  String get addAPlatformWithItsUrl => 'Добавить платформу с её URL-адресом';

  @override
  String get addComment => 'Комментировать...';

  @override
  String get addEditor => 'Add editor';

  @override
  String get advancedSettings => 'Расширенные настройки';

  @override
  String get afar => 'Афарский';

  @override
  String get afrikaans => 'Африкаанс';

  @override
  String get akan => 'Акан';

  @override
  String get albanian => 'Албанский';

  @override
  String allowedExtensions(String authorizedExtensions) {
    return 'Allowed extensions: $authorizedExtensions';
  }

  @override
  String get americanSignLanguage => 'Амслен';

  @override
  String get amharic => 'Амхарский';

  @override
  String anEmailHasBeenSent(String email) {
    return 'На адрес $email было отправлено письмо с инструкциями по сбросу пароля.';
  }

  @override
  String get animals => 'Животные';

  @override
  String get apply => 'Применить';

  @override
  String get arabic => 'Арабский';

  @override
  String get aragonese => 'Арагонский';

  @override
  String get armenian => 'Армянский';

  @override
  String get art => 'Исскуство';

  @override
  String get assamese => 'Ассамский';

  @override
  String get audioOnly => 'Только звук';

  @override
  String get austrianSignLanguage => 'Австрийский язык жестов';

  @override
  String get auto => 'Авто';

  @override
  String get automaticallyPlayVideos => 'Автоматически воспроизводить видео';

  @override
  String get automaticallyPlayVideosDescription =>
      'Находясь на странице видео, сразу начнётся воспроизведение.';

  @override
  String get autoPlayVideoSettingUpdated =>
      'Обновлена настройка автоматического воспроизведения видео';

  @override
  String get avaric => 'Аварский';

  @override
  String get avatar => 'Avatar';

  @override
  String get avatarDeleted => 'Avatar deleted';

  @override
  String get avatarUploadedSuccessfully => 'Аватар успешно загружен!';

  @override
  String get aymara => 'Аймара';

  @override
  String get azerbaijani => 'Азербайджанский';

  @override
  String get back => 'Назад';

  @override
  String get backToExplore => 'Назад к исследованию';

  @override
  String get bambara => 'Бамана';

  @override
  String get banner => 'Banner';

  @override
  String get bannerUploadedSuccessfully => 'Banner uploaded successfully';

  @override
  String get bashkir => 'Башкирский';

  @override
  String get basque => 'Баскский';

  @override
  String get belarusian => 'Белорусский';

  @override
  String get bengali => 'Бенгальский';

  @override
  String get bestMatch => 'Лучший результат';

  @override
  String get bislama => 'Бислама';

  @override
  String get bookmarkedPlatforms => 'Сохранённые платформы';

  @override
  String get bosnian => 'Боснийский';

  @override
  String get brazilianSignLanguage => 'Бразильский жестовый язык';

  @override
  String get breaksServerRules => 'Нарушает правила сервера';

  @override
  String get breaksServerRulesDescription =>
      'Всё, что не указано выше, что нарушает условия обслуживания, кодекс поведения или общие правила, действующие на сервере.';

  @override
  String get breton => 'Бретонский';

  @override
  String get brightness => 'Яркость';

  @override
  String get britishSignLanguage => 'Британский жестовый';

  @override
  String get bulgarian => 'Болгарский';

  @override
  String get burmese => 'Бирманский';

  @override
  String get cancel => 'Отменить';

  @override
  String get cancelUpload => 'Cancel upload';

  @override
  String get cancelUploadDescription =>
      'This will stop the upload and delete all progress.';

  @override
  String get cannotSetPublicOrUnlistedAPlaylistThatIsNotAssignedToAChannel =>
      'Невозможно сделать плейлист \"публичным\" или \"недоступным для просмотра\" для плейлиста, который не назначен каналу.';

  @override
  String get captionReportDescription =>
      'Вышеупомянутое можно увидеть только в заголовках (опишите, пожалуйста, какие).';

  @override
  String get captions => 'Субтитры';

  @override
  String captionsCount(int captionsLength) {
    return '$captionsLength captions';
  }

  @override
  String get catalan => 'Каталанский';

  @override
  String get categories => 'Категории';

  @override
  String get chamorro => 'Чаморро';

  @override
  String get changeEmail => 'Сменить почту';

  @override
  String get changeOwnership => 'Change ownership';

  @override
  String get changePassword => 'Изменить пароль';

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
  String get channelName => 'Название канала';

  @override
  String channelNameAlreadyExistsOnThisPlatform(String name) {
    return 'Channel name \"$name\" already exists on this platform.';
  }

  @override
  String get channels => 'Каналы';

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
  String get chechen => 'Чеченский';

  @override
  String get chinese => 'Китайский';

  @override
  String get chineseSignLanguage => 'Китайский жестовый';

  @override
  String get chooseAFile => 'Choose a file';

  @override
  String get chooseFromGallery => 'Выберите из галереи';

  @override
  String get chuvash => 'Чувашский';

  @override
  String get close => 'Закрыть';

  @override
  String get closeVideo => 'Закрыть видео';

  @override
  String get comedy => 'Комедия';

  @override
  String get comment => 'Комментарий';

  @override
  String get comments => 'Комментарии';

  @override
  String get confirm => 'Подтвердить';

  @override
  String get confirmation => 'Подтверждение';

  @override
  String confirmDeleteCaption(String languagename) {
    return 'Are you sure you want to delete the caption \'$languagename\'';
  }

  @override
  String get confirmNewPassword => 'Подтвердите новый пароль';

  @override
  String get connect => 'Подключиться';

  @override
  String get connectedAccountDescriptionAppbarDialog =>
      'Хотите подписаться на канал? Получить доступ к своей истории с компьютера? Создайте учетную запись на платформе PeerTube по своему выбору!';

  @override
  String get connectionSettings => 'Настройки подключения';

  @override
  String get content => 'Содержимое';

  @override
  String get contentLanguages => 'Языки контента';

  @override
  String get contentLanguagesDescription =>
      'Отображение видео только на следующих языках / субтитрах';

  @override
  String get contentSettings => 'Настройки содержимого';

  @override
  String get copyright => 'Авторское право';

  @override
  String get copyrightDescription =>
      'Нарушает ваши авторские права или региональные законы, которым должен соответствовать сервер.';

  @override
  String get cornish => 'Корнский';

  @override
  String get corsican => 'Корсиканский';

  @override
  String get create => 'Create';

  @override
  String get createAPlaylist => 'Создайте плейлист';

  @override
  String get createChannel => 'Create channel';

  @override
  String get createVideosLocalAccountMessage =>
      'To create videos on PeerTube, you need to connect to a platform.';

  @override
  String get creator => 'Creator';

  @override
  String get cree => 'Кри';

  @override
  String get croatian => 'Хорватский';

  @override
  String get currentEditors => 'Current editors';

  @override
  String get currentFile => 'Current file';

  @override
  String get currentLives => 'Текущие трансляции';

  @override
  String get currentPassword => 'Текущий пароль';

  @override
  String get czech => 'Чешский';

  @override
  String get czechSignLanguage => 'Чешский жестовый язык';

  @override
  String get danish => 'Датский';

  @override
  String get danishSignLanguage => 'Датский жестовый язык';

  @override
  String get darkTheme => 'Тёмная';

  @override
  String daysAgo(int number) {
    return '$number дней назад';
  }

  @override
  String get defaultPath => 'Путь по умолчанию';

  @override
  String get defineMyInterests => 'Определить мои интересы';

  @override
  String get delete => 'Удалить';

  @override
  String get deleteAccount => 'Удалить аккаунт';

  @override
  String get deleteAll => 'Удалить всё?';

  @override
  String get deleteAllConfirmation =>
      'Вы действительно хотите удалить все элементы?';

  @override
  String get deleted => 'Удалено';

  @override
  String deleteElement(String elementName) {
    return 'Удалить $elementName?';
  }

  @override
  String get deleteElementConfirmation =>
      'Вы действительно хотите удалить этот элемент?';

  @override
  String get deleteFromDownloads => 'Удалить из загрузок';

  @override
  String get deleteFromHistory => 'Удалить из истории';

  @override
  String get deletePlaylist => 'Удалить подборку';

  @override
  String get deletePlaylistConfirmation =>
      'Вы действительно хотите удалить этот плейлист?';

  @override
  String get deleteTheChannel => 'Delete the channel';

  @override
  String get deleteTheVideo => 'Delete the video';

  @override
  String get deleteThisAccount => 'Удалить эту учетную запись';

  @override
  String get deleteVideoConfirmation =>
      'Are you sure you want to delete this video? This action cannot be undone.';

  @override
  String get description => 'Описание';

  @override
  String get descriptionIsRequired => 'Описание обязательно';

  @override
  String get deselectAll => 'Отменить выбор всех';

  @override
  String get dhivehi => 'Мальдивский';

  @override
  String get disableClosedCaptions => 'Отключить скрытые титры';

  @override
  String get discoverContent => 'Откройте для себя содержимое';

  @override
  String get discoverPlatforms => 'исследовать платформы';

  @override
  String get display => 'Отобразить';

  @override
  String get displayName => 'Отображаемое имя';

  @override
  String get displayOnly => 'Отображать только:';

  @override
  String get done => 'Готово';

  @override
  String get downloadFailed => 'Скачивание не удалось';

  @override
  String downloadHasCompletedSuccessfully(String videoName) {
    return 'Загрузка «$videoName » успешно завершена.';
  }

  @override
  String get downloading => 'Загрузка...';

  @override
  String downloadingWithProgress(String progress) {
    return 'Загрузка... $progress%';
  }

  @override
  String get downloadIsNotEnabledForThisVideo =>
      'Загрузка этого видео недоступна.';

  @override
  String get downloadPath => 'Путь для скачивания';

  @override
  String get downloads => 'Загрузки';

  @override
  String get downloadSettings => 'Загрузить настройки';

  @override
  String get downloadTheVideo => 'Скачать видео';

  @override
  String get doYouReallyWantToDeleteThisComment =>
      'Вы действительно хотите удалить этот комментарий?';

  @override
  String get duration => 'Продолжительность';

  @override
  String get dutch => 'Нидерландский';

  @override
  String get dzongkha => 'Дзонг-кэ';

  @override
  String get edit => 'Редактировать';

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
  String get education => 'Образование';

  @override
  String get email => 'Почта';

  @override
  String emailIsAwaitingEmailVerification(String email) {
    return '$email ожидает проверки электронной почты';
  }

  @override
  String get emailUpdatedSuccessfully =>
      'Электронная почта успешно обновлена: Пожалуйста, проверьте свою электронную почту, чтобы убедиться, что она обновлена.';

  @override
  String get enableClosedCaptions => 'Включить закрытые субтитры';

  @override
  String get endOfPlaylist => 'Конец плейлиста';

  @override
  String get english => 'Английский';

  @override
  String get enterADescriptionAboutYourself => 'Введите описание о себе';

  @override
  String get enterAUrl =>
      'Введите хост или URL-адрес (например, peertube.example.com или https://peertube.example.com)';

  @override
  String get enterFullScreen => 'Войти в полноэкранный режим';

  @override
  String get entertainment => 'Развлечения';

  @override
  String get enterYourCurrentPassword => 'Введите текущий пароль';

  @override
  String get enterYourDisplayName => 'Введите свое отображаемое имя';

  @override
  String get enterYourNewEmail => 'Введите свой новый адрес электронной почты';

  @override
  String get enterYourNewPassword => 'Введите новый пароль';

  @override
  String entitynameFederatedFromThisPlatform(String entityname) {
    return '$entityname объединенных с этой платформой:';
  }

  @override
  String error(String errorContent) {
    return 'Ошибка';
  }

  @override
  String errorCommentNotPublished(String error) {
    return 'Ошибка. Комментарий не был опубликован: $error';
  }

  @override
  String errorCommentNotRemoved(String error) {
    return 'Ошибка. Комментарий не был удален: $error';
  }

  @override
  String get errorWhileLoadingPlaylist =>
      'Ошибка при загрузке списка воспроизведения.';

  @override
  String get errorWord => 'Ошибка';

  @override
  String get esperanto => 'Эсперанто';

  @override
  String get estonian => 'Эстонский';

  @override
  String get ewe => 'Эве';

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
  String get exitFullScreen => 'Выйти из полноэкранного режима';

  @override
  String get explore => 'Обзор';

  @override
  String get explorePeertube => 'Обзор PeerTube';

  @override
  String failedToCaptureImage(String error) {
    return 'Не удалось захватить изображение: $error';
  }

  @override
  String failedToPickImage(String error) {
    return 'Не удалось выбрать изображение: $error';
  }

  @override
  String get failedToSubscribe =>
      'Не удалось подписаться. Пожалуйста, попробуйте еще раз.';

  @override
  String get failedToUnsubscribe =>
      'Не удалось отказаться от подписки. Пожалуйста, попробуйте еще раз.';

  @override
  String get failedToUpdateAutoPlayVideoSetting =>
      'Не удалось обновить настройки автоматического воспроизведения видео';

  @override
  String failedToUploadAvatar(String error) {
    return 'Не удалось загрузить аватар: $error';
  }

  @override
  String failedToUploadBanner(String error) {
    return 'Failed to upload banner: $error';
  }

  @override
  String get faroese => 'Фарерский';

  @override
  String get favoriteAccount => 'Любимый аккаунт';

  @override
  String get favoriteAccountDescription =>
      'Избранная учетная запись - это та, которая открывается по умолчанию при запуске приложения.';

  @override
  String get featuresFoundOnThisPlatform => 'Особенности этой платформы';

  @override
  String get featureUnavailable => 'Feature unavailable';

  @override
  String federationInformationDescription(
    String entityname,
    String instanceName1,
    String instanceName2,
  ) {
    return 'Этот сайт $entityname является федеративным по отношению к другой платформе ($instanceName1 ) в сети PeerTube. Его содержимое распространяется по всем объединенным платформам, делая его доступным на текущем экземпляре $instanceName2, соблюдая при этом принципы децентрализации.';
  }

  @override
  String get federationInformationTitle => 'Информация об федерации';

  @override
  String get fewestLikes => 'Наименьшее количество лайков';

  @override
  String get fewestViews => 'Наименьшее количество просмотров';

  @override
  String get fieldRequired => 'Это поле обязательно для заполнения';

  @override
  String get fijian => 'Фиджийский';

  @override
  String fileIsTooLarge(double size) {
    final intl.NumberFormat sizeNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Файл слишком большой: максимальный размер - $sizeString КБ';
  }

  @override
  String fileTooLarge(String fileSize) {
    return 'File too large: $fileSize.';
  }

  @override
  String get films => 'Фильмы';

  @override
  String get filterByMyInterests => 'Фильтровать по «моим интересам»';

  @override
  String filterByMyInterestsWithCount(int count) {
    return 'Фильтр по моим интересам ($count)';
  }

  @override
  String get findNewVideos => 'Найти новые видео';

  @override
  String get finnish => 'Финский';

  @override
  String get finnishSignLanguage => 'Финский жестовый язык';

  @override
  String get food => 'Еда';

  @override
  String get forgotMyPassword => 'Я забыл свой пароль';

  @override
  String get forgotYourPassword => 'Забыл пароль';

  @override
  String get forgotYourPasswordDescription =>
      'Введите свой email и мы пришлём вам ссылку для сброса пароля.';

  @override
  String get french => 'Французский';

  @override
  String get frenchSignLanguage => 'Французский жестовый язык';

  @override
  String get fulah => 'Фула';

  @override
  String get galician => 'Галисийский';

  @override
  String get gaming => 'Игры';

  @override
  String get ganda => 'Луганда';

  @override
  String get georgian => 'Грузинский';

  @override
  String get german => 'Немецкий';

  @override
  String get germanSignLanguage => 'Немецкий жестовый язык';

  @override
  String get giveMyOpinion => 'Отправить отзыв';

  @override
  String get goLive => 'Go live';

  @override
  String get goToThisPlatform => 'Перейти на эту платформу';

  @override
  String get greek => 'Греческий';

  @override
  String get guadeloupeanCreoleFrench => 'Гваделупский креольский французский';

  @override
  String get guarani => 'Гуарани';

  @override
  String get gujarati => 'Гуджарати';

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
  String get haitian => 'Гаитянский креольский';

  @override
  String get hatefulOrAbusive => 'Ненавистный или оскорбительный';

  @override
  String get hatefulOrAbusiveDescription =>
      'Содержит оскорбительные, расистские или сексистские выражения или иконографию.';

  @override
  String get hausa => 'Хауса';

  @override
  String get hebrew => 'Иврит';

  @override
  String get helperTextLogin =>
      'Или адрес электронной почты. Пример: mail@example.ru';

  @override
  String get herero => 'Гереро';

  @override
  String get hide => 'Скрыть';

  @override
  String get hidePassword => 'Скрыть пароль';

  @override
  String get hindi => 'Хинди';

  @override
  String get hiriMotu => 'Хири-моту';

  @override
  String get history => 'История';

  @override
  String get hottest => 'Самые горячие';

  @override
  String hoursAgo(int number) {
    return '$number часов назад';
  }

  @override
  String get howTo => 'Инструкции';

  @override
  String get hungarian => 'Венгерский';

  @override
  String get icelandic => 'Исландский';

  @override
  String get igbo => 'Игбо';

  @override
  String get iKnowWhereToGo => 'Я знаю, куда идти';

  @override
  String get illustrationOfDifferentPeertubePlatforms =>
      'Иллюстрация различных платформ peertube';

  @override
  String get imageDeletedSuccessfully => 'Image deleted successfully';

  @override
  String get imageDeletionFailed => 'Image deletion failed';

  @override
  String get images => 'Images';

  @override
  String get importFromUrl => 'Import from URL';

  @override
  String get incorrectUsernameOrPassword =>
      'Неверное имя пользователя или пароль.';

  @override
  String get indexUsedToDisplayTheListOfPeertubePlatforms =>
      'Индекс, используемый для отображения списка платформ PeerTube.';

  @override
  String get indonesian => 'Индонезийский';

  @override
  String get infiniteScrollingDescription1 =>
      'Некоторые приложения используют бесконечную прокрутку, чтобы удерживать вас на экране дольше. ';

  @override
  String get infiniteScrollingDescription2 =>
      'Мы заменили этот «тёмный шаблон» («замысловатый интерфейс») на понятную пагинацию. Это делает количество уже отображаемых видео более заметным. Это поможет вам прекратить использование приложения, если вы захотите заняться чем-то другим.';

  @override
  String get infiniteScrollingTitle => 'PeerTube уважает ваше внимание';

  @override
  String get informations => 'Informations';

  @override
  String get inuktitut => 'Инуктитут';

  @override
  String get inupiaq => 'Инупиак';

  @override
  String get invalidFormatVideoChannelName =>
      'Name should be lowercase alphanumeric; dots and underscores are allowed.';

  @override
  String get irish => 'Ирландский';

  @override
  String get italian => 'Итальянский';

  @override
  String get japanese => 'Японский';

  @override
  String get japaneseSignLanguage => 'Японский жестовый язык';

  @override
  String get javanese => 'Яванский';

  @override
  String get justNow => 'только что';

  @override
  String get kabyle => 'Кабильский';

  @override
  String get kalaallisut => 'Гренландский';

  @override
  String get kannada => 'Каннада';

  @override
  String get kanuri => 'Канури';

  @override
  String get kashmiri => 'Кашмирский';

  @override
  String get kazakh => 'Казахский';

  @override
  String get keepControlOverYourVideos => 'Контролируйте свои видео';

  @override
  String get khmer => 'Кхмерский';

  @override
  String get kids => 'Дети';

  @override
  String get kikuyu => 'Кикуйю';

  @override
  String get kinyarwanda => 'Руанда';

  @override
  String get kirghiz => 'Киргизский';

  @override
  String get klingon => 'Клингонский';

  @override
  String get komi => 'Коми';

  @override
  String get kongo => 'Конго';

  @override
  String get korean => 'Корейский';

  @override
  String get kotava => 'Котава';

  @override
  String get kuanyama => 'Кваньяма';

  @override
  String get kurdish => 'Курдский';

  @override
  String get language => 'Русский';

  @override
  String get languageOfTheApp => 'Язык приложения';

  @override
  String get languagesSettings => 'Настройки языков';

  @override
  String get lao => 'Лаосский';

  @override
  String get lastChannelDeletionError =>
      'It is not possible to delete your last channel.';

  @override
  String get latin => 'Латынь';

  @override
  String get latvian => 'Латышский';

  @override
  String get leastRecent => 'Самые старые';

  @override
  String get leastRelevant => 'Наименее релевантно';

  @override
  String get library => 'Библиотека';

  @override
  String get lightTheme => 'Светлая';

  @override
  String get limburgan => 'Лимбургский';

  @override
  String get lingala => 'Лингала';

  @override
  String linkedToAccountAccountName(String accountName) {
    return 'Привязка к аккаунту : $accountName';
  }

  @override
  String linkedToThePlatform(String platformHost) {
    return 'Связано с платформой $platformHost';
  }

  @override
  String get linkedToThisDevice => 'Связано с этим устройством';

  @override
  String get lithuanian => 'Литовский';

  @override
  String get live => 'Трансляция';

  @override
  String get liveVideos => 'Трансляции';

  @override
  String get localAccount => 'Локальный аккаунт';

  @override
  String get localAccountDescription =>
      'По умолчанию, для вас создаётся локальный аккаунт, данные которого хранятся только на вашем телефоне. Этот локальный аккаунт позволяет вам обнаруживать содержимое и даёт доступ к таким функциям, как история просмотренных видео и плейлист «Смотреть позже».';

  @override
  String get localAccountShortDescription =>
      'Локальный аккаунт позволяет управлять историей и плейлистом «Смотреть позже» с телефона.';

  @override
  String get localVideos => 'Локальные видео';

  @override
  String get login => 'Войти';

  @override
  String get loginFailedPleaseCheckYourCredentialsAndTryAgain =>
      'Вход в систему не удался. Пожалуйста, проверьте свои учетные данные и повторите попытку.';

  @override
  String get loginInProgress => 'Вход в систему...';

  @override
  String get loginRequired => 'Login required';

  @override
  String get logInToAPlatform => 'Log in to a platform';

  @override
  String loginToPlatformName(String platformName) {
    return 'Вход в систему $platformName';
  }

  @override
  String get logOut => 'Выйти';

  @override
  String get lojban => 'Ложбан';

  @override
  String get longestDuration => 'Самая большая продолжительность';

  @override
  String get lubaKatanga => 'Луба-катанга';

  @override
  String get luxembourgish => 'Люксембургский';

  @override
  String get macedonian => 'Македонский';

  @override
  String get malagasy => 'Малагасийский';

  @override
  String get malayalam => 'Малаялам';

  @override
  String get malaymacrolanguage => 'Малайский';

  @override
  String get maltese => 'Мальтийский';

  @override
  String get manage => 'Manage';

  @override
  String get manageAccounts => 'Управление аккаунтами';

  @override
  String get manageChannel => 'Manage channel';

  @override
  String get manageTheChannel => 'Manage the channel';

  @override
  String get manageTwoFactorAuthentication =>
      'Управление двухфакторной аутентификацией';

  @override
  String get manx => 'Мэнский';

  @override
  String get maori => 'Маори';

  @override
  String get marathi => 'Маратхи';

  @override
  String get marshallese => 'Маршалльский';

  @override
  String maximumAllowedSize(String maxSize) {
    return 'Maximum allowed size: $maxSize';
  }

  @override
  String get mfaToken => 'Токен двухфакторной аутентификации';

  @override
  String get mfaTokenDescription =>
      'Введите код, сгенерированный на вашем телефоне';

  @override
  String minAgo(int number) {
    return '$number минут назад';
  }

  @override
  String get mongolian => 'Монгольский';

  @override
  String monthsAgo(int number) {
    return '$number месяцев назад';
  }

  @override
  String get moreFilters => 'Больше фильтров';

  @override
  String get mostLikes => 'Самые понравившиеся';

  @override
  String get mostRecent => 'Самые последние';

  @override
  String get mostViews => 'Самые популярные';

  @override
  String get music => 'Музыка';

  @override
  String get myAccount => 'Мой аккаунт';

  @override
  String get myAccounts => 'Мои аккаунты';

  @override
  String get myChannels => 'My channels';

  @override
  String get myInterests => 'Мои интересы';

  @override
  String get myOtherPlatforms => 'Другие мои платформы';

  @override
  String get myPlatforms => 'Мои платформы';

  @override
  String get myPlaylists => 'Мои плейлисты';

  @override
  String get mySubscriptions => 'Мои подписки';

  @override
  String get myVideos => 'My videos';

  @override
  String get name => 'Название';

  @override
  String get nameAZ => 'Название (А-Я)';

  @override
  String get nameDoesNotMatch => 'The name does not match.';

  @override
  String get nameZA => 'Название (Я-А)';

  @override
  String get nauru => 'Науруанский';

  @override
  String get navajo => 'Навахо';

  @override
  String get navigateToAccount => 'Перейти к аккаунту';

  @override
  String get navigateToChannel => 'Перейти на канал';

  @override
  String get ndonga => 'Ндонга';

  @override
  String get nepalimacrolanguage => 'Непальский';

  @override
  String get newEmail => 'Новая электронная почта';

  @override
  String get newest => 'Самые новые';

  @override
  String get newPassword => 'Новый пароль';

  @override
  String get newPasswordsDoNotCorrespond =>
      'Новый пароль и подтверждение пароля не совпадают.';

  @override
  String get newPlaylist => 'Новый плейлист';

  @override
  String get newsPolitics => 'Новости и Политика';

  @override
  String get newVideo => 'New video';

  @override
  String get newVideoChannel => 'New video channel';

  @override
  String get next => 'Следующий';

  @override
  String nextInPlaylist(String element) {
    return 'Следующий: $element';
  }

  @override
  String get noBannerSet => 'No banner set';

  @override
  String get noCaptionAdded => 'No caption added';

  @override
  String get noChaptersAdded => 'No chapters added';

  @override
  String get noComments => 'Нет комментариев.';

  @override
  String get noDataAvailable => 'Данные отсутствуют.';

  @override
  String get noEditorsAtTheMoment => 'No editors at the moment';

  @override
  String get noFileFound => 'Файл не найден';

  @override
  String get noInterestsDescription =>
      'Пожалуйста, выберите хотя бы один интерес в настройках.';

  @override
  String get noInterestsTitle => 'Интересы пока не установлены';

  @override
  String get noInternetConnection => 'Нет подключения к Интернету';

  @override
  String get nolinguisticcontent => 'Без языка';

  @override
  String get noneChannel => 'Отсутствует';

  @override
  String get noPlatformSelected => 'No platform selected';

  @override
  String get noPlatformsFound => 'Платформы не найдены';

  @override
  String get noResult => 'Безрезультатно.';

  @override
  String get normal => 'Нормальный';

  @override
  String get northernSami => 'Северносаамский';

  @override
  String get northNdebele => 'Северный ндебеле';

  @override
  String get norwegian => 'Норвежский';

  @override
  String get norwegianBokmal => 'Букмол';

  @override
  String get norwegianNynorsk => 'Новонорвежский';

  @override
  String get notNow => 'Не сейчас';

  @override
  String get notSet => 'Not set';

  @override
  String get noUploadLimits => 'No upload limits.';

  @override
  String get noUserFound => 'не найдено пользователей';

  @override
  String get noVideoSelected => 'Видео не выбрано';

  @override
  String get noVideosHaveBeenUploadedYet => 'No videos have been uploaded yet.';

  @override
  String get noVideosInHistoryYet => 'В истории пока нет видео';

  @override
  String get noVideosInWatchLaterPlaylist =>
      'Нет видео в плейлисте «Смотреть позже»';

  @override
  String get nyanja => 'Ньянджа';

  @override
  String get occitan => 'Окситанский';

  @override
  String get off => 'Выкл.';

  @override
  String get ojibwa => 'Оджибве';

  @override
  String get oldest => 'Самые старые';

  @override
  String onDate(String date) {
    return '$date';
  }

  @override
  String get oneDayAgo => '1 день назад';

  @override
  String get oneHourAgo => '1 час назад';

  @override
  String get oneMonthAgo => '1 месяц назад';

  @override
  String get onePlaylist => '1 плейлист';

  @override
  String get oneReply => '1 ответ';

  @override
  String get oneWeekAgo => '1 неделю назад';

  @override
  String get oneYearAgo => '1 год назад';

  @override
  String onHostPlatform(String platformHost) {
    return 'На платформе $platformHost';
  }

  @override
  String get onlineVideos => 'Онлайн видео';

  @override
  String get onlyHttpsUrls => 'Разрешены только URL-адреса HTTPS.';

  @override
  String onThePlatform(String instanceName) {
    return 'На платформе $instanceName';
  }

  @override
  String get oriyamacrolanguage => 'Ория';

  @override
  String get oromo => 'Оромо';

  @override
  String get orSignInWith => 'Или войдите с помощью';

  @override
  String get ossetian => 'Осетинский';

  @override
  String get owner => 'Owner';

  @override
  String get pakistanSignLanguage => 'Пакистанский жестовый язык';

  @override
  String get panjabi => 'Панджаби';

  @override
  String get password => 'Пароль';

  @override
  String get passwordUpdatedSuccessfully => 'Пароль успешно обновлен';

  @override
  String get pauseUpload => 'Pause upload';

  @override
  String get pauseVideo => 'Приостановить видео';

  @override
  String get peertubeOnBoardingDescription =>
      'С PeerTube вы выбрали независимость от крупных технологий! Вас ждут более 1700 независимых видеоплатформ.';

  @override
  String get peertubePlatforms => 'Платформы PeerTube';

  @override
  String get people => 'Люди';

  @override
  String peopleCanFindYouUsingUsername(String username, String host) {
    return 'Люди могут найти вас, используя @$username@$host';
  }

  @override
  String get persian => 'Иранский';

  @override
  String get phoneSettings => 'Настройки телефона';

  @override
  String get pin => 'Закрепить';

  @override
  String get plateformsHistory => 'История платформ';

  @override
  String get platformBanner => 'Баннер на платформе';

  @override
  String platformDeletionConfirmation(String instanceName) {
    return 'Вы уверены, что хотите удалить $instanceName из списка платформ? Чтобы снова получить к ней доступ, вам придется искать её вручную через приложение.';
  }

  @override
  String get platformDoesNotAllowRemoteContent =>
      'Ваша платформа не позволяет просматривать контент с других платформ.';

  @override
  String get platformHistory => 'История платформы';

  @override
  String get platformIndex => 'Индекс платформы';

  @override
  String get platformIndexHost => 'Индексный узел платформы';

  @override
  String platformInstanceName(String platformName) {
    return 'Платформа $platformName';
  }

  @override
  String platformIsNotResponding(String platformName) {
    return 'Платформа $platformName не отвечает, пожалуйста попробуйте позже.';
  }

  @override
  String get platformKeepItInMyList => 'Нет, сохранить её в моём списке';

  @override
  String get platformRemove => 'Да, удалить платформу';

  @override
  String get platforms => 'Платформы';

  @override
  String get platformUrl => 'Хост или URL платформы';

  @override
  String get playAll => 'Воспроизвести все';

  @override
  String get playbackSettings => 'Настройки воспроизведения';

  @override
  String get playlists => 'Плейлисты';

  @override
  String get playlistThumbnail => 'Заставка подборки';

  @override
  String get playVideo => 'Воспроизвести видео';

  @override
  String get pleaseChooseAPlatform =>
      'Выберите платформу, чтобы перейти на ее главную страницу.';

  @override
  String get pleaseContactYourPlatformAdministrator =>
      'Для получения более подробной информации о доступных вариантах обратитесь к администратору вашей платформы.';

  @override
  String get pleaseDescribeTheIssue => 'Пожалуйста, опишите проблему...';

  @override
  String get pleaseEnterAUrl => 'Пожалуйста, введите URL или хост';

  @override
  String get pleaseEnterYourPassword => 'Пожалуйста, введите ваш пароль.';

  @override
  String get pleaseEnterYourUsername =>
      'Пожалуйста, введите ваше имя пользователя.';

  @override
  String get polish => 'Польский';

  @override
  String get portugueseBrazilian => 'Португальский (бразильский)';

  @override
  String get portuguesePortugal => 'Португальский (Португалия)';

  @override
  String get presentation => 'презентация';

  @override
  String get preview => 'Preview';

  @override
  String get privacy => 'Конфиденциальность';

  @override
  String get privacyBreachOrDoxxing =>
      'Нарушение конфиденциальности или разглашение личных данных';

  @override
  String get privacyBreachOrDoxxingDescription =>
      'Содержит личную информацию, которая может быть использована для отслеживания, идентификации, связи или выдачи себя за другое лицо (например, имя, адрес, номер телефона, адрес электронной почты или данные кредитной карты).';

  @override
  String get private => 'Ограниченный доступ';

  @override
  String get profileSettings => 'Настройки профиля';

  @override
  String get public => 'Общедоступное';

  @override
  String get publish => 'Publish';

  @override
  String get publishVideosInThisChannel => '• Publish videos in this channel';

  @override
  String get pushto => 'Пушту';

  @override
  String get quechua => 'Ке́чуа';

  @override
  String get quotaExceeded => 'Quota exceeded';

  @override
  String get recentlyAdded => 'Недавно добавленные';

  @override
  String get recordAVideo => 'Record a video';

  @override
  String redirection(String platformName) {
    return 'Доступ к платформе $platformName';
  }

  @override
  String redirectionPlatform(String platformName) {
    return 'Вы перейдете на страницу платформы $platformName и выйдете из Обзора.';
  }

  @override
  String get reEnterYourNewPassword => 'Повторно введите новый пароль';

  @override
  String get refreshList => 'Обновить список';

  @override
  String get relevance => 'Актуальности';

  @override
  String get removeAvatar => 'Remove avatar';

  @override
  String get removeBanner => 'Remove banner';

  @override
  String removeInstanceDialog(String instanceName) {
    return 'Вы уверены, что хотите удалить $instanceName из списка платформ? Она по-прежнему будет отображаться в вашей истории.';
  }

  @override
  String get removeInstanceDialogCancel =>
      'Отменить и вернуться к моему списку';

  @override
  String get removeInstanceDialogConfirm => 'Да, снимите платформу';

  @override
  String get removeInstanceDialogHeader => 'Подтверждение';

  @override
  String get replace => 'Replace';

  @override
  String get report => 'Пожаловаться';

  @override
  String get reportAComment => 'Сообщить о комментарии';

  @override
  String get reportAnAccount => 'Пожаловаться на аккаунт';

  @override
  String get reportAVideo => 'Пожаловаться на видео';

  @override
  String get reportBug => 'Сообщить об ошибке';

  @override
  String reportVideo(String videoName) {
    return 'Пожаловаться на «$videoName»';
  }

  @override
  String get reset => 'Сброс';

  @override
  String get resetFilters => 'Сбросить фильтры';

  @override
  String get resumeUpload => 'Resume upload';

  @override
  String get retry => 'Retry';

  @override
  String get returnToHome => 'Вернуться на главную';

  @override
  String get romanian => 'Румынский';

  @override
  String get romansh => 'Романшский';

  @override
  String get rundi => 'Рунди';

  @override
  String get runningPlatform => 'Текущая платформа';

  @override
  String get russian => 'Русский';

  @override
  String get russianSignLanguage => 'Русский жестовый язык';

  @override
  String get samoan => 'Самоанский';

  @override
  String get sango => 'Санго';

  @override
  String get sardinian => 'Сардинский';

  @override
  String get saudiArabianSignLanguage => 'Арабский жестовый язык';

  @override
  String get save => 'Save';

  @override
  String get saveProfile => 'Сохранить профиль';

  @override
  String get saveToPlaylist => 'Сохранить в плейлист';

  @override
  String get saveVideoTo => 'Сохранить видео в...';

  @override
  String saveVideoToPlaylistDisplayname(String playlistDisplayname) {
    return 'Сохранить видео в $playlistDisplayname';
  }

  @override
  String get scienceTechnology => 'Наука и Технологии';

  @override
  String get scottishGaelic => 'Шотландский';

  @override
  String get search => 'Поиск';

  @override
  String get searchForAnotherPlatform => 'Поиск другой платформы';

  @override
  String get searchIndex => 'Поисковый индекс';

  @override
  String get searchIndexHost => 'Хост поискового индекса';

  @override
  String
  get searchIndexUsedToDisplayVideosInTheExploreSectionOfTheLocalAccount =>
      'Поисковый индекс, используемый для отображения видео в разделе Explore локальной учетной записи.';

  @override
  String get searchLanguage => 'Язык поиска';

  @override
  String get searchPeertubeContent => 'Поиск по содержимому PeerTube';

  @override
  String get searchPeertubePlatforms => 'Поиск платформ PeerTube';

  @override
  String get seeAll => 'Смотрите\nВсе';

  @override
  String get selectAll => 'Выбрать все';

  @override
  String get selectContentLanguages => 'Выбрать языки содержания';

  @override
  String get selectDownloadDirectory => 'Выберите каталог для загрузки';

  @override
  String get selectionOfPopularContent =>
      'Вот подборка популярного содержимого.';

  @override
  String get selectLanguage => 'Выбрать язык';

  @override
  String get selectPlaybackSpeed => 'Выберите скорость воспроизведения';

  @override
  String get selectTheme => 'Выбрать тему';

  @override
  String get sentryIsNotActivatedPleaseTryAgainLater =>
      'Функция не работает. Пожалуйста, повторите попытку позже.';

  @override
  String get sepiaDefeated => 'Сепия повержена';

  @override
  String get sepiaPeertubeMascot => 'Сепия, талисман PeerTube';

  @override
  String get sepiaPointing => 'Талисман Peertube, Сепия';

  @override
  String get sepiaTheCuttlefish => 'Каракатица Сепия';

  @override
  String get serbian => 'Сербский';

  @override
  String get serboCroatian => 'Сербохорватский';

  @override
  String get setAsFavoriteAccount => 'Установите любимую учетную запись';

  @override
  String get settings => 'Настройки';

  @override
  String get setYourPreferences =>
      'Настройте свои предпочтения, чтобы отображать содержимое, соответствующий вашим вкусам!';

  @override
  String get share => 'Поделиться';

  @override
  String get shona => 'Шона';

  @override
  String get shortestDuration => 'Самая короткая продолжительность';

  @override
  String get show => 'Показать';

  @override
  String get showFullHistory => 'Показать всю историю';

  @override
  String get showInformation => 'Показать информацию';

  @override
  String get showLess => 'Показать меньше';

  @override
  String get showMeThisAgain => 'Покажите мне это еще раз';

  @override
  String get showMore => 'Показать больше';

  @override
  String get showMorePlatforms => 'Показать больше платформ';

  @override
  String get showMoreVideos => 'Показать больше видео';

  @override
  String get showPassword => 'Показать пароль';

  @override
  String get showPlatformFeatures => 'Показать возможности платформы';

  @override
  String get sichuanYi => 'Носу';

  @override
  String get similarVideos => 'Похожие видео';

  @override
  String get simplifiedChinese => 'Упрощённый китайский';

  @override
  String get sindhi => 'Синдхи';

  @override
  String get sinhala => 'Сингальский';

  @override
  String get slovak => 'Словацкий';

  @override
  String get slovenian => 'Словенский';

  @override
  String get somali => 'Сомалийский';

  @override
  String get southAfricanSignLanguage => 'Южноафриканский жестовый язык';

  @override
  String get southernSotho => 'Сесото';

  @override
  String get southNdebele => 'Южный ндебеле';

  @override
  String get spamAdOrFalseNews => 'Спам, реклама или ложные новости';

  @override
  String get spamAdOrFalseNewsDescription =>
      'Содержит маркетинговые материалы, навязчивую рассылку, преднамеренно вводящие в заблуждение новости или иным образом вводящие в заблуждение значки/текст/метки. Пожалуйста, предоставьте авторитетные источники, чтобы сообщать об обманах.';

  @override
  String get spanishLatinAmerica => 'Испанский (Латинская Америка)';

  @override
  String get spanishSpain => 'Испанский (Испания)';

  @override
  String get speed => 'Скорость';

  @override
  String get sports => 'Спорт';

  @override
  String get startAt => 'Начало в';

  @override
  String get startDownload => 'Начать загрузку';

  @override
  String startsAt(String duration) {
    return 'Начинается с $duration';
  }

  @override
  String startsAtAndStopsAt(String startDuration, String stopTime) {
    return 'Начинается с $startDuration и заканчивается на $stopTime';
  }

  @override
  String get stopAt => 'Конец на';

  @override
  String stopsAt(String duration) {
    return 'Остановка на $duration';
  }

  @override
  String get submit => 'Отправить';

  @override
  String get subscribe => 'Подписаться';

  @override
  String get subtitlesCc => 'Субтитры';

  @override
  String get success => 'Успешно';

  @override
  String get sundanese => 'Сунданский';

  @override
  String get support => 'Поддержка';

  @override
  String get swahilimacrolanguage => 'Суахили';

  @override
  String get swati => 'Свати';

  @override
  String get swedish => 'Шведский';

  @override
  String get swedishSignLanguage => 'Шведский жестовый язык';

  @override
  String switchToPlatformInstanceName(String platformName) {
    return 'Переход на платформу $platformName';
  }

  @override
  String get switchToThisAccount => 'Переключитесь на эту учетную запись';

  @override
  String get systemTheme => 'Системная';

  @override
  String get tagalog => 'Тагальский';

  @override
  String get tags => 'Метки';

  @override
  String get tahitian => 'Таитянский';

  @override
  String get tajik => 'Таджикский';

  @override
  String get takeAPhoto => 'Сделайте фото';

  @override
  String get tamil => 'Тамильский';

  @override
  String get tatar => 'Татарский';

  @override
  String get telugu => 'Телугу';

  @override
  String get thai => 'Тайский';

  @override
  String get thankYouForYourReport => 'Спасибо за вашу жалобу!';

  @override
  String get theme => 'Тема';

  @override
  String get themeMode => 'Выбрать тему';

  @override
  String get theVerificationCodeIsNotValid =>
      'Код подтверждения недействителен.';

  @override
  String get thisChannelDoesNotHavePlaylists => 'Этот канал не имеет подборок.';

  @override
  String get thisCommentHasBeenDeleted => 'Этот комментарий был удален';

  @override
  String get thisDataIsOnlyStoredOnYourPhone =>
      'Эти данные хранятся только на вашем телефоне.';

  @override
  String get thisFeatureIsNotAvailableYet =>
      'This feature is not available yet.';

  @override
  String get thisFileTypeIsNotAllowed => 'This file type is not allowed.';

  @override
  String get thisTimecodeAlreadyExists => 'This timecode already exists';

  @override
  String thisUrlDoesNotWork(String error) {
    return 'Этот URL-адрес не работает: $error';
  }

  @override
  String get thumbnails => 'Миниатюры';

  @override
  String get thumbnailsReportDescription =>
      'Вышеуказанное можно увидеть только в виде миниатюр.';

  @override
  String get tibetan => 'Тибетский';

  @override
  String get tigrinya => 'Тигринья';

  @override
  String get timecodeExceedsVideoDuration => 'Timecode exceeds video duration';

  @override
  String get title => 'Title';

  @override
  String toInstanceName(String instanceName) {
    return 'на $instanceName';
  }

  @override
  String get tokiPona => 'Toki Pona';

  @override
  String get tongaTongaIslands => 'Тонганский';

  @override
  String totalChannels(String channelscount) {
    return '$channelscount каналов';
  }

  @override
  String totalComments(String commentsCount) {
    return '$commentsCount комментариев';
  }

  @override
  String totalFollowers(String followerscount) {
    return '$followerscount подписчиков';
  }

  @override
  String totalPlaylists(String count) {
    return '$count плейлистов';
  }

  @override
  String totalReplies(int count) {
    return '$count ответов';
  }

  @override
  String totalUsers(String usersCount) {
    return '$usersCount пользователей';
  }

  @override
  String totalVideos(String total) {
    return '$total видео';
  }

  @override
  String totalVideosDisplayed(String totalVideos) {
    return '$totalVideos отображаемых видео';
  }

  @override
  String totalViewers(String viewers) {
    return '$viewers зрителей';
  }

  @override
  String totalViews(String viewsCount) {
    return '$viewsCount просмотров';
  }

  @override
  String get toUseThisFeatureGoToThePeertubeWebApplication =>
      'To use this feature, go to the Peertube web application.';

  @override
  String get traditionalChinese => 'Традиционный китайский';

  @override
  String get travels => 'Путешествия';

  @override
  String get trending => 'В тренде';

  @override
  String get tsonga => 'Тсонга';

  @override
  String get tswana => 'Тсвана';

  @override
  String get turkish => 'Турецкий';

  @override
  String get turkmen => 'Туркменский';

  @override
  String get twi => 'Чви';

  @override
  String get twoFactorAuthentication => 'Двухфакторная аутентификация';

  @override
  String get twoFactorAuthenticationDescription =>
      'Двухфакторная аутентификация добавляет дополнительный уровень безопасности вашей учетной записи, требуя числовой код с другого устройства (чаще всего с мобильных телефонов) при входе в систему.';

  @override
  String get uighur => 'Уйгурский';

  @override
  String get ukrainian => 'Украинский';

  @override
  String get unableToConnect => 'Невозможно подключиться';

  @override
  String get unauthorizedAction => 'Несанкционированное действие';

  @override
  String get unbookmarkedPlatforms => 'Несохранённые платформы';

  @override
  String get unknownLanguage => 'Неизвестный язык';

  @override
  String get unknownVersion => 'Неизвестная версия';

  @override
  String get unlisted => 'Скрытое';

  @override
  String get unpin => 'Развернуть';

  @override
  String get unsubscribe => 'Отписаться';

  @override
  String get unsupportedVersion => 'Неподдерживаемая версия';

  @override
  String get update => 'Update';

  @override
  String get updateAvatar => 'Update avatar';

  @override
  String get updateBanner => 'Update banner';

  @override
  String get updateMyInterests => 'Обновить мои интересы';

  @override
  String get updatePlaylist => 'Изменить плейлист';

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
  String get urdu => 'Урду';

  @override
  String get username => 'Имя пользователя';

  @override
  String get uzbek => 'Узбекский';

  @override
  String get valencian => 'Валенсийский';

  @override
  String get vehicles => 'Автомобили';

  @override
  String get venda => 'Венда';

  @override
  String get version => 'Версия';

  @override
  String get versionTooOld => 'Версия этой платформы слишком старая.';

  @override
  String videoAddedInPlaylist(String displayname) {
    return 'Видео добавлено в $displayname';
  }

  @override
  String get videoChannel => 'Видео канал';

  @override
  String get videoChannelBanner => 'Баннер видео канала';

  @override
  String get videoChannelFederatedFromThisPlatform =>
      'Видеоканал, объединенный с этой платформой:';

  @override
  String videochannelFollowersCount(String followersCount) {
    return '$followersCount подписчиков';
  }

  @override
  String get videoChannelManagedBy => 'Видеоканал под управлением';

  @override
  String get videoDeletedFromDownloads => 'Видео удалено из загрузок';

  @override
  String get videoDeletedSuccessfully => 'Video deleted successfully';

  @override
  String get videoFilters => 'Видеофильтры';

  @override
  String get videoItem => 'Видеоматериал';

  @override
  String get videoList => 'Список видео';

  @override
  String get videoProgressIndicator => 'Индикатор прогресса видео';

  @override
  String videoRemovedFromPlaylist(String displayname) {
    return 'Видео удалено из $displayname';
  }

  @override
  String get videos => 'Видео';

  @override
  String get videoSettings => 'Настройки видео';

  @override
  String get vietnamese => 'Вьетнамский';

  @override
  String get viewAllMyChannels => 'View all my channels';

  @override
  String get viewChannelActivity => 'View channel activity';

  @override
  String get views => 'просмотры';

  @override
  String get viewVideoActivity => 'View video activity';

  @override
  String get violentOrRepulsive => 'Жестокий или отталкивающий';

  @override
  String get violentOrRepulsiveDescription =>
      'Содержит оскорбительные, агрессивные или грубые выражения или иконографию.';

  @override
  String get vodVideos => 'Видео по запросу';

  @override
  String get volume => 'Громкость';

  @override
  String get walloon => 'Валлонский';

  @override
  String get watchLater => 'Смотреть позже';

  @override
  String get watchThisVideo => 'Смотреть видео';

  @override
  String weeksAgo(int number) {
    return '$number недель назад';
  }

  @override
  String get welcomeOnPeertube => 'Добро пожаловать в PeerTube!';

  @override
  String get welsh => 'Валлийский';

  @override
  String weRecommendUsingAndroidMinVersion(String androidMinVersion) {
    return 'На вашем устройстве установлена старая версия Android. Мы рекомендуем использовать Android $androidMinVersion или более позднюю версию для получения наилучших впечатлений.';
  }

  @override
  String weRecommendUsingiOSMinVersion(String iosMinVersion) {
    return 'На вашем устройстве установлена старая версия iOS. Мы рекомендуем использовать iOS $iosMinVersion или более позднюю версию для получения наилучших впечатлений.';
  }

  @override
  String get westernFrisian => 'Западнофризский';

  @override
  String get whatIsALocalAccount => 'Что такое локальная учетная запись?';

  @override
  String get wolof => 'Волоф';

  @override
  String get wordSeparator => ' ';

  @override
  String get worstMatch => 'Худший результат';

  @override
  String get xhosa => 'Коса';

  @override
  String yearsAgo(int number) {
    return '$number лет назад';
  }

  @override
  String get yiddish => 'Идиш';

  @override
  String get yoruba => 'Йоруба';

  @override
  String get youAreAboutToDeleteThisAccount =>
      'Вы собираетесь удалить эту учетную запись. Это приведет к завершению сеанса для этой учетной записи.';

  @override
  String get youAreAboutToLogOut =>
      'Вы собираетесь выйти из системы. Это приведет к завершению сеанса для этой учетной записи.';

  @override
  String get youAreCurrentlyOnThePlatform =>
      'Вы сейчас находитесь на платформе:';

  @override
  String get youCanTSelectMoreThan20Items =>
      'Вы не сможете выбрать более 20 элементов, если не выберете все.';

  @override
  String get youHaveBeenDisconnectedFromYourAccountPleaseLogInAgain =>
      'Вы были отключены от своей учетной записи. Пожалуйста, войдите в систему снова.';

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
    return 'Ваш текущий адрес электронной почты - $userEmail. Он никогда не показывается публике.';
  }

  @override
  String get yourDeviceIsNotOfficiallySupported =>
      'Ваше устройство официально не поддерживается.';

  @override
  String get yourLocalAccountAllowsYouTo =>
      'Ваша локальная учетная запись позволяет вам:';

  @override
  String get yourLocalAccountAllowsYouTo1 => 'открывайте для себя новые видео';

  @override
  String get yourLocalAccountAllowsYouTo2 => 'просмотреть историю';

  @override
  String get yourLocalAccountAllowsYouTo3 =>
      'добавить видео для просмотра позже';

  @override
  String get yourOtherAccounts => 'Другие ваши аккаунты';

  @override
  String get yourQuotaIsExhausted => 'Your quota is exhausted.';

  @override
  String yourReportWillBeSentToModeratorsOfCurrenthost(String currenthost) {
    return 'Ваша жалоба будет отправлена модераторам $currenthost.';
  }

  @override
  String
  yourReportWillBeSentToModeratorsOfCurrenthostAndWillBeForwardedToTheVideoOriginVideodetailsAccountHostToo(
    String currenthost,
    String otherHost,
  ) {
    return 'Ваша жалоба будет отправлена модераторам $currenthost и также будет перенаправлена автору видео ($otherHost).';
  }

  @override
  String get youWillNoLongerBeAbleToWatchThisVideoOffline =>
      'Вы больше не сможете смотреть это видео в автономном режиме.';

  @override
  String get zhuang => 'Чжуанский';

  @override
  String get zulu => 'Зулу';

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
