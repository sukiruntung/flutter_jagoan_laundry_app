abstract class OmsetEvent {}

class OmsetFetchSummary extends OmsetEvent {
  final int outletId;

  OmsetFetchSummary({required this.outletId});
}

class OmsetReset extends OmsetEvent {}