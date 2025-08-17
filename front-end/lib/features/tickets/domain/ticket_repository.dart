abstract class TicketRepository {
  Future<List<dynamic>> fetchTickets(int eventId);
}
