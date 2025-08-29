import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_button.dart';
import '../../../../core/util/app_context.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../../domain/usecases/send_invitation_in.dart';
import '../../domain/usecases/send_invitation_out.dart';
import '../bloc/invite_bloc.dart';
import '../bloc/invite_event.dart';
import '../bloc/invite_state.dart';

class InvitationPage extends StatefulWidget {
  final int eventId;

  const InvitationPage({super.key, required this.eventId});

  @override
  State<InvitationPage> createState() => _InvitationPageState();
}

class _InvitationPageState extends State<InvitationPage> {
  final emailController = TextEditingController();
  final selectedFriends = <int>{};

  @override
  void initState() {
    super.initState();
    context.read<InviteBloc>().add(GetFriendsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                context.colors.surfaceContainer,
                context.colors.onSurfaceVariant,
              ],
            ),
          ),
          child: AppBar(
            title: Text(
              "Invite People",
              style: context.textTheme.titleLarge!.copyWith(
                color: context.colors.onSecondaryContainer,
              ),
            ),
          ),
        ),
      ),
      body: BlocConsumer<InviteBloc, InviteState>(
        listener: (context, state) {
          if (state is InviteSuccess) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("invitation Done")));
            context.pushReplacement(HomePage());
          } else if (state is InviteFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.error)));
          }
        },
        builder: (context, state) {
          if (state is FriendsLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          List<dynamic> friends = [];
          if (state is FriendsFetched) {
            friends = state.friends;
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  color: context.colors.onSurface,
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.group,
                              color: context.colors.onSecondary,
                            ),
                            SizedBox(width: 8),
                            Text(
                              "Invite Friends",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: context.colors.onSecondary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ...friends.map((f) {
                          final isSelected = selectedFriends.contains(f.id);
                          return CheckboxListTile(
                            value: isSelected,
                            onChanged: (val) {
                              setState(() {
                                if (val == true) {
                                  selectedFriends.add(f.id);
                                } else {
                                  selectedFriends.remove(f.id);
                                }
                              });
                            },
                            title: Text(f.name),
                            subtitle: Text(f.email ?? ""),
                            secondary: CircleAvatar(
                              backgroundColor: context.colors.tertiary,
                              child: Text(
                                f.name.isNotEmpty ? f.name[0] : "?",
                              ), // Avatar initials
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  color: context.colors.onSurface,
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.email,
                              color: context.colors.onSecondary,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Invite via Email",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: context.colors.onSecondary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: emailController,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Enter email address...",
                            hintStyle: TextStyle(
                              color: context.colors.onTertiary,
                            ),
                            filled: true,
                            fillColor: context.colors.tertiary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                AppButton(
                  onPressed:
                      state is InviteLoading
                          ? null
                          : () {
                            final noFriends = selectedFriends.isEmpty;
                            final noEmail = emailController.text.trim().isEmpty;
                            if (noFriends && noEmail) {
                              context.pushReplacement(HomePage());
                            } else {
                              // Dispatch bloc events
                              for (final id in selectedFriends) {
                                context.read<InviteBloc>().add(
                                  InviteByIdEvent(
                                    params: SendInvitationInParams(
                                      guestId: id,
                                      eventId: widget.eventId,
                                    ),
                                  ),
                                );
                              }
                              if (emailController.text.isNotEmpty) {
                                context.read<InviteBloc>().add(
                                  InviteByEmailEvent(
                                    params: SendInvitationOutParams(
                                      email: emailController.text.trim(),
                                      eventId: widget.eventId,
                                    ),
                                  ),
                                );
                              }
                            }
                          },
                  isLoading: state is InviteLoading ? true : false,
                  text: "Send Invites",
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
