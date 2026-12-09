import 'dart:js_interop';

@JS('window.history.replaceState')
external void _historyReplaceState(JSAny? data, String title, String url);

String? readInitialFilterQuery() {
  return Uri.base.queryParameters['filter'];
}

void replaceFilterQueryParam(String? filterQueryValue) {
  try {
    final current = Uri.base;
    final params = Map<String, String>.from(current.queryParameters);
    if (filterQueryValue == null || filterQueryValue == 'all') {
      params.remove('filter');
    } else {
      params['filter'] = filterQueryValue;
    }

    final updated = current.replace(
      queryParameters: params.isEmpty ? null : params,
    );
    final buffer = StringBuffer(updated.path.isEmpty ? '/' : updated.path);
    if (updated.hasQuery) {
      buffer
        ..write('?')
        ..write(updated.query);
    }
    if (updated.hasFragment) {
      buffer
        ..write('#')
        ..write(updated.fragment);
    }
    _historyReplaceState(null, '', buffer.toString());
  } catch (_) {
    // Safely fall back to local state if browser history API is restricted.
  }
}
