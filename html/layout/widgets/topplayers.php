<div class="panel panel-default widget-card">
    <div class="dark-background">
        <h3 class="panel-title">Top 10 jogadores</h3>
    </div>
    <div class="panel-body">
        <div class="leaderboard-list">
            <?php
                $cache = new Cache('engine/cache/topPlayer');
                if ($cache->hasExpired()) {
                    $players = mysql_select_multi('SELECT `name`, `level`, `experience` FROM `players` WHERE `group_id` < ' . $config['highscore']['ignoreGroupId'] . ' ORDER BY `experience` DESC LIMIT 10;');
                    $cache->setContent($players);
                    $cache->save();
                } else {
                    $players = $cache->load();
                }

                if ($players) {
                    $count = 1;
                    foreach ($players as $player) {
                        $playerName = htmlspecialchars($player['name'], ENT_QUOTES, 'UTF-8');
                        $playerUrl = 'characterprofile.php?name=' . urlencode($player['name']);
                        echo '<a class="leaderboard-item" href="' . $playerUrl . '">';
                        echo '<span class="leaderboard-rank">' . str_pad((string)$count, 2, '0', STR_PAD_LEFT) . '</span>';
                        echo '<span class="leaderboard-player">' . $playerName . '</span>';
                        echo '<span class="leaderboard-level">Lv ' . (int)$player['level'] . '</span>';
                        echo '</a>';
                        $count++;
                    }
                }
            ?>
        </div>
    </div>
</div>