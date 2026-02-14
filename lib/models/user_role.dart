enum UserRole {
  user,
  manager,
  chief,
  director;

  String get displayName {
    switch (this) {
      case UserRole.user:
        return 'User';
      case UserRole.manager:
        return 'Manager';
      case UserRole.chief:
        return 'Chief';
      case UserRole.director:
        return 'Director';
    }
  }

  int get level {
    switch (this) {
      case UserRole.user:
        return 1;
      case UserRole.manager:
        return 2;
      case UserRole.chief:
        return 3;
      case UserRole.director:
        return 4;
    }
  }
}
