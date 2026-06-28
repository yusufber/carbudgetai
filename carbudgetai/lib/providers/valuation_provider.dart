import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/car_valuation_model.dart';
import '../data/services/api_service.dart';

final apiServiceProvider = Provider<ApiService>((ref) => ApiService());

abstract class ValuationState {}

class ValuationInitial extends ValuationState {}

class ValuationLoading extends ValuationState {
  final File file;
  ValuationLoading(this.file);
}

class ValuationLoaded extends ValuationState {
  final CarValuationModel valuation;
  final File file;
  ValuationLoaded(this.valuation, this.file);
}

class ValuationError extends ValuationState {
  final String message;
  ValuationError(this.message);
}

class ValuationNotifier extends Notifier<ValuationState> {
  @override
  ValuationState build() {
    return ValuationInitial();
  }

  Future<void> analyzeImage(File image) async {
    state = ValuationLoading(image);
    try {
      final apiService = ref.read(apiServiceProvider);
      final result = await apiService.analyzeVehicleImage(image);
      state = ValuationLoaded(result, image);
    } catch (e) {
      state = ValuationError("Bir hata oluştu: ${e.toString()}");
    }
  }
  
  void reset() {
    state = ValuationInitial();
  }
}

final valuationProvider = NotifierProvider<ValuationNotifier, ValuationState>(() {
  return ValuationNotifier();
});
