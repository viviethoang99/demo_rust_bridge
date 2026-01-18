import 'dart:io';

import 'package:demo_rust_bridge/src/screen/cubit/demo_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DemoScreen extends StatelessWidget {
  const DemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DemoCubit(),
      child: BlocListener<DemoCubit, DemoState>(
        listenWhen: (prev, curr) =>
            prev.error != curr.error && curr.error != null,
        listener: (context, state) {
          final err = state.error;
          if (err != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(err)));
          }
        },
        child: BlocBuilder<DemoCubit, DemoState>(
          builder: (context, state) {
            final cubit = context.read<DemoCubit>();
            return Scaffold(
              appBar: AppBar(title: const Text('Demo Gray Image')),
              body: SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: state.srcPath == null
                                ? Container(
                                    height: 180,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.grey.shade300,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Text('Chưa chọn ảnh'),
                                  )
                                : ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.file(
                                      File(state.srcPath!),
                                      height: 180,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: state.dstPath == null
                                ? Container(
                                    height: 180,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.grey.shade300,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Text('Ảnh xám sẽ hiện ở đây'),
                                  )
                                : ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.file(
                                      File(state.dstPath!),
                                      height: 180,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ElevatedButton.icon(
                            icon: const Icon(Icons.photo_library),
                            label: const Text('Chọn ảnh'),
                            onPressed: state.processing
                                ? null
                                : cubit.pickImage,
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            icon: const Icon(Icons.memory),
                            label: const Text('Convert (Dart)'),
                            onPressed:
                                (state.processing || state.srcPath == null)
                                ? null
                                : cubit.convertToGrayDart,
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            icon: const Icon(Icons.scatter_plot),
                            label: const Text('Convert (Dart Isolate)'),
                            onPressed:
                                (state.processing || state.srcPath == null)
                                ? null
                                : cubit.convertToGrayDartIsolate,
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            icon: const Icon(Icons.hardware),
                            label: const Text('Convert (Rust)'),
                            onPressed:
                                (state.processing || state.srcPath == null)
                                ? null
                                : cubit.convertToGrayRust,
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            icon: const Icon(Icons.android),
                            label: const Text('Convert (Android Native)'),
                            onPressed:
                                (state.processing || state.srcPath == null)
                                ? null
                                : cubit.convertToGrayAndroid,
                          ),
                        ],
                      ),
                      if (state.processing) ...[
                        const SizedBox(height: 12),
                        const LinearProgressIndicator(),
                      ],
                      const SizedBox(height: 12),
                      if (state.dartDuration != null)
                        Text('Dart: ${state.dartDuration!.inMilliseconds} ms'),
                      if (state.dartIsolateDuration != null)
                        Text(
                          'Dart (Isolate): ${state.dartIsolateDuration!.inMilliseconds} ms',
                        ),
                      if (state.rustDuration != null)
                        Text('Rust: ${state.rustDuration!.inMilliseconds} ms'),
                      if (state.androidDuration != null)
                        Text(
                          'Android: ${state.androidDuration!.inMilliseconds} ms',
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
