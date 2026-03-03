import 'package:flutter/foundation.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

class PostProvider extends ChangeNotifier {
  final ApiService _apiService;
  final StorageService _storageService;

  PostProvider({
    ApiService? apiService,
    StorageService? storageService,
  })  : _apiService = apiService ?? ApiService(),
        _storageService = storageService ?? StorageService();

  List<Post> _posts = [];
  List<String> _favoriteIds = [];
  bool _isLoading = false;
  String? _errorMessage;

  // ---- Getters ----
  List<Post> get posts => _posts;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<Post> get favoritePosts =>
      _posts.where((p) => _favoriteIds.contains(p.id.toString())).toList();

  bool isFavorite(Post post) => _favoriteIds.contains(post.id.toString());

  // ---- Fetch posts from API; fall back to cache on error ----
  Future<void> fetchPosts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final fetched = await _apiService.fetchPosts();
      _posts = fetched;
      // Cache for offline use
      await _storageService.cachePosts(fetched);
    } catch (e) {
      // Print actual error to debug console
      debugPrint('❌ fetchPosts error: $e');
      // Try loading cached posts
      final cached = await _storageService.getCachedPosts();
      if (cached.isNotEmpty) {
        _posts = cached;
        _errorMessage = 'Offline mode – showing cached articles.';
      } else {
        _errorMessage = 'Lỗi: $e';
      }
    }

    // Restore saved favorites
    _favoriteIds = await _storageService.getFavoriteIds();

    _isLoading = false;
    notifyListeners();
  }

  // ---- Toggle a post's favorite status ----
  Future<void> toggleFavorite(Post post) async {
    final id = post.id.toString();
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    await _storageService.saveFavoriteIds(_favoriteIds);
    notifyListeners();
  }
}
