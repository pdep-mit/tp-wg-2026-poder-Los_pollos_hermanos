import wollok.game.*
import personajes.*
import dialogos.*

// para los diálogos default
class Objetivo {
  method descripcion()
  method permiteJugar() = true

  method interactuarConPortero() { dialogo.decir(portero, "Bienvenido a la facultad", "sonido/portero-6.mp3") }
  method interactuarConTecnico() { dialogo.decir(tecnico, "Hasta que no me consigas la llave, no puedo hacer nada", "sonido/tecnico-5.mp3") }
  method interactuarConAscensor() { dialogo.mostrar(wachington, "Soy de sistemas, no de mecánica...") }
  method interactuarConPapel(papel) { dialogo.mostrar(wachington, "Que gente sucia tira la basura en cualquier lado") }
  method interactuarConTacho() { dialogo.mostrar(wachington, "Un tacho común y corriente") }
  
  // para las puertas
  method salasPermitidas() = []
  method mensajeBloqueo() = "Todavía no puedo ir para ahí"
  // la sala avisa a donde se entro (ver Sala.recibir)
  method alEntrarAlAula() {}
  method alEntrarAlLabo() {}

  method pasarPor(puerta) {
    const sala = puerta.destino()
    if (self.salasPermitidas().contains(sala)) {
      puerta.pasar()
      sala.recibir(self)
    } else {
      dialogo.mostrar(wachington, self.mensajeBloqueo())
    }
  }

  method interactuarConHanz() { dialogo.decir(hanz, "¿Ya cursaste operativos? La que te espera…", "sonido/hanz-3.mp3") }
  method interactuarConTaragui() { dialogo.mostrar(wachington, "No encuentro una forma de que esto me sea util") }

  method interactuarConMatos() { dialogo.decir(matos, "¿Sabías que algunos de los personajes de este juego son reales?", "sonido/matos-1.mp3")}
  method interactuarConAgus() { dialogo.decir(agusSilla, "¡El TP de hoy es una papa!", "sonido/agus-1.mp3") }
  method interactuarConDenise() { dialogo.decir(deniseSilla, "¡El TP de hoy es super estresante!", "sonido/denise-3.mp3") }
  method interactuarConJulian() { dialogo.decir(julianSilla, "¡¿Había TP hoy?!", "sonido/julian-3.mp3") }
  method interactuarConMate() { dialogo.mostrar(wachington, "¿Un mate? ¿Para qué lo quiero?") }
  method interactuarConLaptop() { dialogo.mostrar(wachington, "...") }

  method interactuarConRasta() { dialogo.decir(rasta, "¿Te parece llegar a esta hora?", "sonido/rasta-1.mp3")}
  method interactuarConMati() { dialogo.decir(mati, "¿Sabes hacer mate al menos?", "sonido/mati-6.mp3") }
  method interactuarConPcLabo() { dialogo.mostrar(wachington, "Si el Rasta no me habilita el TP, no voy a poder hacerlo…") }

  method interactuarConBedelia() { dialogo.mostrar(bedelia, "...") }

  method interactuarConKiosquera() { dialogo.decir(kiosquera, "Noo, eso no lo vendemos, hijo", "sonido/kiosquera-1.mp3") }
  method interactuarConFacu() { dialogo.decir(facu, "Si necesitas ayuda con tu mate… ¡Pedile a Hanz!", "sonido/audio-facu-1.mp3") }
  method interactuarConYerba() { dialogo.mostrar(wachington, "Es de Facu, debería pedir permiso primero…") }
}