import 'package:flutter/material.dart';

// Colours from the Figma design
const Color kBackground = Color(0xFFEDF3EF);
const Color kDarkGreen = Color(0xFF173D2C);
const Color kTitle = Color(0xFF102C20);
const Color kMuted = Color(0xFF6A7D73);
const Color kSoftGreen = Color(0xFFC8EBD5);
const Color kResetRed = Color(0xFF7B3930);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Attendance Tracker',
      theme: ThemeData(
        colorSchemeSeed: kDarkGreen,
        scaffoldBackgroundColor: kBackground,
      ),
      home: const AttendancePage(),
    );
  }
}

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  // State: two separate counters, both start at 0
  int presentCount = 0;
  int absentCount = 0;

  // Total is always the sum of both counts
  int get totalStudents => presentCount + absentCount;

  void _increasePresent() {
    setState(() {
      presentCount++;
    });
  }

  void _decreasePresent() {
    setState(() {
      if (presentCount > 0) {
        presentCount--; // never below 0
      }
    });
  }

  void _increaseAbsent() {
    setState(() {
      absentCount++;
    });
  }

  void _decreaseAbsent() {
    setState(() {
      if (absentCount > 0) {
        absentCount--; // never below 0
      }
    });
  }

  void _resetAttendance() {
    setState(() {
      presentCount = 0;
      absentCount = 0;
    });
  }

  // Today's date, e.g. "Friday, 20 November"
  String _todayLabel() {
    const days = [
      'Monday', 'Tuesday', 'Wednesday', 'Thursday',
      'Friday', 'Saturday', 'Sunday',
    ];
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June', 'July',
      'August', 'September', 'October', 'November', 'December',
    ];
    final DateTime now = DateTime.now();
    return '${days[now.weekday - 1]}, ${now.day} ${months[now.month - 1]}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        toolbarHeight: 104,
        titleSpacing: 20,
        title: Align(
          alignment: Alignment.center,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _brandMark(),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'TODAY’S CLASS',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                          color: kMuted,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Student Attendance\nTracker', // AppBar title
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          height: 1.05,
                          letterSpacing: -1.2,
                          color: kTitle,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          // Soft background circles
          Positioned(
            top: -180,
            right: -120,
            child: _blob(360, const Color(0x6BAFD7BE)),
          ),
          Positioned(
            bottom: -160,
            left: -130,
            child: _blob(280, const Color(0x80C5E0CF)),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440), // responsive width
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Section title and date
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Attendance',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1B3026),
                              ),
                            ),
                            Text(
                              _todayLabel(),
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF64776D),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Present section
                      _counterCard(
                        isPresent: true,
                        label: 'Present',
                        helper: 'Students in class',
                        value: presentCount,
                        onDecrease: _decreasePresent,
                        onIncrease: _increasePresent,
                      ),
                      const SizedBox(height: 12),

                      // Absent section
                      _counterCard(
                        isPresent: false,
                        label: 'Absent',
                        helper: 'Students missing',
                        value: absentCount,
                        onDecrease: _decreaseAbsent,
                        onIncrease: _increaseAbsent,
                      ),
                      const SizedBox(height: 12),

                      _totalCard(),
                      const SizedBox(height: 18),

                      // View Summary button
                      SizedBox(
                        height: 52,
                        child: ElevatedButton(
                          onPressed: _showSummary,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kSoftGreen,
                            foregroundColor: const Color(0xFF133424),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'View summary',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 10),
                              Text('→', style: TextStyle(fontSize: 20)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Reset Attendance button
                      SizedBox(
                        height: 44,
                        child: TextButton(
                          onPressed: _resetAttendance,
                          style: TextButton.styleFrom(
                            foregroundColor: kResetRed,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('↻', style: TextStyle(fontSize: 18)),
                              SizedBox(width: 8),
                              Text(
                                'Reset attendance',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Logo with three bars
  Widget _brandMark() {
    return Container(
      width: 44,
      height: 44,
      padding: const EdgeInsets.only(bottom: 11),
      decoration: BoxDecoration(
        color: const Color(0xFF163E2C),
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33163E2C),
            blurRadius: 18,
            offset: Offset(0, 7),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _bar(8),
          const SizedBox(width: 3),
          _bar(14),
          const SizedBox(width: 3),
          _bar(20),
        ],
      ),
    );
  }

  Widget _bar(double height) {
    return Container(
      width: 4,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFFC7EAD3),
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }

  Widget _blob(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  // Present / Absent card
  Widget _counterCard({
    required bool isPresent,
    required String label,
    required String helper,
    required int value,
    required VoidCallback onDecrease,
    required VoidCallback onIncrease,
  }) {
    final Color markColor =
        isPresent ? const Color(0xFF12633D) : const Color(0xFF9C4938);
    final Color markBackground =
        isPresent ? const Color(0xFFDCF3E5) : const Color(0xFFFAE9E4);
    final Color valueColor =
        isPresent ? const Color(0xFF173526) : const Color(0xFF6F3930);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xE6FFFFFF),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0x171D4532)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F264133),
            blurRadius: 28,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          // Heading: status mark, label and helper text
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: markBackground,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Text(
                  isPresent ? '✓' : '–',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: markColor,
                  ),
                ),
              ),
              const SizedBox(width: 11),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF172A21),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    helper,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF84928B),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              // Current count
              Text(
                '$value',
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -1.5,
                  color: valueColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Controls: "- Present" and "+ Present" buttons
          Row(
            children: [
              Expanded(
                child: _counterButton(
                  text: '- $label',
                  isPresent: isPresent,
                  muted: value == 0, // looks inactive at 0, still pressable
                  onPressed: onDecrease,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _counterButton(
                  text: '+ $label',
                  isPresent: isPresent,
                  muted: false,
                  onPressed: onIncrease,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Labelled + / - button
  Widget _counterButton({
    required String text,
    required bool isPresent,
    required bool muted,
    required VoidCallback onPressed,
  }) {
    Color background;
    Color foreground;
    if (muted) {
      background = const Color(0xFFEEF2EF);
      foreground = const Color(0xFFAEBBB4);
    } else if (isPresent) {
      background = const Color(0xFF214B38);
      foreground = Colors.white;
    } else {
      background = const Color(0xFFF2D8D0);
      foreground = const Color(0xFF713C31);
    }

    return SizedBox(
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          elevation: (isPresent && !muted) ? 3 : 0,
          shadowColor: const Color(0x4D1C402F),
          backgroundColor: background,
          foregroundColor: foreground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // Dark Total Students card
  Widget _totalCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 17),
      decoration: BoxDecoration(
        color: kDarkGreen,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x29163D2C),
            blurRadius: 26,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total students',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Recorded today',
                style: TextStyle(fontSize: 10, color: Color(0xFFB8D0C2)),
              ),
            ],
          ),
          Text(
            '$totalStudents', // Present + Absent
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: -1.2,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // Summary dialog
  void _showSummary() {
    showDialog(
      context: context,
      barrierColor: const Color(0x850C1E16),
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(18),
          contentPadding: const EdgeInsets.all(26),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(26),
          ),
          content: SizedBox(
            width: 340,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E5A3C),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Text(
                    '✓',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'ATTENDANCE RECORDED',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                    color: Color(0xFF48805F),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Attendance Summary',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -1,
                    color: Color(0xFF17281F),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Here’s the class attendance at a glance.',
                  style: TextStyle(fontSize: 13, color: Color(0xFF77857D)),
                ),
                const SizedBox(height: 21),

                // Summary values
                Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFFE7EDE9)),
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: Column(
                    children: [
                      _summaryRow('Present students', presentCount,
                          dotColor: const Color(0xFF4A9A69)),
                      const Divider(height: 1, color: Color(0xFFEDF1EE)),
                      _summaryRow('Absent students', absentCount,
                          dotColor: const Color(0xFFD1816F)),
                      const Divider(height: 1, color: Color(0xFFEDF1EE)),
                      _summaryRow('Total students', totalStudents,
                          isTotal: true),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // OK button closes the dialog
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF173F2C),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'OK',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // One row of the summary list
  Widget _summaryRow(String label, int value,
      {Color? dotColor, bool isTotal = false}) {
    return Container(
      height: 52,
      color: isTotal ? const Color(0xFFF4F8F5) : Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          if (dotColor != null) ...[
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 9),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal
                  ? const Color(0xFF163E2C)
                  : const Color(0xFF627269),
            ),
          ),
          const Spacer(),
          Text(
            '$value',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: isTotal
                  ? const Color(0xFF163E2C)
                  : const Color(0xFF17281F),
            ),
          ),
        ],
      ),
    );
  }
}
