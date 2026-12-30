import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'bottom_page/booking_page.dart';
import 'bottom_page/profile_page.dart';
import 'bottom_page/search_page.dart';
import '../models/event_model.dart';

const Color cream = Color(0xFFFDF9F4);
const Color forestGreen = Color(0xFF203D34);
const Color dustyPink = Color(0xFFAD5877);

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key, this.initialTabIndex = 0})
    : assert(initialTabIndex >= 0 && initialTabIndex < 4);

  final int initialTabIndex;

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late int selectedIndex;
  int selectedCategory = 0;

  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialTabIndex;
  }

  final List<String> categories = [
    'All',
    'Music',
    'Festival',
    'Sports',
    'Arts',
  ];

  final List<EventModel> events = const [
    EventModel(
      name: 'Summer Festival',
      category: 'Festival',
      date: 'Jan 10, 2027',
      location: 'Lalitpur',
      price: 'Rs. 1500',
      image:
          'https://images.unsplash.com/photo-1470229722913-7c0e2dbbafd3?w=600',
    ),
    EventModel(
      name: 'Tech and Innovation Summit',
      category: 'Arts',
      date: 'Jan 20, 2027',
      location: 'Kathmandu',
      price: 'Rs. 800',
      image:
          'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=600',
    ),
    EventModel(
      name: 'Music Night',
      category: 'Music',
      date: 'Jan 15, 2027',
      location: 'Kathmandu',
      price: 'Rs. 1200',
      image:
          'https://images.unsplash.com/photo-1501386761578-eac5c94b800a?w=600',
    ),
    EventModel(
      name: 'Sports Championship',
      category: 'Sports',
      date: 'Jan 25, 2027',
      location: 'Bhaktapur',
      price: 'Rs. 500',
      image:
          'https://images.unsplash.com/photo-1461896836934-ffe607ba8211?w=600',
    ),
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      buildHomePage(),
      SearchPage(onBack: () => setState(() => selectedIndex = 0)),
      buildBookingsPage(),
      buildProfilePage(),
    ];

    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: IndexedStack(index: selectedIndex, children: pages),
      ),
      bottomNavigationBar: buildBottomNavigation(),
    );
  }

  // BOTTOM NAVIGATION

  Widget buildBottomNavigation() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 8, 20, 16),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          bottomItem(Icons.home_rounded, 'Home', 0),
          bottomItem(Icons.search_rounded, 'Search', 1),
          bottomItem(Icons.event_available_outlined, 'Bookings', 2),
          bottomItem(Icons.person_outline_rounded, 'Profile', 3),
        ],
      ),
    );
  }

  Widget bottomItem(IconData icon, String label, int index) {
    final bool isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 27, color: isSelected ? forestGreen : Colors.black),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 10,
              color: isSelected ? forestGreen : Colors.black54,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  // HOME DASHBOARD

  Widget buildHomePage() {
    final filteredEvents = getFilteredEvents();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 18, 22, 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.location_on_outlined,
                  color: dustyPink,
                  size: 25,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Location',
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: Colors.black54,
                    ),
                  ),
                  Text(
                    'Kathmandu, Nepal',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              const Icon(Icons.notifications_none_rounded),
            ],
          ),

          const SizedBox(height: 25),

          RichText(
            text: TextSpan(
              style: GoogleFonts.poppins(
                fontSize: 34,
                height: 1.25,
                fontWeight: FontWeight.w800,
                color: Colors.black,
              ),
              children: const [
                TextSpan(text: 'Discover '),
                TextSpan(
                  text: 'Events',
                  style: TextStyle(color: dustyPink),
                ),
                TextSpan(text: '\nNear You'),
              ],
            ),
          ),

          const SizedBox(height: 22),

          Container(
            height: 53,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFF5794E3), width: 2.5),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: searchController,
                    onChanged: (_) {
                      setState(() {});
                    },
                    decoration: InputDecoration(
                      hintText: 'Search events...',
                      hintStyle: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                const Icon(Icons.tune_rounded, color: Colors.black54),
              ],
            ),
          ),

          const SizedBox(height: 27),

          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final bool selected = selectedCategory == index;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedCategory = index;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 21,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: selected ? forestGreen : Colors.white,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Text(
                      categories[index],
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: selected ? Colors.white : Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 30),

          // FEATURED EVENT
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Stack(
              children: [
                Image.network(
                  'https://images.unsplash.com/photo-1459749411175-04bf5292ceea?w=900',
                  height: 250,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) =>
                      Container(height: 250, color: forestGreen),
                ),
                Container(
                  height: 250,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.8),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 18,
                  left: 15,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Featured',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 18,
                  bottom: 22,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'The Rhythm Fest',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Music • Food • Art • Culture',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        'Jan 18, 2027 • Expo Center',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                const Positioned(
                  bottom: 16,
                  right: 15,
                  child: CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 35),

          // POPULAR EVENTS
          Row(
            children: [
              Expanded(
                child: Text(
                  'Popular This Week',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    selectedIndex = 1;
                  });
                },
                child: Text(
                  'See ALL',
                  style: GoogleFonts.poppins(
                    color: dustyPink,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          if (filteredEvents.isEmpty)
            Center(
              child: Text('No events found.', style: GoogleFonts.poppins()),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredEvents.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 15,
                childAspectRatio: 0.70,
              ),
              itemBuilder: (context, index) {
                return eventCard(filteredEvents[index]);
              },
            ),
        ],
      ),
    );
  }

  List<EventModel> getFilteredEvents() {
    return events.where((event) {
      final categoryMatches =
          selectedCategory == 0 ||
          event.category == categories[selectedCategory];

      final searchMatches = event.name.toLowerCase().contains(
        searchController.text.toLowerCase(),
      );

      return categoryMatches && searchMatches;
    }).toList();
  }

  Widget eventCard(EventModel event) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            event.image,
            height: 110,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              height: 110,
              color: const Color(0xFFE7DDE0),
              child: const Icon(Icons.image_not_supported_outlined),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '${event.date} • ${event.location}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 9,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  event.price,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // BOOKINGS PAGE

  Widget buildBookingsPage() {
    return BookingPage(
      onBack: () {
        setState(() {
          selectedIndex = 0;
        });
      },
    );
  }

  // PROFILE PAGE

  Widget buildProfilePage() {
    return ProfilePage(
      onBack: () {
        setState(() {
          selectedIndex = 0;
        });
      },
      onBookings: () {
        setState(() {
          selectedIndex = 2;
        });
      },
      onLogout: () {
        Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
      },
      onUnavailable: (feature) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$feature is not available yet.')),
        );
      },
    );
  }
}
