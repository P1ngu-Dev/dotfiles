# Perfil de oficina: Ubuntu/X11

El perfil instala solo herramientas de usuario. No instala ni modifica Hyprland,
Caelestia, servicios systemd, firewall, gestores de inicio o configuraciones del
escritorio.

Ejecutalo desde un clon actualizado del repositorio:

```bash
bash install/office.sh
```

Instala con `apt` las herramientas disponibles y aplica mediante Stow: btop,
Fastfetch, Git, htop, Kitty, Neovim, tmux, Yazi y Zsh. Los archivos existentes
que entren en conflicto se mueven a `~/.config-backup/office-<fecha>` antes de
aplicar nada.

En Ubuntu, los binarios `batcat` y `fdfind` se exponen como `bat` y `fd` en
`~/.local/bin`. La configuración de Kitty usa un tema local y no fuerza
Wayland, por lo que funciona bajo X11 y Wayland.

La configuración de Git no incluye identidad ni credenciales. Configuralas en
el equipo correspondiente:

```bash
git config --global user.name "Tu nombre"
git config --global user.email "tu@email"
```

Yazi requiere una versión reciente para sus plugins. Si la versión de los
repositorios de Ubuntu no los soporta, el resto del perfil sigue funcionando;
instalá Yazi desde su distribución oficial o deshabilitá sus plugins.
