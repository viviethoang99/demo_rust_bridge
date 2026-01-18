import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import '../../image/image_handler_dart.dart' as dart_gray;
import '../../rust/api/image_handler.dart' as rust_gray;
import '../../native/android_image_handler.dart';

part 'demo_state.dart';

class DemoCubit extends Cubit<DemoState> {
  DemoCubit() : super(const DemoState());

  Future<void> pickImage() async {
    try {
      emit(state.copyWith(error: null, clearError: true));
      final result = await FilePicker.platform.pickFiles(type: FileType.image);
      final path = result?.files.single.path;
      if (path == null) return;
      emit(state.copyWith(srcPath: path, dstPath: null));
    } catch (e) {
      emit(state.copyWith(error: 'Lỗi chọn ảnh: $e'));
    }
  }

  Future<void> convertToGrayDart() async {
    final src = state.srcPath;
    if (src == null) return;
    emit(state.copyWith(processing: true, error: null, clearError: true));
    try {
      final tempDir = await getTemporaryDirectory();
      final outPath =
          '${tempDir.path}/gray_dart_${DateTime.now().millisecondsSinceEpoch}.png';

      final sw = Stopwatch()..start();
      dart_gray.grayImage(src: src, dst: outPath);
      sw.stop();

      emit(state.copyWith(dstPath: outPath, dartDuration: sw.elapsed));
    } catch (e) {
      emit(state.copyWith(error: 'Lỗi convert ảnh (Dart): $e'));
    } finally {
      emit(state.copyWith(processing: false));
    }
  }

  Future<void> convertToGrayDartIsolate() async {
    final src = state.srcPath;
    if (src == null) return;
    emit(state.copyWith(processing: true, error: null, clearError: true));
    try {
      final tempDir = await getTemporaryDirectory();
      final outPath =
          '${tempDir.path}/gray_dart_isolate_${DateTime.now().millisecondsSinceEpoch}.png';

      final sw = Stopwatch()..start();
      await dart_gray.grayImageIsolate(src: src, dst: outPath);
      sw.stop();

      emit(state.copyWith(dstPath: outPath, dartIsolateDuration: sw.elapsed));
    } catch (e) {
      emit(state.copyWith(error: 'Lỗi convert ảnh (Dart Isolate): $e'));
    } finally {
      emit(state.copyWith(processing: false));
    }
  }

  Future<void> convertToGrayRust() async {
    final src = state.srcPath;
    if (src == null) return;
    emit(state.copyWith(processing: true, error: null, clearError: true));
    try {
      final tempDir = await getTemporaryDirectory();
      final outPath =
          '${tempDir.path}/gray_rust_${DateTime.now().millisecondsSinceEpoch}.png';

      final sw = Stopwatch()..start();
      await rust_gray.grayImage(src: src, dst: outPath);
      sw.stop();

      emit(state.copyWith(dstPath: outPath, rustDuration: sw.elapsed));
    } catch (e) {
      emit(state.copyWith(error: 'Lỗi convert ảnh (Rust): $e'));
    } finally {
      emit(state.copyWith(processing: false));
    }
  }

  Future<void> convertToGrayAndroid() async {
    final src = state.srcPath;
    if (src == null) return;
    emit(state.copyWith(processing: true, error: null, clearError: true));
    try {
      final tempDir = await getTemporaryDirectory();
      final outPath =
          '${tempDir.path}/gray_android_${DateTime.now().millisecondsSinceEpoch}.png';
      final dur = await AndroidImageHandler.grayImage(src: src, dst: outPath);
      emit(state.copyWith(dstPath: outPath, androidDuration: dur));
    } catch (e) {
      emit(state.copyWith(error: 'Lỗi convert ảnh (Android): $e'));
    } finally {
      emit(state.copyWith(processing: false));
    }
  }
}
