class UploadFilesModel {
  UploadFilesModel({
    required this.message,
    required this.photoUrls,
    required this.audioUrl,
    required this.success,
  });

  late final String message;
  late final List<PhotoUrls> photoUrls;
  late final AudioUrl audioUrl;
  late final bool success;

  UploadFilesModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json.containsKey('photoUrls')) {
      photoUrls = List.from(json['photoUrls'])
          .map((e) => PhotoUrls.fromJson(e))
          .toList();
    }
    if (json.containsKey('audioUrl')) {
      audioUrl = AudioUrl.fromJson(json['audioUrl']);
    }

    success = json['success'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['message'] = message;
    _data['photoUrls'] = photoUrls.map((e) => e.toJson()).toList();
    _data['audioUrl'] = audioUrl.toJson();
    _data['success'] = success;
    return _data;
  }
}

class PhotoUrls {
  PhotoUrls({
    required this.key,
    required this.url,
  });

  late final String key;
  late final String url;

  PhotoUrls.fromJson(Map<String, dynamic> json) {
    key = json['key'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['key'] = key;
    _data['url'] = url;
    return _data;
  }
}

class AudioUrl {
  AudioUrl({
    required this.key,
    required this.url,
  });

  late final String key;
  late final String url;

  AudioUrl.fromJson(Map<String, dynamic> json) {
    key = json['key'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['key'] = key;
    _data['url'] = url;
    return _data;
  }
}
