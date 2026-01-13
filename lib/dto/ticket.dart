class Ticket {
  final String id;
  final int status, attendees, remainingAttendees;
  final Client client;
  final Event event;

  const Ticket({
    required this.id,
    required this.status,
    required this.attendees,
    required this.remainingAttendees,
    required this.client,
    required this.event,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        'id': String id,
        'status': int status,
        'attendees': int attendees,
        'remainingAttendees': int remainingAttendees,
        'client': Map<String, dynamic> clientMap,
        'event': Map<String, dynamic> eventMap,
      } =>
        Ticket(
          id: id,
          status: status,
          attendees: attendees,
          remainingAttendees: remainingAttendees,
          client: Client.fromJson(clientMap),
          event: Event.fromJson(eventMap),
        ),
      _ => throw const FormatException("Failed to load ticket"),
    };
  }
}

class Client {
  final String id;
  final String email, username, name, lastname;

  const Client({
    required this.id,
    required this.email,
    required this.username,
    required this.name,
    required this.lastname,
  });

  factory Client.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        'id': String id,
        'email': String email,
        'username': String username,
        'name': String name,
        'lastname': String lastname,
      } => Client(
          id: id,
          email: email,
          username: username,
          name: name,
          lastname: lastname,
        ),
      _ => throw const FormatException("Failed to load Client"),
    };
  }
}

class Event {
  final String id;
  final String name, city, address;
  final DateTime startTime;

  const Event({
    required this.id,
    required this.name,
    required this.city,
    required this.address,
    required this.startTime,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        'id': String id,
        'name': String name,
        'city': String city,
        'address': String address,
        'startTime': String startTime,
      } => Event(
          id: id,
          name: name,
          city: city,
          address: address,
          startTime: DateTime.parse(startTime),
        ),
      _ => throw const FormatException("Failed to load Event"),
    };
  }
}
