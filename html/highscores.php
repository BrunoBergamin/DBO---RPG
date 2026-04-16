<?php require_once 'engine/init.php'; include 'layout/overall/header.php';

if ($config['log_ip']) {
	znote_visitor_insert_detailed_data(3);
}

// Fetch highscore type
$type = (isset($_GET['type'])) ? (int)getValue($_GET['type']) : 7;
if ($type > 9) $type = 7;

// Fetch highscore vocation
$configVocations = $config['vocations'];
//$debug['configVocations'] = $configVocations;

$vocationIds = array_keys($configVocations);

$vocation = 'all';
if (isset($_GET['vocation']) && is_numeric($_GET['vocation'])) {
	$vocation = (int)$_GET['vocation'];
	if (!in_array($vocation, $vocationIds)) {
		$vocation = "all";
	}
}

// Fetch highscore page
$page = getValue(@$_GET['page']);
if (!$page || $page == 0) $page = 1;
else $page = (int)$page;

$highscore = $config['highscore'];
$loadFlags = ($config['country_flags']['enabled'] && $config['country_flags']['highscores']) ? true : false;
$loadOutfits = ($config['show_outfits']['highscores']) ? true : false;

$rows = $highscore['rows'];
$rowsPerPage = $highscore['rowsPerPage'];

function skillName($type) {
	$types = array(
		1 => "Club",
		2 => "Espada",
		3 => "Glove",
		4 => "Distancia",
		5 => "Escudo",
		6 => "Fish",
		7 => "Nivel", // Hardcoded
		8 => "Ki Level", // Hardcoded
		9 => "Fist", // Since 0 returns false I will make 9 = 0. :)
	);
	return $types[(int)$type];
}

function pageCheck($index, $page, $rowPerPage) {
	return ($index < ($page * $rowPerPage) && $index >= ($page * $rowPerPage) - $rowPerPage) ? true : false;
}

$cache = new Cache('engine/cache/highscores');
if ($cache->hasExpired()) {
	$vocGroups = fetchAllScores($rows, $config['ServerEngine'], $highscore['ignoreGroupId'], $configVocations, $vocation, $loadFlags, $loadOutfits);
	$cache->setContent($vocGroups);
	$cache->save();
} else {
	$vocGroups = $cache->load();
}

if ($vocGroups) {
	$vocGroup = (is_array($vocGroups[$vocation])) ? $vocGroups[$vocation] : $vocGroups[$vocGroups[$vocation]];
	?>
	<section class="highscores-page">
		<div class="page-section-header">
			<span class="page-section-header__eyebrow">Tabela competitiva</span>
			<h1>Classificação para <?php echo skillName($type) .""?>.</h1>
			<p>Filtre o ranking por habilidade e navegue pelas páginas com um layout mais limpo para testes e staging.</p>
		</div>

	<form action="" method="GET" class="page-filter-bar">

		<select name="type" class="form-control page-filter-bar__control">
			<option value="7" <?php if ($type == 7) echo "selected"; ?>>Nivel</option>
			<option value="8" <?php if ($type == 8) echo "selected"; ?>>Ki Level</option>
			<option value="5" <?php if ($type == 5) echo "selected"; ?>>Escudo</option>
			<option value="2" <?php if ($type == 2) echo "selected"; ?>>Espada</option>
			<option value="1" <?php if ($type == 1) echo "selected"; ?>>Club</option>
			<option value="3" <?php if ($type == 3) echo "selected"; ?>>Glove</option>
			<option value="4" <?php if ($type == 4) echo "selected"; ?>>Distancia</option>
			<option value="6" <?php if ($type == 6) echo "selected"; ?>>Pesca</option>
			<option value="9" <?php if ($type == 9) echo "selected"; ?>>Fist</option>
		</select>

		<select name="page" class="form-control page-filter-bar__control">
			<?php
			$pages = ($vocGroup[$type] !== false) ? ceil(min(($highscore['rows'] / $highscore['rowsPerPage']), (count($vocGroup[$type]) / $highscore['rowsPerPage']))) : 1;
			for ($i = 0; $i < $pages; $i++) {
				$x = $i + 1;
				if ($x == $page) echo "<option value='".$x."' selected>Pagina: ".$x."</option>";
				else echo "<option value='".$x."'>Page: ".$x."</option>";
			}
			?>
		</select>

		<input type="submit" value="Visualizar" class="btn btn-primary page-filter-bar__submit">
	</form>

	<table id="highscoresTable" class="table table-striped table-hover">

		<tr class="yellow">
			<?php if ($loadOutfits) echo "<td>Outfit</td>"; ?>
			<td>Posição</td>
			<td>Nome</td>
			<td>Vocação</td>
			<td>Nivel</td>
		</tr>

		<?php
		if ($vocGroup[$type] === false) {
			?>
			<tr>
				<td colspan="5">Nothing to show here yet.</td>
			</tr>
			<?php
		} else {
			for ($i = 0; $i < count($vocGroup[$type]); $i++) {
				if (pageCheck($i, $page, $rowsPerPage)) {
					$flag = ($loadFlags === true && strlen($vocGroup[$type][$i]['flag']) > 1) ? '<img src="' . $config['country_flags']['server'] . '/' . $vocGroup[$type][$i]['flag'] . '.png">  ' : '';
					?>
					<tr>
						<?php if ($loadOutfits): ?>
							<td class="outfitColumn"><img src="<?php echo $config['show_outfits']['imageServer']; ?>?id=<?php echo $vocGroup[$type][$i]['type']; ?>&addons=<?php echo $vocGroup[$type][$i]['addons']; ?>&head=<?php echo $vocGroup[$type][$i]['head']; ?>&body=<?php echo $vocGroup[$type][$i]['body']; ?>&legs=<?php echo $vocGroup[$type][$i]['legs']; ?>&feet=<?php echo $vocGroup[$type][$i]['feet']; ?>" alt="img"></td>
						<?php endif; ?>
						<td><?php echo $i+1; ?></td>
						<td><?php echo $flag; ?><a href="characterprofile.php?name=<?php echo $vocGroup[$type][$i]['name']; ?>"><?php echo $vocGroup[$type][$i]['name']; ?></a></td>
						<td><?php echo vocation_id_to_name($vocGroup[$type][$i]['vocation']); ?></td>
						<td><?php echo $vocGroup[$type][$i]['value']; ?></td>
					</tr>
					<?php
				}
			}
		}
		?>
	</table>
	</section>
	<?php
}
include 'layout/overall/footer.php'; ?>
