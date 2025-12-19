import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:meditation_app/constants.dart';
import 'package:meditation_app/screens/exercise_detail_screen.dart';
import 'package:meditation_app/screens/today_screen.dart';
import 'package:meditation_app/screens/settings_screen.dart';
import 'package:meditation_app/screens/favorites_screen.dart'; 
import 'package:meditation_app/widgets/bottom_nav_bar.dart';
import 'package:meditation_app/widgets/category_card.dart';
import 'package:meditation_app/widgets/search_bar.dart' as custom;

bool isDarkMode = false;

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meditation App',
      theme: ThemeData(
        fontFamily: "Cairo",
        scaffoldBackgroundColor: kBackgroundColor,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        fontFamily: "Cairo",
        brightness: Brightness.dark,
      ),
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: HomeScreen(onThemeToggle: toggleTheme),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final VoidCallback onThemeToggle;
  const HomeScreen({super.key, required this.onThemeToggle});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, String>> categories = [
    {
      "title": "Diet Recommendation",
      "svg": "assets/icons/Hamburger.svg",
      "info": "Balanced nutrition for energy and health.",
      "plans": "Intermittent Fasting,Low Carb Meal,High Protein Shake,Keto Breakfast,No Sugar Day,Hydration 3L,Green Tea Detox,Healthy Salad,Omega-3 Rich Fish,Fruit Only Morning"
    },
    {
      "title": "Kegel Exercises",
      "svg": "assets/icons/Excrecises.svg",
      "info": "Strengthens pelvic floor muscles.",
      "plans": "Basic Squeeze,Fast Reps,Long Hold (10s),Bridge Lift,Squat Hold,Pulse Squeeze,Deep Breathing,Lying Lift,Core Tighten,Pelvic Tilt"
    },
    {
      "title": "Meditation",
      "svg": "assets/icons/Meditation.svg",
      "info": "Reduces stress and improves focus.",
      "plans": "Deep Breath (5m),Body Scan,Mindfulness,Zen Sitting,Ocean Sound,Gratitude Meditation,Walking Zen,Nature Focus,Silent Sit,Stress Release"
    },
    {
      "title": "Yoga",
      "svg": "assets/icons/yoga.svg",
      "info": "Improves flexibility and balance.",
      "plans": "Sun Salutation,Cobra Pose,Warrior I,Warrior II,Child's Pose,Tree Balance,Downward Dog,Plank Hold,Triangle Pose,Deep Stretch"
    },
  ];

  List<Map<String, String>> displayedCategories = [];

  @override
  void initState() {
    super.initState();
    displayedCategories = categories;
  }

  void filterSearch(String query) {
    setState(() {
      displayedCategories = categories
          .where((item) =>
              item["title"]!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  void refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    double progress = todayTasks.isEmpty ? 0 : completedTasks.length / todayTasks.length;

    return Scaffold(
      drawer: CustomDrawer(onReturn: refresh, onThemeToggle: widget.onThemeToggle), 
      bottomNavigationBar: const BottomNavBar(),
      body: Stack(
        children: <Widget>[
          Container(
            height: size.height * .45,
            decoration: BoxDecoration(
              color: isDarkMode ? Colors.grey[900] : Color(0xFFF5CEB8),
              image: const DecorationImage(
                alignment: Alignment.centerLeft,
                image: AssetImage("assets/images/undraw_pilates_gpdb.png"),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Align(
                    alignment: Alignment.topRight,
                    child: Builder(
                      builder: (context) => GestureDetector(
                        onTap: () => Scaffold.of(context).openDrawer(),
                        child: Container(
                          alignment: Alignment.center,
                          height: 52,
                          width: 52,
                          decoration: BoxDecoration(
                            color: isDarkMode ? Colors.black45 : Color(0xFFF2BEA1),
                            shape: BoxShape.circle,
                          ),
                          child: SvgPicture.asset(
                            "assets/icons/menu.svg",
                            colorFilter: ColorFilter.mode(isDarkMode ? Colors.white : Colors.black, BlendMode.srcIn),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Good Morning \nShishir",
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith(
                          fontWeight: FontWeight.w900,
                          color: isDarkMode ? Colors.white : Colors.black,
                        ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Daily Progress", style: TextStyle(fontWeight: FontWeight.bold)),
                      Text("${(progress * 100).toInt()}%"),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress,
                      backgroundColor: isDarkMode ? Colors.white24 : Colors.white.withOpacity(0.5),
                      color: kActiveIconColor,
                      minHeight: 10,
                    ),
                  ),
                  custom.SearchBar(
                    onChanged: (value) => filterSearch(value),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: GridView.builder(
                      itemCount: displayedCategories.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: .85,
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 20,
                      ),
                      itemBuilder: (context, index) {
                        var item = displayedCategories[index];
                        return CategoryCard(
                          title: item["title"]!,
                          svgSrc: item["svg"]!,
                          press: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ExerciseDetailScreen(exercise: item),
                              ),
                            );
                            refresh(); 
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

class CustomDrawer extends StatelessWidget {
  final VoidCallback onReturn;
  final VoidCallback onThemeToggle; 
  const CustomDrawer({super.key, required this.onReturn, required this.onThemeToggle});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(color: isDarkMode ? Colors.black87 : Color(0xFFF2BEA1)),
            accountName: const Text("Shishir", style: TextStyle(fontWeight: FontWeight.bold)),
            accountEmail: const Text("shishir@example.com"),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: Color(0xFFF2BEA1), size: 40),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.calendar_today),
            title: const Text("Today's Tasks"),
            onTap: () async {
              Navigator.pop(context); 
              await Navigator.push(context, MaterialPageRoute(builder: (context) => const TodayScreen()));
              onReturn();
            },
          ),
          ListTile(
            leading: const Icon(Icons.favorite, color: Colors.red),
            title: const Text("Favorites"),
            onTap: () async {
              Navigator.pop(context);
              await Navigator.push(context, MaterialPageRoute(builder: (context) => const FavoritesScreen()));
              onReturn();
            },
          ),
          SwitchListTile(
            secondary: Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode),
            title: const Text("Dark Mode"),
            value: isDarkMode, 
            onChanged: (value) {
              onThemeToggle(); 
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Settings"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen()));
            },
          ),
          const Spacer(),
          ListTile(
            leading: const Icon(Icons.exit_to_app, color: Colors.red),
            title: const Text("Logout", style: TextStyle(color: Colors.red)),
            onTap: () {},
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}