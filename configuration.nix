# Archivo principal de configuracion de NixOS
# Este archivo importa todos los modulos desde la carpeta modules/
# y define la configuracion base del sistema.
# Para mas informacion ejecuta 'man configuration.nix' o 'nixos-help'.
{ config, pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix      # Configuracion auto-generada del hardware

      # Modulos personalizados (carpeta modules/)
      ./modules/boot.nix                # Bootloader y kernel
      ./modules/networking.nix          # Red y conexion a internet
      ./modules/locale.nix              # Idioma, zona horaria y teclado
      ./modules/desktop.nix             # Escritorio GNOME y display manager
      ./modules/audio.nix               # Sonido con PipeWire
      ./modules/users.nix               # Usuarios y paquetes personales
      ./modules/programs.nix            # Programas y servicios del sistema

    ];

  # Este archivo queda como punto de entrada central.
  # Si necesitas agregar algo nuevo, puedes:
  #   1. Crear un modulo nuevo en modules/mi-modulo.nix
  #   2. Agregarlo arriba en la lista de imports
  #   3. O agregarlo directamente aqui si es algo pequeno
}
