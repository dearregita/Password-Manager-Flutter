class Account {
  String siteName;
  String username;
  String password;

  Account({
    required this.siteName,
    required this.username,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
        'siteName': siteName,
        'username': username,
        'password': password,
      };

  factory Account.fromJson(Map<String, dynamic> json) {
    return Account(
      siteName: json['siteName'],
      username: json['username'],
      password: json['password'],
    );
  }
}
