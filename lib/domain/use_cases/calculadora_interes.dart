// PATRÓN STRATEGY: Define una familia de algoritmos para calcular el interés
abstract class EstrategiaInteres {
  double calcularValorTotal(double montoOriginal, double tasaInteres);
}

class InteresSimple implements EstrategiaInteres {
  @override
  double calcularValorTotal(double montoOriginal, double tasaInteres) {
    return montoOriginal + (montoOriginal * (tasaInteres / 100));
  }
}