<div class="panel panel-default widget-card">
    <div class="dark-background">
        <h3 class="panel-title">Status do servidor</h3>
    </div>
    <div class="panel-body">
        <?php
            $status = true;
            if ($config['status']['status_check']) {
                @$sock = fsockopen($config['status']['status_ip'], $config['status']['status_port'], $errno, $errstr, 1);
                if (!$sock) {
                    $status = false;
                } else {
                    $info = chr(6).chr(0).chr(255).chr(255) . 'info';
                    fwrite($sock, $info);
                    $data = '';
                    while (!feof($sock)) {
                        $data .= fgets($sock, 1024);
                    }
                    fclose($sock);
                }
            }
        ?>
        <div class="widget-status">
            <span class="widget-status__badge <?php echo $status ? 'widget-status__badge--online' : 'widget-status__badge--offline'; ?>">
                <?php echo $status ? 'Online' : 'Offline'; ?>
            </span>
            <?php if ($status) { ?>
                <strong class="widget-status__count"><?php echo (int) user_count_online(); ?> jogadores online</strong>
                <span class="widget-status__meta">Login em <?php echo (int)$config['status']['status_ip'] === 0 ? '127.0.0.1' : $config['status']['status_ip']; ?>:<?php echo (int)$config['status']['status_port']; ?></span>
            <?php } else { ?>
                <span class="widget-status__meta">O servidor do jogo ainda não respondeu nesta checagem. A web segue funcional para staging.</span>
            <?php } ?>
        </div>
    </div>
</div>