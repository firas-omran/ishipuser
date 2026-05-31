class MemosColorResp {
  final String name;
  final String color;
  final String lightColor;
  final String icons;

  MemosColorResp({
    required this.name,
    required this.color,
    required this.lightColor,
    required this.icons,
  });

  // تحويل JSON إلى كائن ThemeColor
  factory MemosColorResp.fromJson(Map<String, dynamic> json) {
    return MemosColorResp(
      name: json['name'] as String,
      color: json['color'] as String,
      lightColor: json['light_color'] as String,
      icons: json['icons'] as String,
    );
  }

  // تحويل الكائن إلى JSON (اختياري إذا كنت تحتاج إلى إرسال البيانات)
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'color': color,
      'light_color': lightColor,
      'icons': icons,
    };
  }
}
