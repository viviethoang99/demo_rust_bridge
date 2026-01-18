part of 'demo_cubit.dart';

class DemoState extends Equatable {
  final String? srcPath;
  final String? dstPath;
  final bool processing;
  final Duration? lastDuration;
  final Duration? decodeDuration;
  final Duration? processDuration;
  final Duration? encodeDuration;
  final Duration? dartDuration;
  final Duration? rustDuration;
  final Duration? androidDuration;
  final Duration? dartIsolateDuration;
  final String? error;

  const DemoState({
    this.srcPath,
    this.dstPath,
    this.processing = false,
    this.lastDuration,
    this.decodeDuration,
    this.processDuration,
    this.encodeDuration,
    this.dartDuration,
    this.rustDuration,
    this.androidDuration,
    this.dartIsolateDuration,
    this.error,
  });

  DemoState copyWith({
    String? srcPath,
    String? dstPath,
    bool? processing,
    Duration? lastDuration,
    Duration? decodeDuration,
    Duration? processDuration,
    Duration? encodeDuration,
    Duration? dartDuration,
    Duration? rustDuration,
    Duration? androidDuration,
    Duration? dartIsolateDuration,
    String? error,
    bool clearError = false,
  }) {
    return DemoState(
      srcPath: srcPath ?? this.srcPath,
      dstPath: dstPath ?? this.dstPath,
      processing: processing ?? this.processing,
      lastDuration: lastDuration ?? this.lastDuration,
      decodeDuration: decodeDuration ?? this.decodeDuration,
      processDuration: processDuration ?? this.processDuration,
      encodeDuration: encodeDuration ?? this.encodeDuration,
      dartDuration: dartDuration ?? this.dartDuration,
      rustDuration: rustDuration ?? this.rustDuration,
      androidDuration: androidDuration ?? this.androidDuration,
      dartIsolateDuration: dartIsolateDuration ?? this.dartIsolateDuration,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [
    srcPath,
    dstPath,
    processing,
    lastDuration,
    decodeDuration,
    processDuration,
    encodeDuration,
    dartDuration,
    rustDuration,
    androidDuration,
    dartIsolateDuration,
    error,
  ];
}
