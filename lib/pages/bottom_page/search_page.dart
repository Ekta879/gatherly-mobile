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
      'date': '01',
      'day': 'Sat',
      'month': 'Oct',
      'imageAsset': 'assets/images/arts & poetry.jpg',
      'category': 'Arts',
      'location': 'Kathmandu',
      'displayDate': 'May 22, 2025',
      'time': '2:00 AM',
      'price': 'Rs. 200',
      'filterDate': 'Oct 01',
    },
    {
      'title': 'Mindful Living Workshop',
      'date': '02',
      'day': 'Sun',
      'month': 'Oct',
      'imageAsset': 'assets/images/mindful worshop.png',
      'category': 'Wellness',
      'location': 'Lazimpat',
      'displayDate': 'April 25, 2026',
      'time': '1:00 AM',
      'price': 'Rs. 400',
      'filterDate': 'Oct 02',
    },
    {
      'title': 'Basketball Tournament',
      'date': '03',
      'day': 'Mon',
      'month': 'Oct',
      'imageAsset': 'assets/images/basketball.png',
      'category': 'Sports',
      'location': 'Baneshwor',
      'displayDate': 'July 06, 2026',
      'time': '9:00 AM',
      'price': 'Rs. 500',
      'filterDate': 'Oct 03',
    },
    {
      'title': 'Tech & Innovation Summit',
      'date': '05',
      'day': 'Wed',
      'month': 'Oct',
      'imageAsset': 'assets/images/tech and submit.png',
      'category': 'Technology',
      'location': 'Pepsicola',
      'displayDate': 'January 30, 2026',
      'time': '12:00 AM',
      'price': 'Rs. 600',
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

  @override
  Widget build(BuildContext context) {
    final dateOptions = _events.map((event) => event['filterDate']!).toSet();
    final locationOptions = _events.map((event) => event['location']!).toSet();
    final categoryOptions = _events.map((event) => event['category']!).toSet();
    final query = _searchController.text.trim().toLowerCase();
    final filteredEvents = _events.where((event) {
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

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 12, 14, 20),
          child: Row(
            children: [
              IconButton(
                onPressed: widget.onBack,
                icon: const Icon(Icons.arrow_back_ios_new, size: 19),
                color: Colors.black,
                tooltip: 'Back to home',
              ),
              Expanded(
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Search events,locations....',
                      hintStyle: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.black38,
                      ),
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Colors.black,
                        size: 27,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 13),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 40,
                height: 40,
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
                  icon: const Icon(Icons.shopping_cart_outlined, size: 19),
                  color: Colors.black,
                  tooltip: 'Cart',
                  padding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              _buildFilter(
                label: 'Date',
                selectedValue: _selectedDate,
                options: ['All dates', ...dateOptions],
                onSelected: (value) => setState(
                  () => _selectedDate = value == 'All dates' ? null : value,
                ),
              ),
              const SizedBox(width: 24),
              _buildFilter(
                label: 'Location',
                selectedValue: _selectedLocation,
                options: ['All locations', ...locationOptions],
                onSelected: (value) => setState(
                  () => _selectedLocation = value == 'All locations'
                      ? null
                      : value,
                ),
              ),
              const SizedBox(width: 24),
              _buildFilter(
                label: 'Category',
                selectedValue: _selectedCategory,
                options: ['All categories', ...categoryOptions],
                onSelected: (value) => setState(
                  () => _selectedCategory = value == 'All categories'
                      ? null
                      : value,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: filteredEvents.isEmpty
              ? Center(
                  child: Text(
                    'No events found',
                    style: GoogleFonts.poppins(fontSize: 13),
                  ),
                )
              : Row(
                  children: [
                    Container(
                      width: 78,
                      margin: const EdgeInsets.fromLTRB(16, 4, 0, 4),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: AppColors.loginPink.withValues(alpha: 0.08),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.035),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Oct',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryGreen,
                            ),
                          ),
                          const Divider(
                            height: 1,
                            thickness: 1,
                            indent: 8,
                            endIndent: 8,
                            color: Color(0xFFE9DFE2),
                          ),
                          for (final event in _timelineDates)
                            _buildTimelineDate(event),
                        ],
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.fromLTRB(0, 8, 18, 12),
                        itemCount: filteredEvents.length,
                        itemBuilder: (context, index) {
                          final event = filteredEvents[index];
                          final eventImage = Image.asset(
                            event['imageAsset']!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => const ColoredBox(
                              color: Color(0xFFE9E2DA),
                              child: Icon(
                                Icons.event_outlined,
                                color: AppColors.loginPink,
                              ),
                            ),
                          );

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: _buildEventCard(event, eventImage),
                          );
                        },
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _buildTimelineDate(Map<String, String> date) {
    final isSelected = date['date'] == _selectedTimelineDate;
    final dateColor = isSelected ? Colors.white : const Color(0xFF252525);

    return Semantics(
      button: true,
      selected: isSelected,
      label: '${date['date']} ${date['day']}',
      child: GestureDetector(
        onTap: () => setState(() => _selectedTimelineDate = date['date']!),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: 56,
          height: 62,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.loginPink : Colors.transparent,
            borderRadius: BorderRadius.circular(17),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppColors.loginPink.withValues(alpha: 0.22),
                      blurRadius: 9,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                date['date']!,
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: dateColor,
                  height: 1.25,
                ),
              ),
              Text(
                date['day']!,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: dateColor,
                  height: 1.25,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilter({
    required String label,
    required String? selectedValue,
    required List<String> options,
    required ValueChanged<String> onSelected,
  }) {
    final isHighlighted = label == 'Date' && selectedValue == null;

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
        width: label == 'Date' ? 72 : 98,
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: isHighlighted
              ? AppColors.primaryGreen
              : const Color(0xFFF0EBEF),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                selectedValue ?? label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: isHighlighted ? Colors.white : Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 3),
            Icon(
              Icons.keyboard_arrow_down,
              size: 19,
              color: isHighlighted ? Colors.white : Colors.black,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventCard(Map<String, String> event, Widget image) {
    final isFavorite = _favoriteEvents.contains(event['title']);

    return Container(
      height: 112,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF1EAEC)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryGreen.withValues(alpha: 0.045),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: SizedBox(width: 98, height: 108, child: image),
          ),
          const SizedBox(width: 5),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  event['title']!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    height: 1.25,
                  ),
                ),
                Text(
                  '${event['displayDate']}  ${event['location']}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 8,
                    color: Colors.black45,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 12,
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
                const SizedBox(height: 2),
                Text(
                  event['price']!,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.loginPink,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 28,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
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
                    size: 23,
                    color: isFavorite ? AppColors.loginPink : Colors.black87,
                  ),
                  tooltip: isFavorite ? 'Remove favorite' : 'Add favorite',
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints.tightFor(
                    width: 28,
                    height: 30,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Selected ${event['title']}'),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                  icon: const Icon(Icons.arrow_forward, size: 20),
                  color: Colors.black,
                  style: IconButton.styleFrom(
                    side: const BorderSide(color: Colors.black),
                    shape: const CircleBorder(),
                  ),
                  tooltip: 'View ${event['title']}',
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints.tightFor(
                    width: 36,
                    height: 36,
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
