function screenShake(potencia){
	
	if instance_exists(obj_screenshake){
		with(obj_screenshake){
		
			if potencia > tremor{
				tremor = potencia;
			}
		
		}
	}
	
}