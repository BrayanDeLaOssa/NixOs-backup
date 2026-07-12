# Configuracion de red
{ ... }:

{
  # Nombre del equipo en la red local
  networking.hostName = "nixos";

  # Usar NetworkManager para gestionar conexiones de red
  # Esto permite conectar WiFi, Ethernet, VPN, etc. desde la interfaz grafica
  networking.networkmanager.enable = true;

  # Si necesitas soporte WiFi sin NetworkManager, descomenta esta linea:
  # networking.wireless.enable = true;

  # Configuracion de proxy (descomenta si usas proxy en tu red)
  # networking.proxy.default = "http://usuario:password@proxy:puerto/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,dominio.interno";
}
