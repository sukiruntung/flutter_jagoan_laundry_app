import '../../../data/model/perfume_model.dart';

abstract class PerfumeState {
  const PerfumeState();
}

class PerfumeInitial extends PerfumeState {
  const PerfumeInitial();
}

class PerfumeLoading extends PerfumeState {
  const PerfumeLoading();
}

class PerfumeSuccess extends PerfumeState {
  final List<PerfumeModel> perfumes;
  final String? message;

  const PerfumeSuccess({
    required this.perfumes,
    this.message,
  });
}

class PerfumeFailed extends PerfumeState {
  final String message;

  const PerfumeFailed({
    required this.message,
  });
}

class PerfumeOperationLoading extends PerfumeState {
  const PerfumeOperationLoading();
}

class PerfumeOperationSuccess extends PerfumeState {
  final PerfumeModel? perfume;
  final String message;

  const PerfumeOperationSuccess({
    this.perfume,
    required this.message,
  });
}

class PerfumeOperationFailed extends PerfumeState {
  final String message;

  const PerfumeOperationFailed({
    required this.message,
  });
}