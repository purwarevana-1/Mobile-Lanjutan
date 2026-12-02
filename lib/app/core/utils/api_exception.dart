class ApiException implements Exception {
  final String message;
  final int? statusCode;

  final Map<String, String> fieldErrors;

  const ApiException(
    this.message, {
    this.statusCode,
    this.fieldErrors = const {},
  });

  bool get isUnauthorized => statusCode == 401;

  bool get isWarning => const {400, 401, 403, 404, 409, 422, 429, 503}.contains(statusCode);

  @override
  String toString() => message;
}
