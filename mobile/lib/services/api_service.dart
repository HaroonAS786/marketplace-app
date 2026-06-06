import 'dart:convert';
import 'dart:io';

class ApiService {
  ApiService({
    this.baseUrl = 'http://localhost:4700',
    this.token,
  });

  final String baseUrl;
  final String? token;

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    String role = 'buyer',
  }) {
    return _post('/auth/register', {
      'name': name,
      'email': email,
      'password': password,
      'role': role,
    });
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) {
    return _post('/auth/login', {
      'email': email,
      'password': password,
    });
  }

  Future<List<dynamic>> categories() async {
    final payload = await _get('/categories');
    return payload['items'] as List<dynamic>;
  }

  Future<List<dynamic>> listings({String? query, String? categoryId}) async {
    final params = <String, String>{
      if (query != null) 'q': query,
      if (categoryId != null) 'categoryId': categoryId,
    };
    final uri = Uri(path: '/listings', queryParameters: params.isEmpty ? null : params);
    final payload = await _get(uri.toString());
    return payload['items'] as List<dynamic>;
  }

  Future<Map<String, dynamic>> listing(String id) => _get('/listings/$id');

  Future<Map<String, dynamic>> createFavorite(String listingId) {
    return _post('/favorites', {'listingId': listingId});
  }

  Future<Map<String, dynamic>> createConversation({
    required String sellerId,
    String? listingId,
  }) {
    return _post('/conversations', {
      'sellerId': sellerId,
      if (listingId != null) 'listingId': listingId,
    });
  }

  Future<Map<String, dynamic>> sendMessage({
    required String conversationId,
    required String body,
  }) {
    return _post('/messages', {
      'conversationId': conversationId,
      'body': body,
    });
  }

  Future<Map<String, dynamic>> bookingRequest({
    required String listingId,
    required String message,
    String? requestedDate,
  }) {
    return _post('/booking-requests', {
      'listingId': listingId,
      'message': message,
      if (requestedDate != null) 'requestedDate': requestedDate,
    });
  }

  Future<Map<String, dynamic>> createPaymentIntent({
    required double amount,
    required String currency,
    String? listingId,
  }) {
    return _post('/payments/create-intent', {
      'amount': amount,
      'currency': currency,
      if (listingId != null) 'listingId': listingId,
    });
  }

  Future<Map<String, dynamic>> _get(String path) async {
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse('$baseUrl$path'));
    _applyHeaders(request);
    final response = await request.close();
    return _decode(response);
  }

  Future<Map<String, dynamic>> _post(
    String path,
    Map<String, dynamic> body,
  ) async {
    final client = HttpClient();
    final request = await client.postUrl(Uri.parse('$baseUrl$path'));
    _applyHeaders(request);
    request.write(jsonEncode(body));
    final response = await request.close();
    return _decode(response);
  }

  void _applyHeaders(HttpClientRequest request) {
    request.headers.contentType = ContentType.json;
    if (token != null) {
      request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');
    }
  }

  Future<Map<String, dynamic>> _decode(HttpClientResponse response) async {
    final text = await utf8.decoder.bind(response).join();
    final decoded = jsonDecode(text);
    if (decoded is List<dynamic>) {
      return {'items': decoded};
    }
    return decoded as Map<String, dynamic>;
  }
}
