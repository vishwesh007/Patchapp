/// Bundle Manifest
/// Lists all files in bundled patches for asset extraction
library;

/// Map of patch name to list of files (excluding patch.txt which is handled separately)
const Map<String, List<String>> bundledPatchFiles = {
  'AE_PermDecryptor': ['a.dex', 'SmaliToChange.smali'],
  'AddNewIds': ['a.dex'],
  'Anti_Analytics_2023 (1)': [],
  'AntiAnalytics7': [],
  'AppClone': ['instruments.zip', 'classes.dex'],
  'AppClone_full': ['instruments.zip', 'classes.dex'],
  'AutoCloseApp': ['AutoCloseApp.zip'],
  'BackupTool_b11': ['a', 'BackupTool_code/a.smali', 'BackupTool_code/b.smali', 'BackupTool_code/BackupTool.smali', 'BackupTool_code/BackupToolActivity.smali', 'BackupTool_code/c.smali', 'BackupTool_code/d.smali', 'BackupTool_code/e.smali', 'BackupTool_code/f.smali', 'BackupTool_code/g.smali', 'BackupTool_code/h.smali', 'BackupTool_code/i.smali', 'BackupTool_code/j.smali', 'BackupTool_code/k.smali', 'BackupTool_code/l.smali', 'BackupTool_code/m.smali'],
  'app_2_atv': ['banner.png'],
  'backup_restore_patch': ['BackupRestoreData.smali', 'BackupRestoreData\$100000001.smali', 'BackupRestoreData\$100000001\$100000000.smali', 'BackupRestoreData\$100000002.smali', 'BackupRestoreData\$100000005.smali', 'BackupRestoreData\$100000005\$100000004.smali', 'BackupRestoreData\$100000005\$100000004\$100000003.smali', 'BackupRestoreData\$100000008.smali', 'BackupRestoreData\$100000008\$100000007.smali', 'BackupRestoreData\$100000008\$100000007\$100000006.smali', 'BackupRestoreData\$100000009.smali', 'BackupRestoreData\$100000010.smali'],
  'ChangeIcon': ['44hd.png', 'a.dex'],
  'chmod_patch': ['Shell.smali', 'Shell\$100000000.smali'],
  'ClearApplicationData': ['a', 'b'],
  'Del_Facebook_20220927': ['BuildActivity.smali'],
  'DelFacebook': ['BuildActivity.smali'],
  'DisableSentry+v3': [],
  'DocumentsProvider': ['files.zip'],
  'ExpirationDate': ['ExpirationDate.zip'],
  'Google_Maps': [],
  'No+Hide+Icon': [],
  'NoAlert': [],
  'PermissionDescription': ['a'],
  'RemoveIdsAbsentRes': ['a.dex'],
  'Sound_Start_App': ['RizalMp3.smali', 'RizalVoice.smali', 'rizalwelcome.mp3'],
  'StaticAnonymous': ['DeviceID.smali'],
  'StaticAnonymous+AdvertisingIdClient': ['DeviceID.smali'],
  'TileAdd_Name_Activity': ['icon_tile.png', 'MTileService.smali'],
  'TileAdd_No_Activity': ['icon_tile.png', 'MTileService.smali'],
  'ToastEveryMinute': ['ToastEveryMinute.zip'],
  'Xcrash+fabric': ['p.smali'],
  'Xcrash+fabric_fix': ['p.smali'],
  'no_BANNER': [],
  'password_v2': ['smali.zip'],
  'password_v2_fixxx': ['smali.zip'],
  'remove_splits_new2': [],
};

/// Get all files for a patch including patch.txt
List<String> getAllFilesForPatch(String patchName) {
  final files = ['patch.txt'];
  final extraFiles = bundledPatchFiles[patchName];
  if (extraFiles != null) {
    files.addAll(extraFiles);
  }
  return files;
}
