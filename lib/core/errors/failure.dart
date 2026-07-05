import 'package:equatable/equatable.dart';

sealed class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Network connection failed']);
}

final class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Server error occurred']);
}

final class ParseFailure extends Failure {
  const ParseFailure([super.message = 'Failed to parse meal plan response']);
}

final class AiFailure extends Failure {
  const AiFailure([super.message = 'AI service returned an invalid response']);
}

final class ConfigurationFailure extends Failure {
  const ConfigurationFailure([
    super.message = 'Gemini API is not configured. '
        'Add GEMINI_API_KEY and GEMINI_BASE_URL to your .env file.',
  ]);
}
