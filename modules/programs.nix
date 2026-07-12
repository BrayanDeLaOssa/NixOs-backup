# Configuracion de programas y servicios del sistema
{ pkgs, ... }:

{
  # habilitar programas predeterminado
  # programs.firefox.enable = true;
   services.flatpak.enable = true;
    
  # programs.steam.enable = true;   
  



  
  # Permitir paquetes no libres (codecs, drivers propietarios, etc.)
  nixpkgs.config.allowUnfree = true;
  #steam uwu 
programs.steam = {
  enable = true;
  remotePlay.openFirewall = true;
  dedicatedServer.openFirewall = true;
  };


# bash configurations 
programs.bash = {
  enable = true;
  enableCompletion = true;
};


environment.shellAliases = {
  # Navegación y utilidades
  clean       = "clear";
  cdnix       = "cd /etc/nixos/modules";

  # Edición de archivos (NixOS / Flake)
  cconfignix  = "sudo nano /etc/nixos/configuration.nix";
  edflake     = "sudo nano /etc/nixos/flake.nix";
  edboot      = "sudo nano /etc/nixos/modules/boot.nix";
  edhardware  = "sudo nano /etc/nixos/modules/hardware.nix";
  ednetwork   = "sudo nano /etc/nixos/modules/networking.nix";
  edsystem    = "sudo nano /etc/nixos/modules/system.nix";
  edusers     = "sudo nano /etc/nixos/modules/users.nix";
  eduser      = "sudo nano /etc/nixos/modules/users.nix";

  # Visualización de archivos
  shownix      = "sudo cat /etc/nixos/configuration.nix";
  showflake    = "sudo cat /etc/nixos/flake.nix";
  showboot     = "sudo cat /etc/nixos/modules/boot.nix";
  showhardware = "sudo cat /etc/nixos/modules/hardware.nix";
  shownetwork  = "sudo cat /etc/nixos/modules/networking.nix";
  showsystem   = "sudo cat /etc/nixos/modules/system.nix";

  # Gestión del sistema NixOS
  nixgen      = "nixos-rebuild list-generations";
  nixrebuild  = "sudo nixos-rebuild switch --upgrade";
  nixclean    = "sudo nix-env --profile /nix/var/nix/profiles/system --delete-generations +5 && sudo nix-store --gc && sudo nixos-rebuild switch --flake /etc/nixos#finix";
};

  # Habilitar servicio de impresion (CUPS)
  services.printing.enable = true;

  # Paquetes del sistema (disponibles para todos los usuarios)
  environment.systemPackages = with pkgs; [
  
    # vim       # Editor de texto (descomentar si lo necesitas)
    # wget      # Ya esta en paquetes del usuario brayan
  ];

  # ---- Servicios opcionales (descomentar si los necesitas) ----

  # SSH remoto (para conectarte desde otro equipo)
  # services.openssh.enable = true;

  # Firewall: abrir puertos especificos
  # networking.firewall.allowedTCPPorts = [ 22 80 443 ];
  # networking.firewall.allowedUDPPorts = [ ];

  # Deshabilitar firewall completamente (NO recomendado por seguridad)
  # networking.firewall.enable = false;

  # Version del sistema NixOS
  # IMPORTANTE: No cambies esto a menos que sepas lo que haces
  # Se recomienda dejarlo en la version de tu primera instalacion
  system.stateVersion = "26.05";
}
