import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  final port = int.tryParse(
        Platform.environment['FUNCTIONS_CUSTOMHANDLER_PORT'] ?? '8080',
      ) ??
      8080;

  final server = await HttpServer.bind(InternetAddress.anyIPv4, port);
  stdout.writeln('Dart handler listening on port $port');

  await for (final request in server) {
    if (request.uri.path.endsWith('/hello')) {
      final name = request.uri.queryParameters['name'] ?? 'World';

      final body = jsonEncode({
        'message': 'Hello, $name! — served by DartCloudFunctions on Azure.',
      });

      request.response
        ..statusCode = HttpStatus.ok
        ..headers.contentType = ContentType.json
        ..write(body)
        ..close();
    } else {
      request.response
        ..statusCode = HttpStatus.notFound
        ..close();
    }
  }
}