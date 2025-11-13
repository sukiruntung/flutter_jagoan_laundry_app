abstract class PerfumeEvent {
  const PerfumeEvent();
}

class PerfumeFetch extends PerfumeEvent {
  final String token;
  final int outletId;

  const PerfumeFetch({
    required this.token,
    required this.outletId,
  });
}

class PerfumeCreate extends PerfumeEvent {
  final String token;
  final int outletId;
  final String name;
  final String? note;
  final bool isActive;

  const PerfumeCreate({
    required this.token,
    required this.outletId,
    required this.name,
    this.note,
    required this.isActive,
  });
}

class PerfumeUpdate extends PerfumeEvent {
  final String token;
  final int outletId;
  final int perfumeId;
  final String name;
  final String? note;
  final bool isActive;

  const PerfumeUpdate({
    required this.token,
    required this.outletId,
    required this.perfumeId,
    required this.name,
    this.note,
    required this.isActive,
  });
}

class PerfumeDelete extends PerfumeEvent {
  final String token;
  final int outletId;
  final int perfumeId;

  const PerfumeDelete({
    required this.token,
    required this.outletId,
    required this.perfumeId,
  });
}

class PerfumeReset extends PerfumeEvent {
  const PerfumeReset();
}