class ImageModel {
  final String url;

  ImageModel({required this.url});

  factory ImageModel.fromJson(Map<String, dynamic> parsedJson) {
    return ImageModel(
      url: parsedJson['message'],
    );
  }
}