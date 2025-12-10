import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  List<String> msgs = [];
  bool _isLoading = false;
  String? _selectedModel;
  final String apiKey = "API_KEY is not mentioned due to security";

  @override
  void initState() {
    super.initState();
    _discoverModel();
  }

  Future<void> _discoverModel() async {
    setState(() => msgs.add("Bot: Discovering available models..."));
    try {
      final res = await http.get(
        Uri.parse("https://generativelanguage.googleapis.com/v1/models?key=$apiKey"),
      );
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        final models = data["models"] as List;
        if (models.isNotEmpty) {
          for (var model in models) {
            final name = model["name"];
            final supported = model["supportedGenerationMethods"] ?? [];
            if (supported.contains("generateContent")) {
              setState(() {
                _selectedModel = name;
                msgs.add("Bot: Using model $name.");
              });
              return;
            }
          }
          setState(() => msgs.add("Bot: No model supports generateContent."));
        } else {
          setState(() => msgs.add("Bot: No models available."));
        }
      } else {
        setState(() => msgs.add("Bot: Error discovering models: ${res.body}"));
      }
    } catch (e) {
      setState(() => msgs.add("Bot: Failed to discover models: $e"));
    }
    setState(() {
      _selectedModel = "models/gemini-1.0-pro";
      msgs.add("Bot: Falling back to _selectedModel due to discovery failure.");
    });
  }

  Future<void> sendMsg(String text) async {
    if (_selectedModel == null) {
      setState(() => msgs.add("Bot: No valid model available. Please try again later."));
      return;
    }

    setState(() {
      msgs.add("You: $text");
      _isLoading = true;
    });
    try {
      final res = await http.post(
        Uri.parse(
          "https://generativelanguage.googleapis.com/v1/$_selectedModel:generateContent?key=$apiKey",
        ),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "contents": [{"parts": [{"text": text}]}]
        }),
      );
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        final reply = data["candidates"][0]["content"]["parts"][0]["text"] ?? "No reply";
        setState(() => msgs.add("Bot: $reply"));
      } else {
        setState(() => msgs.add("Bot: Error ${res.body}"));
      }
    } catch (e) {
      setState(() => msgs.add("Bot: Failed to connect. Please try again later."));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        title: const Text(
          "CHAT WITH BOT",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.all(10),
              color: Colors.white,
              child: ListView(
                children: msgs.map((m) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Text(m),
                )).toList(),
              ),
            ),
          ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(10),
              child: CircularProgressIndicator(color: Colors.white),
            ),
          Row(
            children: [
              Expanded(
                child: Container(
                  color: Colors.white,
                  margin: const EdgeInsets.all(8),
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: "Type...",
                    ),
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.send, color: Colors.white),
                onPressed: _isLoading
                    ? null
                    : () {
                  if (_controller.text.isNotEmpty) {
                    sendMsg(_controller.text);
                    _controller.clear();
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
