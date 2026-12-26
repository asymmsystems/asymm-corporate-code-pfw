<#-- Home page content: bento product grid + methodology + OSS banner.
     Macros live in /macro/; brand visuals in /partial/brand/. -->
<#include "/macro/cards.ftl">

<style>
    .products-bento .bento-content {
        display: flex;
        flex-direction: column;
        align-items: flex-start;
        padding: clamp(1.5rem, 4vw, 3rem);
        overflow-wrap: anywhere;
    }
    .products-bento .org-cta { margin-top: auto; }
    .products-bento .product-badge { background-color: #863857; }
    .products-bento .bento-status { color: #863857; }
    .products-bento .bento-industries { margin-top: var(--space-md); max-width: none; }
    .products-bento .market-image-wrapper { margin-bottom: 0; }
</style>

<!-- Products: Dial + Eliya bento cards -->
<section class="products-bento fade-in">
    <div class="container">
        <div class="section-intro">
            <span class="section-kicker">Compliance-by-Compilation</span>
            <h2>Fail the build, not the audit.</h2>
            <p>Compliance and conformance problems are often found late, in integration, certification or an audit. We are moving them into the build, where a team can still fix them early.</p>
        </div>
        <div class="bento-grid">

            <@renderBentoCard
                cardClass="bento-dial"
                badge="Telecom"
                title="The programming language for telecom architecture"
                text="Dial Lang is designed to make TMFC components, eTOM processes and Open APIs part of the language, so a telecom team finds a broken architecture rule in its own build."
                status="Prototype stage. Looking for design partners."
                cta_label="Explore Dial Lang"
                cta_href="/product/dial.html">
                <#assign dial_color = "#e6e6e6">
                <#include "/partial/brand/dial-brand.ftl">
            </@renderBentoCard>

            <@renderBentoCard
                cardClass="bento-eliya eliya-trigger-parent"
                badge="Platform foundation"
                title="OpenJDK with operational defaults"
                text="An OpenJDK 25 LTS build for compliance-conscious industries. One flag turns on a heap dump on OutOfMemoryError, native memory tracking and a predictable crash-log path. Diagnostic data stays inside your perimeter."
                cta_label="Explore Eliya"
                cta_href="/product/eliya.html">
                <div class="bento-watermark bento-watermark-eliya">
                    <#assign eliya_theme = "watermark">
                    <#assign eliya_trigger = "hover">
                    <#assign eliya_rounds = "1">
                    <#include "/partial/brand/eliya-brand.ftl">
                </div>
            </@renderBentoCard>
        </div>

        <p class="bento-industries">Eliya is made for regulated industries:
            <a href="/product/eliya/industries/telecom" class="org-link org-link--inline org-link--internal">telecom</a>,
            <a href="/product/eliya/industries/financial-services" class="org-link org-link--inline org-link--internal">financial services</a>,
            <a href="/product/eliya/industries/healthcare" class="org-link org-link--inline org-link--internal">healthcare</a>, and
            <a href="/product/eliya/industries/government" class="org-link org-link--inline org-link--internal">government</a>.</p>

        <!-- Market context -->
        <div class="market-context">
            <p>We are starting with telecom and the <strong>TM Forum Open Digital Architecture</strong>, because our founder knows the field: about 15 years in software, much of it on telecom systems. The approach is designed to extend to other industries with formal specifications.</p>

            <div class="market-image-wrapper">
                <img src="/images/oda-simplified.png" alt="ODA Simplified Mapping" class="market-img" />
            </div>
        </div>
    </div>
</section>

<!-- Methodology -->
<section class="pipeline-section fade-in">
    <div class="container">
        <div class="section-intro">
            <span class="section-kicker">The Methodology</span>
            <h2>Rethinking Compliance</h2>
            <p>We believe compliance should be checked while software is being built, not by hand before deployment. This is the path we are building, starting with telecom.</p>
        </div>
        <div class="pipeline-grid">
            <@renderPipelineStep
                number="01"
                title="ODA in the language"
                text="Telecom teams write components with ODA standards as constructs of the language." />
            <div class="pipeline-connector"></div>
            <@renderPipelineStep
                number="02"
                title="Checks in the build"
                text="Our goal is to catch violations in the build, not in expensive integration rounds." />
            <div class="pipeline-connector"></div>
            <@renderPipelineStep
                number="03"
                title="Defaults at run time"
                text="Services run on Eliya, with operational-readiness defaults that one flag turns on." />
        </div>
    </div>
</section>

<!-- OSS Banner -->
<section class="oss-banner fade-in">
    <div class="container">
        <div class="oss-content">
            <div>
                <p>Our founder is a contributor to <a href="https://spring.io/projects/spring-cloud-netflix" target="_blank" rel="noopener" class="org-link org-link--inline org-link--external">Spring Cloud Netflix</a>, <a href="https://spring.io/projects/spring-boot" target="_blank" rel="noopener" class="org-link org-link--inline org-link--external">Spring Boot</a>, and <a href="https://debezium.io/" target="_blank" rel="noopener" class="org-link org-link--inline org-link--external">Debezium</a>. We believe in giving back to the JVM ecosystem that powers our products.</p>
            </div>
        </div>
    </div>
</section>
