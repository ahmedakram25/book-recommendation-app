import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/features/favourites/data/repos/favorite_repo.dart';
import 'package:flutter_application_1/features/favourites/logic/cubit/favorites_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final FavoriteRepo _favoriteRepo;

  List<BookModel> _favorites = [];
  Set<String> _favoriteIds = {};

  FavoritesCubit(this._favoriteRepo) : super(FavoritesInitial());

  // لو BookModel فيه id غيرها لـ book.id.toString()
  String getBookId(BookModel book) => book.id.toString();

  bool isFavorite(BookModel book) => _favoriteIds.contains(getBookId(book));

  List<BookModel> get favorites => _favorites;

  Future<void> loadFavorites() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid == null) return;

    // 1. اعرض الكاش فوراً لو موجود
    final cached = await _favoriteRepo.getLocalFavorites();
    if (cached.isNotEmpty) {
      _emitLoaded(cached);
    } else {
      emit(FavoritesLoading());
    }

    // 2. هات الأحدث من Firebase في الخلفية
    try {
      final remote = await _favoriteRepo.syncRemoteFavorites(uid);
      _emitLoaded(remote);
    } catch (e) {
      if (_favorites.isEmpty) {
        _emitLoaded([]);
      }
    }
  }

  Future<void> toggleFavorite(BookModel book) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final bookId = getBookId(book);

    // 1. نسخة احتياطية قبل التعديل (Snapshot)
    final oldFavorites = List<BookModel>.from(_favorites);
    final oldIds = Set<String>.from(_favoriteIds);

    final isCurrentlyFav = _favoriteIds.contains(bookId);

    // 2. تعديل فوري في الرام + تحديث الشاشة (Optimistic UI)
    if (isCurrentlyFav) {
      _favorites.removeWhere((b) => getBookId(b) == bookId);
      _favoriteIds.remove(bookId);
    } else {
      _favorites.add(book);
      _favoriteIds.add(bookId);
    }

    emit(FavoritesLoaded(
      favorites: List.from(_favorites),
      favoriteIds: Set.from(_favoriteIds),
    ));

    // 3. حفظ في الكاش و Firebase في الخلفية
    try {
      
      if (isCurrentlyFav) {
        await _favoriteRepo.removeFavorite(
          uid: uid,
          bookId: bookId,
          updatedList: _favorites,
        );
      } else {
        await _favoriteRepo.addFavorite(
          uid: uid,
          bookId: bookId,
          book: book,
          updatedList: _favorites,
        );
      }
    } catch (e) {
      print("❌ ERROR IN toggleFavorite: $e");
      // 4. Rollback لو حصل خطأ
      _favorites = oldFavorites;
      _favoriteIds = oldIds;
      emit(FavoritesActionError(
        favorites: List.from(_favorites),
        favoriteIds: Set.from(_favoriteIds),
        message: 'تعذر حفظ التعديل، تحقق من الإنترنت',
      ));
    }
  }

  void _emitLoaded(List<BookModel> books) {
    _favorites = books;
    _favoriteIds = books.map(getBookId).toSet();
    emit(FavoritesLoaded(
      favorites: List.from(_favorites),
      favoriteIds: Set.from(_favoriteIds),
    ));
  }

  Future<void> clearOnLogout() async {
    _favorites = [];
    _favoriteIds = {};
    await _favoriteRepo.clearCache();
    emit(FavoritesInitial());
  }
}