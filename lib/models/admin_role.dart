enum AdminPermission {
  manageUniversities,
  manageMajors,
  manageCutoffs,
  manageAds,
  manageAdmins,
  viewOwnAds,
}

class AdminRole {
  final String key;
  final String label;
  final Set<AdminPermission> permissions;

  const AdminRole({
    required this.key,
    required this.label,
    required this.permissions,
  });

  bool hasPermission(AdminPermission permission) => permissions.contains(permission);

  static const superAdmin = AdminRole(
    key: 'super_admin',
    label: 'Super Admin',
    permissions: {
      AdminPermission.manageUniversities,
      AdminPermission.manageMajors,
      AdminPermission.manageCutoffs,
      AdminPermission.manageAds,
      AdminPermission.manageAdmins,
      AdminPermission.viewOwnAds,
    },
  );

  static const contentEditor = AdminRole(
    key: 'content_editor',
    label: 'Content Editor',
    permissions: {
      AdminPermission.manageUniversities,
      AdminPermission.manageMajors,
      AdminPermission.manageCutoffs,
      AdminPermission.viewOwnAds,
    },
  );

  static const adManager = AdminRole(
    key: 'ad_manager',
    label: 'Ad Manager',
    permissions: {
      AdminPermission.manageAds,
      AdminPermission.viewOwnAds,
    },
  );

  static List<AdminRole> get defaults => [superAdmin, contentEditor, adManager];

  static AdminRole fromKey(String key) {
    return defaults.firstWhere(
      (role) => role.key == key,
      orElse: () => contentEditor,
    );
  }
}