# colorblind-terminal

Temas de GNOME Terminal adaptados para daltonismo, basados en la [paleta de Wong](https://www.nature.com/articles/nmeth.1618) — diseñada específicamente para personas con **deuteranomalía / deuteranopía** (daltonismo rojo-verde).

Reemplaza el rojo/verde por azul/naranja en la paleta del terminal, los colores de `ls` y el resaltado de `zsh-syntax-highlighting`.

> **Este proyecto está construido y probado para [Zsh](https://www.zsh.org/) + [Oh My Zsh](https://ohmyz.sh/).** Ver [Otros shells](#otros-shells) para instrucciones con Bash y Fish.

---

## Temas disponibles

| Comando | Fondo | Descripción |
|---------|-------|-------------|
| `theme default` | sistema | Colores estándar de GNOME Terminal (Tango Dark) |
| `theme cb-dark` | `#1C1C1C` | Apto para daltonismo, fondo oscuro |
| `theme cb-light` | `#FAFAFA` | Apto para daltonismo, fondo claro |

---

## Requisitos

- Ubuntu / cualquier distro Linux con GNOME
- [GNOME Terminal](https://help.gnome.org/users/gnome-terminal/stable/)
- [Zsh](https://www.zsh.org/) + [Oh My Zsh](https://ohmyz.sh/)
- Plugin [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)
- `dconf-cli` — instalar con:
  ```bash
  sudo apt install dconf-cli
  ```

---

## Instalación (Zsh + Oh My Zsh)

```bash
git clone https://github.com/YOUR_USERNAME/colorblind-terminal.git
cd colorblind-terminal
chmod +x install.sh
./install.sh
```

Luego recargá el shell:

```bash
source ~/.zshrc
```

El instalador va a:
1. Verificar todas las dependencias
2. Hacer un backup de tu `.zshrc` actual
3. Copiar `colorblind-terminal.zsh` a `~/.colorblind-terminal.zsh`
4. Agregar la función `theme` a tu `.zshrc`
5. Activar `cb-dark` por defecto cada vez que abrís una nueva terminal

---

## Uso

```bash
theme cb-dark    # Fondo oscuro, apto para daltonismo
theme cb-light   # Fondo claro, apto para daltonismo
theme default    # Restaurar los colores estándar de GNOME Terminal
```

El comando tiene **autocompletado con Tab** — escribí `theme ` y presioná `Tab` para ver todas las opciones.

---

## Qué cambia en cada tema

Cada tema ajusta tres cosas al mismo tiempo:

- **Paleta de GNOME Terminal** — los 16 colores ANSI usados por todas las apps de terminal
- **LS_COLORS** — colores de archivos/directorios en la salida de `ls`
- **zsh-syntax-highlighting** — colores al escribir comandos

### Mapeo de colores (cb-dark / cb-light)

| Rol | Estándar | Temas CB |
|-----|----------|----------|
| Comando válido | verde | **azul** |
| Comando no encontrado | rojo | **naranja** |
| String | amarillo | naranja |
| Directorio | azul | azul intenso |
| Ejecutable | verde | **naranja** |
| Symlink | cyan | cyan |

---

## Otros shells

La función `theme` y los cambios de paleta en GNOME Terminal (via `dconf`) son independientes del shell. Sin embargo, algunas partes requieren adaptación manual:

### Bash

La sintaxis de la función `theme()` es compatible con Bash. Para usarlo:

1. Copiar el archivo manualmente:
   ```bash
   cp colorblind-terminal.zsh ~/.colorblind-terminal.sh
   ```

2. Agregar a tu `~/.bashrc`:
   ```bash
   source ~/.colorblind-terminal.sh
   theme cb-dark
   ```

3. Reemplazar el bloque de autocompletado al final del archivo — `compdef` es exclusivo de Zsh. Usar esto en su lugar:
   ```bash
   complete -W "default cb-dark cb-light" theme
   ```

4. Los estilos de `zsh-syntax-highlighting` (`ZSH_HIGHLIGHT_STYLES`) no van a aplicar en Bash ya que es un plugin exclusivo de Zsh. La paleta de GNOME Terminal y `LS_COLORS` sí van a funcionar normalmente.

### Fish

Fish usa una sintaxis y modelo de configuración completamente diferente. Para adaptar este proyecto a Fish:

- Definir la función `theme` en `~/.config/fish/functions/theme.fish`
- Reemplazar `export LS_COLORS=...` con `set -x LS_COLORS ...`
- Reemplazar `typeset -A ZSH_HIGHLIGHT_STYLES` con la configuración de resaltado propia de Fish en `~/.config/fish/config.fish`
- Los comandos `dconf` para la paleta de GNOME Terminal funcionan sin cambios

---

## Desinstalar

```bash
chmod +x uninstall.sh
./uninstall.sh
source ~/.zshrc
```

---

## ¿Por qué la paleta de Wong?

La [paleta de Wong (2011)](https://www.nature.com/articles/nmeth.1618) fue diseñada específicamente para ser distinguible por personas con los tipos más comunes de daltonismo. Evita los pares rojo/verde y usa combinaciones de alto contraste en azul/naranja.

---

## Compatibilidad

Probado en:
- Ubuntu 22.04 / 24.04
- GNOME Terminal 3.x
- Zsh + Oh My Zsh + Powerlevel10k
