<div align="center">

# 📝 Formularios Flutter: Ofertas de empleo

**App en Flutter con login, formulario de oferta de empleo y pantalla de detalle, centrada en la validación y la navegación.**

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)

</div>

---

## 📋 Descripción

Ejercicio de la asignatura *Desarrollo de Interfaces* (2º DAM), inspirado en un portal de empleo. El usuario inicia sesión, rellena una oferta de trabajo y ve el resumen en una pantalla de detalle.

## 📱 Pantallas

```mermaid
flowchart LR
    L[🔐 Login] -->|datos válidos| F[📝 Formulario de oferta]
    F -->|al menos una tecnología| D[📄 Detalle de la oferta]
```

| Pantalla | Archivo | Qué hace |
|---|---|---|
| **Login** | `lib/login_screen.dart` | `Form` con validación de usuario y contraseña, y aviso con `SnackBar` |
| **Formulario** | `lib/job_form_screen.dart` | Puesto (`TextFormField`), trabajo remoto (`SwitchListTile`), experiencia en Android, iOS o Flutter (`CheckboxListTile`) y rango de salario (`RangeSlider`) |
| **Detalle** | `lib/detail_screen.dart` | Muestra los datos recibidos de la pantalla anterior |

## 🧩 Conceptos que practica

- Formularios con `GlobalKey<FormState>` y validadores
- Validación personalizada: obliga a marcar al menos una tecnología
- Navegación entre pantallas con `Navigator.push`, pasando datos

## ▶️ Cómo ejecutarlo

```bash
git clone https://github.com/Jtorfau172/formularios_flutter.git
cd formularios_flutter
flutter pub get
flutter run
```

---

<div align="center">

Hecho por **[José Alberto Toro](https://github.com/Jtorfau172)** · 2º DAM

</div>
