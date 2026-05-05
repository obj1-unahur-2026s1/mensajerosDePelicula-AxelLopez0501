import destinos.*

object paquete {
    var estaPago = false
    var destino = matrix
    
    method realizarPago() {
        estaPago = true
    }
    method cambiarDestino(unDestino) {
        destino = unDestino
    }
    method puedeSerEntregadoPor(unRepartidor) {
        return destino.puedePasar(unRepartidor) && estaPago
    }
}

object paquetito {
    var destino = matrix

    method cambiarDestino(unDestino) {
        destino = unDestino
    }
    method puedeSerEntregadoPor(unRepartidor) {
        return destino.puedePasar(unRepartidor) && self.estaPago()
    }
    method estaPago() {
        return true
    }
}

object paquetonViajero {
    var montoPendiente = 100
    var destino = matrix
    method realizarPago(unMonto) {
        montoPendiente = unMonto.min(100)
    }
    method estaPago() {
        return montoPendiente == 0
    }
    method cambiarDestino(unDestino) {
        destino = unDestino
    }
    method puedeSerEntregadoPor(unRepartidor) {
        return destino.puedePasar(unRepartidor) && self.estaPago()
    }
}

