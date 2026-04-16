<div class="site-nav__rail">
	<a class="site-nav__brand" href="index.php">
		<span class="site-nav__brand-mark">DB</span>
		<span class="site-nav__brand-copy">
			<strong>DboX</strong>
			<small>Dragon Ball Adventure</small>
		</span>
	</a>

	<ul class="nav navbar-nav site-nav__links">
		<li><a id="len1" class="hoverable" href="index.php">Inicio</a></li>
		<li class="dropdown">
			<a href="#" id="len2" class="hoverable dropdown-toggle" data-toggle="dropdown">Comunidade <b class="caret"></b></a>
			<ul class="dropdown-menu site-dropdown-menu">
				<li><a class="hoverable" href="highscores.php">Ranking</a></li>
				<li><a class="hoverable" href="guilds.php">Guilds</a></li>
				<li><a class="hoverable" href="guildwar.php">Guild War</a></li>
				<li><a class="hoverable" href="deaths.php">Latest Deaths</a></li>
				<li><a class="hoverable" href="topguilds.php">Top Guilds</a></li>
				<li><a class="hoverable" href="helpdesk.php">Support</a></li>
			</ul>
		</li>
		<li><a id="len3" class="hoverable" href="wiki.php">Wiki</a></li>
		<li><a id="len4" class="hoverable" href="downloads.php">Download</a></li>
		<li><a id="len5" class="hoverable" href="donate.php">Donate</a></li>
	</ul>

	<ul class="nav navbar-nav navbar-right site-nav__auth">
	<?php if (user_logged_in() === false) { ?>
		<li><a id="len6" class="hoverable" href="register.php"><i class="fa fa-share"></i> Criar Conta</a></li>
		<li class="dropdown">
			<a href="#" id="len7" class="hoverable dropdown-toggle" data-toggle="dropdown">Entrar <b class="caret"></b></a>
			<ul class="dropdown-menu site-dropdown-menu site-login-card">
				<li>
					<form action="login.php" method="post" class="site-login-form">
						<div class="form-group">
							<input type="text" name="username" class="form-control" placeholder="Nome da conta" required />
						</div>
						<div class="form-group">
							<input type="password" name="password" class="form-control" placeholder="Senha" required />
						</div>
						<div class="form-group">
							<button type="submit" class="btn btn-primary btn-block">Login</button>
						</div>
					</form>
				</li>
				<li class="divider"></li>
				<li><a href="recovery.php" class="site-login-link">Recuperar senha</a></li>
			</ul>
		</li>
	<?php } else { ?>
		<li class="dropdown">
			<a id="len6" href="#" class="hoverable dropdown-toggle" data-toggle="dropdown"><strong><?php echo $user_data['name']; ?></strong> <b class="caret"></b></a>
			<ul class="dropdown-menu site-dropdown-menu">
				<li><a href="myaccount.php">Minha conta</a></li>
				<li><a href="createcharacter.php">Criar personagem</a></li>
				<li><a href="changepassword.php">Alterar senha</a></li>
				<li><a href="settings.php">Configurações</a></li>
				<li class="divider"></li>
				<li><a href="logout.php">Sair</a></li>
			</ul>
		</li>
	<?php } ?>
	</ul>
</div>