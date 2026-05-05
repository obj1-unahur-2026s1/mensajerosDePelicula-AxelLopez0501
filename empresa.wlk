import repartidores.*
import paquete.*
import vehiculos.*
import destinos.*

object empresa {
    const empleados = []
    const paquetesPendientes = []
    var facturacion = 0

    method contratar(unRepartidor) {
        empleados.add(unRepartidor)
    }
    method despedir(unRepartidor) {
        if(empleados.size() > 0){
            empleados.remove(unRepartidor)
        }
    }
    method despedirTodos() {
        empleados.clear()
    }
    method esGrande() {
        return empleados.size() > 2
    }
    method puedeSerEntregadorPorPrimero(paquete) {
        return paquete.puedeSerEntregado(empleados.first())
    }
    method pesoUltimoRepartidor() {
        return empleados.last().getPesoTotal()
    }
    method getTamaño() {
        return empleados.size()
    }
    method puedeSerEntregado(unPaquete) {
        return empleados.any({c => unPaquete.puedeSerEntregadoPor(c)})
    }
    method todosLosQuePuedenEntregar(unPaquete){
        return empleados.filter({c => unPaquete.puedeSerEntregadoPor(c)})
    }
    method tieneSobrepeso() {
        const pesos = empleados.map({c => c.getPesoTotal()})
        var pesoTotal = 0
        pesos.forEach({c => pesoTotal += c})
        return pesoTotal / empleados.size() > 500
    }
    method enviarPaquete(unPaquete) {
        if(empleados.puedeSerEntregado(unPaquete)){
            facturacion += unPaquete.getPrecio()
        }
        else {
            paquetesPendientes.add(unPaquete)
        }
    }
    method getFacturacion() {
        return facturacion
    }
    method enviarTodos(conjPaquetes) {
        conjPaquetes.forEach({c => c.enviarPaquete()})
    }
    method enviarPendienteMasCaro(){
        const masCaro = paquetesPendientes.max({c => c.getPrecio()})
        if(self.puedeSerEntregado(masCaro)){
            self.enviarPaquete(masCaro)
            paquetesPendientes.remove(masCaro)
        }
    }
}