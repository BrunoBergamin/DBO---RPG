<?php require_once 'engine/init.php';
protect_page();
include 'layout/overall/header.php';

$characterProfiles = dbo_character_profiles();
$defaultProfileId = dbo_get_default_character_profile_id();
if (!isset($_POST['selected_profile']) || (int)$_POST['selected_profile'] <= 0) {
	$_POST['selected_profile'] = $defaultProfileId;
}

if (empty($_POST) === false) {
	// $_POST['']
	$required_fields = array('name', 'selected_town');
	foreach($_POST as $key=>$value) {
		if (empty($value) && in_array($key, $required_fields) === true) {
			$errors[] = 'You need to fill in all fields.';
			break 1;
		}
	}

	// check errors (= user exist, pass long enough
	if (empty($errors) === true) {
		if (!Token::isValid($_POST['token'])) {
			$errors[] = 'Token is invalid.';
		}
		$_POST['name'] = validate_name($_POST['name']);
		if ($_POST['name'] === false) {
			$errors[] = 'Your name can not contain more than 2 words.';
		} else {
			if (user_character_exist($_POST['name']) !== false) {
				$errors[] = 'Sorry, that character name already exist.';
			}
			if (!preg_match("/^[a-zA-Z ]+$/", $_POST['name'])) {
				$errors[] = 'Your name may only contain a-z, A-Z and spaces.';
			}
			if (strlen($_POST['name']) < $config['minL'] || strlen($_POST['name']) > $config['maxL']) {
				$errors[] = 'Your character name must be between ' . $config['minL'] . ' - ' . $config['maxL'] . ' characters long.';
			}
			// name restriction
			$resname = explode(" ", $_POST['name']);
			$username = $_POST['name'];
			foreach($resname as $res) {
				if(in_array(strtolower($res), $config['invalidNameTags'])) {
						$errors[] = 'Your username contains a restricted word.';
				}
				if(strlen($res) == 1) {
					$errors[] = 'Too short words in your name.';
				}
			}
			if(in_array(strtolower($username), $config['creatureNameTags'])) {
				$errors[] = 'Your username contains a creature name.';
			}
			// Validate vocation id
			if (!in_array((int)$_POST['selected_vocation'], $config['available_vocations'])) {
				$errors[] = 'Permission Denied. Wrong vocation.';
			}
			// Validate town id
			if (!in_array((int)$_POST['selected_town'], $config['available_towns'])) {
				$errors[] = 'Permission Denied. Wrong town.';
			}
			// Validate gender id
			if (!in_array((int)$_POST['selected_gender'], array(0, 1))) {
				$errors[] = 'Permission Denied. Wrong gender.';
			}
			if (vocation_id_to_name($_POST['selected_vocation']) === false) {
				$errors[] = 'Failed to recognize that vocation, does it exist?';
			}
			if (town_id_to_name($_POST['selected_town']) === false) {
				$errors[] = 'Failed to recognize that town, does it exist?';
			}
			if (gender_exist($_POST['selected_gender']) === false) {
				$errors[] = 'Failed to recognize that gender, does it exist?';
			}
			if (dbo_get_character_profile((int)$_POST['selected_profile']) === false) {
				$errors[] = 'Permission Denied. Wrong character base.';
			}
			// Char count
			$char_count = user_character_list_count($session_user_id);
			if ($char_count >= $config['max_characters'] && !is_admin($user_data)) {
				$errors[] = 'Your account is not allowed to have more than '. $config['max_characters'] .' characters.';
			}
			if (validate_ip(getIP()) === false && $config['validate_IP'] === true) {
				$errors[] = 'Failed to recognize your IP address. (Not a valid IPv4 address).';
			}
		}
	}
}
?>

<h1><center><b style="color: blue">Criar Personagem</b></center></h1>
<?php
if (isset($_GET['success']) && empty($_GET['success'])) {
	echo 'Parabéns! Seu personagem foi criado. Vejo você no jogo!';
} else {
	if (empty($_POST) === false && empty($errors) === true) {
		if ($config['log_ip']) {
			znote_visitor_insert_detailed_data(2);
		}
		//Register
		$character_data = array(
			'name'		=>	format_character_name($_POST['name']),
			'account_id'=>	$session_user_id,
			'vocation'	=>	$_POST['selected_vocation'],
			'town_id'	=>	$_POST['selected_town'],
			'sex'		=>	$_POST['selected_gender'],
			'profile_id' => (int)$_POST['selected_profile'],
			'lastip'	=>	getIPLong(),
			'created'	=>	time()
		);

		user_create_character($character_data);
		header('Location: createcharacter.php?success');
		exit();
		//End register

	} else if (empty($errors) === false){
		echo '<font color="red"><b>';
		echo output_errors($errors);
		echo '</b></font>';
	}
	?>
	<form action="" method="post">
		<ul>
				<!-- Nome -->
				<br><center><h4><b>Nome do Personagem:</b></h4>
				
				<input type="text" name="name" class="input-field centered-select"></center><br>

				<!-- Genero -->
				<center><h4><b>Gênero:</b></h4>
				
				<select name="selected_gender" class="input-field centered-select">
				<option value="1">Homem</option>
				<option value="0">Mulher</option>
				<option value="0">Prefiro não dizer</option>
				
				</select></center><br>
				
				<center>
					<h4><b>Vocação:</b></h4>
					<select id="selected-vocation" class="input-field centered-select" name="selected_vocation">
						<option value="none">Escolha a vocação</option>
						<?php foreach ($config['available_vocations'] as $id) { ?>
							<option value="<?php echo $id; ?>" data-image="images/vocations/<?php echo strtolower(vocation_id_to_name($id)); ?>.png">
								<?php echo vocation_id_to_name($id); ?>
							</option>
						<?php } ?>
					</select>
				</center>
				<br>
				<div id="selected-vocation-image-container" style="text-align: center;">
					<img id="selected-vocation-image" src="" alt="Selecione uma Vocação" class="vocation-image" style="width: 280px; height: 250px; display: inline-block;" draggable="false">
				</div>
				<br>
				<center>
					<h4><b>Base do Personagem:</b></h4>
					<select id="selected-profile" class="input-field centered-select" name="selected_profile">
						<?php foreach ($characterProfiles as $profileId => $profile) { ?>
							<option value="<?php echo $profileId; ?>" data-description="<?php echo htmlspecialchars($profile['description'], ENT_QUOTES, 'UTF-8'); ?>" <?php echo ((int)$_POST['selected_profile'] === (int)$profileId ? 'selected' : ''); ?>>
								<?php echo $profile['name']; ?>
							</option>
						<?php } ?>
					</select>
				</center>
				<br>
				<div style="max-width: 540px; margin: 0 auto; padding: 14px 18px; border-radius: 14px; background: rgba(7, 20, 39, 0.78); border: 1px solid rgba(102, 163, 255, 0.22); box-shadow: 0 18px 40px rgba(0, 0, 0, 0.24); text-align: center;">
					<div style="font-size: 12px; letter-spacing: 0.08em; text-transform: uppercase; color: #86b9ff; margin-bottom: 6px;">Fundação para Sprite Unica</div>
					<div id="selected-profile-description" style="font-size: 14px; color: #f0f5ff; line-height: 1.6;"></div>
					<div style="margin-top: 8px; font-size: 12px; color: #8ea4c5;">Esta escolha ja define o perfil-base do personagem. Quando as sprites 45 graus e 9 frames forem fechadas, esse mesmo slot passa a apontar para o asset final.</div>
				</div>
				<br>
				<br>
			<script>
				function changedVocation(selectElement) {
					var selectedImage = selectElement.options[selectElement.selectedIndex].getAttribute("data-image");
					if (selectedImage) {
						document.getElementById("selected-vocation-image").src = selectedImage;
					} else {
						document.getElementById("selected-vocation-image").src = ""; // Remova a imagem caso não haja uma associada
					}
				}

				function changedProfile(selectElement) {
					var selectedOption = selectElement.options[selectElement.selectedIndex];
					var description = selectedOption ? selectedOption.getAttribute('data-description') : '';
					document.getElementById('selected-profile-description').textContent = description || 'Escolha uma base para o personagem.';
				}

				document.addEventListener("DOMContentLoaded", function() {
					var selectElement = document.getElementById("selected-vocation");
					var profileElement = document.getElementById('selected-profile');
					changedVocation(selectElement);
					changedProfile(profileElement);
					
					selectElement.addEventListener("change", function() {
						changedVocation(this);
					});
					profileElement.addEventListener('change', function() {
						changedProfile(this);
					});
				});
			</script>
			<?php
			$available_towns = $config['available_towns'];
			if (count($available_towns) > 1):
				?>
				<li>
					<!-- Available towns to select from when creating character -->
					Cidade:<br>
					<select name="selected_town">
						<?php
						foreach ($available_towns as $tid):
							?>
							<option value="<?php echo $tid; ?>"><?php echo town_id_to_name($tid); ?></option>
							<?php
						endforeach;
						?>
					</select>
				</li>
				<?php
			else:
				?>
				<input type="hidden" name="selected_town" value="<?php echo end($available_towns); ?>">
				<?php
			endif;

			/* Form file */
			Token::create();
			?>
			<center>
				<b style="color: red">OBS: </b>
				<b style="color: blue">
					Por favor, consulte a wiki antes de criar seu personagem para identificar suas habilidades especiais.
					Ou <a href="http://35.199.91.82/vocations.php" style="color: blue; text-decoration: underline;">CLIQUE AQUI</a>
				</b>
			</center>			
			<br>
			<center style="max-width: 640px; margin: 0 auto; color: #8ea4c5; font-size: 12px; line-height: 1.5;">
				O sistema de criacao ja fica pronto para o padrao do teu projeto: personagem unico por conta, sprites em perspectiva Tibia 45 graus e futura migracao para animacoes com mais frames sem recriar o fluxo de cadastro.
			</center>
			<br>
			<center><input type="submit" value="Criar Personagem"></center>
		</ul>
	</form>
	<?php
}
include 'layout/overall/footer.php'; ?>
