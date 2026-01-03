import 'package:directive_sun/core/model/channel_model/channel_model.dart';

abstract class M3UService {
  Future<List<ChannelModel>> fetchChannels(String url);
}
