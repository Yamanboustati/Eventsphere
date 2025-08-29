import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_button.dart';
import '../../../../core/util/app_context.dart';
import '../../../event_details/domain/entities/ticket.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../../domain/usecases/create_ticket.dart';
import '../../domain/usecases/delete_ticket.dart';
import '../../domain/usecases/edit_ticket.dart';
import '../../domain/usecases/get_tickets_owner.dart';
import '../bloc/ticket_owner_bloc.dart';
import '../bloc/ticket_owner_event.dart';
import '../bloc/ticket_owner_state.dart';

class CreateTicketsPage extends StatefulWidget {
  final int eventId;

  const CreateTicketsPage({
    super.key,
    required this.eventId,
  });

  @override
  State<CreateTicketsPage> createState() => _CreateTicketsPageState();
}

class _CreateTicketsPageState extends State<CreateTicketsPage> {
  final _typeController = TextEditingController();
  final _priceController = TextEditingController();
  final _quantityController = TextEditingController();

  bool _showNewTicketForm = false;

  @override
  void initState() {
    super.initState();
    context.read<TicketOwnerBloc>().add(
      GetOwnerTicketsEvent(
        params: GetTicketsOwnerParams(eventId: widget.eventId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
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
              'Create Tickets',
              style: context.textTheme.titleLarge!.copyWith(
                color: context.colors.onSecondaryContainer,
              ),
            ),
            backgroundColor: Colors.transparent,
            elevation: 0,
          ),
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: AppButton(
            isLoading: false,
            text: "Save all tickets",
            onPressed: () => context.pushReplacement(HomePage()),
          ),
        ),
      ),
      body: BlocConsumer<TicketOwnerBloc, TicketOwnerState>(
        listener: (context, state) {
          if (state is TicketCreated) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
            context.read<TicketOwnerBloc>().add(
              GetOwnerTicketsEvent(
                params: GetTicketsOwnerParams(eventId: widget.eventId),
              ),
            );
            setState(() {
              _showNewTicketForm = false;
              _typeController.clear();
              _priceController.clear();
              _quantityController.clear();
            });
          } else if (state is TicketDeleted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
            // refresh list
            context.read<TicketOwnerBloc>().add(
              GetOwnerTicketsEvent(
                params: GetTicketsOwnerParams(eventId: widget.eventId),
              ),
            );
          } else if (state is TicketUpdated) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
            // refresh list
            context.read<TicketOwnerBloc>().add(
              GetOwnerTicketsEvent(
                params: GetTicketsOwnerParams(eventId: widget.eventId),
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is TicketOwnerLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is TicketOwnerError) {
            return Center(child: Text("Error: ${state.message}"));
          } else if (state is TicketsOwnerLoaded) {
            final tickets = state.tickets;
            return SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AnimatedCrossFade(
                      duration: const Duration(milliseconds: 250),
                      crossFadeState:
                          _showNewTicketForm
                              ? CrossFadeState.showFirst
                              : CrossFadeState.showSecond,
                      firstChild: _buildNewTicketForm(context),
                      secondChild: ElevatedButton(
                        onPressed: () {
                          setState(() => _showNewTicketForm = true);
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 70),
                          backgroundColor: context.colors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: Text(
                          "+ add new ticket",
                          style: context.textTheme.titleLarge!.copyWith(
                            color: context.colors.onPrimary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Created Tickets",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: context.colors.onSecondaryContainer,
                          ),
                        ),
                        Text(
                          "${tickets.length} ticket${tickets.length == 1 ? '' : 's'}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: context.colors.onSecondaryContainer,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child:
                          tickets.isEmpty
                              ? Center(
                                child: Text(
                                  "No tickets yet",
                                  style: TextStyle(
                                    color: context.colors.onSecondaryContainer,
                                  ),
                                ),
                              )
                              : ListView.separated(
                                itemCount: tickets.length,
                                separatorBuilder:
                                    (_, __) => const SizedBox(height: 8),
                                itemBuilder: (context, index) {
                                  final ticket = tickets[index];
                                  return Card(
                                    elevation: 5,
                                    color: context.colors.onSurface,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: ListTile(
                                      title: Text(
                                        ticket.type,
                                        style: context.textTheme.titleLarge!
                                            .copyWith(
                                              color:
                                                  context
                                                      .colors
                                                      .onSecondaryContainer,
                                            ),
                                      ),
                                      subtitle: Row(
                                        children: [
                                          Text(
                                            "${ticket.price} \$",
                                            style: TextStyle(
                                              color: context.colors.secondary,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            "  ${ticket.quantity} available",
                                            style: TextStyle(
                                              color:
                                                  context
                                                      .colors
                                                      .onSecondaryContainer,
                                            ),
                                          ),
                                        ],
                                      ),
                                      trailing: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          IconButton(
                                            icon: Icon(
                                              Icons.edit,
                                              color: context.colors.onSecondary,
                                            ),
                                            onPressed: () {
                                              _showEditDialog(context, ticket);
                                            },
                                          ),
                                          IconButton(
                                            icon: Icon(
                                              Icons.delete_rounded,
                                              color: context.colors.error,
                                            ),
                                            onPressed: () {
                                              context
                                                  .read<TicketOwnerBloc>()
                                                  .add(
                                                    DeleteTicketEvent(
                                                      params:
                                                          DeleteTicketParams(
                                                            ticketId: ticket.id,
                                                          ),
                                                    ),
                                                  );
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                    ),
                  ],
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  void _showEditDialog(BuildContext context, Ticket ticket) {
    final typeController = TextEditingController(text: ticket.type);
    final priceController = TextEditingController(
      text: ticket.price.toString(),
    );
    final qtyController = TextEditingController(
      text: ticket.quantity.toString(),
    );

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: context.colors.onSurface,
          title: const Text("Edit Ticket"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: typeController,
                decoration: _inputDecoration(context, hintText: "Type"),
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: priceController,
                decoration: _inputDecoration(context, hintText: "Price"),
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: qtyController,
                decoration: _inputDecoration(context, hintText: "Quantity"),
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: context.colors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {
                final updatedType = typeController.text.trim();
                final updatedPrice =
                    double.tryParse(priceController.text.trim()) ?? 0;
                final updatedQty = int.tryParse(qtyController.text.trim()) ?? 0;

                if (updatedType.isEmpty ||
                    updatedPrice <= 0 ||
                    updatedQty <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Fill all fields correctly")),
                  );
                  return;
                }

                context.read<TicketOwnerBloc>().add(
                  UpdateTicketEvent(
                    params: EditTicketParams(
                      ticketId: ticket.id,
                      type: updatedType,
                      price: updatedPrice,
                      quantity: updatedQty,
                      availableFrom: ticket.availableFrom.toIso8601String(),
                      availableUntil: ticket.availableUntil.toIso8601String(),
                    ),
                  ),
                );

                Navigator.pop(ctx);
              },
              child: Text(
                "Save",
                style: TextStyle(color: context.colors.onPrimary),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildNewTicketForm(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.colors.onSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.colors.primary, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "New Ticket:",
                style: context.textTheme.titleLarge!.copyWith(
                  color: context.colors.onSecondaryContainer,
                ),
              ),
              TextButton(
                onPressed: () => setState(() => _showNewTicketForm = false),
                child: Text(
                  "Cancel",
                  style: TextStyle(color: context.colors.onSecondaryContainer),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _typeController,
            decoration: _inputDecoration(context, hintText: "Ticket Type"),
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: _priceController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: _inputDecoration(context, hintText: "Price"),
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: _quantityController,
            keyboardType: TextInputType.number,
            decoration: _inputDecoration(context, hintText: "Quantity"),
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: 12),
          const SizedBox(height: 8),
          SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                final type = _typeController.text.trim();
                final price =
                    double.tryParse(_priceController.text.trim()) ?? 0;
                final qty = int.tryParse(_quantityController.text.trim()) ?? 0;

                if (type.isEmpty || price <= 0 || qty <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Fill all fields correctly")),
                  );
                  return;
                }

                context.read<TicketOwnerBloc>().add(
                  CreateTicketEvent(
                    params: CreateTicketParams(
                      type: type,
                      price: price,
                      quantity: qty,
                      availableFrom: DateTime.now().toIso8601String(),
                      availableUntil:
                          DateTime.now()
                              .add(const Duration(days: 30))
                              .toIso8601String(),
                      eventId: widget.eventId,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: context.colors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                "add ticket",
                style: TextStyle(
                  color: context.colors.onPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(
    BuildContext context, {
    required String hintText,
  }) {
    return InputDecoration(
      border: InputBorder.none,
      hintText: hintText,
      hintStyle: TextStyle(color: context.colors.onTertiary),
      filled: true,
      fillColor: context.colors.tertiary,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
    );
  }

  @override
  void dispose() {
    _typeController.dispose();
    _priceController.dispose();
    _quantityController.dispose();
    super.dispose();
  }
}
