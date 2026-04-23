# SHIFT

> **Gestor de identidades Git para macOS.** Switch entre perfiles de GitHub en un clic — sin tocar la terminal.

<kbd>![macOS](https://img.shields.io/badge/macOS-Sonoma-999999?style=flat-square&logo=apple)
![Swift](https://img.shields.io/badge/Swift-5.9-FA7343?style=flat-square&logo=swift)
![SwiftUI](https://img.shields.io/badge/SwiftUI-4.0-007AFF?style=flat-square&logo=apple)
![Xcode](https://img.shields.io/badge/Xcode-15-147EFB?style=flat-square&logo=x-code)
![Git](https://img.shields.io/badge/Git-2.40-F05032?style=flat-square&logo=git)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)

---

## El problema

¿Usás la misma máquina para proyectos personales y de trabajo? ¿Oied que tu commit aparece como `anonymous` en GitHub porque olvidaste cambiar el email?

Gestionar múltiples identidades Git manualmente es un dolor de cabeza:

- Editar `~/.gitconfig` cada vez que switches entre proyectos
- Scripts bash que rompen cuando cambiás de rama
- Errores embarrassantes en el historial de commits

## La solución

**SHIFT** vive en tu barra de menú y te deja:

- :heavy_plus_sign: Agregar perfiles con nombre + email
- :arrow_down: Activar cualquiera en un solo click
- :white_check_mark: Verificar qué identidad está activa
- :wastebasket: Eliminar perfiles que ya no necesitás

---

## Características

| Icon | Función |
| ---- | ------- |
| :art: | Interfaz SwiftUI moderna y minimalista |
| :zap: | Cambio instantáneo via `git config --global` |
| :eyes: | Estado visible en todo momento |
| :outbox_tray: | Persistencia local con Codable + FileManager |
| :floppy_disk: | Sin dependencias externas — 100% nativo |

---

## Instalación

### Requisitos

- macOS 13.0+ (Ventura o superior)
- Xcode 15+
- [XcodeGen](https://github.com/yonaskolb/xcodegen) instalado

### Pasos

```bash
# 1. Clonar el repositorio
git clone https://github.com/tu-usuario/SHIFT.git
cd SHIFT

# 2. Generar el proyecto Xcode
xcodegen generate

# 3. Abrir en Xcode y ejecutar
open SHIFT.xcodeproj
```

O compilá desde la terminal:

```bash
xcodebuild -project SHIFT.xcodeproj -scheme SHIFT -configuration Debug build
```

---

## Uso

1. **Iniciá la app** — SHIFT aparece en la barra de menú (☝️)
2. **Agregá tu primer perfil** — Click en el botón `+`
3. **Completá los campos:**
   - Nombre del perfil (ej: "Trabajo", "Personal")
   - Nombre en Git (tu nombre real)
   - Email de Git (debe coincidir con tu cuenta de GitHub)
4. **Switch cuando necesites** — Click en cualquier perfil para activarlo
5. **Verificá** — El estado en la barra inferior muestra la identidad activa

---

## Estructura del proyecto

```
SHIFT/
├── Sources/
│   ├── App/
│   │   └── SHIFTApp.swift          ← Punto de entrada
│   ├── Models/
│   │   └── GitHubProfile.swift     ← Modelo de datos
│   ├── Services/
│   │   ├── GitConfigService.swift ← Wrapper para git config
│   │   └── ProfileStore.swift     ← Persistencia local
│   └── Views/
│       ├── ContentView.swift       ← Vista principal
│       └── AddProfileView.swift     ← Formulario de alta
├── project.yml                      ← Config de XcodeGen
└── README.md
```

---

## Arquitectura

Siguiendo el patrón **MVVM simplificado** con una estructura limpia:

```
┌─────────────┐     ┌──────────────────┐
│    Views     │ ←── │  ProfileStore     │
│  (SwiftUI)   │     │  (ObservableObj)  │
└─────────────┘     └────────┬─────────┘
                             │
                    ┌────────▼─────────┐
                    │ GitConfigService  │
                    │  (git config)     │
                    └──────────────────┘
```

- **Views**: Componentes reactivos con SwiftUI
- **ProfileStore**: Estado global + persistencia en JSON local
- **GitConfigService**: Fachada sobre `git config --global`

---

## Licencia

MIT © 2024 — Libre para usar, modificar y distribuir.

---

## Contributing

1. Forkeá el repo
2. Creá una rama (`git checkout -b feature/nueva-funcion`)
3. Commiteá (`git commit -am 'Agregar nueva función'`)
4. Pushiá (`git push origin feature/nueva-funcion`)
5. Abrí un Pull Request

Ideas para contribuir:
- Soporte para perfiles específicos de repos (`.gitconfig` por repo)
- Atajos de teclado para switch rápido
- Tema oscuro
- Import/export de perfiles