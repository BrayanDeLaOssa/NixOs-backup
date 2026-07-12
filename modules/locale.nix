# Configuracion de idioma, zona horaria y localizacion
{ ... }:

{
  # Zona horaria de Colombia
  time.timeZone = "America/Bogota";

  # Idioma principal del sistema (interfaz, mensajes, etc.)
  i18n.defaultLocale = "es_MX.UTF-8";

  # Configuracion de locale para diferentes categorias
  # Usamos es_CO (Colombia) para formatos de dinero, fecha, etc.
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "es_CO.UTF-8";       # Formato de direcciones
    LC_IDENTIFICATION = "es_CO.UTF-8"; # Identificacion del sistema
    LC_MEASUREMENT = "es_CO.UTF-8";   # Unidades de medida
    LC_MONETARY = "es_CO.UTF-8";      # Formato de dinero (pesos colombianos)
    LC_NAME = "es_CO.UTF-8";          # Formato de nombres
    LC_NUMERIC = "es_CO.UTF-8";       # Formato de numeros
    LC_PAPER = "es_CO.UTF-8";         # Tamanio de papel (A4)
    LC_TELEPHONE = "es_CO.UTF-8";     # Formato de telefonos
    LC_TIME = "es_CO.UTF-8";          # Formato de fecha y hora
  };

  # Teclado en consola (modo texto, antes de iniciar el escritorio)
  console.keyMap = "es";
}
