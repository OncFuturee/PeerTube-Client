import 'package:peertube/features/account/connected_account/connected_account_model.dart';
import 'package:peertube/shared/shared.dart';
import 'package:sqflite/sqflite.dart';

class ConnectedAccountService {
  final SharedUtility sharedUtility;
  final Database database;

  ConnectedAccountService({
    required this.sharedUtility,
    required this.database,
  });

  Future<ConnectedAccountSQL> addConnectedAccount({
    required String username,
    required String host,
    required String displayName,
    String? avatarUrl,
    required bool favoriteIfNoneExists,
  }) async {
    bool finalIsFavorite = favoriteIfNoneExists;
    if (favoriteIfNoneExists) {
      final existingFavorite = await getFavoriteAccount();
      if (existingFavorite != null) {
        finalIsFavorite = false;
      }
    }

    final account = ConnectedAccountSQL(
      username: username,
      host: host,
      displayName: displayName,
      avatarUrl: avatarUrl,
      isFavorite: finalIsFavorite,
      lastAccess: DateTime.now(),
    );

    try {
      final id = await database.insert(
        'ConnectedAccount',
        account.toMap(),
        conflictAlgorithm: ConflictAlgorithm.fail,
      );

      final result = await database.query(
        'ConnectedAccount',
        where: 'id = ?',
        whereArgs: [id],
      );

      return ConnectedAccountSQL.fromMap(result.first);
    } on DatabaseException catch (e) {
      if (e.isUniqueConstraintError(
        'ConnectedAccount.username, ConnectedAccount.host',
      )) {
        throw AccountAlreadyExistsException();
      } else {
        throw Exception(e);
      }
    }
  }

  Future<List<ConnectedAccountSQL>> listAllAccountsByLastAccess() async {
    final List<Map<String, dynamic>> result = await database.query(
      'ConnectedAccount',
      orderBy: 'lastAccess DESC',
    );

    return result.map((map) => ConnectedAccountSQL.fromMap(map)).toList();
  }

  Future<ConnectedAccountSQL?> getFavoriteAccount() async {
    final List<Map<String, dynamic>> result = await database.query(
      'ConnectedAccount',
      where: 'isFavorite = ?',
      whereArgs: [1],
    );

    if (result.isNotEmpty) {
      return ConnectedAccountSQL.fromMap(result.first);
    }

    return null;
  }

  Future<ConnectedAccountSQL> getAccountByUsernameAndHost(
    String username,
    String host,
  ) async {
    final result = await database.query(
      'ConnectedAccount',
      where: 'username = ? AND host = ?',
      whereArgs: [username, host],
    );

    if (result.isNotEmpty) {
      return ConnectedAccountSQL.fromMap(result.first);
    }
    throw (Exception('Did not find any account with this userWithHost field'));
  }

  Future<ConnectedAccountSQL> getAccountById(int id) async {
    final result = await database.query(
      'ConnectedAccount',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (result.isNotEmpty) {
      return ConnectedAccountSQL.fromMap(result.first);
    } else {
      throw Exception('No account found for ID $id');
    }
  }

  Future<ConnectedAccountSQL> getLocalAccount() async {
    return await getAccountByUsernameAndHost('sepia', 'localhost');
  }

  Future<void> updateLastAccessForIds(List<int?> ids) async {
    final validIds = ids.whereType<int>().toList();

    if (validIds.isEmpty) return;

    final now = DateTime.now().millisecondsSinceEpoch;

    final idsPlaceholder = validIds.map((_) => '?').join(', ');
    await database.rawUpdate(
      '''
    UPDATE ConnectedAccount 
    SET lastAccess = ? 
    WHERE id IN ($idsPlaceholder)
    ''',
      [now, ...validIds],
    );
  }

  Future<void> deleteAccount(int? id) async {
    if (id == null) return;

    final rowsDeleted = await database.delete(
      'ConnectedAccount',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (rowsDeleted == 0) {
      throw Exception('No account found with ID $id to delete');
    }
  }

  Future<void> changeFavoriteAccount(int newFavoriteAccountId) async {
    await database.transaction((txn) async {
      await txn.update('ConnectedAccount', {'isFavorite': 0});

      final count = await txn.update(
        'ConnectedAccount',
        {'isFavorite': 1},
        where: 'id = ?',
        whereArgs: [newFavoriteAccountId],
      );

      if (count == 0) {
        throw Exception('No account found with ID $newFavoriteAccountId');
      }
    });
  }

  Future<void> updateAccountField(
    int id,
    Map<String, dynamic> fieldsToUpdate,
  ) async {
    final rowsUpdated = await database.update(
      'ConnectedAccount',
      fieldsToUpdate,
      where: 'id = ?',
      whereArgs: [id],
    );

    if (rowsUpdated == 0) {
      throw Exception('No account found with ID $id to update');
    }
  }

  Future<void> updateDisplayName(int id, String displayName) async {
    await updateAccountField(id, {'displayName': displayName});
  }

  Future<void> updateAvatarUrl(int id, String? avatarUrl) async {
    await updateAccountField(id, {'avatarUrl': avatarUrl});
  }
}

class AccountAlreadyExistsException implements Exception {
  final String message;

  AccountAlreadyExistsException([this.message = 'Account already exists']);

  @override
  String toString() => message;
}
