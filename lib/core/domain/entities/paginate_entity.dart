import 'package:equatable/equatable.dart';

class PaginateEntity<T> extends Equatable {
  const PaginateEntity({
    this.items = const [],
    this.hasReachedMax = false,
    this.isPaginating = false,
    this.currentPage = 1,
  });

  final List<T> items;
  final bool hasReachedMax;
  final bool isPaginating;
  final int currentPage;

  PaginateEntity<T> copyWith({
    List<T>? items,
    bool? hasReachedMax,
    bool? isPaginating,
    int? currentPage,
  }) {
    return PaginateEntity<T>(
      items: items ?? this.items,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isPaginating: isPaginating ?? this.isPaginating,
      currentPage: currentPage ?? this.currentPage,
    );
  }

  @override
  List<Object> get props => [items, hasReachedMax, isPaginating, currentPage];
}
