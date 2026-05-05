import repartidores.*

object puenteBrooklyn {
    method puedePasar(unRepartidor) {
        return unRepartidor.getPesoTotal() < 1000
    }
}

object matrix {
    method puedePasar(unRepartidor) {
        return unRepartidor.puedeLlamar()
    }
}
