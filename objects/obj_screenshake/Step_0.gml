/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

//Tremendo a tela
//Alterando a posição X e Y do viewport com base no
// valor de tremor

if tremor > 0.1 {
	var _x = random_range(-tremor, tremor);
	var _y = random_range(-tremor, tremor);
	//Alterando a posição X do viewport
	view_set_xport(view_current, _x);
	view_set_yport(view_current, _y);
}else{
	//Cheguei perto de 0 eu zero 0 valor do tremor
	tremor = 0;
	
	//Garanto que a posição da minha viewport seja zerada
	view_set_xport(view_current, 0);
	view_set_yport(view_current, 0);
}

//Parando de tremer aos poucos
tremor = lerp(tremor, 0, 0.1);