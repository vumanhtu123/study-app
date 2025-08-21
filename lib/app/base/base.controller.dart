import 'package:get/get.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

/// Trạng thái request
enum RequestState { idle, loading, success, error }

class BaseController extends GetxController {
  /// State
  final requestState = RequestState.idle.obs;
  final errorMessage = "".obs;

  /// Loading state getter
  bool get isLoading => requestState.value == RequestState.loading;

  /// Success state getter
  bool get isSuccess => requestState.value == RequestState.success;

  /// Error state getter
  bool get isError => requestState.value == RequestState.error;

  /// Chuẩn hóa call API
  Future<T?> callApi<T>(Future<T> Function() apiCall) async {
    // Check mạng trước khi gọi
    var connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult == ConnectivityResult.none) {
      errorMessage.value = "Không có kết nối mạng!";
      requestState.value = RequestState.error;
      return null;
    }

    try {
      requestState.value = RequestState.loading;
      final result = await apiCall();
      requestState.value = RequestState.success;
      return result;
    } catch (e) {
      errorMessage.value = e.toString();
      requestState.value = RequestState.error;
      return null;
    }
  }

  /// Reset state
  void resetState() {
    requestState.value = RequestState.idle;
    errorMessage.value = "";
  }
}
