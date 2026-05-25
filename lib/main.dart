import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Ejercicios Stateful",
      home: const MenuTestEjercicios(),
    );
  }
}

// ============================================================================
// MENÚ - Navegación entre ejercicios
// ============================================================================

class MenuTestEjercicios extends StatelessWidget {
  const MenuTestEjercicios({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ejercicios Stateful"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            elevation: 4,
            child: ListTile(
              leading: const Icon(Icons.edit, size: 40, color: Colors.deepPurple),
              title: const Text("Ejercicio 5", style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text("Formulario de Registro"),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TestEjercicioCinco()),
                );
              },
            ),
          ),
          Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            elevation: 4,
            child: ListTile(
              leading: const Icon(Icons.check_circle_outline, size: 40, color: Colors.deepPurple),
              title: const Text("Ejercicio 6", style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text("Confirmación de Asistencia"),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TestEjercicioSeis()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// EJERCICIO 5: Formulario sencillo
// ============================================================================

class TestEjercicioCinco extends StatefulWidget {
  const TestEjercicioCinco({super.key});

  @override
  State<TestEjercicioCinco> createState() => _TestEjercicioCincoState();
}

class _TestEjercicioCincoState extends State<TestEjercicioCinco> {
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController programaController = TextEditingController();
  final TextEditingController ciudadController = TextEditingController();
  
  String mensaje = "";
  bool formularioEnviado = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Formulario de Registro"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                Icons.person_add,
                size: 80,
                color: Colors.blue,
              ),
              const SizedBox(height: 30),
              Text(
                "Completa tu información",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                ),
              ),
              const SizedBox(height: 30),
              TextField(
                controller: nombreController,
                decoration: InputDecoration(
                  labelText: "Nombre",
                  hintText: "Ingresa tu nombre",
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.blue, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: programaController,
                decoration: InputDecoration(
                  labelText: "Programa",
                  hintText: "Ejemplo: ADSO",
                  prefixIcon: const Icon(Icons.school),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.blue, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: ciudadController,
                decoration: InputDecoration(
                  labelText: "Ciudad",
                  hintText: "Ejemplo: Facatativá",
                  prefixIcon: const Icon(Icons.location_city),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.blue, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (nombreController.text.isEmpty ||
                        programaController.text.isEmpty ||
                        ciudadController.text.isEmpty) {
                      mensaje = "Por favor completa todos los campos";
                      formularioEnviado = false;
                    } else {
                      mensaje =
                          "Hola, ${nombreController.text}. Estudias ${programaController.text} y vives en ${ciudadController.text}.";
                      formularioEnviado = true;
                    }
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Enviar",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              const SizedBox(height: 30),
              if (mensaje.isNotEmpty)
                Card(
                  elevation: 4,
                  color: formularioEnviado ? Colors.green[100] : Colors.orange[100],
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Icon(
                          formularioEnviado ? Icons.check_circle : Icons.warning,
                          size: 50,
                          color: formularioEnviado ? Colors.green : Colors.orange,
                        ),
                        const SizedBox(height: 15),
                        Text(
                          mensaje,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[800],
                            height: 1.6,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    nombreController.dispose();
    programaController.dispose();
    ciudadController.dispose();
    super.dispose();
  }
}

// ============================================================================
// EJERCICIO 6: Confirmación de Asistencia
// ============================================================================

class TestEjercicioSeis extends StatefulWidget {
  const TestEjercicioSeis({super.key});

  @override
  State<TestEjercicioSeis> createState() => _TestEjercicioSeisState();
}

class _TestEjercicioSeisState extends State<TestEjercicioSeis> {
  bool asistenciaConfirmada = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Confirmación de Asistencia"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(20),
                child: Icon(
                  Icons.check_circle_outline,
                  size: 80,
                  color: Colors.green[700],
                ),
              ),
              const SizedBox(height: 30),
              Text(
                "Control de Asistencia",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.green[900],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Confirma tu asistencia para hoy",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 40),
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: CheckboxListTile(
                  value: asistenciaConfirmada,
                  onChanged: (bool? value) {
                    setState(() {
                      asistenciaConfirmada = value ?? false;
                    });
                  },
                  title: const Text(
                    "Marcar asistencia",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: const Text("Confirma tu presencia en la sesión"),
                  activeColor: Colors.green,
                  checkColor: Colors.white,
                  contentPadding: const EdgeInsets.all(20),
                ),
              ),
              const SizedBox(height: 40),
              if (asistenciaConfirmada)
                Card(
                  color: Colors.green[100],
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Icon(
                          Icons.verified,
                          size: 60,
                          color: Colors.green[700],
                        ),
                        const SizedBox(height: 15),
                        Text(
                          "Asistencia confirmada",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.green[900],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Tu asistencia ha sido registrada correctamente.",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )
              else
                Card(
                  color: Colors.orange[100],
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Icon(
                          Icons.pending_actions,
                          size: 60,
                          color: Colors.orange[700],
                        ),
                        const SizedBox(height: 15),
                        Text(
                          "Asistencia pendiente",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange[900],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Marca la casilla anterior para confirmar tu asistencia.",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.blue, width: 1),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info, color: Colors.blue[700]),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Text(
                        "Estado actual: ${asistenciaConfirmada ? "Confirmada" : "Pendiente"}",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.blue[900],
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
