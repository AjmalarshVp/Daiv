class AstroCalendar {
  final int totalElements;
  final int totalPages;
  final int size;
  final List<EventContent> content;
  final int number;
  final Sort sort;
  final int numberOfElements;
  final Pageable pageable;
  final bool first;
  final bool last;
  final bool empty;

  AstroCalendar({
    required this.totalElements,
    required this.totalPages,
    required this.size,
    required this.content,
    required this.number,
    required this.sort,
    required this.numberOfElements,
    required this.pageable,
    required this.first,
    required this.last,
    required this.empty,
  });

  factory AstroCalendar.fromJson(Map<String, dynamic> json) {
    return AstroCalendar(
      totalElements: json['totalElements'],
      totalPages: json['totalPages'],
      size: json['size'],
      content: (json['content'] as List)
          .map((e) => EventContent.fromJson(e))
          .toList(),
      number: json['number'],
      sort: Sort.fromJson(json['sort']),
      numberOfElements: json['numberOfElements'],
      pageable: Pageable.fromJson(json['pageable']),
      first: json['first'],
      last: json['last'],
      empty: json['empty'],
    );
  }
}

class EventContent {
  final int id;
  final String eventName;
  final String description;
  final String date;
  final DateTime createdAt;
  final DateTime updatedAt;

  EventContent({
    required this.id,
    required this.eventName,
    required this.description,
    required this.date,
    required this.createdAt,
    required this.updatedAt,
  });

  factory EventContent.fromJson(Map<String, dynamic> json) {
    return EventContent(
      id: json['id'],
      eventName: json['eventName'],
      description: json['description'],
      date: json['date'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}

class Sort {
  final bool empty;
  final bool sorted;
  final bool unsorted;

  Sort({
    required this.empty,
    required this.sorted,
    required this.unsorted,
  });

  factory Sort.fromJson(Map<String, dynamic> json) {
    return Sort(
      empty: json['empty'],
      sorted: json['sorted'],
      unsorted: json['unsorted'],
    );
  }
}

class Pageable {
  final int offset;
  final Sort sort;
  final bool paged;
  final int pageNumber;
  final int pageSize;
  final bool unpaged;

  Pageable({
    required this.offset,
    required this.sort,
    required this.paged,
    required this.pageNumber,
    required this.pageSize,
    required this.unpaged,
  });

  factory Pageable.fromJson(Map<String, dynamic> json) {
    return Pageable(
      offset: json['offset'],
      sort: Sort.fromJson(json['sort']),
      paged: json['paged'],
      pageNumber: json['pageNumber'],
      pageSize: json['pageSize'],
      unpaged: json['unpaged'],
    );
  }
}
