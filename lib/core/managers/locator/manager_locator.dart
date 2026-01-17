import 'package:get_it/get_it.dart';
import 'package:people_voice/features/account/data/repository/account_repository.dart';
import 'package:people_voice/features/account/domain/repository/base_account_repository.dart';
import 'package:people_voice/features/account/domain/usecase/logout_usecase.dart';
import 'package:people_voice/features/auth/data/data_source/auth_data_source.dart';
import 'package:people_voice/features/auth/data/repository/auth_repository.dart';
import 'package:people_voice/features/auth/domain/repository/base_auth_repository.dart';
import 'package:people_voice/features/auth/domain/usecase/login_usecase.dart';
import 'package:people_voice/features/auth/domain/usecase/signup_usecase.dart';
import 'package:people_voice/features/auth/domain/usecase/verify_otp_usecase.dart';
import 'package:people_voice/features/complaint/data/data_source/complaint_data_source.dart';
import 'package:people_voice/features/complaint/data/repository/complaint_repository.dart';
import 'package:people_voice/features/complaint/domain/repository/base_complaint_repository.dart';
import 'package:people_voice/features/complaint/domain/usecase/delete_complaint_usecase.dart';
import 'package:people_voice/features/complaint/domain/usecase/get_complaint_history_usecase.dart';
import 'package:people_voice/features/complaint/domain/usecase/submit_complaint_usecase.dart';
import 'package:people_voice/features/complaint/domain/usecase/update_complaint_usecase.dart';
import '../../../features/complaint/domain/usecase/get_all_complaints_usecase.dart';

final sl = GetIt.instance;

class ManagerLocator {
  static void init() {
    // Data Source
    sl.registerLazySingleton<BaseAuthRemoteDataSource>(
      () => AuthRemoteDataSource(),
    );

    // Repository
    sl.registerLazySingleton<BaseAuthRepository>(() => AuthRepository(sl()));

    // Use Cases
    sl.registerLazySingleton<LoginUseCase>(() => LoginUseCase(sl()));
    sl.registerLazySingleton<SignupUseCase>(() => SignupUseCase(sl()));
    sl.registerLazySingleton<VerifyOtpUseCase>(() => VerifyOtpUseCase(sl()));

    sl.registerLazySingleton<BaseComplaintRemoteDataSource>(
      () => ComplaintRemoteDataSource(),
    );

    sl.registerLazySingleton<BaseComplaintRepository>(
      () => ComplaintRepository(sl()),
    );

    sl.registerLazySingleton<SubmitComplaintUseCase>(
      () => SubmitComplaintUseCase(sl()),
    );

    sl.registerLazySingleton<BaseAccountRepository>(() => AccountRepository());

    // Account Use Cases
    sl.registerLazySingleton<LogoutUseCase>(() => LogoutUseCase(sl()));

    // تسجيل UseCases
    sl.registerLazySingleton(() => GetAllComplaintsUseCase(sl()));
    sl.registerLazySingleton(() => UpdateComplaintUseCase(sl()));
    sl.registerLazySingleton(() => DeleteComplaintUseCase(sl()));
    sl.registerLazySingleton(() => GetComplaintHistoryUseCase(sl()));
  }
}
