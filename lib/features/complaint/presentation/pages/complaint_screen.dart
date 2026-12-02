import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/error_screen.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/loading.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/complaint/presentation/bloc/complaint_bloc.dart';
import 'package:ichargeon/features/complaint/presentation/widgets/complaint_form.dart';
import 'package:ichargeon/features/complaint/presentation/widgets/complaint_history_section.dart';

class ComplaintRegisterScreen extends StatefulWidget {
  const ComplaintRegisterScreen({super.key});

  @override
  State<ComplaintRegisterScreen> createState() =>
      _ComplaintRegisterScreenState();
}

class _ComplaintRegisterScreenState extends State<ComplaintRegisterScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ComplaintBloc>().add(ComplaintEvent.getComplaint());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          text: 'Complaint Register',
          align: TextAlign.center,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
      body: BlocBuilder<ComplaintBloc, ComplaintState>(
        builder: (context, state) {
          if (state.isLoading) {
            return AppLoaderWidget();
          }
          if (state.error != null) {
            return ErrorScreen(
              onPressed: () {},
              message: state.error ?? "Something went wrong",
            );
          }
          return SafeArea(
            child: RefreshIndicator.adaptive(
              onRefresh: () async {
                context
                    .read<ComplaintBloc>()
                    .add(ComplaintEvent.getComplaint());
              },
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.all(16),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate(
                        [
                          ComplaintForm(),
                          const SizedBox(height: 20),
                          ComplaintHistorySection(
                            tickets: state.complaint?.tickets ?? [],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
