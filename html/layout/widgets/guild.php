<?php
$currentUrl = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);

if (basename($currentUrl) === 'index.php' || $currentUrl === '/') {
?>
<div class="guild-spotlight">
	<div class="guild-spotlight__copy">
		<span class="guild-spotlight__eyebrow">Community highlight</span>
		<h2>Descubra as guildas mais fortes e acompanhe a corrida pelo topo.</h2>
		<p>O painel de comunidade agora destaca ranking, guerras e evolução de clãs com acesso rápido à área de guilds.</p>
	</div>
	<a href="topguilds.php" class="guild-spotlight__cta">Ver Top Guilds</a>
</div>
<?php
}
?>
