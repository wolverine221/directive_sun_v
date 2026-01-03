import 'package:dio/dio.dart';
import 'package:directive_sun/core/interceptor/dio_interceptor/dio_interceptor.dart';
import 'package:directive_sun/core/model/channel_model/channel_model.dart';
import 'package:directive_sun/service/M3UService/M3UService.dart';

class M3URepository extends M3UService {
  @override
  Future<List<ChannelModel>> fetchChannels(String url) async {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        responseType: ResponseType.plain, // important for M3U
      ),
    )..interceptors.add(AppLogInterceptor());

    final Response response = await dio.get(url);

    final String rawData = response.data.toString();
    final List<String> lines = rawData.split('\n');

    List<ChannelModel> channels = [];

    String name = '';
    String logo = '';

    for (final lineRaw in lines) {
      final line = lineRaw.trim();

      if (line.startsWith('#EXTINF')) {
        name = line.split(',').last.trim();

        final logoMatch = RegExp(r'tvg-logo="([^"]+)"').firstMatch(line);
        logo = logoMatch?.group(1) ?? '';
      } else if (line.startsWith('http')) {
        channels.add(
          ChannelModel(id: '', name: name, logo: logo, streamUrl: line),
        );
      }
    }

    return channels;
  }
}
