// PREGUNTA 2: CONSTRUCTORES PERSONALIZADOS CON BICICLETAS

// CLASE CON MÚLTIPLES CONSTRUCTORES
class BicicletaSmart {
  // PROPIEDADES: todas las características que puede tener una bici inteligente
  String marca;                 // Ejemplo: "Oxford", "Specialized"
  String modelo;                // Ejemplo: "EcoRide", "Turbo Levo"
  int anio;                     // Año de fabricación
  bool tieneGPS;                // ¿Tiene GPS? T/F
  bool tieneMonitorRitmo;       // ¿Tiene monitor de ritmo cardíaco? T/F
  // CONSTRUCTOR PRINCIPAL (COMPLETO)
  // Este constructor te permite definir TODAS las propiedades manualmente
  BicicletaSmart(this.marca, this.modelo, this.anio, this.tieneGPS, this.tieneMonitorRitmo);
  
  // CONSTRUCTOR CON NOMBRE: "basica"
  // Este es un constructor alternativo con nombre personalizado
  // Automáticamente pone GPS y Monitor en false (bici básica, sin lujos)
  BicicletaSmart.basica(this.marca, this.modelo, this.anio)
      : tieneGPS = false,           // Automáticamente: NO tiene GPS
        tieneMonitorRitmo = false;  // Automáticamente: NO tiene monitor
  //    ↑ Los dos puntos (:) indican "inicializadores"

  // CONSTRUCTOR CON NOMBRE: "premium"
  // Este constructor es para bicis de lujo (con todas las características)
  BicicletaSmart.premium(this.marca, this.modelo, this.anio)
      : tieneGPS = true,            // Automáticamente: SÍ tiene GPS
        tieneMonitorRitmo = true;   // Automáticamente: SÍ tiene monitor

  // MÉTODO PARA MOSTRAR INFORMACIÓN
  void descripcion() {
    // Imprime toda la información de la bicicleta en formato legible
    print("BicicletaSmart $marca $modelo ($anio) | GPS: $tieneGPS | MonitorRitmo: $tieneMonitorRitmo");
  }
}


// FUNCIÓN PRINCIPAL
void main() {
  print("=== TIENDA DE BICICLETAS INTELIGENTES ===\n");
  

  // CREAR INSTANCIAS USANDO CONSTRUCTORES CON NOMBRE
  
  // BICI BÁSICA: usando el constructor .basica()
  // Solo necesitas marca, modelo y año
  // GPS y MonitorRitmo automáticamente serán false
  var biciBasica = BicicletaSmart.basica("Oxford", "EcoRide", 2023);
  
  // BICI PREMIUM: usando el constructor .premium()  
  // Solo necesitas marca, modelo y año
  // GPS y MonitorRitmo automáticamente serán true
  var biciPremium = BicicletaSmart.premium("Specialized", "Turbo Levo", 2024);
  
  // MOSTRAR DETALLES DE AMBAS BICIS
  print("📦 Productos disponibles:");
  print("");
  
  print("💰 MODELO BÁSICO:");
  biciBasica.descripcion();    // Mostrará GPS: false, MonitorRitmo: false
  
  print("");
  
  print("🚀 MODELO PREMIUM:");
  biciPremium.descripcion();   // Mostrará GPS: true, MonitorRitmo: true
  
  // EJEMPLO DE USO DEL CONSTRUCTOR COMPLETO (opcional)
  print("");
  print("🔧 MODELO PERSONALIZADO:");
  // Si quisieras una bici con GPS pero sin monitor, usarías el constructor completo:
  var biciPersonalizada = BicicletaSmart("Trek", "CustomRide", 2024, true, false);
  biciPersonalizada.descripcion();
  
  // RESULTADO ESPERADO:
  // BicicletaSmart Oxford EcoRide (2023) | GPS: false | MonitorRitmo: false
  // BicicletaSmart Specialized Turbo Levo (2024) | GPS: true | MonitorRitmo: true
  // BicicletaSmart Trek CustomRide (2024) | GPS: true | MonitorRitmo: false
}