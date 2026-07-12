# Configuracion de usuarios y paquetes personales
{ pkgs, ... }:

{
  # Definir la cuenta de usuario
  users.users."brayan" = {
    isNormalUser = true;                    # Es un usuario normal (no del sistema)
    description = "brayan";                 # Descripcion del usuario
    extraGroups = [ 
      "networkmanager"  # Puede usar NetworkManager (cambiar red)
      "wheel"           # Puede usar sudo (permisos de administrador)
    ];
    
    # Paquetes instalados solo para este usuario
    packages = with pkgs; [
      kitty         
      curl           
      wget          
      wine          
      git            
      unrar-free     
      unzip          
      brave          
      fastfetch      
      opencode       
      neovim
      vscode
      gnome-tweaks
      gnome-extension-manager
      kdePackages.okular
      bazaar
      discord
      fzf 
      bash-completion
      ranger
      eza
      bat
      python3
    ];
  };


#fuentes customs 
    fonts.fontconfig.enable = true;

  fonts.packages = with pkgs; [
    nerd-fonts.caskaydia-cove
    nerd-fonts.fira-code
    nerd-fonts.jetbrains-mono
    nerd-fonts.iosevka
    noto-fonts
    noto-fonts-color-emoji
    noto-fonts-cjk-sans
  ];

  fonts.fontconfig.defaultFonts = {
    emoji = [ "Noto Color Emoji" ];
  };





}
