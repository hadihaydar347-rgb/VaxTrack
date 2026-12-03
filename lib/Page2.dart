import 'package:flutter/material.dart';
import 'vaccine.dart';

class Page2 extends StatefulWidget {
  final Schedule schedule;

  const Page2({super.key, required this.schedule});

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  @override
  Widget build(BuildContext context) {
    final next = widget.schedule.nextVaccine();
    final given = widget.schedule.givenCount();
    final total = widget.schedule.vaccines.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6F6),
      body: Column(
        children: [
          // Top Header Banner with Birth Date (Section A in PPT Slide 6)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 44, 20, 20),
            decoration: const BoxDecoration(
              color: Color(0xFF1A4E59),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(22)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'VaxTrack',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Child's birth date",
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      widget.schedule.formatNumericDate(widget.schedule.birthDate),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Body
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // < Back to Page 1 (Section A)
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      foregroundColor: const Color(0xFF1A4E59),
                    ),
                    icon: const Icon(Icons.chevron_left_rounded, size: 22),
                    label: const Text(
                      'Back to Page 1',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ),
                ),
                const SizedBox(height: 6),

                // NEXT VACCINE Card (Section B in PPT Slide 6)
                if (next != null) ...[
                  Builder(
                    builder: (context) {
                      final due = widget.schedule.dueDate(next);
                      final days = widget.schedule.daysLeft(next);
                      final daysLabel = days >= 0
                          ? 'in $days days'
                          : '${days.abs()} days overdue';
                      final reminderText = days <= 30 && days >= 0
                          ? 'Reminder: Due soon'
                          : days < 0
                              ? 'Reminder: Overdue'
                              : 'Reminder: Scheduled';

                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE3F1F4),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: const Color(0xFF8CC3CD),
                            width: 1.4,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'NEXT VACCINE',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1,
                                    color: Color(0xFF1A4E59),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1A4E59),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    reminderText,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              next.name,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF102A30),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${widget.schedule.formatShortDate(due)}  ·  $daysLabel',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1A4E59),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 18),
                ],

                // Full schedule · 3 of 5 given (Section C in PPT Slide 6)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Full schedule',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF102A30),
                      ),
                    ),
                    Text(
                      '$given of $total given',
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A4E59),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Vaccine List Cards
                ...widget.schedule.vaccines.map((v) {
                  final due = widget.schedule.dueDate(v);
                  final isGiven = v.given;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        v.given = !v.given;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 13,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isGiven
                              ? const Color(0xFF81C784)
                              : const Color(0xFFFFCC80),
                          width: 1.3,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isGiven
                                ? Icons.check_circle_rounded
                                : Icons.schedule_rounded,
                            color: isGiven
                                ? const Color(0xFF2E7D32)
                                : const Color(0xFFEF6C00),
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  v.name,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF102A30),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  widget.schedule.formatShortDate(due),
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: isGiven
                                  ? const Color(0xFFE8F5E9)
                                  : const Color(0xFFFFF3E0),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              isGiven ? 'Given' : 'Pending',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: isGiven
                                    ? const Color(0xFF2E7D32)
                                    : const Color(0xFFEF6C00),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}