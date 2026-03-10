// Import Flutter's core UI library — gives us widgets, colors, themes, etc.
import 'package:flutter/material.dart';
// Import services for controlling system UI like status bar color
import 'package:flutter/services.dart';
// Import Font Awesome icons package for gaming-style icons
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// Entry point of the app — this is the first function Flutter runs
void main() {
  // Make the status bar (top of screen) transparent with white icons
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,      // no background color on status bar
    statusBarIconBrightness: Brightness.light, // white icons on dark backgrounds
  ));
  // Launch the app by running our root widget BlynkApp
  runApp(const BlynkApp());
}

// ─────────────────────────────────────────────────────────────────────────────
// THEME MODE ENUM
// ─────────────────────────────────────────────────────────────────────────────
// Enum listing the 3 available themes the user can pick from
// defaultDark = original dark blue, light = white/blue, gamer = neon purple
enum BlynkThemeMode { defaultDark, light, gamer }

// ─────────────────────────────────────────────────────────────────────────────
// THEME MANAGER  (holds current theme + notifies listeners)
// ─────────────────────────────────────────────────────────────────────────────
// ThemeManager is a Singleton — only ONE instance exists for the whole app.
// It extends ChangeNotifier so any widget listening to it will rebuild when
// the theme changes.
class ThemeManager extends ChangeNotifier {
  // Private static instance — the single object that exists in memory
  static final ThemeManager _instance = ThemeManager._();

  // Factory constructor: always returns the same existing instance
  factory ThemeManager() => _instance;

  // Private named constructor — prevents creating new instances from outside
  ThemeManager._();

  // Stores which theme is currently active; starts as defaultDark
  BlynkThemeMode _mode = BlynkThemeMode.defaultDark;

  // Public getter so other widgets can read the current theme
  BlynkThemeMode get mode => _mode;

  // Called when the user picks a new theme — saves it and tells all listeners
  void setTheme(BlynkThemeMode m) {
    _mode = m;
    notifyListeners(); // triggers rebuild in every widget that added a listener
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// BK — DYNAMIC COLOUR PALETTE  (delegates to active theme)
// ─────────────────────────────────────────────────────────────────────────────
// BK is our global color palette class.
// It holds 3 sets of colors (Dark, Light, Gamer) and exposes dynamic getters
// that return whichever color matches the current theme.
class BK {
  // ── DEFAULT (DARK) — original dark navy blue theme ─────────────────────────
  static const _dBg         = Color(0xFF0A0E1A);
  static const _dSurface    = Color(0xFF111827);
  static const _dCard       = Color(0xFF1A2235);
  static const _dBorder     = Color(0xFF1E2D45);
  static const _dAccent     = Color(0xFF4F8EF7);
  static const _dAccentGlow = Color(0x334F8EF7);
  static const _dPink       = Color(0xFFFF4D8D);
  static const _dCyan       = Color(0xFF00E5FF);
  static const _dText       = Color(0xFFF0F4FF);
  static const _dSub        = Color(0xFF8899BB);

  // ── LIGHT ──────────────────────────────────────────────────────────────────
  static const _lBg         = Color(0xFFF0F4FF);
  static const _lSurface    = Color(0xFFFFFFFF);
  static const _lCard       = Color(0xFFE8EEF8);
  static const _lBorder     = Color(0xFFCBD5E8);
  static const _lAccent     = Color(0xFF3A7BF0);
  static const _lAccentGlow = Color(0x333A7BF0);
  static const _lPink       = Color(0xFFE8336A);
  static const _lCyan       = Color(0xFF0099CC);
  static const _lText       = Color(0xFF0D1B3E);
  static const _lSub        = Color(0xFF5A6E99);

  // ── GAMER (NEON) ───────────────────────────────────────────────────────────
  static const _gBg         = Color(0xFF07000F);
  static const _gSurface    = Color(0xFF0D0020);
  static const _gCard       = Color(0xFF130030);
  static const _gBorder     = Color(0xFF2A005F);
  static const _gAccent     = Color(0xFF00FF87);
  static const _gAccentGlow = Color(0x3300FF87);
  static const _gPink       = Color(0xFFFF00E5);
  static const _gCyan       = Color(0xFF00EEFF);
  static const _gText       = Color(0xFFEEFFFF);
  static const _gSub        = Color(0xFF7A8EA8);

  // ── GAME COLOURS — these never change across themes ────────────────────────
  // Each game has its own brand color used on tags, leaderboard, and post cards
  static const val  = Color(0xFFFF4655); // Valorant — red
  static const rblx = Color(0xFF536DFE); // Roblox — indigo blue
  static const mc   = Color(0xFF43A047); // Minecraft — green
  static const cf   = Color(0xFFFF6D00); // Crossfire — orange
  static const lol  = Color(0xFFC6A84B); // League of Legends — gold

  static const error   = Color(0xFFFF4D4D); // Red used for error messages
  static const success = Color(0xFF4CAF50); // Green used for success messages

  // ── GETTERS — dynamically return the right color for the active theme ──────
  // Private shortcut to avoid writing ThemeManager().mode every time
  static BlynkThemeMode get _m => ThemeManager().mode;

  // bg = main background color — changes based on current theme
  static Color get bg         => _m == BlynkThemeMode.light ? _lBg
      : _m == BlynkThemeMode.gamer  ? _gBg   : _dBg;
  static Color get surface    => _m == BlynkThemeMode.light ? _lSurface
      : _m == BlynkThemeMode.gamer  ? _gSurface : _dSurface;
  static Color get card       => _m == BlynkThemeMode.light ? _lCard
      : _m == BlynkThemeMode.gamer  ? _gCard  : _dCard;
  static Color get border     => _m == BlynkThemeMode.light ? _lBorder
      : _m == BlynkThemeMode.gamer  ? _gBorder : _dBorder;
  static Color get accent     => _m == BlynkThemeMode.light ? _lAccent
      : _m == BlynkThemeMode.gamer  ? _gAccent : _dAccent;
  static Color get accentGlow => _m == BlynkThemeMode.light ? _lAccentGlow
      : _m == BlynkThemeMode.gamer  ? _gAccentGlow : _dAccentGlow;
  static Color get pink       => _m == BlynkThemeMode.light ? _lPink
      : _m == BlynkThemeMode.gamer  ? _gPink  : _dPink;
  static Color get cyan       => _m == BlynkThemeMode.light ? _lCyan
      : _m == BlynkThemeMode.gamer  ? _gCyan  : _dCyan;
  static Color get text       => _m == BlynkThemeMode.light ? _lText
      : _m == BlynkThemeMode.gamer  ? _gText  : _dText;
  static Color get sub        => _m == BlynkThemeMode.light ? _lSub
      : _m == BlynkThemeMode.gamer  ? _gSub   : _dSub;
}

// ─────────────────────────────────────────────────────────────────────────────
// DATA MODELS
// ─────────────────────────────────────────────────────────────────────────────
// UserModel stores all data for one registered user account.
// 'final' fields cannot change after creation; non-final ones can be edited.
class UserModel {
  final String uid;            // Unique ID generated from timestamp at registration
  String username;             // Display name shown on posts and profile (editable)
  String handle;               // @tag shown under the username (editable)
  final String email;          // Email address used to log in (cannot be changed)
  String bio;                  // Short description shown on profile (editable)
  int followers;               // Number of people following this user
  int following;               // Number of people this user follows
  int posts;                   // Total posts this user has made
  final List<String> favoriteGames; // List of game names the user selected

  // Constructor — 'required' fields must be passed in; others have default values
  // favoriteGames defaults to an empty list if nothing is provided
  UserModel({
    required this.uid,
    required this.username,
    required this.handle,
    required this.email,
    this.bio = '',          // default bio is empty string
    this.followers = 0,
    this.following = 0,
    this.posts = 0,
    List<String>? favoriteGames,
  }) : favoriteGames = favoriteGames ?? []; // if null is passed, use empty list
}

// CommentModel stores one comment left on a post
class CommentModel {
  final String userId;    // ID of the user who wrote the comment
  final String username;  // Display name of the commenter
  final String text;      // The actual comment content
  final DateTime createdAt; // When the comment was posted
  CommentModel({
    required this.userId,
    required this.username,
    required this.text,
    required this.createdAt,
  });
}

// PostModel stores all data for a single user post (a gaming highlight)
class PostModel {
  final String id;          // Unique post ID based on timestamp
  final String userId;      // ID of who created this post
  final String username;    // Author's display name (snapshot at time of posting)
  final String handle;      // Author's @handle
  final String game;        // Which game this post is tagged with
  final Color gameColor;    // The color associated with that game
  final String content;     // The text body of the post
  final String? imageUrl;   // Optional image link (nullable — may not have one)
  int likes;                // Like count (mutable so it can go up/down)
  int comments;             // Comment count
  int shares;               // Share count
  bool liked;               // Whether the current user has liked this post
  bool bookmarked;          // Whether the current user has bookmarked this post
  final DateTime createdAt; // Timestamp when post was created
  final List<CommentModel> commentList; // All comments on this post

  PostModel({
    required this.id,
    required this.userId,
    required this.username,
    required this.handle,
    required this.game,
    required this.gameColor,
    required this.content,
    this.imageUrl,
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
    this.liked = false,
    this.bookmarked = false,
    required this.createdAt,
    List<CommentModel>? commentList,
  }) : commentList = commentList ?? [];

  // Computed property: returns a human-friendly time string like '5m ago'
  // Calculates the difference between now and when the post was created
  String get timeAgo {
    final diff = DateTime.now().difference(createdAt);
    if (diff.inSeconds < 60) return '${diff.inSeconds}s ago';  // less than 1 min
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';  // less than 1 hour
    if (diff.inHours < 24)   return '${diff.inHours}h ago';    // less than 1 day
    return '${diff.inDays}d ago';                               // 1 day or more
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// APP STATE  (in-memory auth + post store)
// ─────────────────────────────────────────────────────────────────────────────
// AppState acts as our in-memory database for the whole app.
// All data lives here since we don't have a real backend (no Firebase, etc.).
// 'static' means we access it as AppState.posts, AppState.currentUser, etc.
class AppState {
  static UserModel? currentUser;           // The logged-in user (null if no one is logged in)
  static final List<UserModel> _users = []; // Private list of all registered accounts
  static final List<PostModel> posts   = []; // Public list of all posts ever created

  // Returns the matching brand color for a given game name
  // Used when creating posts and building leaderboard entries
  static Color gameColor(String game) {
    switch (game) {
      case 'Valorant':  return BK.val;
      case 'Roblox':    return BK.rblx;
      case 'Minecraft': return BK.mc;
      case 'Crossfire': return BK.cf;
      case 'LoL':       return BK.lol;
      default:          return BK.accent;
    }
  }

  // Registers a new account. Returns an error string if validation fails,
  // or null if registration was successful.
  static String? register({
    required String username,
    required String handle,
    required String email,
    required String password,
    required List<String> favoriteGames,
  }) {
    // Validate all fields before creating the account
    if (username.trim().isEmpty) return 'Username is required.';
    if (handle.trim().isEmpty)   return 'Handle is required.';
    if (!handle.startsWith('@')) return 'Handle must start with @';
    if (email.trim().isEmpty || !email.contains('@')) return 'Enter a valid email.';
    if (password.length < 6)     return 'Password must be at least 6 characters.';
    // Check for duplicate email — no two accounts with the same email
    if (_users.any((u) => u.email.toLowerCase() == email.trim().toLowerCase())) {
      return 'Email already registered.';
    }
    // Check for duplicate handle — each @tag must be unique
    if (_users.any((u) => u.handle.toLowerCase() == handle.trim().toLowerCase())) {
      return 'Handle already taken.';
    }
    // All checks passed — create the user and add to the list
    final user = UserModel(
      uid: DateTime.now().millisecondsSinceEpoch.toString(), // timestamp as unique ID
      username: username.trim(),
      handle: handle.trim(),
      email: email.trim(),
      bio: 'New to BLYNK! 🎮', // default bio for new users
      favoriteGames: favoriteGames,
    );
    _users.add(user);    // save account to our in-memory list
    currentUser = user;  // immediately log in as the new user
    return null;         // null means success — no error
  }

  // Logs in with email + password. Returns error string or null on success.
  static String? login({required String email, required String password}) {
    if (email.trim().isEmpty) return 'Email is required.';
    if (password.isEmpty)     return 'Password is required.';
    if (password.length < 6)  return 'Incorrect password.';
    try {
      // Search the users list for a matching email (case-insensitive)
      final user = _users.firstWhere(
            (u) => u.email.toLowerCase() == email.trim().toLowerCase(),
      );
      currentUser = user; // set this user as logged in
      return null;        // null = success
    } catch (_) {
      // firstWhere throws if nothing is found — means no account with that email
      return 'No account found with that email.';
    }
  }

  // Log out by clearing the current user — app will redirect to login screen
  static void logout() => currentUser = null;

  // ── SWITCH ACCOUNT ────────────────────────────────────────────────────────
  // Returns all registered users EXCEPT the one currently logged in
  static List<UserModel> get otherUsers =>
      _users.where((u) => u.uid != currentUser?.uid).toList();

  // Switch the active session to a different registered account
  static void switchTo(UserModel user) => currentUser = user;

  // Creates a new post and adds it to the top of the feed
  static PostModel createPost({
    required String game,
    required String content,
    String? imageUrl,
  }) {
    final user = currentUser!; // '!' asserts the user is not null (must be logged in)
    final post = PostModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(), // unique timestamp ID
      userId: user.uid,
      username: user.username, // snapshot the name at time of posting
      handle: user.handle,
      game: game,
      gameColor: gameColor(game), // look up the color for this game
      content: content,
      imageUrl: imageUrl,
      createdAt: DateTime.now(),
    );
    posts.insert(0, post); // insert at position 0 so newest post appears first
    user.posts++;           // increment the user's post counter
    return post;
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// ROOT APP
// ─────────────────────────────────────────────────────────────────────────────
// BlynkApp is the ROOT widget — the top of the entire widget tree.
// It's StatefulWidget so it can rebuild when auth state or theme changes.
class BlynkApp extends StatefulWidget {
  const BlynkApp({super.key});
  @override
  State<BlynkApp> createState() => _BlynkAppState();
}

class _BlynkAppState extends State<BlynkApp> {
  @override
  void initState() {
    super.initState();
    // Listen for theme changes so the whole app rebuilds with the new theme
    ThemeManager().addListener(_onThemeChanged);
  }

  // Called whenever the theme changes — triggers a full app rebuild
  void _onThemeChanged() => setState(() {});

  @override
  void dispose() {
    // Always remove listeners when widget is destroyed to prevent memory leaks
    ThemeManager().removeListener(_onThemeChanged);
    super.dispose();
  }

  // Builds the Flutter MaterialApp theme based on selected BlynkThemeMode
  ThemeData _buildMaterialTheme() {
    final isDark = ThemeManager().mode != BlynkThemeMode.light;
    return (isDark ? ThemeData.dark() : ThemeData.light()).copyWith(
      scaffoldBackgroundColor: BK.bg,   // set app background color
      colorScheme: (isDark ? const ColorScheme.dark() : const ColorScheme.light())
          .copyWith(primary: BK.accent), // accent color for buttons, indicators
      dialogBackgroundColor: BK.card,   // background color of all dialogs
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // hide the red DEBUG ribbon in corner
      theme: _buildMaterialTheme(),
      // Decide which screen to show: login if no user, main app if logged in
      home: AppState.currentUser == null
          ? AuthGate(onAuthChanged: () => setState(() {}))  // show login/register
          : MainScreen(onLogout: () => setState(() {})),    // show main app
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// THEME SWITCHER WIDGET  (drop this anywhere in the app)
// ─────────────────────────────────────────────────────────────────────────────
// ThemeSwitcher is a reusable widget that shows 3 buttons (Default/Light/Gamer)
// Can be dropped into any screen — it's used in both Login and Profile
class ThemeSwitcher extends StatefulWidget {
  const ThemeSwitcher({super.key});
  @override
  State<ThemeSwitcher> createState() => _ThemeSwitcherState();
}

class _ThemeSwitcherState extends State<ThemeSwitcher> {
  @override
  void initState() {
    super.initState();
    // Subscribe to theme changes so the active button highlights correctly
    ThemeManager().addListener(_rebuild);
  }

  // Rebuilds this widget when the theme changes
  void _rebuild() => setState(() {});

  @override
  void dispose() {
    // Unsubscribe when widget is removed to avoid memory leaks
    ThemeManager().removeListener(_rebuild);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final current = ThemeManager().mode;

    final themes = [
      {
        'mode'   : BlynkThemeMode.defaultDark,
        'label'  : 'Default',
        'emoji'  : '🌑',
        'color'  : const Color(0xFF4F8EF7),
      },
      {
        'mode'   : BlynkThemeMode.light,
        'label'  : 'Light',
        'emoji'  : '☀️',
        'color'  : const Color(0xFF3A7BF0),
      },
      {
        'mode'   : BlynkThemeMode.gamer,
        'label'  : 'Gamer',
        'emoji'  : '🎮',
        'color'  : const Color(0xFF00FF87),
      },
    ];

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Theme',
              style: TextStyle(
                  color: BK.text, fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            children: themes.map((t) {
              final isActive = current == t['mode'];
              final color    = t['color'] as Color;
              return Expanded(
                child: GestureDetector(
                  onTap: () =>
                      ThemeManager().setTheme(t['mode'] as BlynkThemeMode),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: isActive ? color.withOpacity(0.18) : BK.card,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isActive ? color : BK.border,
                        width: isActive ? 1.8 : 1,
                      ),
                      boxShadow: isActive
                          ? [BoxShadow(
                          color: color.withOpacity(0.25),
                          blurRadius: 10, offset: const Offset(0, 4))]
                          : [],
                    ),
                    child: Column(
                      children: [
                        Text(t['emoji'] as String,
                            style: const TextStyle(fontSize: 20)),
                        const SizedBox(height: 6),
                        Text(t['label'] as String,
                            style: TextStyle(
                              color: isActive ? color : BK.sub,
                              fontSize: 12,
                              fontWeight: isActive
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            )),
                        if (isActive) ...[
                          const SizedBox(height: 4),
                          Container(
                            width: 6, height: 6,
                            decoration: BoxDecoration(
                                color: color, shape: BoxShape.circle),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// AUTH GATE
// ─────────────────────────────────────────────────────────────────────────────
// AuthGate decides which auth screen to show: Login or Register.
// It acts like a switcher between the two screens before the user is logged in.
class AuthGate extends StatefulWidget {
  final VoidCallback onAuthChanged; // called when login/register succeeds
  const AuthGate({super.key, required this.onAuthChanged});
  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  bool _showLogin = true; // true = show Login, false = show Register

  @override
  Widget build(BuildContext context) {
    // Conditionally renders LoginScreen or RegisterScreen
    return _showLogin
        ? LoginScreen(
      onLogin: widget.onAuthChanged, // on success, notify parent to rebuild
      onGoRegister: () => setState(() => _showLogin = false), // switch to register
    )
        : RegisterScreen(
      onRegister: widget.onAuthChanged, // on success, notify parent to rebuild
      onGoLogin: () => setState(() => _showLogin = true), // switch back to login
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// LOGIN SCREEN
// ─────────────────────────────────────────────────────────────────────────────
// LoginScreen shows the sign-in form with email and password fields
class LoginScreen extends StatefulWidget {
  final VoidCallback onLogin;       // called when login is successful
  final VoidCallback onGoRegister;  // called when user taps 'Sign Up'
  const LoginScreen({super.key, required this.onLogin, required this.onGoRegister});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // TextEditingController connects the text field to our code so we can read its value
  final _emailCtrl = TextEditingController();
  final _passCtrl  = TextEditingController();
  bool _obscure    = true;   // controls whether password text is hidden
  bool _loading    = false;  // shows a spinner on the button while processing
  String? _error;            // holds error message to display (null = no error)

  // Called when the user taps Sign In
  void _submit() async {
    // Show loading spinner and clear any previous error
    setState(() { _loading = true; _error = null; });
    // Small fake delay to simulate a network call (makes UX feel real)
    await Future.delayed(const Duration(milliseconds: 400));
    // Try to log in using AppState
    final err = AppState.login(
      email: _emailCtrl.text,
      password: _passCtrl.text,
    );
    if (!mounted) return; // safety check — don't update state if widget was removed
    if (err != null) {
      // Login failed — show the error message and hide the spinner
      setState(() { _error = err; _loading = false; });
    } else {
      // Login succeeded — tell the parent widget to rebuild (go to main app)
      widget.onLogin();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BK.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 60),
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 80, height: 80,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [BK.accent, BK.pink],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [BoxShadow(
                          color: BK.accent.withOpacity(0.4),
                          blurRadius: 24, offset: const Offset(0, 8),
                        )],
                      ),
                      child: const Icon(FontAwesomeIcons.gamepad,
                          color: Colors.white, size: 36),
                    ),
                    const SizedBox(height: 20),
                    ShaderMask(
                      shaderCallback: (b) => LinearGradient(
                        colors: [BK.accent, BK.cyan],
                      ).createShader(b),
                      child: const Text('BLYNK',
                          style: TextStyle(
                            fontSize: 38, fontWeight: FontWeight.w900,
                            letterSpacing: 4, color: Colors.white,
                          )),
                    ),
                    const SizedBox(height: 6),
                    Text('The Social Platform for Gamers',
                        style: TextStyle(color: BK.sub, fontSize: 13)),
                  ],
                ),
              ),
              const SizedBox(height: 48),
              Text('Welcome back 👋',
                  style: TextStyle(
                      color: BK.text, fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('Sign in to your account',
                  style: TextStyle(color: BK.sub, fontSize: 14)),
              const SizedBox(height: 28),

              _Label('Email'),
              _Field(
                controller: _emailCtrl,
                hint: 'you@email.com',
                icon: FontAwesomeIcons.envelope,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),

              _Label('Password'),
              _Field(
                controller: _passCtrl,
                hint: '••••••••',
                icon: FontAwesomeIcons.lock,
                obscure: _obscure,
                suffix: GestureDetector(
                  onTap: () => setState(() => _obscure = !_obscure),
                  child: Icon(
                    _obscure ? FontAwesomeIcons.eyeSlash : FontAwesomeIcons.eye,
                    color: BK.sub, size: 16,
                  ),
                ),
              ),

              if (_error != null) ...[
                const SizedBox(height: 12),
                _ErrorBox(_error!),
              ],

              const SizedBox(height: 28),
              _GradientButton(
                label: 'Sign In',
                loading: _loading,
                onTap: _submit,
              ),
              const SizedBox(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account? ",
                      style: TextStyle(color: BK.sub, fontSize: 14)),
                  GestureDetector(
                    onTap: widget.onGoRegister,
                    child: Text('Sign Up',
                        style: TextStyle(
                            color: BK.accent,
                            fontWeight: FontWeight.bold,
                            fontSize: 14)),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // ── Theme switcher on login screen ──────────────────────────
              const ThemeSwitcher(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// REGISTER SCREEN
// ─────────────────────────────────────────────────────────────────────────────
// RegisterScreen shows the sign-up form to create a new account
class RegisterScreen extends StatefulWidget {
  final VoidCallback onRegister;  // called when registration succeeds
  final VoidCallback onGoLogin;   // called when user taps 'Sign In'
  const RegisterScreen({super.key, required this.onRegister, required this.onGoLogin});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // One controller per text field — we read .text from each when submitting
  final _usernameCtrl = TextEditingController();
  final _handleCtrl   = TextEditingController(text: '@'); // starts with @ already typed
  final _emailCtrl    = TextEditingController();
  final _passCtrl     = TextEditingController();
  final _confirmCtrl  = TextEditingController();
  bool _obscure       = true;  // hides/shows password field
  bool _obscureC      = true;  // hides/shows confirm password field
  bool _loading       = false; // spinner state
  String? _error;              // validation error message
  final List<String> _selectedGames = []; // games the user tapped to select

  final _allGames = const [
    {'name': 'Valorant',  'color': BK.val,  'icon': FontAwesomeIcons.crosshairs},
    {'name': 'Roblox',    'color': BK.rblx, 'icon': FontAwesomeIcons.cube},
    {'name': 'Minecraft', 'color': BK.mc,   'icon': FontAwesomeIcons.cubes},
    {'name': 'Crossfire', 'color': BK.cf,   'icon': FontAwesomeIcons.fire},
    {'name': 'LoL',       'color': BK.lol,  'icon': FontAwesomeIcons.shieldHalved},
  ];

  // Called when the user taps Create Account
  void _submit() async {
    // Quick local check before sending to AppState — passwords must match
    if (_passCtrl.text != _confirmCtrl.text) {
      setState(() => _error = 'Passwords do not match.');
      return;
    }
    setState(() { _loading = true; _error = null; });
    await Future.delayed(const Duration(milliseconds: 400)); // fake loading delay
    // Try to register through AppState (does full validation)
    final err = AppState.register(
      username: _usernameCtrl.text,
      handle: _handleCtrl.text,
      email: _emailCtrl.text,
      password: _passCtrl.text,
      favoriteGames: List.from(_selectedGames), // copy the list to avoid reference issues
    );
    if (!mounted) return;
    if (err != null) {
      setState(() { _error = err; _loading = false; }); // show error
    } else {
      widget.onRegister(); // success — go to main app
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BK.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Row(
                children: [
                  GestureDetector(
                    onTap: widget.onGoLogin,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: BK.card,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: BK.border),
                      ),
                      child: Icon(Icons.arrow_back_ios_new,
                          color: BK.sub, size: 16),
                    ),
                  ),
                  const SizedBox(width: 16),
                  ShaderMask(
                    shaderCallback: (b) => LinearGradient(
                      colors: [BK.accent, BK.cyan],
                    ).createShader(b),
                    child: const Text('BLYNK',
                        style: TextStyle(
                          fontSize: 22, fontWeight: FontWeight.w900,
                          letterSpacing: 3, color: Colors.white,
                        )),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Text('Create your account 🎮',
                  style: TextStyle(
                      color: BK.text, fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('Join the gamer community',
                  style: TextStyle(color: BK.sub, fontSize: 14)),
              const SizedBox(height: 28),

              _Label('Display Name'),
              _Field(
                controller: _usernameCtrl,
                hint: 'Your gamer name',
                icon: FontAwesomeIcons.solidUser,
              ),
              const SizedBox(height: 14),

              _Label('Handle'),
              _Field(
                controller: _handleCtrl,
                hint: '@yourtag',
                icon: FontAwesomeIcons.at,
                onChanged: (v) {
                  if (!v.startsWith('@')) {
                    _handleCtrl.text = '@${v.replaceAll('@', '')}';
                    _handleCtrl.selection = TextSelection.fromPosition(
                        TextPosition(offset: _handleCtrl.text.length));
                  }
                },
              ),
              const SizedBox(height: 14),

              _Label('Email'),
              _Field(
                controller: _emailCtrl,
                hint: 'you@email.com',
                icon: FontAwesomeIcons.envelope,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 14),

              _Label('Password'),
              _Field(
                controller: _passCtrl,
                hint: 'Min. 6 characters',
                icon: FontAwesomeIcons.lock,
                obscure: _obscure,
                suffix: GestureDetector(
                  onTap: () => setState(() => _obscure = !_obscure),
                  child: Icon(
                    _obscure ? FontAwesomeIcons.eyeSlash : FontAwesomeIcons.eye,
                    color: BK.sub, size: 16,
                  ),
                ),
              ),
              const SizedBox(height: 14),

              _Label('Confirm Password'),
              _Field(
                controller: _confirmCtrl,
                hint: 'Re-enter password',
                icon: FontAwesomeIcons.lock,
                obscure: _obscureC,
                suffix: GestureDetector(
                  onTap: () => setState(() => _obscureC = !_obscureC),
                  child: Icon(
                    _obscureC ? FontAwesomeIcons.eyeSlash : FontAwesomeIcons.eye,
                    color: BK.sub, size: 16,
                  ),
                ),
              ),
              const SizedBox(height: 22),

              Text('Your Favourite Games',
                  style: TextStyle(
                      color: BK.text, fontSize: 15, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('Select the games you play',
                  style: TextStyle(color: BK.sub, fontSize: 12)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8, runSpacing: 8,
                children: _allGames.map((g) {
                  final name  = g['name'] as String;
                  final color = g['color'] as Color;
                  final selected = _selectedGames.contains(name);
                  return GestureDetector(
                    onTap: () => setState(() {
                      selected
                          ? _selectedGames.remove(name)
                          : _selectedGames.add(name);
                    }),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 9),
                      decoration: BoxDecoration(
                        color: selected ? color.withOpacity(0.2) : BK.card,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: selected ? color : BK.border,
                          width: selected ? 1.5 : 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(g['icon'] as IconData,
                              color: selected ? color : BK.sub, size: 13),
                          const SizedBox(width: 7),
                          Text(name,
                              style: TextStyle(
                                color: selected ? color : BK.sub,
                                fontWeight: selected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                fontSize: 13,
                              )),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),

              if (_error != null) ...[
                const SizedBox(height: 12),
                _ErrorBox(_error!),
              ],
              const SizedBox(height: 24),

              _GradientButton(
                label: 'Create Account',
                loading: _loading,
                onTap: _submit,
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Already have an account? ',
                      style: TextStyle(color: BK.sub, fontSize: 14)),
                  GestureDetector(
                    onTap: widget.onGoLogin,
                    child: Text('Sign In',
                        style: TextStyle(
                            color: BK.accent,
                            fontWeight: FontWeight.bold,
                            fontSize: 14)),
                  ),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SHARED AUTH WIDGETS
// ─────────────────────────────────────────────────────────────────────────────
// _Label is a reusable small text widget used as a field label (e.g. 'Email')
// Used above every input field in login, register, and edit profile screens
class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 6), // small gap between label and field
    child: Text(text,
        style: TextStyle(
            color: BK.sub, fontSize: 13, fontWeight: FontWeight.w600)),
  );
}

// _Field is a reusable styled text input box used throughout the app
// Accepts a controller, placeholder hint, icon, and optional suffix widget
class _Field extends StatelessWidget {
  final TextEditingController controller; // reads/writes the field's text
  final String hint;           // placeholder text shown when field is empty
  final IconData icon;         // icon displayed on the left side of the field
  final bool obscure;          // if true, hides text (used for passwords)
  final Widget? suffix;        // optional widget on the right (e.g. eye icon)
  final TextInputType? keyboardType; // what keyboard to show (email, text, etc.)
  final ValueChanged<String>? onChanged; // called every time the user types
  const _Field({
    required this.controller,
    required this.hint,
    required this.icon,
    this.obscure = false,   // default: text is visible
    this.suffix,
    this.keyboardType,
    this.onChanged,
  });
  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    obscureText: obscure,
    keyboardType: keyboardType,
    onChanged: onChanged,
    style: TextStyle(color: BK.text, fontSize: 15),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: BK.sub),
      prefixIcon: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Icon(icon, color: BK.sub, size: 16),
      ),
      prefixIconConstraints: const BoxConstraints(minWidth: 46),
      suffixIcon: suffix != null
          ? Padding(padding: const EdgeInsets.only(right: 14), child: suffix)
          : null,
      filled: true,
      fillColor: BK.card,
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: BK.border)),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: BK.border)),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: BK.accent)),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),
  );
}

// _ErrorBox shows a red-bordered error banner with a warning icon and message
// Used in login, register, edit profile, etc. when validation fails
class _ErrorBox extends StatelessWidget {
  final String message; // the error text to display
  const _ErrorBox(this.message);
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    decoration: BoxDecoration(
      color: BK.error.withOpacity(0.1),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: BK.error.withOpacity(0.4)),
    ),
    child: Row(
      children: [
        const Icon(Icons.error_outline, color: BK.error, size: 16),
        const SizedBox(width: 8),
        Expanded(
            child: Text(message,
                style: const TextStyle(color: BK.error, fontSize: 13))),
      ],
    ),
  );
}

// _GradientButton is the big blue-to-pink action button used throughout the app
// Shows a spinner when loading=true, otherwise shows the label text
class _GradientButton extends StatelessWidget {
  final String label;         // text shown on the button
  final bool loading;         // if true, shows a spinner instead of text
  final VoidCallback onTap;   // function to call when tapped
  const _GradientButton({
    required this.label, required this.loading, required this.onTap,
  });
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: loading ? null : onTap, // disable tap while loading to prevent double-submit
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: double.infinity, height: 54,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: loading
              ? [BK.accent.withOpacity(0.5), BK.pink.withOpacity(0.5)]
              : [BK.accent, BK.pink],
          begin: Alignment.topLeft, end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: loading ? [] : [BoxShadow(
            color: BK.accent.withOpacity(0.35),
            blurRadius: 16, offset: const Offset(0, 6))],
      ),
      child: Center(
        child: loading
            ? const SizedBox(
            width: 22, height: 22,
            child: CircularProgressIndicator(
                color: Colors.white, strokeWidth: 2))
            : Text(label,
            style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold, fontSize: 16)),
      ),
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// MAIN SCREEN
// ─────────────────────────────────────────────────────────────────────────────
// MainScreen is the shell of the app after login — holds the 5-tab layout
// It renders the correct page based on which bottom nav tab is active
class MainScreen extends StatefulWidget {
  final VoidCallback onLogout; // bubbles up to BlynkApp when user logs out
  const MainScreen({super.key, required this.onLogout});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _tab = 0; // index of the currently selected bottom nav tab (0=Home, 1=Explore, etc.)

  @override
  void initState() {
    super.initState();
    // Listen to theme changes so nav bar and screen backgrounds update
    ThemeManager().addListener(_rebuild);
  }

  // Rebuilds the whole MainScreen when theme changes
  void _rebuild() => setState(() {});

  @override
  void dispose() {
    ThemeManager().removeListener(_rebuild);
    super.dispose();
  }

  // General refresh — called after posting, editing profile, etc. to force rebuild
  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onRefresh: _refresh),
      const ExploreScreen(),
      PostScreen(onPosted: _refresh),
      const LeaderboardScreen(),
      ProfileScreen(onLogout: widget.onLogout, onRefresh: _refresh),
    ];
    return Scaffold(
      backgroundColor: BK.bg,
      body: pages[_tab],
      bottomNavigationBar: _BottomNav(
        current: _tab,
        onTap: (i) => setState(() => _tab = i),
      ),
    );
  }
}

// _BottomNav renders the navigation bar at the bottom of the screen
// Highlights the active tab and calls onTap when a different tab is pressed
class _BottomNav extends StatelessWidget {
  final int current;              // which tab is currently selected
  final ValueChanged<int> onTap; // called with the new index when a tab is tapped
  const _BottomNav({required this.current, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: BK.surface,
        border: Border(top: BorderSide(color: BK.border, width: 1)),
      ),
      padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).padding.bottom + 4, top: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(icon: FontAwesomeIcons.houseUser,       index: 0, current: current, onTap: onTap),
          _NavItem(icon: FontAwesomeIcons.magnifyingGlass, index: 1, current: current, onTap: onTap),
          _NavItem(icon: FontAwesomeIcons.circlePlus,      index: 2, current: current, onTap: onTap, isCenter: true),
          _NavItem(icon: FontAwesomeIcons.trophy,          index: 3, current: current, onTap: onTap),
          _NavItem(icon: FontAwesomeIcons.solidCircleUser, index: 4, current: current, onTap: onTap),
        ],
      ),
    );
  }
}

// _NavItem renders a single icon button in the bottom nav bar
// The center one (Post) gets a special gradient pill style
class _NavItem extends StatelessWidget {
  final IconData icon;          // which icon to show
  final int index, current;    // this item's index and the currently active index
  final ValueChanged<int> onTap;
  final bool isCenter;         // true for the + Post button in the middle
  const _NavItem({
    required this.icon, required this.index,
    required this.current, required this.onTap, this.isCenter = false,
  });
  @override
  Widget build(BuildContext context) {
    final active = index == current; // true if this tab is the one being shown
    if (isCenter) { // special gradient style for the center + button
      return GestureDetector(
        onTap: () => onTap(index),
        child: Container(
          width: 48, height: 48,
          decoration: BoxDecoration(
            gradient: LinearGradient(
                colors: [BK.accent, BK.pink],
                begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(
                color: BK.accent.withOpacity(0.4),
                blurRadius: 12, offset: const Offset(0, 4))],
          ),
          child: const Icon(FontAwesomeIcons.plus, color: Colors.white, size: 18),
        ),
      );
    }
    return GestureDetector(
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: active ? BK.accentGlow : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 20, color: active ? BK.accent : BK.sub),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// HOME SCREEN
// ─────────────────────────────────────────────────────────────────────────────
// HomeScreen is the main feed — shows all posts with game filter chips at the top
class HomeScreen extends StatefulWidget {
  final VoidCallback onRefresh; // called to force the feed to reload
  const HomeScreen({super.key, required this.onRefresh});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _filter = 'All'; // currently selected game filter chip ('All' shows every post)

  final _filterDefs = const [
    {'name': 'All',       'color': BK.val},
    {'name': 'Valorant',  'color': BK.val},
    {'name': 'Roblox',    'color': BK.rblx},
    {'name': 'Minecraft', 'color': BK.mc},
    {'name': 'Crossfire', 'color': BK.cf},
    {'name': 'LoL',       'color': BK.lol},
  ];

  List<PostModel> get _displayed => _filter == 'All'
      ? AppState.posts
      : AppState.posts.where((p) => p.game == _filter).toList();

  void _showComments(PostModel post) {
    showModalBottomSheet(
      context: context,
      backgroundColor: BK.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => _CommentsSheet(post: post, onChanged: () => setState(() {})),
    );
  }

  @override
  Widget build(BuildContext context) {
    final posts = _displayed;
    return Scaffold(
      backgroundColor: BK.bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: BK.bg, pinned: true,
            title: ShaderMask(
              shaderCallback: (b) => LinearGradient(
                  colors: [BK.accent, BK.cyan])
                  .createShader(b),
              child: const Text('BLYNK',
                  style: TextStyle(
                      fontSize: 24, fontWeight: FontWeight.w900,
                      letterSpacing: 2, color: Colors.white)),
            ),
            actions: [
              IconButton(
                icon: Icon(FontAwesomeIcons.paperPlane,
                    size: 20, color: BK.sub),
                onPressed: () {},
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: _filterDefs.map((f) {
                  final active = _filter == f['name'];
                  final color  = f['color'] as Color;
                  return GestureDetector(
                    onTap: () => setState(() => _filter = f['name'] as String),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: active ? color : BK.card,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: active ? color : BK.border),
                      ),
                      child: Center(
                        child: Text(f['name'] as String,
                            style: TextStyle(
                              color: active ? Colors.white : BK.sub,
                              fontSize: 13,
                              fontWeight: active ? FontWeight.bold : FontWeight.normal,
                            )),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 12)),

          posts.isEmpty
              ? SliverFillRemaining(child: _EmptyState(
            icon: FontAwesomeIcons.gamepad,
            message: _filter == 'All'
                ? 'No posts yet!\nBe the first to post a highlight 🎮'
                : 'No $_filter posts yet.\nBe the first!',
          ))
              : SliverList(
            delegate: SliverChildBuilderDelegate(
                  (_, i) => _PostCard(
                post: posts[i],
                onLike: () => setState(() {
                  posts[i].liked = !posts[i].liked;
                  posts[i].likes += posts[i].liked ? 1 : -1;
                }),
                onBookmark: () => setState(
                        () => posts[i].bookmarked = !posts[i].bookmarked),
                onComment: () => _showComments(posts[i]),
              ),
              childCount: posts.length,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// POST CARD
// ─────────────────────────────────────────────────────────────────────────────
// _PostCard renders a single post in the feed with author info, content, and actions
class _PostCard extends StatelessWidget {
  final PostModel post;                       // the post data to display
  final VoidCallback onLike, onBookmark, onComment; // callbacks for action buttons
  const _PostCard({
    required this.post, required this.onLike,
    required this.onBookmark, required this.onComment,
  });

  // Formats large numbers: 1500 becomes '1.5k' for cleaner display
  String _fmt(int n) =>
      n >= 1000 ? '${(n / 1000).toStringAsFixed(1)}k' : '$n';

  @override
  Widget build(BuildContext context) {
    final color = post.gameColor;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: BK.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: BK.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            child: Row(
              children: [
                Container(
                  width: 42, height: 42,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [
                      color.withOpacity(0.8), color.withOpacity(0.3),
                    ]),
                  ),
                  child: const Icon(FontAwesomeIcons.solidUser,
                      color: Colors.white, size: 18),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(post.username,
                          style: TextStyle(
                              color: BK.text,
                              fontWeight: FontWeight.bold, fontSize: 14)),
                      Text('${post.handle}  ·  ${post.timeAgo}',
                          style: TextStyle(color: BK.sub, fontSize: 12)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: color.withOpacity(0.3)),
                  ),
                  child: Text(post.game,
                      style: TextStyle(
                          color: color, fontSize: 11, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Text(post.content,
                style: TextStyle(color: BK.text, fontSize: 14, height: 1.5)),
          ),
          const SizedBox(height: 12),
          if (post.imageUrl != null && post.imageUrl!.isNotEmpty)
            ClipRRect(
              child: Image.network(
                post.imageUrl!,
                height: 220, width: double.infinity, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 80, color: BK.surface,
                  child: Center(
                      child: Icon(Icons.broken_image,
                          color: BK.sub.withOpacity(0.4))),
                ),
              ),
            )
          else
            const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
            child: Row(
              children: [
                _ActionBtn(
                  icon: post.liked
                      ? FontAwesomeIcons.solidHeart
                      : FontAwesomeIcons.heart,
                  label: _fmt(post.likes),
                  color: post.liked ? BK.pink : BK.sub,
                  onTap: onLike,
                ),
                const SizedBox(width: 20),
                _ActionBtn(
                  icon: FontAwesomeIcons.comment,
                  label: _fmt(post.comments),
                  color: BK.sub,
                  onTap: onComment,
                ),
                const SizedBox(width: 20),
                _ActionBtn(
                  icon: FontAwesomeIcons.shareNodes,
                  label: _fmt(post.shares),
                  color: BK.sub,
                  onTap: () {},
                ),
                const Spacer(),
                GestureDetector(
                  onTap: onBookmark,
                  child: Icon(
                    post.bookmarked
                        ? FontAwesomeIcons.solidBookmark
                        : FontAwesomeIcons.bookmark,
                    color: post.bookmarked ? BK.accent : BK.sub, size: 18,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// _ActionBtn renders a small icon + number row used for Like, Comment, and Share
class _ActionBtn extends StatelessWidget {
  final IconData icon;  // the icon (heart, comment bubble, share arrow)
  final String label;  // the count shown next to the icon
  final Color color;   // color of both the icon and the count text
  final VoidCallback onTap;
  const _ActionBtn({
    required this.icon, required this.label,
    required this.color, required this.onTap,
  });
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Row(children: [
      Icon(icon, size: 17, color: color),
      const SizedBox(width: 5),
      Text(label,
          style: TextStyle(
              color: color, fontSize: 13, fontWeight: FontWeight.w600)),
    ]),
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// COMMENTS SHEET
// ─────────────────────────────────────────────────────────────────────────────
// _CommentsSheet is a bottom drawer that slides up to show and add comments
class _CommentsSheet extends StatefulWidget {
  final PostModel post;         // the post whose comments we are showing
  final VoidCallback onChanged; // called after a comment is added to update the feed
  const _CommentsSheet({required this.post, required this.onChanged});
  @override
  State<_CommentsSheet> createState() => _CommentsSheetState();
}

class _CommentsSheetState extends State<_CommentsSheet> {
  final _ctrl = TextEditingController(); // controls the comment input field

  // Called when the user submits a new comment
  void _send() {
    if (_ctrl.text.trim().isEmpty) return; // don't post blank comments
    final user = AppState.currentUser!;
    setState(() {
      // Add a new CommentModel to the post's comment list
      widget.post.commentList.add(CommentModel(
        userId: user.uid,
        username: user.username,
        text: _ctrl.text.trim(),
        createdAt: DateTime.now(),
      ));
      widget.post.comments++; // increment the visible comment count on the post
      _ctrl.clear();           // clear the input field after sending
    });
    widget.onChanged(); // notify parent feed to refresh the comment count shown
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false, initialChildSize: 0.7, maxChildSize: 0.95,
      builder: (_, ctrl) => Column(
        children: [
          const SizedBox(height: 8),
          Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                  color: BK.border, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 12),
          Text('Comments (${widget.post.commentList.length})',
              style: TextStyle(
                  color: BK.text, fontWeight: FontWeight.bold, fontSize: 16)),
          Divider(color: BK.border, height: 20),
          Expanded(
            child: widget.post.commentList.isEmpty
                ? _EmptyState(
              icon: FontAwesomeIcons.comment,
              message: 'No comments yet.\nBe the first!',
            )
                : ListView.builder(
              controller: ctrl,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: widget.post.commentList.length,
              itemBuilder: (_, i) {
                final c = widget.post.commentList[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                          radius: 16,
                          backgroundColor: BK.card,
                          child: Icon(FontAwesomeIcons.solidUser,
                              size: 14, color: BK.accent)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(c.username,
                                style: TextStyle(
                                    color: BK.accent,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13)),
                            const SizedBox(height: 2),
                            Text(c.text,
                                style: TextStyle(
                                    color: BK.text, fontSize: 14)),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            padding: EdgeInsets.fromLTRB(
                16, 8, 16, MediaQuery.of(context).viewInsets.bottom + 16),
            decoration: BoxDecoration(
                border: Border(top: BorderSide(color: BK.border))),
            child: Row(
              children: [
                CircleAvatar(
                    radius: 16,
                    backgroundColor: BK.card,
                    child: Icon(FontAwesomeIcons.solidUser,
                        size: 14, color: BK.accent)),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _ctrl,
                    style: TextStyle(color: BK.text),
                    onSubmitted: (_) => _send(),
                    decoration: InputDecoration(
                      hintText: 'Add a comment...',
                      hintStyle: TextStyle(color: BK.sub),
                      filled: true, fillColor: BK.card,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(color: BK.border)),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(color: BK.border)),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _send,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: BK.accent,
                        borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.send, color: Colors.white, size: 18),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// EXPLORE SCREEN
// ─────────────────────────────────────────────────────────────────────────────
// ExploreScreen lets users search posts and browse trending hashtag cards
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});
  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _searchCtrl = TextEditingController(); // controls the search text field
  String _query = ''; // current search text — empty means show all / trending tags

  final _trendingTags = const [
    {'tag': '#ImmortaLgrind', 'game': 'Valorant',  'color': BK.val},
    {'tag': '#GardenHorizon', 'game': 'Roblox',    'color': BK.rblx},
    {'tag': '#DeepDark',      'game': 'Minecraft',  'color': BK.mc},
    {'tag': '#GhostMode',     'game': 'Crossfire',  'color': BK.cf},
    {'tag': '#DiamondPromo',  'game': 'LoL',        'color': BK.lol},
    {'tag': '#AceClip',       'game': 'Valorant',   'color': BK.val},
  ];

  List<PostModel> get _results => _query.isEmpty
      ? AppState.posts
      : AppState.posts.where((p) =>
  p.content.toLowerCase().contains(_query.toLowerCase()) ||
      p.username.toLowerCase().contains(_query.toLowerCase()) ||
      p.game.toLowerCase().contains(_query.toLowerCase())).toList();

  @override
  Widget build(BuildContext context) {
    final results = _results;
    return Scaffold(
      backgroundColor: BK.bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: BK.bg, pinned: true,
            title: Text('Explore',
                style: TextStyle(
                    color: BK.text, fontWeight: FontWeight.bold, fontSize: 20)),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: TextField(
                controller: _searchCtrl,
                onChanged: (v) => setState(() => _query = v),
                style: TextStyle(color: BK.text),
                decoration: InputDecoration(
                  hintText: 'Search posts, players, games...',
                  hintStyle: TextStyle(color: BK.sub),
                  prefixIcon: Icon(Icons.search, color: BK.sub),
                  filled: true, fillColor: BK.card,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: BK.border)),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: BK.border)),
                ),
              ),
            ),
          ),
          if (_query.isEmpty) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Text('🔥 Trending Tags',
                    style: TextStyle(
                        color: BK.text, fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: _trendingTags.length,
                  itemBuilder: (_, i) {
                    final t     = _trendingTags[i];
                    final color = t['color'] as Color;
                    return Container(
                      width: 130,
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: BK.card,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: color.withOpacity(0.3)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                                color: color.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(8)),
                            child: Text(t['game'] as String,
                                style: TextStyle(
                                    color: color, fontSize: 10,
                                    fontWeight: FontWeight.bold)),
                          ),
                          const SizedBox(height: 8),
                          Text(t['tag'] as String,
                              style: TextStyle(
                                  color: BK.text,
                                  fontWeight: FontWeight.bold, fontSize: 12)),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Text('📋 All Posts',
                    style: TextStyle(
                        color: BK.text, fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
          ] else
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Text('Results for "$_query"',
                    style: TextStyle(
                        color: BK.text, fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),

          results.isEmpty
              ? SliverFillRemaining(
            child: _EmptyState(
              icon: FontAwesomeIcons.magnifyingGlass,
              message: _query.isEmpty
                  ? 'No posts yet.\nBe the first to post! 🎮'
                  : 'No results for "$_query"',
            ),
          )
              : SliverList(
            delegate: SliverChildBuilderDelegate(
                  (_, i) => _PostCard(
                post: results[i],
                onLike: () => setState(() {
                  results[i].liked = !results[i].liked;
                  results[i].likes += results[i].liked ? 1 : -1;
                }),
                onBookmark: () => setState(
                        () => results[i].bookmarked = !results[i].bookmarked),
                onComment: () {},
              ),
              childCount: results.length,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// POST / CREATE SCREEN
// ─────────────────────────────────────────────────────────────────────────────
// PostScreen is the create-post form — write a caption and tag a game
class PostScreen extends StatefulWidget {
  final VoidCallback onPosted; // called after posting to refresh the feed
  const PostScreen({super.key, required this.onPosted});
  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  final _captionCtrl = TextEditingController(); // holds the post text content
  String _game       = 'Valorant'; // default selected game when screen opens
  bool _posted       = false;      // true briefly after posting to show success banner

  final _games = const [
    {'name': 'Valorant',  'color': BK.val,  'icon': FontAwesomeIcons.crosshairs},
    {'name': 'Roblox',    'color': BK.rblx, 'icon': FontAwesomeIcons.cube},
    {'name': 'Minecraft', 'color': BK.mc,   'icon': FontAwesomeIcons.cubes},
    {'name': 'Crossfire', 'color': BK.cf,   'icon': FontAwesomeIcons.fire},
    {'name': 'LoL',       'color': BK.lol,  'icon': FontAwesomeIcons.shieldHalved},
  ];

  Color get _gameColor =>
      _games.firstWhere((g) => g['name'] == _game)['color'] as Color;

  void _post() {
    final text = _captionCtrl.text.trim();
    if (text.isEmpty) return;
    AppState.createPost(game: _game, content: text);
    setState(() { _posted = true; _captionCtrl.clear(); });
    widget.onPosted();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      backgroundColor: BK.card,
      content: Row(children: [
        const Icon(Icons.check_circle, color: BK.success),
        const SizedBox(width: 10),
        Text('Posted to #$_game! 🎮',
            style: TextStyle(color: BK.text)),
      ]),
    ));
    Future.delayed(const Duration(seconds: 2),
            () => setState(() => _posted = false));
  }

  @override
  Widget build(BuildContext context) {
    final user = AppState.currentUser!;
    return Scaffold(
      backgroundColor: BK.bg,
      appBar: AppBar(
        backgroundColor: BK.bg,
        title: Text('Create Post',
            style: TextStyle(color: BK.text, fontWeight: FontWeight.bold)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: _post,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [BK.accent, BK.pink],
                      begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('Post',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [
                      _gameColor.withOpacity(0.8),
                      _gameColor.withOpacity(0.3),
                    ]),
                  ),
                  child: const Icon(FontAwesomeIcons.solidUser,
                      color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.username,
                        style: TextStyle(
                            color: BK.text, fontWeight: FontWeight.bold)),
                    Text(user.handle,
                        style: TextStyle(color: BK.sub, fontSize: 12)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _captionCtrl,
              maxLines: 5,
              style: TextStyle(color: BK.text, fontSize: 16),
              decoration: InputDecoration(
                hintText: "What's your highlight? 🎮",
                hintStyle: TextStyle(color: BK.sub, fontSize: 15),
                filled: true, fillColor: BK.card,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: BK.border)),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: BK.border)),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: _gameColor)),
              ),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: BK.card,
                  content: Text('Connect Firebase Storage to enable media uploads.',
                      style: TextStyle(color: BK.text)),
                ),
              ),
              child: Container(
                height: 130, width: double.infinity,
                decoration: BoxDecoration(
                  color: BK.card,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: _gameColor.withOpacity(0.3)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(FontAwesomeIcons.photoFilm,
                        size: 30, color: _gameColor.withOpacity(0.6)),
                    const SizedBox(height: 8),
                    Text('Add photo or video',
                        style: TextStyle(
                            color: _gameColor.withOpacity(0.9),
                            fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text('Requires Firebase Storage',
                        style: TextStyle(color: BK.sub, fontSize: 11)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text('Tag your game',
                style: TextStyle(
                    color: BK.text, fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10, runSpacing: 10,
              children: _games.map((g) {
                final isSelected = _game == g['name'];
                final color      = g['color'] as Color;
                return GestureDetector(
                  onTap: () => setState(() => _game = g['name'] as String),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? color.withOpacity(0.2) : BK.card,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: isSelected ? color : BK.border,
                          width: isSelected ? 1.5 : 1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(g['icon'] as IconData,
                            color: isSelected ? color : BK.sub, size: 14),
                        const SizedBox(width: 8),
                        Text(g['name'] as String,
                            style: TextStyle(
                              color: isSelected ? color : BK.sub,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              fontSize: 13,
                            )),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            if (_posted) ...[
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: BK.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: BK.success.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle, color: BK.success),
                    const SizedBox(width: 12),
                    Text('Your highlight is live! 🎉',
                        style: TextStyle(
                            color: BK.text, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// LEADERBOARD SCREEN
// ─────────────────────────────────────────────────────────────────────────────
// LeaderboardScreen ranks users by total likes per game
// Switches between games using horizontal tab chips at the top
class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});
  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen>
    with SingleTickerProviderStateMixin {
  String _game = 'Valorant';
  late AnimationController _animCtrl;

  final _tabs = const [
    {'name': 'Valorant',  'color': BK.val,  'icon': FontAwesomeIcons.crosshairs},
    {'name': 'Roblox',    'color': BK.rblx, 'icon': FontAwesomeIcons.cube},
    {'name': 'Minecraft', 'color': BK.mc,   'icon': FontAwesomeIcons.cubes},
    {'name': 'Crossfire', 'color': BK.cf,   'icon': FontAwesomeIcons.fire},
    {'name': 'LoL',       'color': BK.lol,  'icon': FontAwesomeIcons.shieldHalved},
  ];

  Color get _color =>
      _tabs.firstWhere((t) => t['name'] == _game)['color'] as Color;

  // Builds the leaderboard data by aggregating posts for the selected game.
  // Groups posts by user, sums their likes, then sorts highest to lowest.
  List<Map<String, dynamic>> get _entries {
    // Filter to only posts for the current game tab
    final gamePosts = AppState.posts.where((p) => p.game == _game).toList();
    // Map of userId -> { username, handle, post count, total likes }
    final Map<String, Map<String, dynamic>> byUser = {};
    for (final p in gamePosts) {
      // putIfAbsent: add entry only if this user isn't already in the map
      byUser.putIfAbsent(p.userId, () => {
        'username': p.username,
        'handle': p.handle,
        'posts': 0,
        'totalLikes': 0,
      });
      // Accumulate post count and likes for this user
      byUser[p.userId]!['posts']      = (byUser[p.userId]!['posts'] as int) + 1;
      byUser[p.userId]!['totalLikes'] =
          (byUser[p.userId]!['totalLikes'] as int) + p.likes;
    }
    final list = byUser.values.toList();
    // Sort descending by total likes — highest score at the top
    list.sort((a, b) =>
        (b['totalLikes'] as int).compareTo(a['totalLikes'] as int));
    return list;
  }

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500))
      ..forward();
  }

  @override
  void dispose() { _animCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final entries = _entries;
    return Scaffold(
      backgroundColor: BK.bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: BK.bg, pinned: true,
            title: Text('Leaderboard',
                style: TextStyle(
                    color: BK.text, fontWeight: FontWeight.bold, fontSize: 20)),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _tabs.length,
                itemBuilder: (_, i) {
                  final t      = _tabs[i];
                  final active = _game == t['name'];
                  final color  = t['color'] as Color;
                  return GestureDetector(
                    onTap: () {
                      setState(() => _game = t['name'] as String);
                      _animCtrl.forward(from: 0);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 8),
                      decoration: BoxDecoration(
                        color: active ? color.withOpacity(0.2) : BK.card,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: active ? color : BK.border,
                            width: active ? 1.5 : 1),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(t['icon'] as IconData,
                              color: active ? color : BK.sub, size: 13),
                          const SizedBox(width: 6),
                          Text(t['name'] as String,
                              style: TextStyle(
                                color: active ? color : BK.sub,
                                fontWeight: active
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                fontSize: 13,
                              )),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),

          entries.isEmpty
              ? SliverFillRemaining(
            child: _EmptyState(
              icon: FontAwesomeIcons.trophy,
              message: 'No $_game posts yet.\nPost a highlight to appear here! 🏆',
            ),
          )
              : SliverList(
            delegate: SliverChildBuilderDelegate(
                  (_, i) {
                final e     = entries[i];
                final rank  = i + 1;
                final medal = rank == 1
                    ? '🥇' : rank == 2 ? '🥈' : rank == 3 ? '🥉' : '';
                return AnimatedBuilder(
                  animation: _animCtrl,
                  builder: (_, __) => Transform.translate(
                    offset: Offset(0, 20 * (1 - _animCtrl.value)),
                    child: Opacity(
                      opacity: _animCtrl.value,
                      child: Container(
                        margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: rank <= 3
                              ? _color.withOpacity(0.08) : BK.card,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                              color: rank <= 3
                                  ? _color.withOpacity(0.3) : BK.border),
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 40,
                              child: Text(
                                medal.isNotEmpty ? medal : '#$rank',
                                style: TextStyle(
                                  color: _color,
                                  fontWeight: FontWeight.bold,
                                  fontSize: medal.isNotEmpty ? 20 : 14,
                                ),
                              ),
                            ),
                            CircleAvatar(
                              radius: 20,
                              backgroundColor: _color.withOpacity(0.15),
                              child: Icon(FontAwesomeIcons.solidUser,
                                  size: 16, color: _color),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(e['username'] as String,
                                      style: TextStyle(
                                          color: BK.text,
                                          fontWeight: FontWeight.bold)),
                                  Text(e['handle'] as String,
                                      style: TextStyle(
                                          color: BK.sub, fontSize: 12)),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text('${e['totalLikes']} ❤️',
                                    style: TextStyle(
                                        color: _color,
                                        fontWeight: FontWeight.bold)),
                                Text('${e['posts']} post(s)',
                                    style: TextStyle(
                                        color: BK.sub, fontSize: 12)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
              childCount: entries.length,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PROFILE SCREEN
// ─────────────────────────────────────────────────────────────────────────────
// ProfileScreen shows the logged-in user's avatar, stats, posts, and games
// Also has the Settings gear icon in the app bar
class ProfileScreen extends StatefulWidget {
  final VoidCallback onLogout;  // bubbles up to root when user logs out
  final VoidCallback onRefresh; // refreshes the profile after edits
  const ProfileScreen({super.key, required this.onLogout, required this.onRefresh});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() { _tabCtrl.dispose(); super.dispose(); }

  List<PostModel> get _myPosts {
    final uid = AppState.currentUser!.uid;
    return AppState.posts.where((p) => p.userId == uid).toList();
  }

  @override
  Widget build(BuildContext context) {
    final user    = AppState.currentUser!;
    final myPosts = _myPosts;

    return Scaffold(
      backgroundColor: BK.bg,
      body: NestedScrollView(
        headerSliverBuilder: (_, __) => [
          SliverAppBar(
            backgroundColor: BK.bg, pinned: true,
            title: Text('My Profile',
                style: TextStyle(color: BK.text, fontWeight: FontWeight.bold)),
            actions: [
              IconButton(
                icon: Icon(FontAwesomeIcons.gear, size: 18, color: BK.sub),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SettingsScreen(
                        onLogout: widget.onLogout,
                        onChanged: () => setState(() {}),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        width: 88, height: 88,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                              colors: [BK.accent, BK.pink],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight),
                          boxShadow: [BoxShadow(
                              color: BK.accent.withOpacity(0.4),
                              blurRadius: 20, offset: const Offset(0, 6))],
                        ),
                        child: const Icon(FontAwesomeIcons.solidUser,
                            color: Colors.white, size: 38),
                      ),
                      Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                            color: BK.surface, shape: BoxShape.circle,
                            border: Border.all(color: BK.bg, width: 2)),
                        child: Icon(Icons.camera_alt,
                            color: BK.accent, size: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(user.username,
                      style: TextStyle(
                          color: BK.text, fontSize: 22,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 2),
                  Text(user.handle,
                      style: TextStyle(color: BK.sub, fontSize: 13)),
                  const SizedBox(height: 8),
                  Text(user.bio,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: BK.sub, fontSize: 13, height: 1.6)),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _Stat(value: '${user.posts}',     label: 'Posts'),
                      Container(width: 1, height: 30, color: BK.border),
                      _Stat(value: '${user.followers}', label: 'Followers'),
                      Container(width: 1, height: 30, color: BK.border),
                      _Stat(value: '${user.following}', label: 'Following'),
                    ],
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final updated = await Navigator.push<bool>(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EditProfileScreen(
                              onSaved: () => setState(() {}),
                            ),
                          ),
                        );
                        if (updated == true) setState(() {});
                      },
                      icon: const Icon(Icons.edit, size: 16),
                      label: const Text('Edit Profile'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: BK.accent,
                        side: BorderSide(color: BK.accent),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  // ── Theme Switcher in Profile ──────────────────────────
                  const ThemeSwitcher(),
                  const SizedBox(height: 14),
                ],
              ),
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _TabDelegate(
              TabBar(
                controller: _tabCtrl,
                indicatorColor: BK.accent,
                labelColor: BK.accent,
                unselectedLabelColor: BK.sub,
                tabs: const [Tab(text: 'My Posts'), Tab(text: 'My Games')],
              ),
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabCtrl,
          children: [
            myPosts.isEmpty
                ? _EmptyState(
              icon: FontAwesomeIcons.photoFilm,
              message:
              "You haven't posted anything yet.\nTap + to share your first highlight!",
            )
                : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: myPosts.length,
              itemBuilder: (_, i) => _PostCard(
                post: myPosts[i],
                onLike: () => setState(() {
                  myPosts[i].liked = !myPosts[i].liked;
                  myPosts[i].likes += myPosts[i].liked ? 1 : -1;
                }),
                onBookmark: () => setState(
                        () => myPosts[i].bookmarked = !myPosts[i].bookmarked),
                onComment: () {},
              ),
            ),

            user.favoriteGames.isEmpty
                ? const _EmptyState(
              icon: FontAwesomeIcons.gamepad,
              message:
              'No games selected.\nEdit your profile to add games!',
            )
                : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: user.favoriteGames.length,
              itemBuilder: (_, i) {
                final name  = user.favoriteGames[i];
                final color = AppState.gameColor(name);
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: BK.card,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: color.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44, height: 44,
                        decoration: BoxDecoration(
                            color: color.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12)),
                        child: Icon(Icons.sports_esports,
                            color: color, size: 22),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(name,
                            style: TextStyle(
                                color: BK.text,
                                fontWeight: FontWeight.bold)),
                      ),
                      Icon(Icons.chevron_right, color: BK.sub),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SETTINGS SCREEN
// ─────────────────────────────────────────────────────────────────────────────
// SettingsScreen lists all account, preferences, appearance, and support options
// Opened from the gear icon on the Profile screen
class SettingsScreen extends StatefulWidget {
  final VoidCallback onLogout;  // called when user confirms log out
  final VoidCallback onChanged; // called when profile edits should refresh parent
  const SettingsScreen({super.key, required this.onLogout, required this.onChanged});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Preference toggle states — stored locally, would connect to a backend in production
  bool _notificationsEnabled = true;  // whether push notifications are on
  bool _privateAccount       = false; // whether account is set to private
  bool _showOnLeaderboard    = true;  // whether user appears in game rankings

  // ── Logout dialog ─────────────────────────────────────────────────────────
  void _confirmLogout() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: BK.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Log Out',
            style: TextStyle(color: BK.text, fontWeight: FontWeight.bold)),
        content: Text('Are you sure you want to log out?',
            style: TextStyle(color: BK.sub)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: TextStyle(color: BK.sub)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);   // close dialog
              Navigator.pop(context);   // close settings
              AppState.logout();
              widget.onLogout();
            },
            child: const Text('Log Out', style: TextStyle(color: BK.error)),
          ),
        ],
      ),
    );
  }

  // ── Change Password bottom sheet ──────────────────────────────────────────
  void _showChangePassword() {
    final _oldCtrl  = TextEditingController();
    final _newCtrl  = TextEditingController();
    final _confCtrl = TextEditingController();
    bool _obscureOld  = true;
    bool _obscureNew  = true;
    bool _obscureConf = true;
    String? _err;
    bool _saving = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: BK.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) => Padding(
          padding: EdgeInsets.fromLTRB(
              24, 20, 24, MediaQuery.of(ctx).viewInsets.bottom + 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                    width: 40, height: 4,
                    decoration: BoxDecoration(
                        color: BK.border,
                        borderRadius: BorderRadius.circular(2))),
              ),
              const SizedBox(height: 16),
              Text('Change Password',
                  style: TextStyle(
                      color: BK.text, fontSize: 18,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('Enter your current password then choose a new one.',
                  style: TextStyle(color: BK.sub, fontSize: 13)),
              const SizedBox(height: 20),

              _Label('Current Password'),
              TextField(
                controller: _oldCtrl,
                obscureText: _obscureOld,
                style: TextStyle(color: BK.text),
                decoration: InputDecoration(
                  hintText: '••••••••',
                  hintStyle: TextStyle(color: BK.sub),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Icon(FontAwesomeIcons.lock, color: BK.sub, size: 16),
                  ),
                  prefixIconConstraints: const BoxConstraints(minWidth: 46),
                  suffixIcon: GestureDetector(
                    onTap: () => setS(() => _obscureOld = !_obscureOld),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 14),
                      child: Icon(
                          _obscureOld ? FontAwesomeIcons.eyeSlash : FontAwesomeIcons.eye,
                          color: BK.sub, size: 16),
                    ),
                  ),
                  filled: true, fillColor: BK.card,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: BK.border)),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: BK.border)),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: BK.accent)),
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                ),
              ),
              const SizedBox(height: 14),

              _Label('New Password'),
              TextField(
                controller: _newCtrl,
                obscureText: _obscureNew,
                style: TextStyle(color: BK.text),
                decoration: InputDecoration(
                  hintText: 'Min. 6 characters',
                  hintStyle: TextStyle(color: BK.sub),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Icon(FontAwesomeIcons.lockOpen, color: BK.sub, size: 16),
                  ),
                  prefixIconConstraints: const BoxConstraints(minWidth: 46),
                  suffixIcon: GestureDetector(
                    onTap: () => setS(() => _obscureNew = !_obscureNew),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 14),
                      child: Icon(
                          _obscureNew ? FontAwesomeIcons.eyeSlash : FontAwesomeIcons.eye,
                          color: BK.sub, size: 16),
                    ),
                  ),
                  filled: true, fillColor: BK.card,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: BK.border)),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: BK.border)),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: BK.accent)),
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                ),
              ),
              const SizedBox(height: 14),

              _Label('Confirm New Password'),
              TextField(
                controller: _confCtrl,
                obscureText: _obscureConf,
                style: TextStyle(color: BK.text),
                decoration: InputDecoration(
                  hintText: 'Re-enter new password',
                  hintStyle: TextStyle(color: BK.sub),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Icon(FontAwesomeIcons.lock, color: BK.sub, size: 16),
                  ),
                  prefixIconConstraints: const BoxConstraints(minWidth: 46),
                  suffixIcon: GestureDetector(
                    onTap: () => setS(() => _obscureConf = !_obscureConf),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 14),
                      child: Icon(
                          _obscureConf ? FontAwesomeIcons.eyeSlash : FontAwesomeIcons.eye,
                          color: BK.sub, size: 16),
                    ),
                  ),
                  filled: true, fillColor: BK.card,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: BK.border)),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: BK.border)),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: BK.accent)),
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                ),
              ),

              if (_err != null) ...[
                const SizedBox(height: 12),
                _ErrorBox(_err!),
              ],

              const SizedBox(height: 20),
              _GradientButton(
                label: 'Update Password',
                loading: _saving,
                onTap: () async {
                  if (_oldCtrl.text.length < 6) {
                    setS(() => _err = 'Current password must be at least 6 characters.');
                    return;
                  }
                  if (_newCtrl.text.length < 6) {
                    setS(() => _err = 'New password must be at least 6 characters.');
                    return;
                  }
                  if (_newCtrl.text != _confCtrl.text) {
                    setS(() => _err = 'New passwords do not match.');
                    return;
                  }
                  setS(() { _saving = true; _err = null; });
                  await Future.delayed(const Duration(milliseconds: 500));
                  if (!ctx.mounted) return;
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    backgroundColor: BK.card,
                    content: Row(children: [
                      const Icon(Icons.check_circle, color: BK.success),
                      const SizedBox(width: 10),
                      Text('Password updated successfully!',
                          style: TextStyle(color: BK.text)),
                    ]),
                  ));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── About dialog ──────────────────────────────────────────────────────────
  void _showAbout() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: BK.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [BK.accent, BK.pink],
                    begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(FontAwesomeIcons.gamepad,
                  color: Colors.white, size: 16),
            ),
            const SizedBox(width: 10),
            Text('BLYNK',
                style: TextStyle(color: BK.text, fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Version 1.0.0',
                style: TextStyle(
                    color: BK.accent, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('The Social Platform for Gamers.\n\nShare your highlights, climb the leaderboard, and connect with fellow gamers.',
                style: TextStyle(color: BK.sub, fontSize: 13, height: 1.6)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close', style: TextStyle(color: BK.accent)),
          ),
        ],
      ),
    );
  }

  // ── Switch Account bottom sheet ──────────────────────────────────────────
  void _showSwitchAccount() {
    final others = AppState.otherUsers;
    showModalBottomSheet(
      context: context,
      backgroundColor: BK.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setS) {
          final accounts = AppState.otherUsers;
          return Padding(
            padding: EdgeInsets.fromLTRB(
                24, 20, 24, MediaQuery.of(ctx).viewInsets.bottom + 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                      width: 40, height: 4,
                      decoration: BoxDecoration(
                          color: BK.border,
                          borderRadius: BorderRadius.circular(2))),
                ),
                const SizedBox(height: 16),
                Text('Switch Account',
                    style: TextStyle(
                        color: BK.text, fontSize: 18,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('Select an account to switch to.',
                    style: TextStyle(color: BK.sub, fontSize: 13)),
                const SizedBox(height: 16),

                // ── Current account ──────────────────────────────────────
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: BK.accent.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: BK.accent.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44, height: 44,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                              colors: [BK.accent, BK.pink],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight),
                        ),
                        child: const Icon(FontAwesomeIcons.solidUser,
                            color: Colors.white, size: 18),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(AppState.currentUser!.username,
                                style: TextStyle(
                                    color: BK.text,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14)),
                            Text(AppState.currentUser!.handle,
                                style: TextStyle(color: BK.sub, fontSize: 12)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: BK.accent.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text('Active',
                            style: TextStyle(
                                color: BK.accent,
                                fontSize: 11,
                                fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // ── Other accounts ───────────────────────────────────────
                if (accounts.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(FontAwesomeIcons.userGroup,
                              size: 36, color: BK.sub.withOpacity(0.3)),
                          const SizedBox(height: 12),
                          Text('No other accounts registered.',
                              style: TextStyle(color: BK.sub, fontSize: 13)),
                          const SizedBox(height: 4),
                          Text('Log out and sign up to add another.',
                              style: TextStyle(color: BK.sub, fontSize: 12)),
                        ],
                      ),
                    ),
                  )
                else
                  ...accounts.map((u) => GestureDetector(
                    onTap: () {
                      AppState.switchTo(u);
                      Navigator.pop(ctx);    // close sheet
                      Navigator.pop(context); // close settings
                      widget.onChanged();     // refresh MainScreen
                      widget.onLogout();      // re-evaluate root (triggers rebuild)
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: BK.card,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: BK.border),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 44, height: 44,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                  colors: [
                                    BK.sub.withOpacity(0.6),
                                    BK.sub.withOpacity(0.2)
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight),
                            ),
                            child: const Icon(FontAwesomeIcons.solidUser,
                                color: Colors.white, size: 18),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(u.username,
                                    style: TextStyle(
                                        color: BK.text,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14)),
                                Text(u.handle,
                                    style: TextStyle(
                                        color: BK.sub, fontSize: 12)),
                              ],
                            ),
                          ),
                          Icon(FontAwesomeIcons.rightToBracket,
                              size: 16, color: BK.accent),
                        ],
                      ),
                    ),
                  )),

                const SizedBox(height: 8),
              ],
            ),
          );
        },
      ),
    );
  }

  // Helper: renders a grey uppercase section header (e.g. 'ACCOUNT', 'PREFERENCES')
  Widget _buildSection(String title) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
    child: Text(title.toUpperCase(), // all caps for section label style
        style: TextStyle(
            color: BK.sub, fontSize: 11,
            fontWeight: FontWeight.w700, letterSpacing: 1.2)),
  );

  // Helper: builds a standard settings row with icon, title, subtitle, and optional trailing widget
  // destructive=true turns the tile red (used for Log Out)
  Widget _buildTile({
    required IconData icon,
    required Color iconColor,  // background tint for the icon box
    required String title,
    String? subtitle,          // optional description below the title
    Widget? trailing,          // optional widget on the right (e.g. a Switch)
    VoidCallback? onTap,       // what happens when the tile is tapped
    bool destructive = false,  // if true, title and icon turn red
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: BK.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: destructive ? BK.error.withOpacity(0.3) : BK.border),
        ),
        child: Row(
          children: [
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: (destructive ? BK.error : iconColor).withOpacity(0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon,
                  size: 16, color: destructive ? BK.error : iconColor),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: TextStyle(
                        color: destructive ? BK.error : BK.text,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      )),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(subtitle,
                        style: TextStyle(color: BK.sub, fontSize: 12)),
                  ],
                ],
              ),
            ),
            if (trailing != null)
              trailing
            else if (onTap != null && !destructive)
              Icon(Icons.chevron_right, color: BK.sub, size: 18),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = AppState.currentUser!;
    return Scaffold(
      backgroundColor: BK.bg,
      appBar: AppBar(
        backgroundColor: BK.bg,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: BK.card,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: BK.border),
            ),
            child: Icon(Icons.arrow_back_ios_new, color: BK.sub, size: 16),
          ),
        ),
        title: Text('Settings',
            style: TextStyle(color: BK.text, fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        children: [
          // ── Account info card ──────────────────────────────────────────
          Container(
            margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: BK.card,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: BK.border),
            ),
            child: Row(
              children: [
                Container(
                  width: 52, height: 52,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                        colors: [BK.accent, BK.pink],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight),
                  ),
                  child: const Icon(FontAwesomeIcons.solidUser,
                      color: Colors.white, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user.username,
                          style: TextStyle(
                              color: BK.text, fontWeight: FontWeight.bold,
                              fontSize: 16)),
                      const SizedBox(height: 2),
                      Text(user.handle,
                          style: TextStyle(color: BK.sub, fontSize: 13)),
                      const SizedBox(height: 2),
                      Text(user.email,
                          style: TextStyle(color: BK.sub, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── ACCOUNT ───────────────────────────────────────────────────
          _buildSection('Account'),
          _buildTile(
            icon: FontAwesomeIcons.solidUser,
            iconColor: BK.accent,
            title: 'Edit Profile',
            subtitle: 'Update your name, handle, bio & games',
            onTap: () async {
              final updated = await Navigator.push<bool>(
                context,
                MaterialPageRoute(
                  builder: (_) => EditProfileScreen(
                    onSaved: () => setState(() {}),
                  ),
                ),
              );
              if (updated == true) {
                setState(() {});
                widget.onChanged();
              }
            },
          ),
          _buildTile(
            icon: FontAwesomeIcons.lock,
            iconColor: BK.cyan,
            title: 'Change Password',
            subtitle: 'Update your account password',
            onTap: _showChangePassword,
          ),
          _buildTile(
            icon: FontAwesomeIcons.envelope,
            iconColor: BK.pink,
            title: 'Email Address',
            subtitle: user.email,
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: BK.card,
              content: Text('Email changes require backend integration.',
                  style: TextStyle(color: BK.text)),
            )),
          ),

          // ── PREFERENCES ───────────────────────────────────────────────
          _buildSection('Preferences'),
          _buildTile(
            icon: FontAwesomeIcons.bell,
            iconColor: BK.lol,
            title: 'Push Notifications',
            subtitle: 'Likes, comments & new followers',
            trailing: Switch(
              value: _notificationsEnabled,
              onChanged: (v) => setState(() => _notificationsEnabled = v),
              activeColor: BK.accent,
            ),
          ),
          _buildTile(
            icon: FontAwesomeIcons.userLock,
            iconColor: BK.val,
            title: 'Private Account',
            subtitle: 'Only approved followers see your posts',
            trailing: Switch(
              value: _privateAccount,
              onChanged: (v) => setState(() => _privateAccount = v),
              activeColor: BK.accent,
            ),
          ),
          _buildTile(
            icon: FontAwesomeIcons.trophy,
            iconColor: BK.mc,
            title: 'Show on Leaderboard',
            subtitle: 'Let others see your rankings',
            trailing: Switch(
              value: _showOnLeaderboard,
              onChanged: (v) => setState(() => _showOnLeaderboard = v),
              activeColor: BK.accent,
            ),
          ),

          // ── APPEARANCE ────────────────────────────────────────────────
          _buildSection('Appearance'),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: BK.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: BK.border),
            ),
            child: const ThemeSwitcher(),
          ),

          // ── SUPPORT ───────────────────────────────────────────────────
          _buildSection('Support'),
          _buildTile(
            icon: FontAwesomeIcons.circleInfo,
            iconColor: BK.accent,
            title: 'About BLYNK',
            subtitle: 'Version 1.0.0',
            onTap: _showAbout,
          ),
          _buildTile(
            icon: FontAwesomeIcons.shieldHalved,
            iconColor: BK.sub,
            title: 'Privacy Policy',
            subtitle: 'How we handle your data',
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: BK.card,
              content: Text('Privacy Policy coming soon.',
                  style: TextStyle(color: BK.text)),
            )),
          ),
          _buildTile(
            icon: FontAwesomeIcons.fileLines,
            iconColor: BK.sub,
            title: 'Terms of Service',
            subtitle: 'Rules and guidelines',
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: BK.card,
              content: Text('Terms of Service coming soon.',
                  style: TextStyle(color: BK.text)),
            )),
          ),

          // ── DANGER ZONE ───────────────────────────────────────────────
          _buildSection('Account Actions'),
          _buildTile(
            icon: FontAwesomeIcons.rightFromBracket,
            iconColor: BK.error,
            title: 'Log Out',
            subtitle: 'Sign out of your account',
            destructive: true,
            onTap: _confirmLogout,
          ),
          _buildTile(
            icon: FontAwesomeIcons.rightLeft,
            iconColor: BK.accent,
            title: 'Switch Account',
            subtitle: 'Jump to another registered account',
            onTap: _showSwitchAccount,
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// EDIT PROFILE SCREEN
// ─────────────────────────────────────────────────────────────────────────────
// EditProfileScreen lets the user update their display name, handle, bio, and games
class EditProfileScreen extends StatefulWidget {
  final VoidCallback onSaved; // called after saving so the profile screen refreshes
  const EditProfileScreen({super.key, required this.onSaved});
  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _usernameCtrl;
  late TextEditingController _handleCtrl;
  late TextEditingController _bioCtrl;
  late List<String> _selectedGames;
  bool _saving = false;
  String? _error;

  final _allGames = const [
    {'name': 'Valorant',  'color': BK.val,  'icon': FontAwesomeIcons.crosshairs},
    {'name': 'Roblox',    'color': BK.rblx, 'icon': FontAwesomeIcons.cube},
    {'name': 'Minecraft', 'color': BK.mc,   'icon': FontAwesomeIcons.cubes},
    {'name': 'Crossfire', 'color': BK.cf,   'icon': FontAwesomeIcons.fire},
    {'name': 'LoL',       'color': BK.lol,  'icon': FontAwesomeIcons.shieldHalved},
  ];

  @override
  void initState() {
    super.initState();
    final user = AppState.currentUser!;
    _usernameCtrl = TextEditingController(text: user.username);
    _handleCtrl   = TextEditingController(text: user.handle);
    _bioCtrl      = TextEditingController(text: user.bio);
    _selectedGames = List.from(user.favoriteGames);
  }

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _handleCtrl.dispose();
    _bioCtrl.dispose();
    super.dispose();
  }

  // Validates the form and saves changes directly to AppState.currentUser
  void _save() async {
    final username = _usernameCtrl.text.trim();
    final handle   = _handleCtrl.text.trim();
    final bio      = _bioCtrl.text.trim();

    // Validate required fields before saving
    if (username.isEmpty) {
      setState(() => _error = 'Display name cannot be empty.');
      return;
    }
    if (handle.isEmpty || !handle.startsWith('@')) {
      setState(() => _error = 'Handle must start with @');
      return;
    }

    setState(() { _saving = true; _error = null; }); // show loading state
    await Future.delayed(const Duration(milliseconds: 350)); // simulate save delay

    // Write updated values directly to the current user object in AppState
    final user = AppState.currentUser!;
    user.username      = username;
    user.handle        = handle;
    user.bio           = bio.isEmpty ? user.bio : bio; // keep old bio if field is blank
    user.favoriteGames
      ..clear()           // remove all old games
      ..addAll(_selectedGames); // replace with the newly selected ones

    widget.onSaved();    // tell parent (ProfileScreen) to rebuild with new data
    if (!mounted) return;
    Navigator.pop(context, true); // close this screen, passing true = changes were saved
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BK.bg,
      appBar: AppBar(
        backgroundColor: BK.bg,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: BK.card,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: BK.border),
            ),
            child: Icon(Icons.arrow_back_ios_new, color: BK.sub, size: 16),
          ),
        ),
        title: Text('Edit Profile',
            style: TextStyle(color: BK.text, fontWeight: FontWeight.bold)),

      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Avatar preview ──────────────────────────────────────────
            Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    width: 90, height: 90,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                          colors: [BK.accent, BK.pink],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight),
                      boxShadow: [BoxShadow(
                          color: BK.accent.withOpacity(0.4),
                          blurRadius: 20, offset: const Offset(0, 6))],
                    ),
                    child: const Icon(FontAwesomeIcons.solidUser,
                        color: Colors.white, size: 38),
                  ),
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                        color: BK.surface, shape: BoxShape.circle,
                        border: Border.all(color: BK.bg, width: 2)),
                    child: Icon(Icons.camera_alt, color: BK.accent, size: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // ── Display Name ─────────────────────────────────────────────
            _Label('Display Name'),
            _Field(
              controller: _usernameCtrl,
              hint: 'Your gamer name',
              icon: FontAwesomeIcons.solidUser,
            ),
            const SizedBox(height: 16),

            // ── Handle ───────────────────────────────────────────────────
            _Label('Handle'),
            _Field(
              controller: _handleCtrl,
              hint: '@yourtag',
              icon: FontAwesomeIcons.at,
              onChanged: (v) {
                if (!v.startsWith('@')) {
                  _handleCtrl.text = '@${v.replaceAll('@', '')}';
                  _handleCtrl.selection = TextSelection.fromPosition(
                      TextPosition(offset: _handleCtrl.text.length));
                }
              },
            ),
            const SizedBox(height: 16),

            // ── Bio ──────────────────────────────────────────────────────
            _Label('Bio'),
            TextField(
              controller: _bioCtrl,
              maxLines: 3,
              maxLength: 150,
              style: TextStyle(color: BK.text, fontSize: 14),
              decoration: InputDecoration(
                hintText: 'Tell the community about yourself 🎮',
                hintStyle: TextStyle(color: BK.sub),
                counterStyle: TextStyle(color: BK.sub),
                filled: true, fillColor: BK.card,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: BK.border)),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: BK.border)),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: BK.accent)),
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
            ),
            const SizedBox(height: 20),

            // ── Save button ──────────────────────────────────────────────
            _GradientButton(
              label: 'Save Changes',
              loading: _saving,
              onTap: _save,
            ),
            const SizedBox(height: 28),

            // ── Favourite Games ──────────────────────────────────────────
            Text('Favourite Games',
                style: TextStyle(
                    color: BK.text, fontSize: 15, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text('Tap to add or remove games',
                style: TextStyle(color: BK.sub, fontSize: 12)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: _allGames.map((g) {
                final name     = g['name'] as String;
                final color    = g['color'] as Color;
                final selected = _selectedGames.contains(name);
                return GestureDetector(
                  onTap: () => setState(() {
                    selected
                        ? _selectedGames.remove(name)
                        : _selectedGames.add(name);
                  }),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 9),
                    decoration: BoxDecoration(
                      color: selected ? color.withOpacity(0.2) : BK.card,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: selected ? color : BK.border,
                        width: selected ? 1.5 : 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(g['icon'] as IconData,
                            color: selected ? color : BK.sub, size: 13),
                        const SizedBox(width: 7),
                        Text(name,
                            style: TextStyle(
                              color: selected ? color : BK.sub,
                              fontWeight: selected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              fontSize: 13,
                            )),
                        if (selected) ...[
                          const SizedBox(width: 5),
                          Icon(Icons.check_circle,
                              color: color, size: 13),
                        ],
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            // ── Error box ────────────────────────────────────────────────
            if (_error != null) ...[
              const SizedBox(height: 16),
              _ErrorBox(_error!),
            ],

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SHARED WIDGETS
// ─────────────────────────────────────────────────────────────────────────────
// _Stat renders a single statistic box (Posts / Followers / Following) on the profile
class _Stat extends StatelessWidget {
  final String value; // the number to display (e.g. '42')
  final String label; // the label below the number (e.g. 'Posts')
  const _Stat({required this.value, required this.label});
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(value,
          style: TextStyle(
              color: BK.text, fontSize: 20, fontWeight: FontWeight.bold)),
      Text(label, style: TextStyle(color: BK.sub, fontSize: 12)),
    ],
  );
}

// _EmptyState shows a centered icon + message when a list has nothing to display
// Used on Home, Explore, Leaderboard, and Profile tabs
class _EmptyState extends StatelessWidget {
  final IconData icon;    // large faded icon shown above the message
  final String message;  // description text (can be multi-line with \n)
  const _EmptyState({required this.icon, required this.message});
  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 48, color: BK.sub.withOpacity(0.3)),
        const SizedBox(height: 16),
        Text(message,
            textAlign: TextAlign.center,
            style: TextStyle(
                color: BK.sub, fontSize: 14, height: 1.6)),
      ],
    ),
  );
}

// _TabDelegate pins the TabBar (My Posts / My Games) inside a NestedScrollView
// Without this, the tab bar would scroll away when the user scrolls the profile
class _TabDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  const _TabDelegate(this.tabBar);
  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlaps) =>
      Container(color: BK.bg, child: tabBar); // solid background so content scrolls under it
  @override double get maxExtent => tabBar.preferredSize.height; // max height of the header
  @override double get minExtent => tabBar.preferredSize.height; // min height (same = no shrink)
  @override bool shouldRebuild(_) => true; // always rebuild when parent changes
}