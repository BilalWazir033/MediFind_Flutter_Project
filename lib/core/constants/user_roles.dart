class UserRoles {
  static const user = 'User';
  static const pharmacy = 'Pharmacy';
  static const admin = 'Admin';

  static const choices = <String>[user, pharmacy, admin];

  static String label(String? role) {
    switch (role?.trim().toLowerCase()) {
      case 'pharmacy':
      case 'pharmacy owner':
        return 'Pharmacy Owner';
      case 'admin':
        return 'Admin';
      default:
        return 'User';
    }
  }

  static String normalize(String? role) {
    switch (role?.trim().toLowerCase()) {
      case 'pharmacy':
      case 'pharmacy owner':
        return pharmacy;
      case 'admin':
        return admin;
      default:
        return user;
    }
  }
}

