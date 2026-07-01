# 📋 Gestión de Proyectos

Aplicación móvil desarrollada con **Flutter** y **Supabase** para la administración de proyectos y tareas.

## 📱 Descripción

Gestión de Proyectos es una aplicación móvil que permite crear, visualizar y administrar proyectos, así como gestionar las tareas asociadas a cada uno. El sistema utiliza **Supabase** como base de datos en la nube y **Flutter** para ofrecer una experiencia multiplataforma.

---

## ✨ Características

- 📁 Crear proyectos
- 📋 Visualizar proyectos registrados
- 🗑️ Eliminar proyectos
- 👁️ Ver información detallada del proyecto
- ✅ Crear tareas para cada proyecto
- 📌 Visualizar tareas
- 🗑️ Eliminar tareas
- ☁️ Integración con Supabase
- 🎨 Interfaz moderna con Material Design 3

---

## 🛠 Tecnologías utilizadas

- Flutter
- Dart
- Supabase
- PostgreSQL
- Material Design 3

---

## 📂 Estructura del proyecto

```
lib/
│
├── config/
│   └── supabase_config.dart
│
├── models/
│   ├── proyecto.dart
│   ├── tarea.dart
│   └── usuario.dart
│
├── screens/
│   ├── home_page.dart
│   ├── agregar_proyecto_page.dart
│   ├── detalle_proyecto_page.dart
│   └── agregar_tarea_page.dart
│
├── services/
│   └── supabase_service.dart
│
├── widgets/
│   ├── proyecto_card.dart
│   └── tarea_card.dart
│
├── utils/
│   └── app_theme.dart
│
└── main.dart
```

---

## 🗄 Base de datos

El proyecto utiliza Supabase con las siguientes tablas:

### 📁 proyectos

- id
- nombre
- descripcion
- responsable
- prioridad
- estado
- fecha_inicio
- fecha_fin

### ✅ tareas

- id
- proyecto_id
- titulo
- descripcion
- estado
- fecha_limite

---

## 🚀 Instalación

Clonar el repositorio:

```bash
git clone https://github.com/tonyb5305/gestion_proyectos.git
```

Entrar a la carpeta del proyecto:

```bash
cd gestion_proyectos
```

Instalar dependencias:

```bash
flutter pub get
```

Ejecutar la aplicación:

```bash
flutter run
```

---

## ⚙️ Configuración

Crear el archivo:

```
lib/config/supabase_config.dart
```

Con la configuración del proyecto de Supabase:

```dart
class SupabaseConfig {
  static const String url = "TU_SUPABASE_URL";
  static const String publishableKey = "TU_SUPABASE_PUBLISHABLE_KEY";
}
```

---

## 👨‍💻 Autor

**Luis Antonio Bustamante Gómez**

- GitHub: https://github.com/tonyb5305

Proyecto desarrollado como práctica académica para el programa **Análisis y Desarrollo de Software (ADSO)** del **Servicio Nacional de Aprendizaje (SENA)**.

---

## 📄 Licencia

Este proyecto fue desarrollado con fines académicos y de aprendizaje.