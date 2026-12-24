<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="imagenes/banner-oscuro.svg">
  <img src="imagenes/banner.svg" alt="Agente de Beszel: instala el agente de Beszel en Windows como tarea programada, sin NSSM" width="100%">
</picture>

![PowerShell](https://img.shields.io/badge/PowerShell-script-4F7F78?style=flat-square&labelColor=2D3235)
![Windows y Windows Server](https://img.shields.io/badge/Windows-64%20bits-4F7F78?style=flat-square&labelColor=2D3235)
![Licencia MIT](https://img.shields.io/badge/licencia-MIT-4F7F78?style=flat-square&labelColor=2D3235)

[Requisitos](#requisitos) · [Instalación](#instalación) · [Uso](#uso) · [Seguridad](#seguridad)

</div>

Instala el agente de [Beszel](https://github.com/henrygd/beszel) en Windows y Windows Server como tarea programada, sin NSSM, WinGet ni Scoop.

## Requisitos

- Windows o Windows Server de 64 bits (x64).
- PowerShell como administrador.
- La clave, el token y la URL que muestra el hub de Beszel en «Añadir sistema».

## Instalación

El mismo comando instala o actualiza el agente:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/pipodev06/beszel-agente-windows/main/beszel.ps1))) -Key "CLAVE" -Token "TOKEN" -Url "https://tu-hub"
```

El script baja la última versión del agente desde el repositorio oficial de Beszel, la instala en `%ProgramFiles%\beszel-agent` y crea la tarea `beszel-agent`, que se inicia con el equipo.

## Uso

El registro queda en `%ProgramFiles%\beszel-agent\agente.log`. Para desinstalar, en PowerShell como administrador:

```powershell
Unregister-ScheduledTask beszel-agent -Confirm:$false
Stop-Process -Name beszel-agent -Force
Remove-Item "$env:ProgramFiles\beszel-agent" -Recurse -Force
```

## Seguridad

- **Permisos:** solo SYSTEM y los administradores pueden leer la carpeta del agente, donde se guardan la clave y el token.
- **Cuenta:** la tarea se ejecuta como SYSTEM.

> [!WARNING]
> No guardes la clave ni el token en un repositorio.

## Licencia

[MIT](LICENSE). Beszel es un proyecto independiente, con su propia licencia.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="imagenes/pie-oscuro.svg">
  <img src="imagenes/pie.svg" alt="Hecho por pipodev" width="100%">
</picture>
