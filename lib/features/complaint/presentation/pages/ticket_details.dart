import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/complaint/data/models/ticket_model/ticket_model.dart';

// import '../widgets/actions_section.dart';
import '../widgets/details_attachments_section.dart';
import '../widgets/ticket_details_section.dart';
import '../widgets/ticket_overview_card.dart';

class TicketDetailsScreen extends StatelessWidget {
  final TicketModel ticket;

  const TicketDetailsScreen({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              if (GoRouter.of(context).canPop()) {
                GoRouter.of(context).pop();
              }
            },
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
          title: NormalText(
            text: 'Ticket Details',
            align: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
        body: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  TicketOverviewCard(ticket: ticket),
                  const SizedBox(height: 20),
                  TicketDetailsSection(ticket: ticket),
                  const SizedBox(height: 20),
                  AttachmentsSection(ticket: ticket),
                  // const SizedBox(height: 20),
                  // ActionsSection(ticket: ticket),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
