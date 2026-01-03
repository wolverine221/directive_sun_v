class ChannelModel {
  final String id;
  final String name;
  final String streamUrl;
  final String logo;

  ChannelModel({required this.id, required this.name, required this.streamUrl, required this.logo});

  factory ChannelModel.fromJson(Map<String, dynamic> json) {
    return ChannelModel(
      id: json['id'].toString(),
      name: json['name'],
      streamUrl: json['stream_url'],
      logo: json['logo'] ?? '',
    );
  }
}
