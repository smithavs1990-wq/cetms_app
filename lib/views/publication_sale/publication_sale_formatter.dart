const int kLineChars = 32; // ESC/POS medium font line width

class PublicationBillFormatter {
  // ---------- Low-level rune-aware utils ----------
  int runeLen(String s) => s.runes.length;

  String takeRunes(String s, int n) {
    if (n <= 0) return "";
    final it = s.runes.iterator;
    final out = <int>[];
    while (out.length < n && it.moveNext()) {
      out.add(it.current);
    }
    return String.fromCharCodes(out);
  }

  String padRightRunes(String s, int w) {
    final len = runeLen(s);
    if (len >= w) return takeRunes(s, w);
    return s + " " * (w - len);
  }

  String padLeftRunes(String s, int w) {
    final len = runeLen(s);
    if (len >= w) return takeRunes(s, w);
    return " " * (w - len) + s;
  }

  String dashLine([int w = kLineChars]) => List.filled(w, "-").join();

  String centerAscii(String text, [int w = kLineChars]) {
    if (text.isEmpty) return "";
    final len = text.length;
    if (len >= w) return text.substring(0, w);
    final spaces = w - len;
    final left = spaces ~/ 2;
    final right = spaces - left;
    return "${" " * left}$text${" " * right}";
  }

  String centerRunes(String text, [int w = kLineChars]) {
    if (text.isEmpty) return "";
    final len = runeLen(text);
    if (len >= w) return takeRunes(text, w);
    final spaces = w - len;
    final left = spaces ~/ 2;
    final right = spaces - left;
    return "${" " * left}$text${" " * right}";
  }

  // Key-value row with exact fill or intelligent truncation (rune-safe)
  String kv(String key, String value, {int w = kLineChars}) {
    key = key.trim();
    value = value.trim();
    if (w <= 0) return "";
    if (key.isEmpty && value.isEmpty) return "";

    final kl = runeLen(key);
    final vl = runeLen(value);
    final total = kl + vl;

    if (total <= w) {
      final spaces = w - total;
      return "$key${" " * spaces}$value";
    }

    // Truncate with ~60/40 split and a minimum 1-space gap
    final gap = 1;
    final leftTarget = ((w - gap) * 0.6).floor();
    final rightTarget = (w - gap) - leftTarget;
    final left = takeRunes(key, leftTarget.clamp(0, kl));
    final right = takeRunes(value, rightTarget.clamp(0, vl));
    final used = runeLen(left) + gap + runeLen(right);
    final extra = w - used;
    return "$left${" " * (gap + extra)}$right";
  }

  // Split long text into multiple lines (rune-aware word wrapping)
  List<String> wrapText(String text, int maxWidth) {
    final lines = <String>[];
    if (text.isEmpty) return lines;

    final words = text.split(' ');
    String currentLine = "";

    for (final word in words) {
      if (currentLine.isEmpty) {
        currentLine = word;
      } else {
        final testLine = "$currentLine $word";
        if (runeLen(testLine) <= maxWidth) {
          currentLine = testLine;
        } else {
          lines.add(currentLine);
          currentLine = word;
        }
      }
    }

    if (currentLine.isNotEmpty) {
      lines.add(currentLine);
    }

    return lines;
  }

  // Fixed-width 4-column row: name | rate | qty | amount
  String publicationRow(String name, String rate, String qty, String amount, {int w = kLineChars}) {
    // Proportions: 14 / 6 / 4 / 8
    final c1 = (w * 14 ~/ 32);
    final c2 = (w * 6 ~/ 32);
    final c3 = (w * 4 ~/ 32);
    final c4 = w - (c1 + c2 + c3);

    String clipPadLeft(String s, int cw) {
      if (cw <= 0) return "";
      final len = runeLen(s);
      if (len == cw) return s;
      if (len < cw) return padLeftRunes(s, cw);
      return takeRunes(s, cw);
    }

    String clipPadRight(String s, int cw) {
      if (cw <= 0) return "";
      final len = runeLen(s);
      if (len == cw) return s;
      if (len < cw) return padRightRunes(s, cw);
      return takeRunes(s, cw);
    }

    final n = clipPadRight(name, c1);
    final r = clipPadLeft(rate, c2);
    final q = clipPadLeft(qty, c3);
    final a = clipPadLeft(amount, c4);
    return "$n$r$q$a";
  }

  void wln(StringBuffer b, [String s = ""]) => b.writeln(s);

  // ---------- Main builder ----------
  String buildBillContent(Map<String, dynamic> billData, {int width = kLineChars}) {
    final w = width;
    final buf = StringBuffer();

    // Extract data from API response
    final data = billData['data'];
    if (data == null) {
      throw Exception('No data in bill response');
    }

    final billNumber = data['ticket_number'] ?? 'N/A';
    final grandTotal = data['grand_total_amount'] ?? 0;
    final currentDate = data['current_date'] ?? '';
    final museumName = data['MuseumName'] ?? '';
    final publicationDetails = data['publicationDetails'] as List<dynamic>? ?? [];

    // English headers (ASCII safe centering)
    final govNameEng = (data['GovernmentNameEnglish'] ?? "GOVERNMENT OF KERALA").toString().trim();
    wln(buf, centerAscii(govNameEng, w));

    final deptEng = (data['DepartmentEnglish'] ?? "Archaeology Department").toString().trim();
    if (deptEng.isNotEmpty) wln(buf, centerAscii(deptEng, w));

    if (museumName.isNotEmpty) {
      final engLines = wrapText(museumName, w);
      for (final line in engLines) {
        wln(buf, centerAscii(line, w));
      }
    }

    wln(buf, dashLine(w));

    // Malayalam headers (rune-aware centering)
    final govMl = (data['GovernmentNameMalayalam'] ?? "").toString().trim();
    if (govMl.isNotEmpty) wln(buf, centerRunes(govMl, w));

    final deptMl = (data['DepartmentNameMalayalam'] ?? "").toString().trim();
    if (deptMl.isNotEmpty) wln(buf, centerRunes(deptMl, w));

    wln(buf, dashLine(w));
    wln(buf, centerAscii("PUBLICATION BILL", w));
    wln(buf, dashLine(w));

    // Bill meta rows
    wln(buf, kv("Bill Number", billNumber, w: w));
    wln(buf, kv("Date", currentDate, w: w));

    wln(buf, dashLine(w));

    // Table header
    wln(buf, publicationRow("Item", "Rate", "Qty", "Amount", w: w));
    wln(buf, dashLine(w));

    // Publication items
    for (var publication in publicationDetails) {
      final pubName = publication['publication_name'] ?? '';
      final _ = publication['publication_name_malayalam'] ?? '';
      final quantity = publication['quantity'] ?? 0;
      final price = publication['price'] ?? '0.00';
      final totalAmount = publication['total_amount'] ?? 0;

      // Print English name
      if (pubName.isNotEmpty) {
        final nameLines = wrapText(pubName, w * 14 ~/ 32); // Name column width
        for (int i = 0; i < nameLines.length; i++) {
          if (i == 0) {
            // First line with rate, qty, amount
            wln(buf, publicationRow(
              nameLines[i],
              "₹$price",
              "$quantity",
              "₹${totalAmount.toStringAsFixed(2)}",
              w: w,
            ));
          } else {
            // Continuation lines (only name)
            wln(buf, nameLines[i]);
          }
        }
      }

      // // Print Malayalam name (if exists)
      // if (pubNameMl.isNotEmpty) {
      //   final mlLines = wrapText(pubNameMl, w * 14 ~/ 32);
      //   for (final line in mlLines) {
      //     wln(buf, line);
      //   }
      // }

      wln(buf); // Blank line between items
    }

    wln(buf, dashLine(w));

    // Grand total
    final totalAmountStr = "₹${grandTotal.toStringAsFixed(2)}";
    wln(buf, kv("Grand Total", totalAmountStr, w: w));

    wln(buf, dashLine(w));
    wln(buf, centerAscii("Thank You!", w));
    wln(buf, centerAscii("Visit Again", w));
    wln(buf);
    return buf.toString();
  }
}