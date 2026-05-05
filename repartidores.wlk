import vehiculos.*

object roberto {
    var vehiculo = bici
    var peso = 90
    
    method getPesoTotal() {
        return peso + vehiculo.getPeso()
    }

    method cambiarPeso(unValor) {
        peso = unValor
    }
    method puedeLlarmar() {
        return false
    }
    method cambiarVehiculo(unVehiculo) {
        vehiculo = unVehiculo
    }
}

object chuckNorris {
    method getPesoTotal() {
        return 80
    }
    method puedeLlamar() {
        return true
    }
}

object neo {
    var tieneSaldo = true
    
    method getPesoTotal() {
        return 0
    }
    method puedeLlamar() {
        return tieneSaldo
    }
    method realizarLlamada() {
        tieneSaldo = false
    }
    method cargarCredito() {
        tieneSaldo = true
    }
}