<?php require_once 'engine/init.php'; include 'layout/overall/header.php';
$cache = new Cache('engine/cache/deaths');
if ($cache->hasExpired()) {

	if ($config['ServerEngine'] == 'TFS_02' || $config['ServerEngine'] == 'TFS_10') {
		$deaths = fetchLatestDeaths();
	} else if ($config['ServerEngine'] == 'TFS_03' || $config['ServerEngine'] == 'OTHIRE') {
		$deaths = fetchLatestDeaths_03(30);
	}
	$cache->setContent($deaths);
	$cache->save();
} else {
	$deaths = $cache->load();
}
?>
<section class="deaths-page">
	<div class="page-section-header">
		<span class="page-section-header__eyebrow">Feed do servidor</span>
		<h1>Últimas Mortes</h1>
		<p>Veja as baixas mais recentes do servidor, com vítima, horário e origem do golpe final em um painel mais claro.</p>
	</div>
	<?php if ($deaths) { ?>
	<table id="deathsTable" class="table table-striped">
		<tr class="yellow">
			<th class="right-align">Vitima</th>
			<th class="right-align">Tempo</th>
			<th class="right-align">Assassino</th>
		</tr>
		<?php foreach ($deaths as $death) {
			echo '<tr>';
			echo "<td>No nível ". $death['level'] .": <a href='characterprofile.php?name=". $death['victim'] ."'>". $death['victim'] ."</a></td>";
			echo "<td>". getClock($death['time'], true) ."</td>";
			if ($death['is_player'] == 1) echo "<td>Player: <a href='characterprofile.php?name=". $death['killed_by'] ."'>". $death['killed_by'] ."</a></td>";
			else if ($death['is_player'] == 0) {
				if ($config['ServerEngine'] == 'TFS_03') echo "<td>Monstro: ". ucfirst(str_replace("a ", "", $death['killed_by'])) ."</td>";
				else echo "<td>Monstro: ". ucfirst($death['killed_by']) ."</td>";
			}
			else echo "<td>". $death['killed_by'] ."</td>";
			echo '</tr>';
		} ?>
	</table>
	<?php } else { ?>
	<p>Nenhuma morte registrada ainda.</p>
	<?php } ?>
</section>
<?php include 'layout/overall/footer.php'; ?>
