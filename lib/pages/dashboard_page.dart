
import 'package:material_ui/material_ui.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int _selectedIndex = 0;

  final Color backgroundColor = const Color(0xFFF8F7F0);
  final Color primaryColor = const Color(0xFF567D60);
  final Color darkGreen = const Color(0xFF293E30);
  final Color lightGreen = const Color(0xFFEEF2E9);

  final List<Widget> lstBottomScreen = [
    const HomePage(),
    const MyPlantsPage(),
    const SchedulePage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      body: lstBottomScreen[_selectedIndex],

      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: Color(0xFFE7E9E1)),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 6,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _bottomItem(Icons.home_outlined, 'Home', 0),
                _bottomItem(Icons.spa_outlined, 'My Plants', 1),
                _bottomItem(Icons.notifications_none, 'Reminders', 2),
                _bottomItem(Icons.person_outline, 'Profile', 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _bottomItem(IconData icon, String label, int index) {
    bool selected = _selectedIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedIndex = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFDDE8D5) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 20,
                color: selected ? primaryColor : Colors.grey,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 9,
                  color: selected ? darkGreen : Colors.grey,
                  fontWeight:
                      selected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// HOME PAGE

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Color primaryColor = const Color(0xFF567D60);
  final Color darkGreen = const Color(0xFF293E30);
  final Color lightGreen = const Color(0xFFEEF2E9);

  final List<Map<String, dynamic>> plants = [
    {
      'name': 'Peace Lily',
      'description': 'Water · topsoil feels dry',
      'status': '1 day overdue',
      'image':
          'https://images.unsplash.com/photo-1593691509543-c55fb32e5cee?w=200',
      'button': 'Water now',
      'icon': Icons.water_drop_outlined,
    },
    {
      'name': 'Monstera',
      'description': 'Water · every 7 days',
      'status': 'Today',
      'image':
          'https://images.unsplash.com/photo-1614594975525-e45190c55d0b?w=200',
      'button': 'Mark watered',
      'icon': Icons.water_drop_outlined,
    },
    {
      'name': 'Pothos',
      'description': 'Fertilize · organic seaweed',
      'status': 'Today',
      'image':
          'https://images.unsplash.com/photo-1501004318641-b39e6451bec6?w=200',
      'button': 'Add record',
      'icon': Icons.science_outlined,
    },
  ];

  final List<String> days = [
    'M', 'T', 'W', 'T', 'F', 'S', 'S'
  ];

  final List<String> dates = [
    '12', '13', '14', '15', '16', '17', '18'
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // HEADER

            Row(
              children: [
                Container(
                  height: 34,
                  width: 34,
                  decoration: BoxDecoration(
                    color: const Color(0xFFDDE8D5),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: const Icon(
                    Icons.spa_outlined,
                    color: Color(0xFF567D60),
                  ),
                ),

                const SizedBox(width: 8),

                const Text(
                  'PlantPal',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF293E30),
                  ),
                ),

                const Spacer(),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.notifications_none,
                    color: Color(0xFF567D60),
                    size: 22,
                  ),
                ),
              ],
            ),

            const Divider(color: Color(0xFFE9E8DF)),

            const SizedBox(height: 12),

            // GREETING

            Text(
              'Good morning, Riya',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "Monday, 12 October · Let's help your plants thrive.",
              style: TextStyle(
                fontSize: 10,
                color: Color(0xFF7D887D),
              ),
            ),

            const SizedBox(height: 12),

            // ADD PLANT BUTTON

            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, size: 16),
              label: const Text(
                'Add plant',
                style: TextStyle(fontSize: 11),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // STATISTICS CARDS

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 9,
              mainAxisSpacing: 9,
              childAspectRatio: 1.28,
              children: [
                _statCard(
                  'Total plants',
                  '4',
                  'Across 3 rooms',
                  Icons.spa_outlined,
                ),
                _statCard(
                  'Due today',
                  '2',
                  'Water & fertilizer',
                  Icons.calendar_month_outlined,
                ),
                _statCard(
                  'Overdue',
                  '1',
                  'Peace Lily needs you',
                  Icons.access_time,
                ),
                _statCard(
                  'Care this month',
                  '8',
                  'Keep growing',
                  Icons.favorite_border,
                ),
              ],
            ),

            const SizedBox(height: 16),

            // TODAY'S CARE

            _sectionContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Today's care",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: darkGreen,
                        ),
                      ),

                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'View schedule',
                          style: TextStyle(
                            fontSize: 9,
                            color: primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),

                  ...plants.map((plant) => _plantCareCard(plant)),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // GROWING WELL

            _sectionContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Growing well',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: darkGreen,
                    ),
                  ),

                  const SizedBox(height: 14),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1614594975525-e45190c55d0b?w=700',
                      height: 135,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 135,
                          color: lightGreen,
                          child: const Center(
                            child: Icon(
                              Icons.local_florist,
                              size: 55,
                              color: Color(0xFF567D60),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Monstera',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: darkGreen,
                        ),
                      ),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDDE8D5),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Text(
                          'New leaf',
                          style: TextStyle(fontSize: 9),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Your living-room favourite loves bright, indirect '
                    'light. Rotate its pot this week for even growth.',
                    style: TextStyle(
                      fontSize: 10,
                      height: 1.6,
                      color: Color(0xFF7D887D),
                    ),
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF567D60),
                        side: const BorderSide(
                          color: Color(0xFFE0E7DC),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'View plant care',
                        style: TextStyle(fontSize: 10),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // THIS WEEK

            _sectionContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'This week',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: darkGreen,
                    ),
                  ),

                  const SizedBox(height: 14),

                  Row(
                    children: List.generate(7, (index) {
                      return Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 3),
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: index == 0
                                ? const Color(0xFFDDE8D5)
                                : const Color(0xFFF0F3ED),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Column(
                            children: [
                              Text(
                                days[index],
                                style: const TextStyle(
                                  fontSize: 8,
                                  color: Color(0xFF829083),
                                ),
                              ),

                              const SizedBox(height: 8),

                              Text(
                                dates[index],
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  color: darkGreen,
                                ),
                              ),

                              const SizedBox(height: 5),

                              if (index == 0)
                                const Icon(
                                  Icons.circle,
                                  size: 4,
                                  color: Color(0xFF567D60),
                                )
                              else
                                const SizedBox(height: 4),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 14),

                  const Text(
                    'Next up: water Pothos on Thursday, 15 Oct.',
                    style: TextStyle(
                      fontSize: 9,
                      color: Color(0xFF7D887D),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // QUICK LINKS

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _quickButton(
                  Icons.water_drop_outlined,
                  'Watering schedule',
                ),
                _quickButton(
                  Icons.science_outlined,
                  'Fertilizer records',
                ),
                _quickButton(
                  Icons.history,
                  'Care history',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // STAT CARD

  Widget _statCard(
    String title,
    String value,
    String subtitle,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE6E9E0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 9,
                  color: Color(0xFF7D887D),
                ),
              ),
              Icon(
                icon,
                size: 13,
                color: const Color(0xFF567D60),
              ),
            ],
          ),

          const SizedBox(height: 5),

          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF293E30),
            ),
          ),

          const Spacer(),

          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 8,
              color: Color(0xFF7D887D),
            ),
          ),
        ],
      ),
    );
  }

  // SECTION CONTAINER

  Widget _sectionContainer({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE6E9E0)),
      ),
      child: child,
    );
  }

  // PLANT CARE CARD

  Widget _plantCareCard(Map<String, dynamic> plant) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: lightGreen,
        borderRadius: BorderRadius.circular(9),
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(7),
                child: Image.network(
                  plant['image'],
                  height: 43,
                  width: 43,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 43,
                      width: 43,
                      color: const Color(0xFFDDE8D5),
                      child: const Icon(
                        Icons.local_florist,
                        color: Color(0xFF567D60),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(width: 9),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      plant['name'],
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: darkGreen,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      plant['description'],
                      style: const TextStyle(
                        fontSize: 8,
                        color: Color(0xFF7D887D),
                      ),
                    ),
                  ],
                ),
              ),

              Icon(
                plant['icon'],
                size: 14,
                color: const Color(0xFF567D60),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: plant['status'] == '1 day overdue'
                      ? const Color(0xFFFCE8E3)
                      : const Color(0xFFF6EED9),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  plant['status'],
                  style: TextStyle(
                    fontSize: 8,
                    color: plant['status'] == '1 day overdue'
                        ? Colors.red.shade700
                        : const Color(0xFF956B2C),
                  ),
                ),
              ),

              SizedBox(
                height: 27,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${plant['name']} care updated!',
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),
                  child: Text(
                    plant['button'],
                    style: const TextStyle(fontSize: 8),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // QUICK BUTTON

  Widget _quickButton(IconData icon, String title) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: Icon(
        icon,
        size: 13,
        color: const Color(0xFF567D60),
      ),
      label: Text(
        title,
        style: const TextStyle(
          fontSize: 9,
          color: Color(0xFF567D60),
        ),
      ),
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Color(0xFFE4E8DF)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}

// MY PLANTS PAGE

class MyPlantsPage extends StatelessWidget {
  const MyPlantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'My Plants 🌿',
        style: TextStyle(fontSize: 20),
      ),
    );
  }
}

// SCHEDULE PAGE

class SchedulePage extends StatelessWidget {
  const SchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Reminders 🔔',
        style: TextStyle(fontSize: 20),
      ),
    );
  }
}

// PROFILE PAGE

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'My Profile 👤',
        style: TextStyle(fontSize: 20),
      ),
    );
  }
}
