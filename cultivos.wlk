import wollok.game.*
import personaje.*
class Maiz {
	var property position = game.at(1,1)
	var property image = "corn_baby.png"
	method crecer(){
		image = "corn_adult.png"
	}
}
class Tomaco{
	var property position = game.at(2,1)
	var property image = "tomaco_baby.png"
	method crecer(){
		image = "tomaco.png"
	}
}

class Trigo{
	var property position = game.at(3,1)
	var property image = "wheat_0.png"
	var evolucion = 0
	method crecer(){
		image = "wheat_"+evolucion.toString()+".png"
		evolucion += 1
		if(evolucion = 4){
			evolucion = 0
		}
	}
}