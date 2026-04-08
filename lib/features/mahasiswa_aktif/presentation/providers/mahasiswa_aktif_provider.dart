import 'package:flutter_application_1/features/mahasiswa/data/models/mahasiswa_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_application_1/features/mahasiswa/data/models/mahasiswa_aktif_model.dart';
import 'package:flutter_application_1/features/mahasiswa/data/repositories/mahasiswa_repository.dart';

final mahasiswaAktifRepositoryProvider =
    Provider<MahasiswaRepository>((ref) {
  return MahasiswaRepository();
});

class MahasiswaAktifNotifier
    extends StateNotifier<AsyncValue<List<MahasiswaModel>>> {
  final MahasiswaRepository _repository;

  MahasiswaAktifNotifier(this._repository) : super(const AsyncValue.loading()) {
    loadList();
  }

  Future<void> loadList() async {
    state = const AsyncValue.loading();
    try {
      final data = await _repository.getMahasiswaList();
      state = AsyncValue.data(data);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> refresh() async => await loadList();
}

final mahasiswaAktifNotifierProvider = StateNotifierProvider.autoDispose<
    MahasiswaAktifNotifier, AsyncValue<List<MahasiswaModel>>>(
  (ref) {
    final repository = ref.watch(mahasiswaAktifRepositoryProvider);
    return MahasiswaAktifNotifier(repository);
  },
);