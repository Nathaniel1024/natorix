import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/network/http_client_service.dart';
import '../../../core/widgets/natorix_mascot.dart';

class ResponseViewer extends StatelessWidget {
  const ResponseViewer({
    super.key,
    required this.result,
    required this.state,
    required this.showMascotAnimation,
    this.error,
  });

  final NetworkExecutionResult? result;
  final RequestMoodState state;
  final bool showMascotAnimation;
  final String? error;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            NatorixStatusBanner(
              state: state,
              result: result,
            ),
            if (error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ),
            const SizedBox(height: 8),
            Expanded(
              child: result == null
                  ? const _EmptyResponsePlaceholder()
                  : DefaultTabController(
                      length: 4,
                      child: Column(
                        children: [
                          const TabBar(
                            isScrollable: true,
                            tabs: [
                              Tab(text: 'Pretty'),
                              Tab(text: 'Raw'),
                              Tab(text: 'Response Headers'),
                              Tab(text: 'Request Sent'),
                            ],
                          ),
                          Expanded(
                            child: TabBarView(
                              children: [
                                _CodeBox(value: result!.responseBody),
                                _CodeBox(value: result!.responseBody),
                                _CodeBox(value: result!.responseHeaders.toString()),
                                _CodeBox(
                                  value: 'URL: ${result!.resolvedUrl}\n\nHeaders:\n${result!.requestHeaders}'
                                      '\n\nBody:\n${result!.requestSentBody}',
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CodeBox extends StatelessWidget {
  const _CodeBox({required this.value});

  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: IconButton(
            onPressed: () => Clipboard.setData(ClipboardData(text: value)),
            icon: const Icon(Icons.copy),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: SelectableText(
              value,
              style: TextStyle(
                fontFamily: 'monospace',
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _EmptyResponsePlaceholder extends StatelessWidget {
  const _EmptyResponsePlaceholder();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Send a request to inspect the response.',
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}
