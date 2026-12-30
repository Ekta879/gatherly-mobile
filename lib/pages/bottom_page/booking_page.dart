import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

const Color _bookingBackground = Color(0xFFFDF9F4);
const Color _bookingPink = Color(0xFFAD5877);

class BookingPage extends StatefulWidget {
  const BookingPage({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  int _selectedTab = 0;

  static const List<_Booking> _upcomingBookings = [
    _Booking(
      title: 'Basketball tournament',
      date: 'July 06, 2026',
      time: '6:00 PM',
      location: 'Baneshwor',
      imageUrl:
          'https://images.unsplash.com/photo-1546519638-68e109498ffc?w=400',
    ),
    _Booking(
      title: 'Arts & Poetry Night',
      date: 'May 22, 2026',
      time: '12:00 AM',
      location: 'Kathmandu',
      imageAsset: 'assets/images/arts & poetry.jpg',
      backgroundColor: Color(0xFFFFF1F5),
    ),
  ];

  static const List<_Booking> _pastBookings = [
    _Booking(
      title: 'Summer Festival',
      date: 'January 10, 2026',
      time: '5:00 PM',
      location: 'Lalitpur',
      imageUrl:
          'https://images.unsplash.com/photo-1470229722913-7c0e2dbbafd3?w=400',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final bookings = _selectedTab == 0 ? _upcomingBookings : _pastBookings;

    return ColoredBox(
      color: _bookingBackground,
      child: Stack(
        children: [
          Positioned(
            right: -28,
            bottom: -34,
            child: IgnorePointer(
              child: Opacity(
                opacity: 0.3,
                child: Transform.flip(
                  flipY: true,
                  child: Image.asset(
                    'assets/images/Leaves.png',
                    width: 150,
                    height: 190,
                    fit: BoxFit.cover,
                    semanticLabel: 'Decorative leaves',
                  ),
                ),
              ),
            ),
          ),
          Column(
            children: [
              _buildHeader(),
              _buildTabs(),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(6, 24, 6, 24),
                  itemCount: bookings.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 22),
                  itemBuilder: (context, index) =>
                      _buildBookingCard(bookings[index]),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return SizedBox(
      height: 86,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              onPressed: widget.onBack,
              icon: const Icon(Icons.arrow_back, size: 24),
              color: Colors.black87,
              tooltip: 'Back to home',
            ),
          ),
          Text(
            'My Bookings',
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      height: 54,
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: _bookingPink, width: 1)),
      ),
      child: Row(
        children: [_buildTab('Upcoming', 2, 0), _buildTab('Past', 1, 1)],
      ),
    );
  }

  Widget _buildTab(String label, int count, int index) {
    final isSelected = _selectedTab == index;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _selectedTab = index),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Text(
                  '$label($count)',
                  style: GoogleFonts.poppins(
                    color: isSelected ? _bookingPink : Colors.black54,
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Container(
              height: 4,
              width: 142,
              decoration: BoxDecoration(
                color: isSelected ? _bookingPink : Colors.transparent,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(4),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingCard(_Booking booking) {
    return Container(
      constraints: const BoxConstraints(minHeight: 176),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: booking.backgroundColor ?? Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: SizedBox(
              width: 112,
              height: 100,
              child: booking.imageAsset != null
                  ? Image.asset(
                      booking.imageAsset!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const ColoredBox(
                            color: Color(0xFFE9E2DA),
                            child: Icon(
                              Icons.event_outlined,
                              size: 36,
                              color: _bookingPink,
                            ),
                          ),
                    )
                  : Image.network(
                      booking.imageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const ColoredBox(
                            color: Color(0xFFE9E2DA),
                            child: Icon(
                              Icons.event_outlined,
                              size: 36,
                              color: _bookingPink,
                            ),
                          ),
                    ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: SizedBox(
              height: 144,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    booking.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 10,
                    children: [
                      Text(
                        booking.date,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        booking.time,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: _bookingPink,
                        size: 22,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          booking.location,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Align(
                    alignment: Alignment.centerRight,
                    child: SizedBox(
                      height: 38,
                      child: FilledButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Ticket for ${booking.title}'),
                            ),
                          );
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: _bookingPink,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          shape: const StadiumBorder(),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'View Ticket',
                              style: GoogleFonts.poppins(fontSize: 13),
                            ),
                            const SizedBox(width: 5),
                            const Icon(Icons.arrow_forward, size: 20),
                          ],
                        ),
                      ),
                    ),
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

class _Booking {
  const _Booking({
    required this.title,
    required this.date,
    required this.time,
    required this.location,
    this.imageUrl,
    this.imageAsset,
    this.backgroundColor,
  });

  final String title;
  final String date;
  final String time;
  final String location;
  final String? imageUrl;
  final String? imageAsset;
  final Color? backgroundColor;
}
