import '../../controllers/ticket_dup_api_call.dart';
import '../../models/ticket_generated_data.dart';

const int kLineChars = 32; // Typical ESC/POS medium font line width

class TicketFormatter {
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
    // Prefer to add extra to the gap between to keep right edge aligned
    return "$left${" " * (gap + extra)}$right";
  }

  String rightAlign(String text, {int w = kLineChars}) {
    // Use rune-aware left padding to align amounts at right margin
    if (runeLen(text) >= w) return takeRunes(text, w);
    return padLeftRunes(text, w);
  }

  // Fixed-width 4-column row: name | rate | qty | amount
  // Right-align numeric columns, rune-aware clipping/padding
  String ticketRow(String name, String rate, String qty, String amount, {int w = kLineChars}) {
    // Proportions tuned for 32: 16 / 6 / 4 / 6
    final c1 = (w * 16 ~/ 32);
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
          // Current line is full, save it and start new line
          lines.add(currentLine);
          currentLine = word;
        }
      }
    }

    // Add the last line if not empty
    if (currentLine.isNotEmpty) {
      lines.add(currentLine);
    }

    return lines;
  }

  // ---------- Main builder ----------
  String buildTicketContent(TicketData t, {int width = kLineChars}) {
    final w = width;
    final buf = StringBuffer();

    // English headers (ASCII safe centering)
    final govNameEng = (t.governmentNameEnglish ?? "GOVERNMENT OF KERALA").trim();
    wln(buf, centerAscii(govNameEng, w));

    final deptEng = (t.departmentNameEnglish ?? "").trim();
    if (deptEng.isNotEmpty) wln(buf, centerAscii(deptEng, w));

    final museumEng = (t.museumNameEnglish ?? "").trim();
    if (museumEng.isNotEmpty) {
      // Wrap long English museum names
      final engLines = wrapText(museumEng, w);
      for (final line in engLines) {
        wln(buf, centerAscii(line, w));
      }
    }

    wln(buf, dashLine(w));

    // Malayalam headers (rune-aware centering)
    final govMl = (t.governmentNameMalayalam ?? "").trim();
    if (govMl.isNotEmpty) wln(buf, centerRunes(govMl, w));

    final deptMl = (t.departmentNameMalayalam ?? "").trim();
    if (deptMl.isNotEmpty) wln(buf, centerRunes(deptMl, w));

    final museumMl = (t.museumNameMalayalam ?? "").trim();
    if (museumMl.isNotEmpty) {
      // Wrap long Malayalam museum names with proper rune handling
      final mlLines = wrapText(museumMl, w);
      for (final line in mlLines) {
        wln(buf, centerRunes(line, w));
      }
    }

    wln(buf, dashLine(w));

    // Ticket meta rows
    wln(buf, kv("Ticket Valid Date", t.currentDate ?? "", w: w));
    wln(buf, kv("Ticket Number", t.ticketNumber ?? "", w: w));
    wln(buf, kv("Ticket Issued On", t.ticketIssuedOn ?? "", w: w));

    wln(buf, dashLine(w));

    // Table header
    wln(buf, ticketRow("Ticket", "Rate", "Qty", "Amount", w: w));
    wln(buf, dashLine(w));

    // Items
    final n = t.ticketTypes?.length ?? 0;
    for (var i = 0; i < n; i++) {
      final name = t.ticketTypes![i];
      final rate = "₹${t.ticketRates![i]}";
      final qty = "${t.ticketQuantity![i]}";
      final amount = "₹${t.ticketTotals![i]}";
      wln(buf, ticketRow(name, rate, qty, amount, w: w));
    }
    wln(buf, dashLine(w));

    // Grand total with proper spacing
    final grandTotalValue = t.grandTotalAmount ?? 0;
    final totalAmountStr = "₹$grandTotalValue";
    final totalLabel = "Grand Total";

    // Create grand total line with proper key-value alignment
    wln(buf, kv(totalLabel, totalAmountStr, w: w));

    wln(buf, dashLine(w));

    return buf.toString();
  }
}

// Controller extension unchanged externally; uses improved formatter
extension TicketControllerFormatter on TicketController {
  String buildTicketContent(TicketData ticketData) {
    final formatter = TicketFormatter();
    return formatter.buildTicketContent(ticketData);
  }
}