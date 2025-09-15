import 'package:flutter/cupertino.dart';
import 'package:salesafe/models/uploadFilesModel.dart';


class ChatProvider extends ChangeNotifier {
  bool isLoading = false;
  UploadFilesModel? uploadFilesModel;
  set setFilesResponse(UploadFilesModel data) {
    uploadFilesModel = data;
    notifyListeners();
  }

  set setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }
}