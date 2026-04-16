<!DOCTYPE html>
<html lang="pt-BR">
<?php
$time = microtime();
$time = explode(' ', $time);
$time = $time[1] + $time[0];
$start = $time;
$pageSlug = basename($_SERVER['SCRIPT_NAME'], '.php');
$primaryActionHref = user_logged_in() ? 'myaccount.php' : 'register.php';
$primaryActionLabel = user_logged_in() ? 'Minha conta' : 'Criar conta';
$isHomePage = ($pageSlug === 'index');
$pageMeta = array(
    'deaths' => array(
        'eyebrow' => 'Feed do servidor',
        'title' => 'Deaths',
        'description' => 'Acompanhe as últimas mortes, o ritmo do servidor e o movimento da comunidade em tempo quase real.',
        'theme' => 'page-masthead--deaths',
    ),
    'guilds' => array(
        'eyebrow' => 'Comunidade ativa',
        'title' => 'Guilds',
        'description' => 'Visualize guildas, líderes, convites e o ecossistema competitivo da comunidade Dragon Ball.',
        'theme' => 'page-masthead--guilds',
    ),
    'highscores' => array(
        'eyebrow' => 'Ranking e progresso',
        'title' => 'Highscores',
        'description' => 'Acompanhe nivel, Ki level e skills dos personagens que lideram o servidor nesta fase de testes.',
        'theme' => 'page-masthead--ranking',
    ),
    'characterprofile' => array(
        'eyebrow' => 'Ficha do personagem',
        'title' => 'Character Profile',
        'description' => 'Status, progressão, equipamentos e histórico do personagem em uma visão mais limpa.',
        'theme' => 'page-masthead--profile',
    ),
    'myaccount' => array(
        'eyebrow' => 'Gestão da conta',
        'title' => 'Minha Conta',
        'description' => 'Gerencie personagens, comentários, segurança e ações da conta com um painel mais claro.',
        'theme' => 'page-masthead--account',
    ),
    'donate' => array(
        'eyebrow' => 'Suporte ao projeto',
        'title' => 'Donate',
        'description' => 'Informações de contribuição organizadas em um bloco mais visual para a fase de testes.',
        'theme' => 'page-masthead--donate',
    ),
    'downloads' => array(
        'eyebrow' => 'Cliente oficial',
        'title' => 'Downloads',
        'description' => 'Ponto de entrada do cliente, com mensagem mais clara para instalação local e testes rápidos.',
        'theme' => 'page-masthead--downloads',
    ),
    'helpdesk' => array(
        'eyebrow' => 'Suporte oficial',
        'title' => 'Helpdesk',
        'description' => 'Abra chamados, acompanhe respostas e mantenha o suporte do servidor organizado dentro do AAC.',
        'theme' => 'page-masthead--support',
    ),
    'register' => array(
        'eyebrow' => 'Comece sua jornada',
        'title' => 'Register',
        'description' => 'Crie sua conta, prepare seu acesso ao AAC e deixe o caminho pronto para entrar no jogo.',
        'theme' => 'page-masthead--register',
    ),
    'wiki' => array(
        'eyebrow' => 'Base de conhecimento',
        'title' => 'Wiki',
        'description' => 'Guias, progressão, cliente e conteúdo do servidor em um ponto de entrada mais temático.',
        'theme' => 'page-masthead--wiki',
    ),
);
$currentPageMeta = isset($pageMeta[$pageSlug]) ? $pageMeta[$pageSlug] : array(
    'eyebrow' => 'Dragon Ball Adventure',
    'title' => ucwords(str_replace('_', ' ', $pageSlug)),
    'description' => 'Área interna do AAC com o mesmo padrão visual aplicado à home e aos fluxos principais.',
    'theme' => 'page-masthead--default',
);
?>
<head>
    <title><?php echo $config['site_title']; ?></title>

    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="content-language" content="en">
    <meta name="description" content="Dragon Ball Adventure (MMORPG)">
    <meta name="keywords" content="opentibia, free online rpg, free mmorpg, mmorpg, mmog, online role playing game, online multiplayer game, internet game, online rpg, rpg, dbo, adventure, dragon ball, dbo tibia, adventurez, advz">
    <!-- Icons -->
    <link rel="shortcut icon" href="layout/images/favicon.ico" />
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Rajdhani:wght@400;500;600;700&family=Teko:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- CSS -->
    <link rel="stylesheet" type="text/css" href="layout/css/bootstrap.css">
    <link rel="stylesheet" type="text/css" href="layout/css/menu.css">
    <link rel="stylesheet" type="text/css" href="layout/css/style.css">
    <link rel="stylesheet" type="text/css" href="layout/css/wiki.css">
    <link rel="stylesheet" href="//maxcdn.bootstrapcdn.com/font-awesome/4.4.0/css/font-awesome.min.css">
    <!-- JS -->
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/2.0.3/jquery.min.js"></script>
</head>
<body class="page-<?php echo $pageSlug; ?>">
    <div id="container" class="site-shell">
        <header class="site-hero">
            <div class="site-hero__art" aria-hidden="true">
                <span class="site-hero__character site-hero__character--goku"></span>
                <span class="site-hero__character site-hero__character--vegeta"></span>
            </div>
            <div class="site-hero__copy">
                <span class="site-kicker">Dragon Ball OT Server</span>
                <h1 class="site-title"><?php echo $config['site_title']; ?></h1>
                <p class="site-subtitle"><?php echo $config['site_title_context']; ?></p>
                <p class="site-description">Interface reformulada para destacar progressão, comunidade e acesso rápido ao servidor local já operacional nesta fase de testes.</p>
                <div class="site-hero__actions">
                    <a class="site-action site-action--primary" href="downloads.php">Baixar cliente</a>
                    <a class="site-action site-action--secondary" href="<?php echo $primaryActionHref; ?>"><?php echo $primaryActionLabel; ?></a>
                </div>
            </div>
            <div class="site-hero__aside">
                <div class="site-chip">Protocolo 8.60</div>
                <div class="site-highlight">
                    <span>Status atual</span>
                    <strong>Servidor local online</strong>
                </div>
                <div class="site-highlight">
                    <span>Painel</span>
                    <strong>AAC, banco e TFS ativos</strong>
                </div>
                <div class="site-highlight">
                    <span>Próximo passo</span>
                    <strong>Validar login e gameplay</strong>
                </div>
            </div>
        </header>

        <nav class="site-nav navbar navbar-inverse" role="navigation">
            <div class="container-fluid">
                <div class="site-nav__content" id="bs-example-navbar-collapse-1">
                    <?php include('layout/menu.php'); ?>
                </div>
            </div>
        </nav>

        <?php if ($isHomePage) { ?>
        <div class="showcase-stack">
            <?php include 'layout/widgets/slider.php'; ?>
            <?php include 'layout/widgets/guild.php'; ?>
        </div>
        <?php } else { ?>
        <section class="page-masthead <?php echo $currentPageMeta['theme']; ?>">
            <div class="page-masthead__copy">
                <span class="page-masthead__eyebrow"><?php echo $currentPageMeta['eyebrow']; ?></span>
                <h2 class="page-masthead__title"><?php echo $currentPageMeta['title']; ?></h2>
                <p class="page-masthead__description"><?php echo $currentPageMeta['description']; ?></p>
            </div>
            <div class="page-masthead__badge">Dragon Ball X</div>
        </section>
        <?php } ?>

        <main class="layout-grid">
        <aside class="sidebar">
            <?php
            if (user_logged_in() && is_admin($user_data)) include 'layout/widgets/Wadmin.php';
            include('layout/widgets/charactersearch.php');
            include('layout/widgets/parceria.php');
            include('layout/widgets/serverstatus.php');
            include('layout/widgets/topplayers.php');
            ?>
        </aside>
        <section class="content">
            <div class="panel panel-default content-panel">
                <div class="panel-body">
