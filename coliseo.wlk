import gladiadores.*
import armas.*

class Grupo {
    const nombre 
    var cantidadDePeleas = 0

    const miembros = #{}

    method agregar(unGladiador) {
        miembros.add(unGladiador)
    }

    method quitar(unGladiador) {
        miembros.remove(unGladiador)
    }

    method puedeCombatir(unGladiador) {
        unGladiador.vida() > 0
    }

    method puedenCombatir() {
        return  miembros.filter {{g => g.vida() > 0} }
    }

    method campeon() = self.puedenCombatir().max({g => g.poderDeAtaque()})

    method combatirCon(otroGrupo) {
        self.campeon().pelearCon(otroGrupo.campeon())
        self.campeon().pelearCon(otroGrupo.campeon())
        self.campeon().pelearCon(otroGrupo.campeon())
        cantidadDePeleas += 3
    }
}


object coliseo {
    method combatirGrupos(grupo1,grupo2) {
        grupo1.combatirCon(grupo2) 
    }

    method combatirContraCampeon(grupo1,unCampeon) {
        grupo1.miembros().forEach({g => g.pelearCon(unCampeon)})
    }

    method curarGrupo(unGrupo) {
        unGrupo.miembros().forEach({g => g.curar()})
    }

    method curarGladiador(unGladiador) {
        unGladiador.curar()
    }
}