import 'dart:convert';
import 'package:http/http.dart' as http;

class OllamaService {
  static const String baseUrl = "http://192.168.18.29:11434/api/chat";

  // Non-stream mode (single response)
  static Future<String> sendOnce(String prompt) async {
    final res = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "model": "llama3.2",
        "stream": false,
        "messages": [
          {"role": "user", "content": prompt}
        ]
      }),
    );

    final json = jsonDecode(res.body);
    return json["message"]["content"];
  }

  // Streaming mode
  static Future<void> streamToLlama({
    required String prompt,
    required Function(String chunk) onDelta,
    required Function() onDone,
  }) async {
    final req = http.Request("POST", Uri.parse(baseUrl));
    req.headers["Content-Type"] = "application/json";

    req.body = jsonEncode({
      "model": "llama3.2",
      "stream": true,
      "messages": [
        {"role": "user", "content": prompt}
      ]
    });

    final res = await req.send();

    await for (final part in res.stream.transform(utf8.decoder)) {
      final lines = const LineSplitter().convert(part);

      for (final line in lines) {
        if (line.trim().isEmpty) continue;

        final json = jsonDecode(line);

        if (json["done"] == true) {
          onDone();
          return;
        }

        final content = json["message"]?["content"];
        if (content != null) {
          onDelta(content); // send chunk
        }
      }
    }
  }
}
