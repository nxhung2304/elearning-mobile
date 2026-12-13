class PaginationMetaModel {
  final int page;
  final int perPage;
  final int totalPages;
  final int totalCount;

  PaginationMetaModel({
    required this.page,
    required this.perPage,
    required this.totalPages,
    required this.totalCount,
  });

  factory PaginationMetaModel.fromJson(Map<String, dynamic> json) {
    return PaginationMetaModel(
      page: json['page'],
      perPage: json['per_page'],
      totalPages: json['total_pages'],
      totalCount: json['total_count'],
    );
  }
}
