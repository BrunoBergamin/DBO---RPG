<?php
require_once 'engine/init.php';
include 'layout/overall/header.php';

// start
?>

<style>
    .custom-page-list {
        list-style: none;
        padding: 0;
        margin: 0;
        font-family: 'Arial', sans-serif;
        background-color: #fff; /* alterado para branco */
        display: flex;
        flex-direction: column;
        align-items: center;
    }

    .custom-page-item {
        background-color: #0d0921;
        color: #fff;
        padding: 15px;
        margin: 10px 0;
        border-radius: 8px;
        cursor: pointer;
        transition: background-color 0.3s ease, color 0.3s ease; /* adicionado transição para cor do texto */
        width: 100%;
        box-sizing: border-box;
        text-align: left;
        display: flex;
        align-items: center;
        justify-content: space-between;
    }

    .custom-page-item img {
        border-radius: 50%;
        margin-right: 20px;
        max-width: 70px;
        max-height: 70px;
    }

    .custom-page-item-info {
        flex-grow: 1;
    }

    .custom-page-item h2 {
        margin-bottom: 5px;
        font-size: 1.5em;
        color: #ffcc00;
    }

    .custom-page-item p {
        margin: 0;
        font-size: 1em;
        color: #ccc;
    }

    .custom-page-item span {
        color: #fff;
    }

    .custom-page-item:hover {
        background-color: #0d0942;
        color: #bbdefb; /* cor azul mais clara ao passar o mouse */
    }

    .custom-page-item .life {
        color: #4caf50; /* verde */
    }

    .custom-page-item .mana {
        color: #2196f3; /* azul */
    }

    .custom-page-item .special {
        color: #ff9800; /* laranja */
    }

    .custom-page-item .weapon {
        color: #ffcc00; /* amarelo */
    }

    .custom-page-input {
        width: 100%;
        padding: 10px;
        margin-bottom: 10px;
        box-sizing: border-box;
        border: 1px solid #ccc;
        border-radius: 5px;
    }
</style>

<div>
    <input type="text" class="custom-page-input" oninput="filterItems()" placeholder="Pesquisar">
    <ul class="custom-page-list">
        <!-- Goku -->
        <li class="custom-page-item">
            <img src="images/vocations/goku.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Goku</h2>
                <p><span class="life">Vida:</span> 280 por level.</p>
                <p><span class="mana">Mana:</span> 220 por level.</p>
                <p><span class="special">Especial:</span> Ataca seu inimigo com um dragao e deixa seu inimigo com lentidão. Cooldown: 30 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>

        <!-- Vegeta -->
        <li class="custom-page-item">
            <img src="images/vocations/vegeta.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Vegeta</h2>
                <p><span class="life">Vida:</span> 280 por level.</p>
                <p><span class="mana">Mana:</span> 220 por level.</p>
                <p><span class="special">Especial:</span> Teleporta-se diretamente até o inimigo, desferindo uma sequência de três ataques velozes e volta para ponto de origem. Cooldown: 30 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>

        <!-- Piccolo -->
        <li class="custom-page-item">
            <img src="images/vocations/piccolo.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Piccolo</h2>
                <p><span class="life">Vida:</span> 270 por level.</p>
                <p><span class="mana">Mana:</span> 230 por level.</p>
                <p><span class="special">Especial:</span> Há uma magia de regeneração mais eficiente disponível. Cooldown: 30 segundos.</p>
                <p><span class="weapon">Weapon:</span> Distance.</p>
            </div>
        </li>

        <!-- Android 17 -->
        <li class="custom-page-item">
            <img src="images/vocations/android 17.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Android 17</h2>
                <p><span class="life">Vida:</span> 250 por level.</p>
                <p><span class="mana">Mana:</span> 250 por level.</p>
                <p><span class="special">Especial:</span> Inflija um efeito de 'fire' no inimigo, causando dano entre 10 mil e 15 mil de dano por turno durante um período de 3 (três) turnos. Cooldown: 30 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>

        <!-- Android 18 -->
        <li class="custom-page-item">
            <img src="images/vocations/android 18.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Android 18</h2>
                <p><span class="life">Vida:</span> 250 por level.</p>
                <p><span class="mana">Mana:</span> 250 por level.</p>
                <p><span class="special">Especial:</span> Inflija um efeito de 'poison' no inimigo, causando dano entre 10 mil e 15 mil de dano por turno durante um período de 3 (três) turnos. Cooldown: 30 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>

        <!-- Janemba -->
        <li class="custom-page-item">
            <img src="images/vocations/janemba.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Janemba</h2>
                <p><span class="life">Vida:</span> 260 por level.</p>
                <p><span class="mana">Mana:</span> 240 por level.</p>
                <p><span class="special">Especial:</span> Cria 2 clone de si para ajudar nas batalhas. Cooldown: 30 segundos.</p>
                <p><span class="weapon">Weapon:</span> Sword.</p>
            </div>
        </li>

        <!-- Freeza -->
        <li class="custom-page-item">
            <img src="images/vocations/freeza.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Freeza</h2>
                <p><span class="life">Vida:</span> 280 por level.</p>
                <p><span class="mana">Mana:</span> 220 por level.</p>
                <p><span class="special">Especial:</span> Deixa o inimigo lento (Paralyze). Cooldown: 30 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>

        <!-- Cooler -->
        <li class="custom-page-item">
            <img src="images/vocations/cooler.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Cooler</h2>
                <p><span class="life">Vida:</span> 220 por level.</p>
                <p><span class="mana">Mana:</span> 280 por level.</p>
                <p><span class="special">Especial:</span> Deixa o inimigo lento (Paralyze). Cooldown: 30 segundos.</p>
                <p><span class="weapon">Weapon:</span> Distance.</p>
            </div>
        </li>

        <!-- Cell -->
        <li class="custom-page-item">
            <img src="images/vocations/cell.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Cell</h2>
                <p><span class="life">Vida:</span> 290 por level.</p>
                <p><span class="mana">Mana:</span> 210 por level.</p>
                <p><span class="special">Especial:</span> Ataca o inimigo e se cura 20% de sua vida máxima. Cooldown: 30 segundos.</p>
                <p><span class="weapon">Weapon:</span> Distance.</p>
            </div>
        </li>

        <!-- Gohan -->
        <li class="custom-page-item">
            <img src="images/vocations/gohan.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Gohan</h2>
                <p><span class="life">Vida:</span> 290 por level.</p>
                <p><span class="mana">Mana:</span> 220 por level.</p>
                <p><span class="special">Especial:</span> A 40% de vida, pode ativar uma magia para ganhar 4 níveis de ML e curar 2000 de vida e mana por 30 segundos. Cooldown: 80 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>

        <!-- Trunks -->
        <li class="custom-page-item">
            <img src="images/vocations/trunks.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Trunks</h2>
                <p><span class="life">Vida:</span> 270 por level.</p>
                <p><span class="mana">Mana:</span> 230 por level.</p>
                <p><span class="special">Especial:</span> Vai até o inimigo, dá um grande corte e deixa sem se mover por 1 segundo. Cooldown: 30 segundos.</p>
                <p><span class="weapon">Weapon:</span> Sword.</p>
            </div>
        </li>

        <!-- Majin Boo -->
        <li class="custom-page-item">
            <img src="images/vocations/majin boo.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Majin Boo</h2>
                <p><span class="life">Vida:</span> 295 por level.</p>
                <p><span class="mana">Mana:</span> 205 por level.</p>
                <p><span class="special">Especial:</span> Transforma o inimigo em chocolate e deixa sem se mover por 2 segundos. Cooldown: 30 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>

        <!-- Dende -->
        <li class="custom-page-item">
            <img src="images/vocations/dende.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Dende</h2>
                <p><span class="life">Vida:</span> 220 por level.</p>
                <p><span class="mana">Mana:</span> 280 por level.</p>
                <p><span class="special">Especial:</span> Criar 2 senzu red. Cooldown: 30 segundos.</p>
                <p><span class="weapon">Weapon:</span> Distance.</p>
            </div>
        </li>

        <!-- Broly -->
        <li class="custom-page-item">
            <img src="images/vocations/broly.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Broly</h2>
                <p><span class="life">Vida:</span> 295 por level.</p>
                <p><span class="mana">Mana:</span> 205 por level.</p>
                <p><span class="special">Especial:</span> Fica IMORTAL por 2 segundos. Cooldown: 45 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>

        <!-- Uub -->
        <li class="custom-page-item">
            <img src="images/vocations/uub.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Uub</h2>
                <p><span class="life">Vida:</span> 280 por level.</p>
                <p><span class="mana">Mana:</span> 220 por level.</p>
                <p><span class="special">Especial:</span> Canaliza um poder e, após 4 segundos canalizando, solta no inimigo. Cooldown: 120 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>

        <!-- Tsuful -->
        <li class="custom-page-item">
            <img src="images/vocations/tsuful.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Tsuful</h2>
                <p><span class="life">Vida:</span> 260 por level.</p>
                <p><span class="mana">Mana:</span> 240 por level.</p>
                <p><span class="special">Especial:</span> Transforma em seu inimigo e ganha 20+ de glove e club e 5 de magic level. Cooldown: 60 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>

        <!-- Bardock -->
        <li class="custom-page-item">
            <img src="images/vocations/bardock.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Bardock</h2>
                <p><span class="life">Vida:</span> 280 por level.</p>
                <p><span class="mana">Mana:</span> 220 por level.</p>
                <p><span class="special">Especial:</span> Transforma em Oozaru por 30 segundos e ganha 20 de Glove Skill. Cooldown: 120 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>

        <!-- Kuririn -->
        <li class="custom-page-item">
            <img src="images/vocations/kuririn.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Kuririn</h2>
                <p><span class="life">Vida:</span> 280 por level.</p>
                <p><span class="mana">Mana:</span> 220 por level.</p>
                <p><span class="special">Especial:</span> Cria uma miragem de 4 clones e ataca com kienzan no inimigo por 5 segundos. Cooldown: 30 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>

        <!-- Pan -->
        <li class="custom-page-item">
            <img src="images/vocations/pan.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Pan</h2>
                <p><span class="life">Vida:</span> 260 por level.</p>
                <p><span class="mana">Mana:</span> 240 por level.</p>
                <p><span class="special">Especial:</span> Chama o GIRU para ajudar nas suas batalhas. Cooldown: 30 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>

        <!-- Shenron VIP -->
        <li class="custom-page-item">
            <img src="images/vocations/shenron.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Shenron VIP</h2>
                <p><span class="life">Vida:</span> 310 por level.</p>
                <p><span class="mana">Mana:</span> 240 por level.</p>
                <p><span class="special">Especial:</span> Após ativar sua magia dentro dos 5 segundos, se ele morrer, ele volta com vida cheia. Cooldown: 120 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>

        <!-- Kame VIP -->
        <li class="custom-page-item">
            <img src="images/vocations/kame.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Kame VIP</h2>
                <p><span class="life">Vida:</span> 310 por level.</p>
                <p><span class="mana">Mana:</span> 240 por level.</p>
                <p><span class="special">Especial:</span> Além de dar dano no inimigo, ainda transforma seu inimigo em um vaso "MAFUBA" e deixa ele sem se mover por 3.5 segundos. Cooldown: 60 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>

        <!-- Vegetto VIP -->
        <li class="custom-page-item">
            <img src="images/vocations/vegetto.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Vegetto VIP</h2>
                <p><span class="life">Vida:</span> 310 por level.</p>
                <p><span class="mana">Mana:</span> 240 por level.</p>
                <p><span class="special">Especial:</span> Teleporta até o inimigo e acerta um Kamehameha, com 100% de acerto, causando muito dano. Cooldown: 60 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>

        <!-- Zaiko VIP -->
        <li class="custom-page-item">
            <img src="images/vocations/zaiko.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Zaiko VIP</h2>
                <p><span class="life">Vida:</span> 310 por level.</p>
                <p><span class="mana">Mana:</span> 240 por level.</p>
                <p><span class="special">Especial:</span> Ganha uma grande defesa contra seus inimigos por 10 segundos ganhando 10 de Magic Level. Cooldown: 60 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>

        <!-- King Vegeta VIP -->
        <li class="custom-page-item">
            <img src="images/vocations/king vegeta.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>King Vegeta VIP</h2>
                <p><span class="life">Vida:</span> 310 por level.</p>
                <p><span class="mana">Mana:</span> 240 por level.</p>
                <p><span class="special">Especial:</span> Transforma em Oozaru por 30 segundos e ganha 50 de Glove Skill. Cooldown: 120 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>
		
		<!-- C8 VIP -->
        <li class="custom-page-item">
            <img src="images/vocations/android 8.png" alt="Character">
            <div class="custom-page-item-info">
                <h2>Android 8 VIP</h2>
                <p><span class="life">Vida:</span> 285 por level.</p>
                <p><span class="mana">Mana:</span> 285 por level.</p>
                <p><span class="special">Especial:</span> Restaura 10mil de mana por sengundo durate 10 segundos e ganhando 10 de Magic Level. Cooldown: 60 segundos.</p>
                <p><span class="weapon">Weapon:</span> Glove/Club.</p>
            </div>
        </li>
    </ul>
</div>


<script>
    function filterItems() {
        var input, filter, list, item, i, txtValue;
        input = document.querySelector('.custom-page-input');
        filter = input.value.toUpperCase();
        list = document.querySelector('.custom-page-list');
        item = list.getElementsByClassName('custom-page-item');

        for (i = 0; i < item.length; i++) {
            txtValue = item[i].textContent || item[i].innerText;
            if (txtValue.toUpperCase().indexOf(filter) > -1) {
                item[i].style.display = '';
            } else {
                item[i].style.display = 'none';
            }
        }
    }
</script>

<?php
// end
include 'layout/overall/footer.php';
?>
