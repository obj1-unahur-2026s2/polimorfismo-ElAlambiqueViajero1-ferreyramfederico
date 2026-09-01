object luke {
    var cantidadDelugaresVisitados = 0
    var recuerdo = paris.recuerdo()
    var vehiculo = alambiqueVeloz
    method cambiarVehiculo(vehiculoNuevo) {vehiculo = vehiculoNuevo}
    method cantidadDeLugaresVisitados() = cantidadDelugaresVisitados
    method viajar(destino) {
        if(self.puedeViajarA(destino)){
        recuerdo = destino.recuerdo()
        cantidadDelugaresVisitados += 1
        vehiculo.sufrirConsecuenciasDeViaje()
        }
    }
    method puedeViajarA(destino) = destino.puedeLlegar()
}

object paris {
    method recuerdo() = "llavero"
    method puedeLlegar(auto) = auto.combustible() >= 10
}

object buenosAires {
    method recuerdo() = self.puebloEligePresidenteBueno()
    method puebloEligePresidenteBueno() = "Mate con Yerba"
    method puebloEligePresidenteMalo() = "Mate sin Yerba" 
    method puedeLlegar(auto) = auto.esRapido()
}

object bagdad {
    var recuerdo = "bidon con petroleo crudo"
    method recuerdo() = recuerdo
    method cambiarRecuerdo(nuevoRecuerdo) {recuerdo = nuevoRecuerdo}
    method puedeLlegar(auto) = true   
}

object lasVegas {
    var ciudadHomenajeada = paris 
    method recuerdo() = ciudadHomenajeada.recuerdo()
    method cambiarCiudadHomenajeada(nuevaCiudad) {ciudadHomenajeada = nuevaCiudad}
    method puedeLlegar(auto) = ciudadHomenajeada.puedeLlegar(auto) 
}

object rio {
    method recuerdo() = "foto en el cristo redentor"
    method puedeLlegar(auto) = auto.combustible() >= 15 and auto.esRapido()   
}

object alambiqueVeloz {
    var combustible = 50
    method combustible() = combustible 
    method sufrirConsecuenciasDeViaje() {combustible -= 10}
    method recargarTanque() {combustible = 50.min(combustible + 50)}
    method esRapido() = true 
}

object superChatarraEspecial {
    var caniones = false
    method combustible() {
        if(caniones){
            return 80
        } else {
            return 50
        }
    }
    method sufrirConsecuenciasDeViaje() {caniones = not caniones}
    method esRapido() = false 
}

object antiguallaBlindada {
    var cantidadDeGangster = 5
    method cambiarCantidadDeGangsters(cantidad) {cantidadDeGangster = 1.max(cantidad)}
    method esRapido() = cantidadDeGangster < 7
    method combustible() = 50
    method sufrirConsecuenciasDeViaje() {}
}
