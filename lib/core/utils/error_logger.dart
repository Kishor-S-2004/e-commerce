import 'dart:developer' as developer;

import 'package:postgrest/postgrest.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

String formatAppError(Object error) {
  if (error is PostgrestException) {
    final details = error.details?.toString();
    final hint = error.hint?.toString();
    return [
      error.message,
      if (error.code != null) 'Code: ${error.code}',
      if (details != null && details.isNotEmpty) 'Details: $details',
      if (hint != null && hint.isNotEmpty) 'Hint: $hint',
    ].join('\n');
  }

  if (error is AuthException) {
    return error.message;
  }

  if (error is Exception) {
    return error.toString().replaceFirst('Exception: ', '');
  }

  return error.toString();
}

void logAppError(String tag, Object error, [StackTrace? stackTrace]) {
  developer.log(
    formatAppError(error),
    name: tag,
    error: error,
    stackTrace: stackTrace,
  );
}
