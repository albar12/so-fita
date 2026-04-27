import '/path.dart';

extension TokenExtension on Token {
  TokenRealm toRealm() {
    return TokenRealm(token, refreshToken);
  }
}

extension TokenRealmExtension on TokenRealm {
  Token toModel() {
    return Token(token: token, refreshToken: refreshToken);
  }
}
