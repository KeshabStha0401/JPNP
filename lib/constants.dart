class AppConstants {
  // Supabase Configuration
  static const String supabaseUrl = 'https://your-supabase-url.supabase.co';
  static const String supabaseAnonKey = 'your-supabase-anon-key';

  // Database Configuration
  static const String databaseName = 'jpnp_database.db';
  static const int databaseVersion = 1;

  // Sync Configuration
  static const Duration syncInterval = Duration(hours: 1);

  // Review Intervals (in days)
  static const Map<int, int> reviewIntervals = {
    1: 1,    // Review after 1 day
    2: 3,    // Review after 3 days
    3: 7,    // Review after 7 days
    4: 14,   // Review after 14 days
    5: 30,   // Review after 30 days
  };

  // UI Configuration
  static const double defaultBorderRadius = 8.0;
  static const double cardElevation = 2.0;
}
