<?php
require_once 'engine/init.php';
protect_page();
include 'layout/overall/header.php';

$view = (isset($_GET['view']) && (int)$_GET['view'] > 0) ? (int)$_GET['view'] : false;
if ($view !== false) {
	if (!empty($_POST['reply_text'])) {
		$query = array(
			'tid' => $view,
			'username' => getValue($_POST['username']),
			'message' => getValue($_POST['reply_text']),
			'created' => time(),
		);
		$fields = '`'. implode('`, `', array_keys($query)) .'`';
		$data = '\''. implode('\', \'', $query) .'\'';
		mysql_insert("INSERT INTO `znote_tickets_replies` ($fields) VALUES ($data)");
		mysql_update("UPDATE `znote_tickets` SET `status`='Player-Reply' WHERE `id`='$view' LIMIT 1;");
	}

	$ticketData = mysql_select_single("SELECT * FROM znote_tickets WHERE id='$view' LIMIT 1;");
	if ($ticketData['owner'] != $session_user_id) {
		echo 'You can not view this ticket!';
		include 'layout/overall/footer.php';
		die;
	}

	$statusClass = ($ticketData['status'] === 'CLOSED') ? 'support-ticket-status--closed' : 'support-ticket-status--open';
	$statusLabel = ($ticketData['status'] === 'CLOSED') ? 'Fechado' : $ticketData['status'];
	?>
	<section class="support-page">
		<div class="page-section-header">
			<span class="page-section-header__eyebrow">Central de suporte</span>
			<h1>Ticket #<?php echo $ticketData['id']; ?> <span class="support-ticket-status <?php echo $statusClass; ?>"><?php echo $statusLabel; ?></span></h1>
			<p>Consulte o histórico da solicitação, acompanhe respostas da equipe e mantenha tudo centralizado no AAC.</p>
		</div>

		<div class="support-thread-stack">
			<table class="znoteTable ThreadTable table table-striped support-ticket-list">
				<tr class="yellow">
					<th><?php echo getClock($ticketData['creation'], true); ?> - Criado por: <?php echo $ticketData['username']; ?></th>
				</tr>
				<tr>
					<td><p><?php echo nl2br($ticketData['message']); ?></p></td>
				</tr>
			</table>
			<?php
			$replies = mysql_select_multi("SELECT * FROM znote_tickets_replies WHERE tid='$view' ORDER BY `created`;");
			if ($replies !== false) {
				foreach ($replies as $reply) {
					?>
					<table class="znoteTable ThreadTable table table-striped support-ticket-list">
						<tr class="yellow">
							<th><?php echo getClock($reply['created'], true); ?> - Respondido por: <?php echo $reply['username']; ?></th>
						</tr>
						<tr>
							<td><p><?php echo nl2br($reply['message']); ?></p></td>
						</tr>
					</table>
					<?php
				}
			}
			?>
		</div>

		<?php if ($ticketData['status'] !== 'CLOSED') { ?>
			<div class="support-card support-reply-card">
				<h2>Responder ticket</h2>
				<p>Adicione contexto, informe testes realizados e concentre a conversa no mesmo histórico.</p>
				<form action="" method="post" class="support-form">
					<input type="hidden" name="username" value="<?php echo $ticketData['username']; ?>">
					<textarea class="forumReply" name="reply_text"></textarea>
					<input type="submit" value="Post Reply" class="btn btn-primary support-submit">
				</form>
			</div>
		<?php } else { ?>
			<div class="support-card">
				<p>Este ticket foi fechado. Abra um novo chamado caso precise continuar o assunto.</p>
			</div>
		<?php } ?>
	</section>
	<?php
} else {
	$account = mysql_select_single("SELECT name,email FROM accounts WHERE id = $session_user_id");
	if (!empty($_POST)) {
		$required_fields = array('username', 'email', 'subject', 'message');
		foreach ($_POST as $key => $value) {
			if (empty($value) && in_array($key, $required_fields) === true) {
				$errors[] = 'You need to fill in all fields.';
				break 1;
			}
		}

		if (empty($errors) === true) {
			if (!Token::isValid($_POST['token'])) {
				$errors[] = 'Token is invalid.';
			}
			if ($config['use_captcha']) {
				if (!verifyGoogleReCaptcha($_POST['g-recaptcha-response'])) {
					$errors[] = "Please confirm that you're not a robot.";
				}
			}
			if ($config['validate_IP'] === true && validate_ip(getIP()) === false) {
				$errors[] = 'Failed to recognize your IP address. (Not a valid IPv4 address).';
			}
		}
	}
	?>
	<section class="support-page">
		<div class="page-section-header">
			<span class="page-section-header__eyebrow">Suporte oficial</span>
			<h1>Central de Ajuda</h1>
			<p>Abra tickets, acompanhe respostas e mantenha o suporte do servidor organizado em um fluxo mais claro.</p>
		</div>
		<?php
		$tickets = mysql_select_multi("SELECT id,subject,creation,status FROM znote_tickets WHERE owner=$session_user_id ORDER BY creation DESC");
		if ($tickets !== false) {
			?>
			<div class="support-card">
				<h2>Tickets recentes</h2>
				<table class="table table-striped support-ticket-list">
					<tr class="yellow">
						<td>ID:</td>
						<td>Subject:</td>
						<td>Creation:</td>
						<td>Status:</td>
					</tr>
					<?php
					foreach ($tickets as $ticket) {
						echo '<tr class="special">';
						echo '<td>'. $ticket['id'] .'</td>';
						echo '<td><a href="helpdesk.php?view='. $ticket['id'] .'">'. $ticket['subject'] .'</a></td>';
						echo '<td>'. getClock($ticket['creation'], true) .'</td>';
						echo '<td>'. $ticket['status'] .'</td>';
						echo '</tr>';
					}
					?>
				</table>
			</div>
		<?php } else { ?>
			<div class="support-card">
				<p>Você ainda não abriu tickets nesta conta.</p>
			</div>
		<?php } ?>

		<div class="support-card">
			<h2>Abrir novo ticket</h2>
			<?php
			if (isset($_GET['success']) && empty($_GET['success'])) {
				echo '<p class="status-message status-message--success">Seu ticket foi criado com sucesso. A resposta deve chegar em até 24 horas.</p>';
			} else {
				if (empty($_POST) === false && empty($errors) === true) {
					if ($config['log_ip']) {
						znote_visitor_insert_detailed_data(1);
					}

					$query = array(
						'owner' => $session_user_id,
						'username' => getValue($_POST['username']),
						'subject' => getValue($_POST['subject']),
						'message' => getValue($_POST['message']),
						'ip' => getIPLong(),
						'creation' => time(),
						'status' => 'Open'
					);

					$fields = '`'. implode('`, `', array_keys($query)) .'`';
					$data = '\''. implode('\', \'', $query) .'\'';
					mysql_insert("INSERT INTO `znote_tickets` ($fields) VALUES ($data)");

					header('Location: helpdesk.php?success');
					exit();
				} else if (empty($errors) === false) {
					echo '<div class="status-message status-message--error">'. output_errors($errors) .'</div>';
				}
				?>
				<form action="" method="post" class="support-form">
					<ul>
						<li>
							Nome da conta:<br>
							<input type="text" name="username" size="40" value="<?php echo $account['name']; ?>" disabled>
						</li>
						<li>
							Email:<br>
							<input type="text" name="email" size="40" value="<?php echo $account['email']; ?>" disabled>
						</li>
						<li>
							Assunto:<br>
							<input type="text" name="subject" size="40">
						</li>
						<li>
							Mensagem:<br>
							<textarea name="message" rows="7" cols="30"></textarea>
						</li>
						<?php
						if ($config['use_captcha']) {
							?>
							<li>
								<div class="g-recaptcha" data-sitekey="<?php echo $config['captcha_site_key']; ?>"></div>
							</li>
							<?php
						}
						Token::create();
						?>
						<li>
							<input type="hidden" name="username" value="<?php echo $account['name']; ?>">
							<input type="submit" value="Enviar" class="support-submit">
						</li>
					</ul>
				</form>
			<?php } ?>
		</div>
	</section>
	<?php
}
include 'layout/overall/footer.php';
?>
