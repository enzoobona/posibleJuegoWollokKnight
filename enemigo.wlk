import wollok.game.*
import controladorJugador.*

object enemigo {
    const x = 3
    const y = 5

    var property vida = 100
    var ir = true

    method getVida() = vida
    method setVida(v){
        vida = v
    }

    var property position = game.at(x, y)

    method image() = "enemigo.png"

    method cambiarDireccion(){
        const xfinal = x+5
        if(position.x() == x){
            ir = true
        } else if(position.x() == xfinal){
            ir = false
        }

        if(ir){
            position = position.right(1)
        } else {
            position = position.left(1)
        }
    }

    method position() = position

    method atacar(atacado) {
        const v = atacado.getVida()
        atacado.setVida(v-10) 
    }

    
}