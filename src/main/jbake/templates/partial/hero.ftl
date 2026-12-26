<style>
    .hero-content h1 { text-wrap: balance; }
    .hero-content p { text-wrap: pretty; }
    .hero-content h1 span, .hero-content p span { display: inline-block; }
    .hero-cta { align-items: flex-start; }
    @media (max-width: 768px) {
        .hero-content h1 { font-size: clamp(1.6rem, 7.7vw, 2.5rem); }
        .hero-grid { gap: var(--space-lg); }
    }
</style>
<section class="hero">
    <div class="container hero-grid">
        <div class="hero-content fade-in">
            <div class="nav-brand" style="margin-bottom: clamp(2rem, 5vw, 4rem);">
                <#include "/partial/brand/asymm-brand.ftl">
            </div>
            <h1>${content.hero_title}</h1>
            <p>${content.hero_text}</p>
            <div class="hero-cta">
                <a href="/product/eliya.html" class="org-link org-cta org-link--internal">Explore Eliya JDK</a>
                <a href="/product/dial.html" class="org-link org-cta org-link--internal">Learn about Dial</a>
            </div>
        </div>
        <div class="hero-visual">
            <img src="${content.hero_image}" alt="Asymm & Dial Ecosystem">
        </div>
    </div>
</section>
