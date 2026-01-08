import 'dart:async';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:path/path.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sqflite/sqflite.dart';

part 'database.g.dart';

class DatabaseHelper {
  static const int _version = 4;

  static Future<String> getPath() async =>
      join(await getDatabasesPath(), 'peertube_database.db');

  static void _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  static FutureOr<void> _onCreate(Database db, int version) async {
    await db.execute('''
        CREATE TABLE LocalWatchLaterPlaylistElement (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          videoUuid TEXT UNIQUE NOT NULL,
          host TEXT NOT NULL,
          name TEXT NOT NULL,
          previewPath TEXT,
          duration INTEGER NOT NULL,
          channelDisplayName TEXT NOT NULL,
          positionInPlaylist INTEGER
        );
      ''');
    await db.execute('''
      CREATE TABLE LocalHistoryElement (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        videoUuid TEXT UNIQUE NOT NULL,
        host TEXT NOT NULL,
        name TEXT NOT NULL,
        previewPath TEXT,
        duration INTEGER NOT NULL,
        channelDisplayName TEXT NOT NULL,
        currentPosition INTEGER NOT NULL,
        watchedAt INTEGER NOT NULL
      );
    ''');
    await db.execute('''
      CREATE TABLE ConnectedAccount (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL,
        host TEXT NOT NULL,
        displayName TEXT NOT NULL,
        avatarUrl TEXT,
        isFavorite INTEGER NOT NULL,
        lastAccess INTEGER NOT NULL,
        UNIQUE (username, host)
      );
      ''');

    await db.insert('ConnectedAccount', {
      'username': 'sepia',
      'host': 'localhost',
      'displayName': 'Local Account',
      'avatarUrl':
          'https://www.peppercarrot.com/0_sources/0ther/framasoft/hi-res/2021-10-12_G1_Peertube_by-David-Revoy.jpg',
      'isFavorite': 0,
      'lastAccess': DateTime.now().millisecondsSinceEpoch,
    });

    await db.execute('''
      CREATE TABLE PlatformHistoryElement (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        host TEXT NOT NULL,
        name TEXT NOT NULL,
        avatarUrl TEXT,
        bookmarked INTEGER NOT NULL,
        lastAccess INTEGER NOT NULL,
        accountId INTEGER NOT NULL,
        FOREIGN KEY (accountId) REFERENCES ConnectedAccount (id) ON DELETE CASCADE
      );
      ''');
    await db.execute('''
      CREATE TABLE DownloadEntry (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      accountId INTEGER NOT NULL,
      host TEXT NOT NULL,
      status INTEGER NOT NULL,
      channelName TEXT NOT NULL,
      audioOnly BOOLEAN NOT NULL,
      errorMessage TEXT,
      downloadedAt INTEGER NOT NULL,
      videoDownloadedUuid TEXT NOT NULL,
      name TEXT NOT NULL,
      views INTEGER NOT NULL,
      thumbnailUrl TEXT NOT NULL,
      filePath TEXT NOT NULL,
      description TEXT,
      uuid TEXT NOT NULL,
      shortUUID TEXT NOT NULL,
      isLocal BOOLEAN,
      duration INTEGER NOT NULL,
      aspectRatio REAL,
      likes INTEGER NOT NULL,
      dislikes INTEGER NOT NULL,
      previewPath TEXT,
      createdAt INTEGER NOT NULL,
      updatedAt INTEGER NOT NULL,
      publishedAt INTEGER NOT NULL,
      originallyPublishedAt INTEGER,
      isLive BOOLEAN NOT NULL,
      url TEXT,
      FOREIGN KEY (accountId) REFERENCES ConnectedAccount (id) ON DELETE CASCADE,
      UNIQUE (videoDownloadedUuid, accountId)
      );
    ''');
    await db.execute('''
      CREATE TABLE VideoUpload (
        uploadId TEXT PRIMARY KEY NOT NULL,
        accountId INTEGER NOT NULL,
        filePath TEXT NOT NULL,
        isManageFinished INTEGER NOT NULL,
        createdAt INTEGER NOT NULL,
        status INTEGER NOT NULL,
        thumbnailFilePath TEXT,
        videoUuid TEXT,
        captions TEXT,        -- JSON string
        chapters TEXT,        -- JSON string
        filename TEXT,
        name TEXT NOT NULL,
        channelId INTEGER NOT NULL,
        description TEXT,
        privacy INTEGER,
        category INTEGER,
        licence INTEGER,
        language TEXT,
        waitTranscoding INTEGER,
        generateTranscription INTEGER,
        support TEXT,
        nsfw INTEGER,
        nsfwSummary TEXT,
        nsfwFlags TEXT,           -- JSON string
        tags TEXT,                -- JSON string
        commentsPolicy INTEGER,
        downloadEnabled INTEGER,
        originallyPublishedAt TEXT,
        scheduleUpdate TEXT,      -- JSON string
        videoPasswords TEXT,       -- JSON string
        FOREIGN KEY (accountId) REFERENCES ConnectedAccount (id) ON DELETE CASCADE
      );
    ''');
  }

  static FutureOr<void> _onUpgrade(
    Database db,
    int oldVersion,
    int newVersion,
  ) async {
    try {
      if (oldVersion < 2) {
        final tables = [
          'LocalWatchLaterPlaylistElement',
          'LocalHistoryElement',
          'PlatformHistoryElement',
        ];

        for (final table in tables) {
          await db.execute('ALTER TABLE $table RENAME COLUMN domain TO host');

          await db.execute('''
            UPDATE $table
            SET host = REPLACE(host, 'https://', '')
          ''');
        }
      }
      if (oldVersion < 3) {
        await db.execute('''
          CREATE TABLE DownloadEntry (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          accountId INTEGER NOT NULL,
          host TEXT NOT NULL,
          status INTEGER NOT NULL,
          channelName TEXT NOT NULL,
          audioOnly BOOLEAN NOT NULL,
          errorMessage TEXT,
          downloadedAt INTEGER NOT NULL,
          videoDownloadedUuid TEXT NOT NULL,
          name TEXT NOT NULL,
          views INTEGER NOT NULL,
          thumbnailUrl TEXT NOT NULL,
          filePath TEXT NOT NULL,
          description TEXT,
          uuid TEXT NOT NULL,
          shortUUID TEXT NOT NULL,
          isLocal BOOLEAN,
          duration INTEGER NOT NULL,
          aspectRatio REAL,
          likes INTEGER NOT NULL,
          dislikes INTEGER NOT NULL,
          previewPath TEXT,
          createdAt INTEGER NOT NULL,
          updatedAt INTEGER NOT NULL,
          publishedAt INTEGER NOT NULL,
          originallyPublishedAt INTEGER,
          isLive BOOLEAN NOT NULL,
          url TEXT,
          FOREIGN KEY (accountId) REFERENCES ConnectedAccount (id) ON DELETE CASCADE,
          UNIQUE (videoDownloadedUuid, accountId)
          );
      ''');
      }
      if (oldVersion < 4) {
        await db.execute('''
          CREATE TABLE VideoUpload (
            uploadId TEXT PRIMARY KEY NOT NULL,
            accountId INTEGER NOT NULL,
            filePath TEXT NOT NULL,
            isManageFinished INTEGER NOT NULL,
            createdAt INTEGER NOT NULL,
            status INTEGER NOT NULL,
            thumbnailFilePath TEXT,
            videoUuid TEXT,
            captions TEXT,        -- JSON string
            chapters TEXT,        -- JSON string
            filename TEXT,
            name TEXT NOT NULL,
            channelId INTEGER NOT NULL,
            description TEXT,
            privacy INTEGER,
            category INTEGER,
            licence INTEGER,
            language TEXT,
            waitTranscoding INTEGER,
            generateTranscription INTEGER,
            support TEXT,
            nsfw INTEGER,
            nsfwSummary TEXT,
            nsfwFlags TEXT,           -- JSON string
            tags TEXT,                -- JSON string
            commentsPolicy INTEGER,
            downloadEnabled INTEGER,
            originallyPublishedAt TEXT,
            scheduleUpdate TEXT,      -- JSON string
            videoPasswords TEXT,       -- JSON string
            FOREIGN KEY (accountId) REFERENCES ConnectedAccount (id) ON DELETE CASCADE
          );
        ''');
      }
    } catch (e) {
      if (Platform.isAndroid &&
          (await DeviceInfoPlugin().androidInfo).version.sdkInt < 30) {
        await removeDatabase();
        await _onCreate(db, newVersion);
      } else {
        rethrow;
      }
    }
  }

  static Future<Database> initializeDatabase() async {
    return openDatabase(
      await getPath(),
      version: _version,
      onConfigure: _onConfigure,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  static Future<void> removeDatabase() async =>
      await deleteDatabase(await getPath());
}

@Riverpod(keepAlive: true)
Database database(Ref ref) => throw UnimplementedError();
