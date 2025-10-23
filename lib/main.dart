import 'package:flutter/material.dart';

// Punto de entrada principal de la aplicación
void main() => runApp(const MyApp());

/// Aplicación principal que demuestra diseño responsive
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Responsive UPeU',
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

/// Página principal con diseño responsive usando MediaQuery, LayoutBuilder, OrientationBuilder
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // MediaQuery: obtiene información del tamaño de pantalla
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('App Responsive UPeU'),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      backgroundColor: Colors.grey.shade50,
      
      // OrientationBuilder: detecta orientación vertical/horizontal
      body: OrientationBuilder(
        builder: (context, orientation) {
          final isPortrait = orientation == Orientation.portrait;

          // LayoutBuilder: obtiene restricciones del contenedor
          return LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                
                // FractionallySizedBox: controla ancho como fracción del padre
                child: FractionallySizedBox(
                  widthFactor: isSmall ? 0.95 : 0.8,
                  child: Column(
                    children: [
                      // Header principal
                      const _Header(),
                      const SizedBox(height: 20),
                      
                      // Cuadritos de información
                      const _InfoCards(),
                      const SizedBox(height: 20),
                      
                      // Contenido principal
                      Card(
                        elevation: 8,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          
                          // Layout cambia según orientación
                          child: isPortrait
                              ? Column(
                                  children: const [
                                    _ImageAndText(),
                                    SizedBox(height: 20),
                                    _ActionButtons(),
                                  ],
                                )
                              : Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    Expanded(flex: 2, child: _ImageAndText()),
                                    SizedBox(width: 20),
                                    Expanded(child: _SidePanel()),
                                  ],
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/// Header que usa MediaQuery para adaptar el tamaño del texto
class _Header extends StatelessWidget {
  const _Header({super.key});

  @override
  Widget build(BuildContext context) {
    // MediaQuery para obtener ancho de pantalla
    final screenWidth = MediaQuery.of(context).size.width;
    final fontSize = screenWidth < 600 ? 22.0 : 28.0;
    
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade600, Colors.purple.shade400],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            'Diseño Responsive Flutter',
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            'Ingeniería de Sistemas - UPeU',
            style: TextStyle(
              fontSize: fontSize * 0.6,
              color: Colors.white.withOpacity(0.9),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// Cuadritos informativos que muestran las técnicas responsive
class _InfoCards extends StatelessWidget {
  const _InfoCards({super.key});

  @override
  Widget build(BuildContext context) {
    // MediaQuery para adaptar el layout de los cuadritos
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmall = screenWidth < 600;
    
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: isSmall ? 2 : 4,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: isSmall ? 1.2 : 1.0,
      children: [
        _buildInfoCard(
          'MediaQuery',
          Icons.phone_android,
          Colors.green,
          'Detecta tamaño de pantalla',
        ),
        _buildInfoCard(
          'LayoutBuilder',
          Icons.view_module,
          Colors.orange,
          'Obtiene restricciones',
        ),
        _buildInfoCard(
          'Orientation',
          Icons.screen_rotation,
          Colors.purple,
          'Detecta orientación',
        ),
        _buildInfoCard(
          'Flexible',
          Icons.fit_screen,
          Colors.teal,
          'Adapta al espacio',
        ),
      ],
    );
  }

  Widget _buildInfoCard(String title, IconData icon, Color color, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey.shade600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// Widget con imagen y texto usando FractionallySizedBox y Flexible
class _ImageAndText extends StatelessWidget {
  const _ImageAndText({super.key});

  @override
  Widget build(BuildContext context) {
    // MediaQuery para adaptar el tamaño
    final screenWidth = MediaQuery.of(context).size.width;
    final imageHeight = screenWidth < 600 ? 120.0 : 160.0;
    
    return Column(
      children: [
        // FractionallySizedBox: controla ancho como fracción del padre
        FractionallySizedBox(
          widthFactor: 1.0,
          child: Container(
            height: imageHeight,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade300, Colors.cyan.shade200],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.devices,
                  size: screenWidth < 600 ? 40 : 50,
                  color: Colors.white,
                ),
                const SizedBox(height: 8),
                Text(
                  'Responsive Design',
                  style: TextStyle(
                    fontSize: screenWidth < 600 ? 16 : 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Flexible: permite que el texto se adapte al espacio disponible
        Flexible(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Text(
              'Esta aplicación demuestra técnicas de diseño responsive en Flutter. '
              'Se adapta automáticamente a diferentes tamaños de pantalla y orientaciones '
              'usando MediaQuery, LayoutBuilder, OrientationBuilder y FractionallySizedBox.',
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontSize: screenWidth < 600 ? 13 : 15,
                color: Colors.grey.shade700,
                height: 1.4,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Botones que se adaptan al tamaño de pantalla
class _ActionButtons extends StatelessWidget {
  const _ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmall = screenWidth < 600;
    
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 12,
      runSpacing: 8,
      children: [
        ElevatedButton.icon(
          onPressed: () {
            _showDeviceInfo(context);
          },
          icon: const Icon(Icons.info_outline),
          label: Text(isSmall ? 'Info' : 'Ver Info'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue.shade600,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(
              horizontal: isSmall ? 16 : 24,
              vertical: 12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
        ),
        OutlinedButton.icon(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('¡Diseño responsive funcionando!'),
                backgroundColor: Colors.green.shade600,
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
          icon: const Icon(Icons.check_circle_outline),
          label: Text(isSmall ? 'Test' : 'Probar'),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.green.shade600,
            side: BorderSide(color: Colors.green.shade600, width: 2),
            padding: EdgeInsets.symmetric(
              horizontal: isSmall ? 16 : 24,
              vertical: 12,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
        ),
      ],
    );
  }

  void _showDeviceInfo(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final orientation = MediaQuery.of(context).orientation;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.phone_android, color: Colors.blue.shade600),
            const SizedBox(width: 8),
            const Text('Info del Dispositivo'),
          ],
        ),
        content: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildInfoRow('Ancho:', '${size.width.toInt()}px'),
              _buildInfoRow('Alto:', '${size.height.toInt()}px'),
              _buildInfoRow('Orientación:', 
                orientation == Orientation.portrait ? 'Vertical' : 'Horizontal'),
              _buildInfoRow('Tipo:', 
                size.width < 600 ? 'Móvil' : size.width < 900 ? 'Tablet' : 'Desktop'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(value, style: TextStyle(color: Colors.grey.shade700)),
        ],
      ),
    );
  }
}

/// Panel lateral atractivo que aparece en modo horizontal
class _SidePanel extends StatelessWidget {
  const _SidePanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.purple.shade50, Colors.blue.shade50],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.purple.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.purple.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.dashboard,
              color: Colors.purple.shade700,
              size: 32,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Panel Lateral',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.purple.shade700,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.purple.shade100),
            ),
            child: const Text(
              'Este panel aparece automáticamente cuando el dispositivo está en orientación horizontal.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('¡Panel lateral activado!'),
                  backgroundColor: Colors.purple.shade600,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            icon: const Icon(Icons.touch_app),
            label: const Text('Activar'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple.shade600,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

