import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/complaint/data/models/ticket_model/ticket_model.dart';
import 'package:intl/intl.dart';

class TicketOverviewCard extends StatelessWidget {
  final TicketModel ticket;

  const TicketOverviewCard({super.key, required this.ticket});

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
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: NormalText(
                  text: 'Ticket #${ticket.ticketNo}',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              SizedBox(
                width: 5,
              ),
              Chip(
                label: NormalText(
                  text: ticket.status,
                  style: TextStyle(
                    color: _getStatusColor(ticket.status),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                backgroundColor:
                    _getStatusColor(ticket.status).withValues(alpha: 0.2),
              ),
            ],
          ),
          const SizedBox(height: 10),
          NormalText(
            text:
                'Filed on: ${DateFormat('dd MMMM yyyy').format(ticket.createdAt)}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white70,
                ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms);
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
