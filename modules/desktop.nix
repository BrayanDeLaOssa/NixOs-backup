# Configuracion del escritorio grafico (GNOME)
{ ... }:

{
  # Habilitar el sistema de ventanas X11
  services.xserver.enable = true;

  # Gestor de pantalla GDM (pantalla de inicio de sesion)
  services.xserver.displayManager.gdm.enable = true;

  # Escritorio GNOME (entorno grafico completo)
  services.xserver.desktopManager.gnome.enable = true;

  # Distribucion del teclado en X11 (para la interfaz grafica)
  services.xserver.xkb = {
    layout = "es";   # Teclado espanol
    variant = "";    # Sin variante especifica
  };
}
