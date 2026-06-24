import 'package:blog_club/article.dart';
import 'package:blog_club/gen/assets.gen.dart';
import 'package:blog_club/gen/fonts.gen.dart';
import 'package:blog_club/home.dart';
import 'package:blog_club/profile.dart';
import 'package:blog_club/search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const int homeIndex = 0;
const int articleIndex = 1;
const int searchIndex = 2;
const int menuIndex = 3;

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.dark,
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
      systemNavigationBarDividerColor: Colors.transparent,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final primaryTextColor = const Color(0xff0D253C);
    final secondaryTextColor = const Color(0xff2D4379);

    return MaterialApp(
      title: 'Blog Club',
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.blue,
        colorScheme: const ColorScheme.light(primary: Colors.blue),
        textTheme: TextTheme(
          displayLarge: TextStyle(
            color: primaryTextColor,
            fontFamily: FontFamily.avenir,
          ),
          displayMedium: TextStyle(
            color: primaryTextColor,
            fontFamily: FontFamily.avenir,
          ),
          displaySmall: TextStyle(
            color: primaryTextColor,
            fontFamily: FontFamily.avenir,
          ),
          headlineLarge: TextStyle(
            color: primaryTextColor,
            fontFamily: FontFamily.avenir,
          ),
          headlineMedium: TextStyle(
            color: primaryTextColor,
            fontFamily: FontFamily.avenir,
          ),
          headlineSmall: TextStyle(
            color: primaryTextColor,
            fontFamily: FontFamily.avenir,
          ),
          titleLarge: TextStyle(
            color: primaryTextColor,
            fontFamily: FontFamily.avenir,
            fontWeight: FontWeight.bold,
          ),
          titleMedium: TextStyle(
            color: primaryTextColor,
            fontFamily: FontFamily.avenir,
          ),
          titleSmall: TextStyle(
            color: primaryTextColor,
            fontFamily: FontFamily.avenir,
          ),
          bodyLarge: TextStyle(
            color: primaryTextColor,
            fontFamily: FontFamily.avenir,
          ),
          bodyMedium: TextStyle(
            color: primaryTextColor,
            fontFamily: FontFamily.avenir,
          ),
          bodySmall: TextStyle(
            color: secondaryTextColor,
            fontFamily: FontFamily.avenir,
          ),
          labelLarge: TextStyle(
            color: primaryTextColor,
            fontFamily: FontFamily.avenir,
          ),
          labelMedium: TextStyle(
            color: primaryTextColor,
            fontFamily: FontFamily.avenir,
          ),
          labelSmall: TextStyle(
            color: secondaryTextColor,
            fontFamily: FontFamily.avenir,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            textStyle: WidgetStateProperty.all(
              Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            backgroundColor: WidgetStateProperty.all(Colors.blue),
            iconColor: WidgetStateProperty.all(Colors.white),
          ),
        ),
        appBarTheme: const AppBarTheme(titleSpacing: 24),
        textButtonTheme: TextButtonThemeData(
          style: ButtonStyle(
            textStyle: WidgetStateProperty.all(
              const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.blue,
              ),
            ),
          ),
        ),
      ),
      home: const MainScreen(),
    );
  }
}

enum MenuType { home, articles, search, menu }

class MenuItem {
  final MenuType type;
  final String title;

  const MenuItem({required this.type, required this.title});
}

const List<MenuItem> menuItems = [
  MenuItem(type: MenuType.home, title: "Home"),
  MenuItem(type: MenuType.articles, title: "Articles"),
  MenuItem(type: MenuType.search, title: "Search"),
  MenuItem(type: MenuType.menu, title: "Menu"),
];

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedScreenIndex = homeIndex;
  final List<int> _history = [];
  final Set<int> _loadedTabs = {homeIndex};

  final GlobalKey<NavigatorState> _homeKey = GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _articleKey = GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _searchKey = GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _menuKey = GlobalKey<NavigatorState>();

  late final Map<int, GlobalKey<NavigatorState>> map = {
    homeIndex: _homeKey,
    articleIndex: _articleKey,
    searchIndex: _searchKey,
    menuIndex: _menuKey,
  };

  Future<void> _handleBackPressed() async {
    final NavigatorState? currentSelectedTabNavigatorState =
        map[selectedScreenIndex]!.currentState;

    if (currentSelectedTabNavigatorState != null &&
        currentSelectedTabNavigatorState.canPop()) {
      currentSelectedTabNavigatorState.pop();
      return;
    }

    if (_history.isNotEmpty) {
      setState(() {
        selectedScreenIndex = _history.removeLast();
      });
      return;
    }

    SystemNavigator.pop();
  }

  void _onTap(int index) {
    if (index == selectedScreenIndex) {
      map[index]!.currentState?.popUntil((route) => route.isFirst);
      return;
    }

    setState(() {
      _history.add(selectedScreenIndex);
      selectedScreenIndex = index;
      _loadedTabs.add(index);
    });
  }

  Widget _navigator(GlobalKey<NavigatorState> key, int index, Widget screen) {
    if (!_loadedTabs.contains(index)) {
      return const SizedBox.shrink();
    }

    return Navigator(
      key: key,
      onGenerateRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => screen,
          settings: settings,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        await _handleBackPressed();
      },
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              bottom: bottomNavigationHeight - 18,
              child: IndexedStack(
                index: selectedScreenIndex,
                children: [
                  _navigator(_homeKey, homeIndex, const HomeScreen()),
                  _navigator(_articleKey, articleIndex, const ArticleScreen()),
                  _navigator(_searchKey, searchIndex, const SearchScreen()),
                  _navigator(_menuKey, menuIndex, const ProfileScreen()),
                ],
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: _BottomNavigation(
                selectedIndex: selectedScreenIndex,
                onTap: _onTap,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

const double bottomNavigationHeight = 85;

class _BottomNavigation extends StatelessWidget {
  final Function(int index) onTap;
  final int selectedIndex;

  const _BottomNavigation({required this.onTap, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: bottomNavigationHeight,
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 65,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 20,
                    color: Colors.black.withAlpha(32),
                    offset: const Offset(0, -16),
                  ),
                ],
              ),
              child: Row(
                children: [
                  for (int i = 0; i < menuItems.length; i++) ...[
                    if (i == 2) const Expanded(child: SizedBox()),
                    _BottomNavigationItem(
                      title: menuItems[i].title,
                      type: menuItems[i].type,
                      isActive: selectedIndex == i,
                      onTap: () => onTap(i),
                    ),
                  ],
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              width: 65,
              height: 65,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(32),
                border: Border.all(color: Colors.white, width: 5),
              ),
              child: const Icon(
                CupertinoIcons.add,
                color: Colors.white,
                size: 28,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomNavigationItem extends StatelessWidget {
  final bool isActive;
  final String title;
  final MenuType type;
  final VoidCallback onTap;

  const _BottomNavigationItem({
    required this.title,
    required this.isActive,
    required this.type,
    required this.onTap,
  });

  Widget _buildIcon() {
    switch (type) {
      case MenuType.home:
        return isActive
            ? Assets.img.icons.homeActive.svg(width: 24, height: 24)
            : Assets.img.icons.home.svg(width: 24, height: 24);

      case MenuType.articles:
        return isActive
            ? Assets.img.icons.articlesActive.svg(width: 24, height: 24)
            : Assets.img.icons.articles.svg(width: 24, height: 24);

      case MenuType.search:
        return isActive
            ? Assets.img.icons.searchActive.svg(width: 24, height: 24)
            : Assets.img.icons.search.svg(width: 24, height: 24);

      case MenuType.menu:
        return isActive
            ? Assets.img.icons.menuActive.svg(width: 24, height: 24)
            : Assets.img.icons.menu.svg(width: 24, height: 24);
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);

    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildIcon(),
            const SizedBox(height: 4),
            Text(
              title,
              style: themeData.textTheme.labelSmall!.copyWith(
                fontSize: 11,
                color: isActive
                    ? themeData.primaryColor
                    : themeData.disabledColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
