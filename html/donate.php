<?php require_once 'engine/init.php'; include 'layout/overall/header.php'; ?>

<section class="donate-page">
    <div class="page-section-header">
        <span class="page-section-header__eyebrow">Apoio ao servidor</span>
        <h1>Donate</h1>
        <p>Fluxo simplificado para contribuição durante a fase de testes, com destaque para PIX e canais de contato do projeto.</p>
    </div>

    <div class="donate-grid">
        <article class="donate-card donate-card--main">
            <span class="donate-pill">Pagamento via PIX</span>
            <h2>Concluiu o pagamento? Fale com a administração para receber os pontos.</h2>
            <p><strong>Eng:</strong> After payment, contact the Administrator to receive your points.</p>
            <p><strong>Pt:</strong> Após o pagamento, entre em contato com o administrador para receber seus pontos.</p>

            <div class="donate-pix-box">
                <img src="images/site/pix.png" alt="Pix" class="donate-pix-box__image">
                <div>
                    <p><strong>Nome:</strong> Isac Alexandre</p>
                    <p><strong>Chave Pix:</strong> 82 98818-4733</p>
                </div>
            </div>
        </article>

        <aside class="donate-card donate-card--side">
            <h2>Contato direto</h2>
            <p>Use apenas os links abaixo para confirmar o pagamento e agilizar a entrega dos pontos.</p>
            <div class="donate-contact-list">
                <a href="https://discord.gg/dkTpNyhX9a" class="donate-contact donate-contact--discord" target="_blank" rel="noopener noreferrer">Discord</a>
                <a href="https://wa.link/40k4xs" class="donate-contact donate-contact--whatsapp" target="_blank" rel="noopener noreferrer">WhatsApp</a>
            </div>
            <p class="donate-note"><strong>OBS:</strong> Somente clique nos links acima para fazer contato.</p>
        </aside>
    </div>
</section>

<?php include 'layout/overall/footer.php'; ?>
