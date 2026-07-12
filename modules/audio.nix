# Configuracion de audio con PipeWire
{ ... }:

{
  # Deshabilitar PulseAudio antiguo (usamos PipeWire en su lugar)
  services.pulseaudio.enable = false;

  # Habilitar RTKit para mejorar el rendimiento de audio en tiempo real
  security.rtkit.enable = true;

  # PipeWire: servidor de audio moderno que reemplaza a PulseAudio y JACK
  services.pipewire = {
    enable = true;
    alsa.enable = true;           # Soporte para ALSA (aplicaciones basicas)
    alsa.support32Bit = true;     # Soporte de 32 bits para compatibilidad
    pulse.enable = true;          # Soporte para aplicaciones que usan PulseAudio

    # Si necesitas aplicaciones JACK (produccion musical profesional), descomenta:
    # jack.enable = true;
  };
}
