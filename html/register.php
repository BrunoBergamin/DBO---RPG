<?php
require_once 'engine/init.php';
logged_in_redirect();
include 'layout/overall/header.php';
require_once('config.countries.php');

if (empty($_POST) === false) {
	$required_fields = array('username', 'password', 'password_again', 'email', 'selected');
	foreach($_POST as $key=>$value) {
		if (empty($value) && in_array($key, $required_fields) === true) {
			$errors[] = 'Você precisa preencher todos os campos.';
			break 1;
		}
	}

	if (empty($errors) === true) {
		/* Token usado para segurança contra scripting de sites cruzados */
		if (!Token::isValid($_POST['token'])) {
			$errors[] = 'Token inválido.';
		}

		if ($config['use_captcha']) {
			if(!verifyGoogleReCaptcha($_POST['g-recaptcha-response'])) {
				$errors[] = "Por favor, confirme que você não é um robô.";
			}
		}

		if (user_exist($_POST['username']) === true) {
			$errors[] = 'Desculpe, esse nome de usuário já existe.';
		}

		$isNoob = in_array(strtolower($_POST['username']), $config['page_admin_access']) ? true : false;
		if ($isNoob) {
			$errors[] = 'Este nome de conta está bloqueado para registro.';
		}

		if ($config['ServerEngine'] !== 'OTHIRE' && $config['client'] >= 830) {
			if (preg_match("/^[a-zA-Z0-9]+$/", $_POST['username']) == false) {
				$errors[] = 'Seu nome de conta só pode conter caracteres de a-z, A-Z e 0-9.';
			}
		} else {
			if (preg_match("/^[0-9]+$/", $_POST['username']) == false) {
				$errors[] = 'Sua conta só pode conter números de 0-9.';
			}
			if ((int)$_POST['username'] < 100000 || (int)$_POST['username'] > 999999999) {
				$errors[] = 'O número da sua conta deve ter entre 6 e 8 números.';
			}
		}

		$resname = explode(" ", $_POST['username']);
		foreach($resname as $res) {
			if(in_array(strtolower($res), $config['invalidNameTags'])) {
				$errors[] = 'Seu nome de usuário contém uma palavra restrita.';
			}
			else if(strlen($res) == 1) {
				$errors[] = 'Palavras muito curtas no seu nome.';
			}
		}

		if (strlen($_POST['username']) > 32) {
			$errors[] = 'Seu nome de conta deve ter menos de 33 caracteres.';
		}

		if (strlen($_POST['password']) < 6) {
			$errors[] = 'Sua senha deve ter pelo menos 6 caracteres.';
		}

		if (strlen($_POST['password']) > 29) {
			$errors[] = 'Sua senha deve ter menos de 30 caracteres.';
		}

		if ($_POST['password'] !== $_POST['password_again']) {
			$errors[] = 'As senhas não coincidem.';
		}

		if (filter_var($_POST['email'], FILTER_VALIDATE_EMAIL) === false) {
			$errors[] = 'É necessário um endereço de e-mail válido.';
		}

		if (user_email_exist($_POST['email']) === true) {
			$errors[] = 'Esse endereço de e-mail já está em uso.';
		}

		if ($_POST['selected'] != 1) {
			$errors[] = 'Você só pode criar uma conta se aceitar as regras.';
		}

		if ($config['validate_IP'] === true) {
			if (validate_ip(getIP()) === false) {
				$errors[] = 'Não foi possível reconhecer o seu endereço IP. (Endereço IPv4 inválido).';
			}
		}

		if (strlen($_POST['flag']) < 1) {
			$errors[] = 'Por favor, escolha um país.';
		}
	}
}
?>

<div class="page-section-header">
	<span class="page-section-header__eyebrow">Comece sua jornada</span>
	<h1>Criar Conta</h1>
	<p>Cadastre uma nova conta para entrar no AAC, criar personagem e acessar o servidor local já configurado para testes.</p>
</div>

<?php
if (isset($_GET['success']) && empty($_GET['success'])) {
	if ($config['mailserver']['register']) {
		?>
		<h1>Autenticação por e-mail necessária</h1>
		<p>Enviamos um e-mail com um link de ativação para o endereço de e-mail informado.</p>
		<p>Se você não encontrar o e-mail em até 5 minutos, verifique sua <strong>caixa de spam (filtro de spam)</strong> pois ele pode ter sido direcionado para lá.</p>
		<?php
	} else {
		echo 'Parabéns! Sua conta foi criada. Agora você pode fazer login para criar um personagem.';
	}
} elseif (isset($_GET['authenticate']) && empty($_GET['authenticate'])) {
	$auid = (isset($_GET['u']) && (int)$_GET['u'] > 0) ? (int)$_GET['u'] : false;
	$akey = (isset($_GET['k']) && (int)$_GET['k'] > 0) ? (int)$_GET['k'] : false;

	$user = mysql_select_single("SELECT `id`, `active`, `active_email` FROM `znote_accounts` WHERE `account_id`='$auid' AND `activekey`='$akey' LIMIT 1;");
	if ($user !== false) {
		$user = (int) $user['id'];
		$active = (int) $user['active'];
		$active_email = (int) $user['active_email'];

		if ($active == 0 || $active_email == 0) {
			mysql_update("UPDATE `znote_accounts` SET `active`='1', `active_email`='1' WHERE `id`= $user LIMIT 1;");
		}
		echo '<h1>Parabéns!</h1> <p>Sua conta foi criada. Agora você pode fazer login para criar um personagem.</p>';
	} else {
		echo '<h1>Falha na autenticação</h1> <p>O link de ativação está incorreto ou sua conta já está ativada.</p>';
	}
} else {
	if (empty($_POST) === false && empty($errors) === true) {
		if ($config['log_ip']) {
			znote_visitor_insert_detailed_data(1);
		}

		if ($config['ServerEngine'] !== 'OTHIRE') {
			$register_data = array(
				'name'		=>	$_POST['username'],
				'password'	=>	$_POST['password'],
				'email'		=>	$_POST['email'],
				'created'	=>	time(),
				'ip'		=>	getIPLong(),
				'flag'		=> 	$_POST['flag']
			);
		} else {
			$register_data = array(
				'id'		=>	$_POST['username'],
				'password'	=>	$_POST['password'],
				'email'		=>	$_POST['email'],
				'created'	=>	time(),
				'ip'		=>	getIPLong(),
				'flag'		=> 	$_POST['flag']
			);
		}

		user_create_account($register_data, $config['mailserver']);
		if (!$config['mailserver']['debug']) {
			header('Location: register.php?success');
			exit();
		}
	} else if (empty($errors) === false) {
		echo '<font color="red"><b>';
		echo output_errors($errors);
		echo '</b></font>';
	}
?>

<form action="" method="post" class="auth-form-card">
	<ul>
			<br><center><label for="username">Nome da Conta:</label><br>
			<input type="text" id="username" name="username" class="input-field centered-select"></center>
			<center><label for="password">Senha:</label><br>
			<input type="password" id="password" name="password" class="input-field centered-select"></center>
			<center><label for="password_again">Repetir Senha:</label><br>
			<input type="password" id="password_again" name="password_again" class="input-field centered-select"></center>
			<center><label for="email">E-mail:</label><br>
			<input type="text" id="email" name="email" class="input-field centered-select"></center>
			<center><label for="flag">País:</label><br>
			<select id="flag" name="flag" class="input-field"></center>
				<option value="">(Escolha)</option>
				<?php
				foreach(array('pl', 'se', 'br', 'us', 'gb', ) as $c)
					echo '<option value="' . $c . '">' . $config['countries'][$c] . '</option>';

					echo '<option value="">----------</option>';
					foreach($config['countries'] as $code => $c)
						echo '<option value="' . $code . '">' . $c . '</option>';
				?>
			</select>
		<?php
		if ($config['use_captcha']) {
			?>
			
				 <div class="g-recaptcha" data-sitekey="<?php echo $config['captcha_site_key']; ?>"></div>
			
			<?php
		}
		?>	
		<br>
		<br>
			<h2><b style="color: red">Regras do Servidor</b></h2>
			<p>A regra de ouro: Divirta-se.</p>
			<p>Se você perder, não odeie o jogo.</p>
			<p>Nenhuma <a href='https://en.wikipedia.org/wiki/Cheating_in_video_games' target="_blank">trapaça</a> permitida. (Principalmente Abusar de BUGS)</p>
			<p>A equipe pode excluir e banir sua conta.</p>
		
			<label for="selected">Você concorda em seguir as regras do servidor?</label><br>
			<select id="selected" name="selected" class="input-field">
			  <option value="0">Hum...</option>
			  <option value="1">Sim.</option>
			  <option value="2">Não.</option>
			</select>
		
		<?php
			Token::create();
		?>
		<br>
		<br>
		
			<input type="submit" value="Criar Conta" class="submit-button">
		
	</ul>
</form>


<?php
}
include 'layout/overall/footer.php';
?>
