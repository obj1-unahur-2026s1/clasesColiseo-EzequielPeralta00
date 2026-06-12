import coliseo.*
import armas.*

class Gladiador {
    var vida = 100 

    method vida() = vida

    method atacar(unGladiador) {
        const daño = self.poderDeAtaque() - unGladiador.defensa() 
        unGladiador.perderVida(daño)
    }

    method perderVida(cant) {
        vida -= cant
    }

    method pelearCon(unGladiador) {
        self.atacar(unGladiador)
        unGladiador.atacar(self)
    }

 
    method destreza()
    method defensa()
    method poderDeAtaque()
    method crearGrupoCon(otroGladiador)

    method curar() {
       vida = 100
    }
}

class Mirmillones inherits Gladiador {
    var property fuerza 
    var arma 
    var armadura 
    
    method destreza() = 15

    method cambiarArmadura(nuevaArmadura) {
        armadura = nuevaArmadura
    }   

    method cambiarArma(unArma) {
        arma = unArma
    }

    override method defensa() = armadura.defensa(self) + self.destreza()

    override method poderDeAtaque() = fuerza + arma.ataque()


    override method crearGrupoCon(otroGladiador){
        return new Grupo(nombre = "mirmillolandia", miembros = #{self, otroGladiador})
    }
}


class Dimachaerus inherits Gladiador {
    const armas 
    var destreza

    method fuerza() = 10

    method agregar(unArma) {
        armas.add(unArma)
    }

    method quitar(unArma) {
        armas.remove(unArma)
    }

    override method atacar(unGladiador) {
        super(unGladiador)
        destreza += 1
    }
  
    override method poderDeAtaque() = self.fuerza() + armas.sum({a => a.ataque()})
    override method defensa() = destreza / 2

    override method crearGrupoCon(otroGladiador){
        return 
        new Grupo(  nombre="D-" + (self.poderDeAtaque() + otroGladiador.poderDeAtaque().toString()),
        miembros = #{self, otroGladiador})
      
    }
}