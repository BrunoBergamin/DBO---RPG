<?php

function dbo_character_profile_storage_key() {
	return 910020;
}

function dbo_get_default_character_profile_id() {
	return 1;
}

function dbo_character_profiles() {
	return array(
		1 => array(
			'id' => 1,
			'name' => 'Marcial da Terra',
			'description' => 'Base equilibrada para herois humanos e saiyajins. Este perfil sera o slot que depois recebera a sprite final 45 graus.',
			'male_outfit' => array('id' => 2, 'head' => 78, 'body' => 68, 'legs' => 58, 'feet' => 76),
			'female_outfit' => array('id' => 2, 'head' => 78, 'body' => 68, 'legs' => 58, 'feet' => 76),
		),
		2 => array(
			'id' => 2,
			'name' => 'Invasor Carmesim',
			'description' => 'Silhueta agressiva para perfis ofensivos. Ideal para virar sprite premium ou forma especial depois.',
			'male_outfit' => array('id' => 2, 'head' => 94, 'body' => 114, 'legs' => 76, 'feet' => 95),
			'female_outfit' => array('id' => 2, 'head' => 94, 'body' => 114, 'legs' => 76, 'feet' => 95),
		),
		3 => array(
			'id' => 3,
			'name' => 'Elite Real',
			'description' => 'Perfil mais nobre e limpo, bom para linhagens como Vegeta, Trunks e elites de planeta.',
			'male_outfit' => array('id' => 2, 'head' => 76, 'body' => 57, 'legs' => 114, 'feet' => 79),
			'female_outfit' => array('id' => 2, 'head' => 76, 'body' => 57, 'legs' => 114, 'feet' => 79),
		),
		4 => array(
			'id' => 4,
			'name' => 'Eremita Mistico',
			'description' => 'Leitura mais focada em ki, treinamento e sabedoria. Bom encaixe para Namek e linhas espirituais.',
			'male_outfit' => array('id' => 2, 'head' => 66, 'body' => 60, 'legs' => 86, 'feet' => 63),
			'female_outfit' => array('id' => 2, 'head' => 66, 'body' => 60, 'legs' => 86, 'feet' => 63),
		),
		5 => array(
			'id' => 5,
			'name' => 'Patrulheiro Sombrio',
			'description' => 'Base agil para movimentacao e future systems como fly, dash avancado e missao dimensional.',
			'male_outfit' => array('id' => 2, 'head' => 114, 'body' => 12, 'legs' => 95, 'feet' => 114),
			'female_outfit' => array('id' => 2, 'head' => 114, 'body' => 12, 'legs' => 95, 'feet' => 114),
		),
	);
}

function dbo_get_character_profile($profileId) {
	$profiles = dbo_character_profiles();
	$profileId = (int)$profileId;
	return isset($profiles[$profileId]) ? $profiles[$profileId] : false;
}

function dbo_get_character_profile_outfit($profileId, $sex) {
	$profile = dbo_get_character_profile($profileId);
	if ($profile === false) {
		return false;
	}

	if ((int)$sex === 1 && isset($profile['male_outfit'])) {
		return $profile['male_outfit'];
	}

	if (isset($profile['female_outfit'])) {
		return $profile['female_outfit'];
	}

	return false;
}