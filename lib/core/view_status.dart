enum ViewStatus {
  content,
  loading,
  success,
  empty,
  error,
  paginating;

  bool get isLoading => this == ViewStatus.loading;
  bool get isSuccess => this == ViewStatus.success;
  bool get isError => this == ViewStatus.error;
  bool get isEmpty => this == ViewStatus.empty;
  bool get isPaginating => this == ViewStatus.paginating;
}
