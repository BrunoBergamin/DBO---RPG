<?php
require_once 'engine/init.php';
include 'layout/overall/header.php';
?>

<section class="wiki-page">
    <div class="wiki-header">
        <p class="wiki-eyebrow">Base de conhecimento</p>
        <h1 class="wiki-title">Wiki Adventure Z</h1>
        <p class="wiki-subtitle">Guias rápidos para itens, NPCs, quests, personagens, cliente e progressão do servidor.</p>
    </div>
    <div class="wiki-container">
        <table class="wiki-table">
            <tr>
                <td class="wiki-cell">
                    <a href="wiki/items.php" class="wiki-link">
                        <div class="topic-bg topic-bg--items">
                            <span class="topic-name">Itens</span>
                        </div>
                    </a>
                </td>
                <td class="wiki-cell">
                    <a href="wiki/npcs.php" class="wiki-link">
                        <div class="topic-bg topic-bg--npcs">
                            <span class="topic-name">Npcs</span>
                        </div>
                    </a>
                </td>
                <td class="wiki-cell">
                    <a href="wiki/quests.php" class="wiki-link">
                        <div class="topic-bg topic-bg--quests">
                            <span class="topic-name">Quests</span>
                        </div>
                    </a>
                </td>
            </tr>
            <tr>
                <td class="wiki-cell">
                    <a href="vocations.php" class="wiki-link">
                        <div class="topic-bg topic-bg--characters">
                            <span class="topic-name">Personagens</span>
                        </div>
                    </a>
                </td>
                <td class="wiki-cell">
                    <a href="wiki/topic1.php" class="wiki-link">
                        <div class="topic-bg topic-bg--info">
                            <div class="topic-name">Informações</div>
                        </div>
                    </a>
                </td>
                <td class="wiki-cell">
                    <a href="wiki/topic2.php" class="wiki-link">
                        <div class="topic-bg topic-bg--client">
                            <span class="topic-name" >Cliente</span>
                        </div>
                    </a>
                </td>
            </tr>
        </table>

    </div>
</section>

<?php
include 'layout/overall/footer.php';
?>