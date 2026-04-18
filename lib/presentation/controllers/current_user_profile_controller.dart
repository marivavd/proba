import '../../domain/exceptions/exceptions.dart';
import '../../domain/use_cases/get_current_user_profile_use_case.dart';
import '../mappers/auth_presentation_mapper.dart';
import '../models/landing_models.dart';
import 'package:get/get.dart';
import 'package:logging_helper/logging_helper.dart';

/// 30-03-2026
/// Артем
/// контроллер вызывающий юзкейс получения профиля нынешнего пользователя
/// для экрана LandingPage
class CurrentUserProfileController extends GetxController with CustomLogger {
  final GetCurrentUserProfileUseCase _getCurrentUserProfileUseCase = Get.find();

  final user = Rxn<LandingUserModel>();
  final isLoading = false.obs;
  final errorMessage = RxnString();

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  // метод для загрузки профиля
  Future<void> loadProfile() async {
    try {
      isLoading.value = true;
      errorMessage.value = null;
      final session = await _getCurrentUserProfileUseCase();
      user.value = session?.user.toLanding();
    } on DomainException catch (error) {
      logError('Exception: $error');
      errorMessage.value = error.message;
    } catch (error) {
      logError('Exception: $error');
      errorMessage.value = 'Failed to load profile';
    } finally {
      isLoading.value = false;
    }
  }
}
