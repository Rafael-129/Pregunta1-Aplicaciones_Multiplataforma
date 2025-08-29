// PREGUNTA 3: CLASES ABSTRACTAS Y POLIMORFISMO - BONIFICACIONES

// CLASE ABSTRACTA (PLANTILLA)
// Una clase abstracta es como un "molde" que NO se puede usar directamente
// Solo sirve para que otras clases la hereden y la completen

abstract class Trabajador {
  // PROPIEDADES: características comunes de TODOS los trabajadores
  String nombre;                // Nombre del empleado
  double salarioMensual;        // Sueldo base mensual
  
  // CONSTRUCTOR: cómo crear un trabajador (pero esta clase no se puede instanciar directamente)
  Trabajador(this.nombre, this.salarioMensual);
  

  // MÉTODO ABSTRACTO (SIN IMPLEMENTACIÓN)
  // Este método DEBE ser implementado por las clases hijas
  // Es como decir: "Todos los trabajadores deben poder calcular su bonificación,
  // pero cada tipo lo hará de manera diferente"
  double calcularBonificacion(); // ← No tiene cuerpo {}, solo la firma
  

  // MÉTODO CONCRETO (CON IMPLEMENTACIÓN)
  // Este método SÍ tiene implementación y lo pueden usar todas las clases hijas
  void mostrarDatos() {
    print('👤 Nombre: $nombre');
    print('💰 Salario mensual: \$${salarioMensual.toStringAsFixed(2)}');
    print('🎁 Bonificación: \$${calcularBonificacion().toStringAsFixed(2)}');
    // Aquí llama al método abstracto, pero cada clase hija usará su propia versión
    print('💸 Total a recibir: \$${(salarioMensual + calcularBonificacion()).toStringAsFixed(2)}');
    print('─' * 50);
  }
}

// CLASE HIJA 1: ADMINISTRADOR DE SISTEMAS
// Esta clase hereda de Trabajador y DEBE implementar calcularBonificacion()
class AdministradorSistemas extends Trabajador {
  // CONSTRUCTOR: llama al constructor del padre con super()
  AdministradorSistemas(String nombre, double salarioMensual) 
      : super(nombre, salarioMensual);
  //    ↑ super() pasa los parámetros al constructor de Trabajador
  

  // IMPLEMENTACIÓN DEL MÉTODO ABSTRACTO

  @override  // Indica que estamos completando el método abstracto del padre
  double calcularBonificacion() {
    // Los administradores de sistemas reciben 18% de bonificación
    return salarioMensual * 0.18;  // 18% del salario base
  }
}

// CLASE HIJA 2: TÉCNICO DE SOPORTE
// También hereda de Trabajador y debe implementar calcularBonificacion()
class TecnicoSoporte extends Trabajador {
  // CONSTRUCTOR: igual que AdministradorSistemas
  TecnicoSoporte(String nombre, double salarioMensual) 
      : super(nombre, salarioMensual);
  

  // IMPLEMENTACIÓN DEL MÉTODO ABSTRACTO (DIFERENTE)

  @override  // Misma firma, pero diferente cálculo
  double calcularBonificacion() {
    // Los técnicos de soporte reciben 10% de bonificación
    return salarioMensual * 0.10;  // 10% del salario base
  }
}

// FUNCIÓN PRINCIPAL
void main() {
  print('🏢 CENTRO DE DATOS - SISTEMA DE BONIFICACIONES\n');
  
  // POLIMORFISMO: UNA LISTA DE DIFERENTES TIPOS
  // Aunque son objetos de diferentes clases (AdministradorSistemas y TecnicoSoporte),
  // todos se pueden tratar como "Trabajador" porque heredan de esa clase abstracta
  List<Trabajador> trabajadores = [
    // Creamos diferentes tipos de trabajadores
    AdministradorSistemas('Ana García', 3000.00),     // Bonificación: 18%
    TecnicoSoporte('Carlos López', 2500.00),          // Bonificación: 10%
    AdministradorSistemas('María Rodriguez', 3200.00), // Bonificación: 18%
    TecnicoSoporte('Juan Pérez', 2800.00),            // Bonificación: 10%
  ];
  
  print('📋 REPORTE DE EMPLEADOS:\n');
  
  // ITERACIÓN CON POLIMORFISMO
  // El polimorfismo permite que cada objeto use su propia versión de calcularBonificacion()
  // sin que nosotros sepamos específicamente qué tipo de trabajador es
  for (Trabajador trabajador in trabajadores) {
    // trabajador.mostrarDatos() internamente llama a calcularBonificacion()
    // Cada objeto usará su propia implementación:
    // - AdministradorSistemas → salario * 0.18
    // - TecnicoSoporte → salario * 0.10
    trabajador.mostrarDatos();  // ← POLIMORFISMO EN ACCIÓN
  }
  
  // CÁLCULO TOTAL DE BONIFICACIONES
  double totalBonificaciones = 0;
  double totalSalarios = 0;
  
  // Otra demostración de polimorfismo: calculamos totales
  for (Trabajador trabajador in trabajadores) {
    totalBonificaciones += trabajador.calcularBonificacion(); // ← Cada uno usa su fórmula
    totalSalarios += trabajador.salarioMensual;
  }
  
  print('📊 RESUMEN FINANCIERO:');
  print('💼 Total salarios base: \$${totalSalarios.toStringAsFixed(2)}');
  print('🎁 Total bonificaciones: \$${totalBonificaciones.toStringAsFixed(2)}');
  print('💸 Total a pagar: \$${(totalSalarios + totalBonificaciones).toStringAsFixed(2)}');
  
  // RESULTADO ESPERADO:
  // Ana García (Admin): $3000 + $540 (18%) = $3540
  // Carlos López (Técnico): $2500 + $250 (10%) = $2750
  // María Rodriguez (Admin): $3200 + $576 (18%) = $3776
  // Juan Pérez (Técnico): $2800 + $280 (10%) = $3080
  // Total bonificaciones: $1646
}