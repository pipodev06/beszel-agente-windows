# beszel-agente-windows

Instala el agente de [Beszel](https://github.com/henrygd/beszel) en Windows y Windows Server como tarea programada, sin NSSM, WinGet ni Scoop.

## Instalar o actualizar

En PowerShell como administrador, con los datos que muestra el hub en «Añadir sistema»:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/pipodev06/beszel-agente-windows/main/beszel.ps1))) -Key "CLAVE" -Token "TOKEN" -Url "https://tu-hub"
```

No guardes la clave ni el token en el repositorio.

## Desinstalar

```powershell
Unregister-ScheduledTask beszel-agent -Confirm:$false
Stop-Process -Name beszel-agent -Force
Remove-Item "$env:ProgramFiles\beszel-agent" -Recurse -Force
```
