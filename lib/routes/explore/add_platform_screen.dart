import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:peertube/features/platform/platform.dart';
import 'package:peertube/shared/shared.dart';

class AddPlatformScreen extends ConsumerStatefulWidget {
  const AddPlatformScreen({super.key});

  @override
  ConsumerState<AddPlatformScreen> createState() => _AddPlatformScreenState();
}

class _AddPlatformScreenState extends ConsumerState<AddPlatformScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _urlController = TextEditingController();
  String? _errorMessage;
  bool _isLoading = false;

  Future<void> _validateAndConnect(BuildContext context) async {
    setState(() {
      _errorMessage = null;
      _isLoading = true;
    });

    String input = _urlController.text.trim();
    if (input.isNotEmpty && input[input.length - 1] == '/') {
      input = input.substring(0, input.length - 1);
    }
    if (input.isNotEmpty && input.startsWith('https://')) {
      input = input.substring(8);
    }
    late Uri url;
    try {
      if (!RegExp(r'^[a-zA-Z0-9.-:]+$').hasMatch(input)) {
        throw Exception('Invalid URL');
      }
      url = Uri.https(input);
    } catch (e) {
      setState(() {
        _errorMessage = 'Invalid URL';
        _isLoading = false;
      });
      return;
    }

    try {
      final config = await ref
          .read(configDatasourceProvider)
          .config(url.authority);

      if (context.mounted) {
        onTapPlatform(
          context,
          ref,
          version: config.serverVersion,
          name: config.instance.name,
          host: url.authority,
          avatarUrl: (config.instance.avatars?.isNotEmpty ?? false)
              ? url.resolve(config.instance.avatars!.first.path).toString()
              : null,
        );
      }
    } catch (e) {
      if (context.mounted) {
        setState(() {
          _errorMessage = t(context)!.thisUrlDoesNotWork(e.toString());
        });
      }
    } finally {
      if (context.mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t(context)!.addAPlatform)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              CustomTextFormField(
                controller: _urlController,
                labelText: t(context)!.platformUrl,
                hintText: t(context)!.enterAUrl,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return t(context)!.pleaseEnterAUrl;
                  }
                  if (value.startsWith('http://')) {
                    return t(context)!.onlyHttpsUrls;
                  }
                  return null;
                },
                keyboardType: TextInputType.url,
              ),
              const SizedBox(height: 10),
              if (_errorMessage != null)
                Text(
                  _errorMessage!,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              if (_isLoading)
                const Center(child: CircularProgressIndicator())
              else
                CustomElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState?.validate() == true) {
                      _validateAndConnect(context);
                    }
                  },
                  child: Text(t(context)!.connect),
                ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
