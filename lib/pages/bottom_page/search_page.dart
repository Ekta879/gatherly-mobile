import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../widgets/app_colors_widget.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  static const List<Map<String, String>> _timelineDates = [
    {'date': '01', 'day': 'Sat'},
    {'date': '02', 'day': 'Sun'},
    {'date': '03', 'day': 'Mon'},
    {'date': '04', 'day': 'Tue'},
    {'date': '05', 'day': 'Wed'},
  ];

  static const List<Map<String, String>> _events = [
    {
      'title': 'Arts & Poetry Night',
      'imageAsset': 'assets/images/arts & poetry.jpg',
      'category': 'Arts',
      'location': 'Kathmandu',
      'displayDate': 'May 22, 2025',
      'time': '2:00 AM',
      'price': 'Rs.200',
      'filterDate': 'Oct 01',
    },
    {
      'title': 'Mindful Living Workshop',
      'imageAsset': 'assets/images/mindful worshop.png',
      'category': 'Wellness',
      'location': 'Lazimpat',
      'displayDate': 'April 25, 2026',
      'time': '1:00 AM',
      'price': 'Rs.400',
      'filterDate': 'Oct 02',
    },
    {
      'title': 'Basketball Tournament',
      'imageAsset': 'assets/images/basketball.png',
      'category': 'Sports',
      'location': 'Baneshwor',
      'displayDate': 'July 06, 2026',
      'time': '9:00 AM',
      'price': 'Rs.500',
      'filterDate': 'Oct 03',
    },
    {
      'title': 'Tech & Innovation Summit',
      'imageAsset': 'assets/images/tech and submit.png',
      'category': 'Technology',
      'location': 'Pepsicola',
      'displayDate': 'Jan 30, 2026',
      'time': '12:00 AM',
      'price': 'Rs.600',
      'filterDate': 'Oct 05',
    },
  ];

  final TextEditingController _searchController = TextEditingController();
  final Set<String> _favoriteEvents = {};
  String? _selectedDate;
  String? _selectedLocation;
  String? _selectedCategory;
  String _selectedTimelineDate = '02';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, String>> _filteredEvents() {
    final query = _searchController.text.trim().toLowerCase();

    return _events.where((event) {
      final matchesDate =
          _selectedDate == null || event['filterDate'] == _selectedDate;
      final matchesLocation =
          _selectedLocation == null || event['location'] == _selectedLocation;
      final matchesCategory =
          _selectedCategory == null || event['category'] == _selectedCategory;
      final matchesSearch =
          event['title']!.toLowerCase().contains(query) ||
          event['location']!.toLowerCase().contains(query);

      return matchesDate && matchesLocation && matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final events = _filteredEvents();

    return Column(
      children: [
        _buildHeader(),
        _buildFilters(),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildTimeline(),
              const SizedBox(width: 22),
              Expanded(
                child: events.isEmpty
                    ? Center(
                        child: Text(
                          'No events found',
                          style: GoogleFonts.poppins(fontSize: 13),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(0, 8, 10, 8),
                        itemCount: events.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 24),
                        itemBuilder: (context, index) =>
                            _buildEventCard(events[index]),
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 18, 14, 32),
      child: Row(
        children: [
          IconButton(
            onPressed: widget.onBack,
            icon: const Icon(Icons.arrow_back_ios_new, size: 18),
            color: Colors.black,
            tooltip: 'Back to home',
          ),
          Expanded(
            child: Container(
              height: 46,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                textAlignVertical: TextAlignVertical.center,
                style: GoogleFonts.poppins(fontSize: 13),
                decoration: InputDecoration(
                  hintText: 'Search events,locations....',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.black26,
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Colors.black,
                    size: 28,
                  ),
                  prefixIconConstraints: const BoxConstraints(minWidth: 58),
                  isDense: true,
                  filled: false,
                  contentPadding: EdgeInsets.zero,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 18),
          Container(
            width: 42,
            height: 42,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Your cart is empty.')),
                );
              },
              icon: const Icon(Icons.shopping_cart_outlined, size: 20),
              color: Colors.black,
              tooltip: 'Cart',
              padding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 0, 18, 20),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          children: [
            _buildFilter(
              label: 'Date',
              width: 82,
              selectedValue: _selectedDate,
              options: [
                'All dates',
                ..._events.map((e) => e['filterDate']!).toSet(),
              ],
              onSelected: (value) => setState(
                () => _selectedDate = value == 'All dates' ? null : value,
              ),
            ),
            const SizedBox(width: 30),
            _buildFilter(
              label: 'Location',
              width: 90,
              selectedValue: _selectedLocation,
              options: [
                'All locations',
                ..._events.map((e) => e['location']!).toSet(),
              ],
              onSelected: (value) => setState(
                () => _selectedLocation = value == 'All locations'
                    ? null
                    : value,
              ),
            ),
            const SizedBox(width: 30),
            _buildFilter(
              label: 'Category',
              width: 92,
              selectedValue: _selectedCategory,
              options: [
                'All categories',
                ..._events.map((e) => e['category']!).toSet(),
              ],
              onSelected: (value) => setState(
                () => _selectedCategory = value == 'All categories'
                    ? null
                    : value,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilter({
    required String label,
    required double width,
    required String? selectedValue,
    required List<String> options,
    required ValueChanged<String> onSelected,
  }) {
    final isDark = label == 'Date';
    final color = isDark ? Colors.white : Colors.black;

    return PopupMenuButton<String>(
      onSelected: onSelected,
      itemBuilder: (context) => options
          .map(
            (option) => PopupMenuItem<String>(
              value: option,
              child: Text(option, style: GoogleFonts.poppins(fontSize: 12)),
            ),
          )
          .toList(),
      child: Container(
        width: width,
        height: 34,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          color: isDark ? AppColors.primaryGreen : const Color(0xFFF0EBEF),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                selectedValue ?? label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 3),
            Icon(Icons.keyboard_arrow_down, size: 18, color: color),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeline() {
    return Container(
      width: 88,
      margin: const EdgeInsets.fromLTRB(19, 0, 0, 0),
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      // Scrolls on short screens instead of overflowing
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Text(
                      'Oct',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    const Divider(
                      height: 12,
                      thickness: 1,
                      indent: 3,
                      endIndent: 3,
                      color: Colors.black87,
                    ),
                  ],
                ),
                for (final date in _timelineDates) _buildTimelineDate(date),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTimelineDate(Map<String, String> date) {
    final isSelected = date['date'] == _selectedTimelineDate;
    final style = GoogleFonts.poppins(
      fontSize: 17,
      fontWeight: FontWeight.w700,
      color: isSelected ? Colors.white : Colors.black,
      height: 1.25,
    );

    return Semantics(
      button: true,
      selected: isSelected,
      label: '${date['date']} ${date['day']}',
      child: GestureDetector(
        onTap: () => setState(() => _selectedTimelineDate = date['date']!),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: 62,
          height: 74,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.loginPink : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(date['date']!, style: style),
              Text(date['day']!, style: style),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEventCard(Map<String, String> event) {
    final isFavorite = _favoriteEvents.contains(event['title']);

    return Container(
      height: 134,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  event['imageAsset']!,
                  width: 122,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const SizedBox(
                    width: 122,
                    child: Icon(
                      Icons.event_outlined,
                      color: AppColors.loginPink,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(6, 6, 4, 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 28),
                        child: Text(
                          event['title']!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            height: 1.25,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${event['displayDate']}  ${event['location']}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontSize: 9,
                          color: Colors.black38,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.access_time,
                            size: 11,
                            color: AppColors.loginPink,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            event['time']!,
                            style: GoogleFonts.poppins(
                              fontSize: 9,
                              color: AppColors.loginPink,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        event['price']!,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.loginPink,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            top: 4,
            right: 4,
            child: IconButton(
              onPressed: () {
                setState(() {
                  if (isFavorite) {
                    _favoriteEvents.remove(event['title']);
                  } else {
                    _favoriteEvents.add(event['title']!);
                  }
                });
              },
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                size: 24,
                color: isFavorite ? AppColors.loginPink : Colors.black,
              ),
              tooltip: isFavorite ? 'Remove favorite' : 'Add favorite',
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 30, height: 30),
            ),
          ),
          Positioned(
            right: 8,
            bottom: 6,
            child: IconButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Selected ${event['title']}'),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
              icon: const Icon(Icons.arrow_forward, size: 22),
              color: Colors.black,
              style: IconButton.styleFrom(
                side: const BorderSide(color: Colors.black),
                shape: const CircleBorder(),
              ),
              tooltip: 'View ${event['title']}',
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 38, height: 38),
            ),
          ),
        ],
      ),
    );
  }
}