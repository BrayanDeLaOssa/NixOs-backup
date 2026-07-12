# Configuracion del bootloader y kernel
{ pkgs, ... }:

{
  # Usar systemd-boot como gestor de arranque (mas rapido que GRUB)
  boot.loader.systemd-boot.enable = true;

  # Permitir modificar variables EFI (necesario para algunas funciones)
  boot.loader.efi.canTouchEfiVariables = true;

  # Usar el kernel mas reciente disponible
  # Si tienes problemas de estabilidad, cambia a pkgs.linuxPackages
  boot.kernelPackages = pkgs.linuxPackages_latest;
}
