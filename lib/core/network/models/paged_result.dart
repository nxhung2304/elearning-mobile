import 'package:elearning_mobile/core/network/models/pagination_meta_model.dart';

class PagedResult<T> {
  List<T> items;
  PaginationMetaModel meta;

  PagedResult({required this.items, required this.meta});
}
