/// So sánh mã Bit theo "thứ tự tự nhiên": phần chữ so như chữ, phần số so
/// như số. Nhờ vậy `dc2` đứng trước `dc10`, `an3.65` trước `an10.60`.
///
/// Hive trả khóa theo thứ tự từ điển (`dc1, dc10, dc11, …, dc2`), làm lệch
/// thứ tự học của nhóm D (D1 Tam Bảo → D2 Ngũ Giới → …).
int naturalIdCompare(String a, String b) {
  final ta = _tokens(a), tb = _tokens(b);
  for (var i = 0; i < ta.length && i < tb.length; i++) {
    final x = ta[i], y = tb[i];
    final nx = int.tryParse(x), ny = int.tryParse(y);
    final c = (nx != null && ny != null) ? nx.compareTo(ny) : x.compareTo(y);
    if (c != 0) return c;
  }
  return ta.length.compareTo(tb.length);
}

final _tokenPattern = RegExp(r'\d+|\D+');

List<String> _tokens(String s) =>
    _tokenPattern.allMatches(s).map((m) => m.group(0)!).toList();
