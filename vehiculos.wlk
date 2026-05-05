object bici {
    method getPeso() {
        return 5
    }
}

object camion {
    var cantAcoplados = 1

    method cambiarAcoplados(unValor) {
        cantAcoplados = unValor
    }
    method getPeso() {
        return cantAcoplados * 500
    }
}