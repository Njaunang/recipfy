import 'package:flutter_riverpod/legacy.dart';

class WishlistNotifier extends StateNotifier<Set<int>> {
  WishlistNotifier() : super({});

  bool isWishlisted(int id) => state.contains(id);

  void toggle(int id) {
    if (state.contains(id)) {
      state = {...state}..remove(id);
    } else {
      state = {...state, id};
    }
  }
}

final wishlistProvider = StateNotifierProvider<WishlistNotifier, Set<int>>(
  (ref) => WishlistNotifier(),
);
