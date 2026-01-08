import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

@immutable
class TokenAPI {
  final String accessToken;
  final String refreshToken;
  final String tokenType;

  const TokenAPI({
    required this.accessToken,
    required this.refreshToken,
    required this.tokenType,
  });

  factory TokenAPI.fromJson(Map<String, dynamic> json) {
    return TokenAPI(
      accessToken: json['access_token'] as String,
      refreshToken: json['refresh_token'] as String,
      tokenType: json['token_type'] as String,
    );
  }
}
