// PREGUNTA 1: HERENCIA Y POLIMORFISMO CON DRONES

// CLASE BASE (PADRE)
// Esta es la clase principal de la cual van a "heredar" otras clases
class Drone {
  // PROPIEDADES (características que va a tener TODO drone)
  String id;                    // Identificador único del drone
  double capacidadCargaKg;      // Cuántos kilos puede cargar
  int autonomiaMin;             // Cuántos minutos puede volar
  
  // CONSTRUCTOR: cómo crear un drone básico
  // Los paréntesis con "this." es la forma rápida de asignar valores
  Drone(this.id, this.capacidadCargaKg, this.autonomiaMin);
  
  // MÉTODO: una función que pueden usar todos los drones
  void mostrarFicha() {
    // Imprime la información básica en una sola línea
    print("Drone $id | Carga: ${capacidadCargaKg}kg | Autonomía: ${autonomiaMin}min");
  }
}

// CLASE HIJA (SUBCLASE)
// DroneMaritimo "extiende" o "hereda" de Drone
// Significa: "Un DroneMaritimo ES UN Drone, pero con características extras"
class DroneMaritimo extends Drone {
  // PROPIEDAD ADICIONAL: solo los drones marítimos tienen esto
  String resistenciaCorrosion;  // Qué tan resistente es al agua salada
  
  // CONSTRUCTOR: cómo crear un drone marítimo
  // Recibe TODOS los parámetros (los del padre + los propios)
  DroneMaritimo(String id, double capacidadCargaKg, int autonomiaMin, this.resistenciaCorrosion)
      : super(id, capacidadCargaKg, autonomiaMin);
  //    ↑ super() llama al constructor del padre (Drone)
  
  // SOBRESCRIBIR MÉTODO: cambiar el comportamiento heredado
  @override  // Esta anotación dice "estoy reemplazando el método del padre"
  void mostrarFicha() {
    // Misma función que el padre, pero ahora incluye resistencia a corrosión
    print("DroneMaritimo $id | Carga: ${capacidadCargaKg}kg | Autonomía: ${autonomiaMin}min | Resistencia: $resistenciaCorrosion");
  }
}

// FUNCIÓN PRINCIPAL
void main() {
  // CREAR OBJETOS (instanciar las clases)
  
  // Drone normal con sus 3 propiedades básicas
  var drone1 = Drone("D001", 10.5, 60);
  
  // Drone marítimo con las 3 básicas + 1 extra (resistencia)
  var drone2 = DroneMaritimo("DM01", 8.0, 45, "Alta");
  
  // POLIMORFISMO EN ACCIÓN:
  // Aunque ambos son diferentes tipos de objetos,
  // ambos pueden usar mostrarFicha() pero cada uno lo hace a su manera
  
  print("=== FICHA DE DRONES ===");
  drone1.mostrarFicha();    // Usa el método original de Drone
  drone2.mostrarFicha();    // Usa el método sobrescrito de DroneMaritimo
  
  // RESULTADO ESPERADO:
  // Drone D001 | Carga: 10.5kg | Autonomía: 60min
  // DroneMaritimo DM01 | Carga: 8.0kg | Autonomía: 45min | Resistencia: Alta
}