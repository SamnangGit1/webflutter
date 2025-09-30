import 'package:flutter/material.dart';
import 'pages/dashboard_page.dart';
import 'pages/media_page.dart';
import 'pages/personnel_page.dart';
import 'pages/settings_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Admin Dashboard',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int selectedIndex = 1; // Media is selected by default
  int? hoveredIndex;

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    bool isMobile = screenWidth < 768;
    bool isTablet = screenWidth >= 768 && screenWidth < 1024;

    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          Container(
            width: isMobile ? 60 : (isTablet ? 200 : 250),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 227, 130, 130),
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Column(
              children: [
                // Header
                Container(
                  padding: EdgeInsets.all(isMobile ? 10 : 20),
                  child: Row(
                    children: [
                      Icon(Icons.dashboard, color: const Color.fromARGB(255, 77, 100, 118)),
                      if (!isMobile) ...[
                        SizedBox(width: 10),
                        Flexible(
                          child: Text(
                            'My App',
                            style: TextStyle(
                              fontSize: isTablet ? 16 : 18,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Divider(height: 1),

                // Menu Items
                Expanded(
                  child: ListView(
                    children: [
                      _buildMenuItem(0, Icons.dashboard, 'Dashboard', isMobile),
                      _buildMenuItem(1, Icons.perm_media, 'Media', isMobile),
                      _buildMenuItem(2, Icons.people, 'Personnel', isMobile),
                      _buildMenuItem(3, Icons.inventory, 'Products', isMobile),
                      _buildMenuItem(4, Icons.category, 'Categories', isMobile),
                      _buildMenuItem(5, Icons.settings, 'Settings', isMobile),
                      _buildMenuItem(
                        6,
                        Icons.people_outline,
                        'Customers',
                        isMobile,
                      ),
                      _buildMenuItem(7, Icons.bar_chart, 'Charts', isMobile),
                      _buildMenuItem(
                        8,
                        Icons.card_giftcard,
                        'Coupons',
                        isMobile,
                      ),

                      // Other section
                      if (!isMobile) ...[
                        Padding(
                          padding: EdgeInsets.all(16),
                          child: Text(
                            'OTHER',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ),
                      ],
                      _buildMenuItem(
                        9,
                        Icons.delete_outline,
                        'Trash',
                        isMobile,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Main Content
          //main
          Expanded(
            child: Container(
              color: const Color.fromARGB(255, 175, 104, 104),
              child: Column(
                children: [
                  // Top Bar
                  Container(
                    height: 60,
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 10 : 20,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: isMobile ? 'Search' : 'Search anything',
                              border: InputBorder.none,
                              prefixIcon: Icon(Icons.search),
                            ),
                          ),
                        ),
                        if (!isMobile) ...[
                          CircleAvatar(
                            radius: 16,
                            backgroundImage: NetworkImage(
                              'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400&h=400&fit=crop&crop=face',
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(' Admin'),
                        ] else ...[
                          IconButton(
                            icon: CircleAvatar(
                              radius: 16,
                              backgroundImage: NetworkImage(
                                'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=400&h=400&fit=crop&crop=face',
                              ),
                            ),
                            onPressed: () {},
                          ),
                        ],
                      ],
                    ),
                  ),

                  // Content Area
                  Expanded(child: _getSelectedPage()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(int index, IconData icon, String title, bool isMobile) {
    bool isSelected = selectedIndex == index;
    bool isHovered = hoveredIndex == index;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: MouseRegion(
        onEnter: (_) => setState(() => hoveredIndex = index),
        onExit: (_) => setState(() => hoveredIndex = null),
        child: Tooltip(
          message: isMobile ? title : '',
          child: AnimatedContainer(
            duration: Duration.zero, // Instant transition
            decoration: BoxDecoration(
              color: isSelected
                  ? Colors.blue
                  : isHovered
                  ? Colors.blue.withOpacity(0.1)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListTile(
              leading: Icon(
                icon,
                color: isSelected
                    ? Colors.white
                    : isHovered
                    ? Colors.blue
                    : Colors.grey[600],
              ),
              title: isMobile
                  ? null
                  : Text(
                      title,
                      style: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : isHovered
                            ? Colors.blue
                            : Colors.grey[700],
                      ),
                    ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: isMobile ? 12 : 16,
                vertical: isMobile ? 8 : 4,
              ),
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _getSelectedPage() {
    switch (selectedIndex) {
      case 0:
        return DashboardPage();
      case 1:
        return MediaPage();
      case 2:
        return PersonnelPage();
      case 3:
        return _buildPlaceholderPage('Products');
      case 4:
        return _buildPlaceholderPage('Categories');
      case 5:
        return SettingsPage();
      case 6:
        return _buildPlaceholderPage('Customers');
      case 7:
        return _buildPlaceholderPage('Charts');
      case 8:
        return _buildPlaceholderPage('Coupons');
      case 9:
        return _buildPlaceholderPage('Trash');
      default:
        return DashboardPage();
    }
  }

  Widget _buildPlaceholderPage(String title) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.construction, size: 64, color: Colors.grey[400]),
                  SizedBox(height: 16),
                  Text(
                    '$title page coming soon!',
                    style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
