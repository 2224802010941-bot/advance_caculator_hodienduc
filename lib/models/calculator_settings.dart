class CalculatorSettings {
  bool isDarkTheme;
  bool isDegree;
  int decimalPrecision;
  bool hapticFeedback;

  CalculatorSettings({
    this.isDarkTheme = true,
    this.isDegree = true,
    this.decimalPrecision = 2,
    this.hapticFeedback = true,
  });
}