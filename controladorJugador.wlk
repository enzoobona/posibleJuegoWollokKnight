import wollok.game.*


object jugador {
    var property position = game.center()
    var property direccion = "wollokKnightDown"
    var property vida = 100

    method vida() = vida
    method direccion() = direccion
    method position() = position
    method cambiarDireccion(cambio) {
        direccion = cambio
    }
    method image() = direccion + ".png"
    
        
}

object colisionAtaque {

    method position() {
        if (jugador.direccion() == "wollokKnightUp") {
            return jugador.position().up(4)
        } else if (jugador.direccion() == "wollokKnightDown") {
            return jugador.position().down(4)
        } else if (jugador.direccion() == "wollokKnightLeft") {
            return jugador.position().left(4)
        } else {
            return jugador.position().right(4)
        }
    }

}