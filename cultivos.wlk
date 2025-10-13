import wollok.game.*
import personaje.*

class Maiz {
	var property position = personaje.position()
	var property image = "corn_baby.png"
	var property aptoCosecha = false
	method crecer(){
		image = "corn_adult.png"
		aptoCosecha = true
	}
}
class Tomaco{
	var property position = personaje.position()
	var property image = "tomaco_baby.png"
	var property aptoCosecha = false
	method crecer(){
		image = "tomaco.png"
		aptoCosecha = true
	}
}

class Trigo{
	var property position = personaje.position()
	var property image = "wheat_0.png"
	var property aptoCosecha = false
	var evolucion = 0
	method crecer(){
		image = "wheat_"+evolucion.toString()+".png"
		evolucion += 1
		self.reiniciarCiclo()
		self.verificarMadurez()
	}
	method reiniciarCiclo(){
		if(evolucion == 4){
			evolucion = 0
		}
	}
	method verificarMadurez(){
		if(evolucion>=2){
			aptoCosecha = true
		}
	}
}  