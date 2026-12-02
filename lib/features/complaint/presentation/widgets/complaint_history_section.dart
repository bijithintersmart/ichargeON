import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/complaint/data/models/ticket_model/ticket_model.dart';
import 'package:ichargeon/features/complaint/presentation/bloc/complaint_bloc.dart';
import 'package:intl/intl.dart';

class ComplaintHistorySection extends StatelessWidget {
  final List<TicketModel> tickets;
  const ComplaintHistorySection({super.key, required this.tickets});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: NormalText(
              text: 'Complaint History',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          if (tickets.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 25,
              ),
              child: const Center(
                child: NormalText(
                  text: 'No tickets found',
                  style: TextStyle(
                    fontFamily: AppStringsConstants.fontFamily,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    letterSpacing: .8,
                  ),
                ),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: tickets.length,
              separatorBuilder: (context, index) => Divider(
                height: 1,
                color: Colors.grey[800],
              ),
              itemBuilder: (context, index) {
                final complaint = tickets[index];
                return ListTile(
                  onTap: () {
                    context
                        .push(Routes.COMPLAINT_DETAILS, extra: complaint)
                        .then((_) {
                      if (context.mounted) {
                        context
                            .read<ComplaintBloc>()
                            .add(ComplaintEvent.getComplaint());
                      }
                    });
                  },
                  title: NormalText(
                    text: 'Ticket: ${complaint.ticketNo}',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.white,
                        ),
                  ),
                  subtitle: NormalText(
                    text:
                        'Date: ${DateFormat('dd MMMM yyyy').format(complaint.createdAt)}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white70,
                        ),
                  ),
                  trailing: Chip(
                    label: NormalText(
                      text: complaint.status.toUpperCase(),
                      style: TextStyle(
                        color: _getStatusColor(complaint.status),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    backgroundColor: _getStatusColor(complaint.status)
                        .withValues(alpha: 0.2),
                  ),
                );
              },
            ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms, delay: 1200.ms);
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'open':
        return Colors.orange;
      case 'closed':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}
