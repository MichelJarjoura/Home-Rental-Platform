import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import '../models/property.dart';
import '../utils/booking_utils.dart';

class BookingCalendar extends StatefulWidget {
  final Property property;
  final Function(DateTimeRange range) onRangeSelected; // 👈 return DateTimeRange

  const BookingCalendar({
    super.key,
    required this.property,
    required this.onRangeSelected,
  });

  @override
  State<BookingCalendar> createState() => _BookingCalendarState();
}

class _BookingCalendarState extends State<BookingCalendar> {
  DateTime? _start;
  DateTime? _end;
  DateTime _focusedDay = DateTime.now();

  bool _rangeHasUnavailableDays(DateTime start, DateTime end) {
    DateTime d = start;
    while (!d.isAfter(end)) {
      if (isUnavailable(d, widget.property.bookings)) {
        return true;
      }
      d = d.add(const Duration(days: 1));
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TableCalendar(
          firstDay: DateTime.now(),
          lastDay: DateTime.now().add(const Duration(days: 730)),
          focusedDay: _focusedDay,
          rangeStartDay: _start,
          rangeEndDay: _end,
          rangeSelectionMode: RangeSelectionMode.toggledOn,
          enabledDayPredicate: (day) => !isUnavailable(day, widget.property.bookings),
          calendarStyle: CalendarStyle(
            disabledTextStyle: TextStyle(color: Colors.grey.shade400),
            disabledDecoration: BoxDecoration(
              color: Colors.grey.shade200,
              shape: BoxShape.circle,
            ),
          ),
          onRangeSelected: (start, end, focusedDay) {
            if (start == null || end == null) return;

            if (_rangeHasUnavailableDays(start, end)) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Selected range includes unavailable dates")),
              );
              return;
            }

            setState(() {
              _start = start;
              _end = end;
              _focusedDay = focusedDay;
            });
          },
        ),

        const SizedBox(height: 12),

        ElevatedButton(
          onPressed: _start != null && _end != null
              ? () {
            widget.onRangeSelected(DateTimeRange(start: _start!, end: _end!));
            Navigator.pop(context);
          }
              : null,
          child: const Text("Confirm dates"),
        ),
      ],
    );
  }
}
