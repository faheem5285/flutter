import 'dart:io';

import 'package:device_info/device_info.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:salesafe/utills/showMessages.dart';

class PermissionManager {
  Future<Map<Permission, PermissionStatus>> requestPermissions(
      BuildContext context) async {
    try {
      Map<Permission, PermissionStatus> permissionStatuses = {};

      if (Platform.isAndroid) {
        final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
        final AndroidDeviceInfo info = await deviceInfoPlugin.androidInfo;
        if ((info.version.sdkInt) >= 33) {
          permissionStatuses[Permission.manageExternalStorage] =
              await Permission.manageExternalStorage.request();
        } else {
          permissionStatuses[Permission.storage] =
              await Permission.storage.request();
        }
      }
      permissionStatuses[Permission.microphone] =
          await Permission.microphone.request();
      permissionStatuses[Permission.location] =
          await Permission.location.request();

      return permissionStatuses;
    } catch (e) {
      debugPrint('Error requesting permissions: $e');
      return {};
    }
  }

  Future<bool> checkPermissions() async {
    try {
      PermissionStatus storageStatus=PermissionStatus.denied;
      if (Platform.isAndroid) {
        final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
        final AndroidDeviceInfo info = await deviceInfoPlugin.androidInfo;
        if ((info.version.sdkInt) >= 33) {
           storageStatus = await Permission.manageExternalStorage.status;
        } else {
           storageStatus = await Permission.storage.status;
        }
      }
      PermissionStatus microphoneStatus = await Permission.microphone.status;
      PermissionStatus locationStatus = await Permission.location.status;


      return microphoneStatus.isGranted &&
          locationStatus.isGranted &&
          storageStatus.isGranted;
    } catch (e) {
      debugPrint('Error checking permissions: $e');
      return false;
    }
  }

  Future<void> handlePermissionDenied(
      BuildContext context, Permission permission) async {
    bool isOpened = await openAppSettings();
    if (!isOpened) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Could not open app settings.'),
      ));
    }
  }

  Future<void> handlePermissionPermanentlyDenied(
      BuildContext context, Permission permission) async {
    bool isOpened = await openAppSettings();
    if (!isOpened) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Could not open app settings.'),
      ));
    }
  }

  Future<void> checkAndHandlePermissions(Map<Permission, PermissionStatus> permissionStatuses,BuildContext context)async{
    if (permissionStatuses.isNotEmpty) {
      permissionStatuses.forEach((permission, status) {
        switch (status) {
          case PermissionStatus.granted:
            print('${permission.toString().split('.')[1]}: Granted');
            ShowMessage.toast("${permission.toString().split('.')[1].toUpperCase()} Permission Granted");
            break;
          case PermissionStatus.denied:
            print('${permission.toString().split('.')[1]}: Denied');
            ShowMessage.toast("${permission.toString().split('.')[1]} Permission Denied");
            handlePermissionDenied(context,permission);
            break;
          case PermissionStatus.restricted:
            print('${permission.toString().split('.')[1]}: Restricted');
            ShowMessage.toast("${permission.toString().split('.')[1]} Permission Restricted");
            handlePermissionDenied(context,permission);
            break;
          case PermissionStatus.permanentlyDenied:
            print(
                '${permission.toString().split('.')[1]}: Permanently Denied');
            ShowMessage.toast("${permission.toString().split('.')[1]} Permission Permanently Denied");
            handlePermissionPermanentlyDenied(context,permission);
            break;
          case PermissionStatus.limited:
          // TODO: Handle this case.
          case PermissionStatus.provisional:
          // TODO: Handle this case.
        }
      });
    } else {
      ShowMessage.toast("No Permission is granted goto settings and set media,location and microphone permission");
    }
  }
}
