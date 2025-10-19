import wollok.game.*
import cultivos.*
object personaje {
	var property position = game.center()
	const property image = "fplayer.png"
	var property inventario = #{} 
	var totalOro = 0
	method regar (){
		if(self.hayPlanta()){
			self.obtenerPlantaActual().crecer()
		} else {
			game.say(self, "no hay planta")
		}
	}
	method validarSiHayPlanta(){
		if(self.hayPlanta()){
			self.error("ya hay una planta")
		}
	}
	method hayPlanta() {
	  return !game.colliders(self).isEmpty()
	}
	method obtenerPlantaActual(){
		if (self.hayPlanta()){
			return game.uniqueCollider(self)
		} else return null
	}
	method plantar(planta){
		self.validarSiHayPlanta()
		game.addVisual(planta)
	}
	method plantarMaiz(){
		if(!self.hayPlanta()){
			game.addVisual(new Maiz(position = self.position()))
		} else {
			game.say(self, "ya hay una planta")
		}
	}
	method plantarTrigo(){
		if(!self.hayPlanta()){

			game.addVisual(new Trigo(position = self.position()))
		} else {
			game.say(self, "ya hay una planta")
		}
	}
	method cosechar(){
		if(self.hayPlanta() && self.plantaEstaLista()){
			inventario.add(self.obtenerPlantaActual())
			game.removeVisual(self.obtenerPlantaActual())
		} else {
			game.say(self, "no hay planta o no está lista")
		}
	}
	method plantaEstaLista(){
		return self.obtenerPlantaActual().aptoCosecha()
	}
}
 