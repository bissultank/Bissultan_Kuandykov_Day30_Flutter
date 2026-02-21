class AppInitService {
  Future<void> init() async {
    // Imitates async app initialization before runApp.
    await Future.delayed(const Duration(milliseconds: 300));
  }
}
