import wollok.game.*

object enemigo {
    const x = 0.randomUpTo(game.width() - 2).truncate(0)
    const y = 0.randomUpTo(game.height() - 4).truncate(0) 

    var property position = game.at(x, y)

    method image() = "enemigo.png"

    method position() = position

    //falta hacer que se mueva :(
    method cambiarPosicion(){
        var dir = 0
        const xfinal = x+10

        if(self.position().x() == x){
            dir = 0
        } else if(self.position().x() == xfinal){
            dir = 1
        } else if(dir == 0){
            position = position.right(1)
        } else if(dir == 1){
            position = position.left(1)
        }
    }

    
}