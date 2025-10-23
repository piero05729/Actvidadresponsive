# App Responsive Flutter - UPeU

## Descripción
Aplicación Flutter que demuestra técnicas de diseño responsive básicas para adaptarse a diferentes tamaños de pantalla y orientaciones.

## Técnicas Implementadas

### 1. MediaQuery
- Detecta el tamaño de pantalla
- Adapta texto y elementos según el ancho disponible

### 2. LayoutBuilder  
- Obtiene restricciones del contenedor padre
- Permite layout adaptativo

### 3. OrientationBuilder
- Detecta orientación vertical/horizontal
- Cambia layout automáticamente

### 4. FractionallySizedBox
- Controla ancho como fracción del contenedor padre
- 95% en móvil, 80% en pantallas grandes

### 5. Flexible
- Permite que widgets se adapten al espacio disponible
- Evita overflow de texto

## Estructura

```
lib/
└── main.dart    # Código principal con comentarios
```

## Widgets Principales
- **HomePage**: Layout principal responsive
- **_Header**: Título que adapta tamaño de fuente
- **_ImageAndText**: Imagen y texto con FractionallySizedBox y Flexible
- **_ActionButtons**: Botones simples
- **_SidePanel**: Panel que aparece solo en horizontal

## Cómo usar
1. `flutter pub get`
2. `flutter run`

## Características
- ✅ Adaptación móvil/tablet/desktop
- ✅ Layout vertical/horizontal automático  
- ✅ Texto escalable
- ✅ Comentarios explicativos
- ✅ Interfaz simple y funcional

---
**Curso**: Desarrollo de Aplicaciones Móviles - UPeU