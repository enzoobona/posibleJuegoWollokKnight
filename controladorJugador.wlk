import wollok.game.*


object jugador {
    var property position = game.origin()
    var property direccion = "wollokKnightAbajo"
    var property vida = 100

    method getVida() = vida
    method setVida(v) {
        vida = v
    }

    method direccion() = direccion
    method position() = position
    method cambiarDireccion(cambio) {
        direccion = cambio
    }
    method image() = direccion + ".png"
    
        
}

object colisionAtaque {

    method position() {
        if (jugador.direccion() == "wollokKnightArriba") {
            return jugador.position().up(1)
        } else if (jugador.direccion() == "wollokKnightAbajo") {
            return jugador.position().down(1)
        } else if (jugador.direccion() == "wollokKnightIzquierda") {
            return jugador.position().left(1)
        } else {
            return jugador.position().right(1)
        }
    }

    method atacar(atacado) {
        const vida = atacado.getVida()
        atacado.setVida(vida-10) 
    }
}