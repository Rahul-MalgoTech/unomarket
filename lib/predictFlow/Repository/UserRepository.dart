// lib/Repository/UserRepository.dart

import 'package:fantacy11/predictFlow/APIService/Remote/network/NetworkApiService.dart';
import 'package:fantacy11/predictFlow/Models/UserModel.dart';

class UserRepository {
  final NetworkApiService _apiService = NetworkApiService();

  Future<UserResponseModel> getMe() async {
    final response = await _apiService.getResponse('users/me');
    return UserResponseModel.fromJson(response);
  }
}