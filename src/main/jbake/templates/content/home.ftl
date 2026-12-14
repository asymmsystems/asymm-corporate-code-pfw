<#-- Home page content: bento product grid + methodology + OSS banner.
     Macros live in /macro/; brand visuals in /partial/brand/. -->
<#include "/macro/cards.ftl">
<#include "/macro/release.ftl">

<!-- Products: Dial + Eliya bento cards -->
<section class="products-bento fade-in">
    <div class="container">
        <div class="section-intro">
            <span class="section-kicker">Compliance-by-Compilation</span>
            <h2>Which rules can a build check?</h2>
            <p>Our Organization-as-Code research starts with telecom component specifications. We are investigating which rules can be checked in a build and which need evidence from a running system.</p>
        </div>
        <div class="bento-grid">

            <@renderBentoCard
                cardClass="bento-dial"
                badge="Telecom research"
                title="Dial language prototype"
                text="The prototype checks component identifiers against its catalog in work on TM Forum Open Digital Architecture."
                status="Early internal prototype."
                cta_label="Explore Dial"
                cta_href="/product/dial.html">
                <#assign dial_color = "#e6e6e6">
                <#include "/partial/brand/dial-brand.ftl">
            </@renderBentoCard>

            <@renderBentoCard
                cardClass="bento-eliya eliya-trigger-parent"
                badge="Java runtime"
                title="Eliya JDK 25"
                text="OpenJDK for compliance-conscious industries. Operational-readiness defaults out of the box (heap dump on OOM, NMT, crash log path, JFR one flag away). Diagnostic data stays inside your perimeter."
                install_cmd=eliyaCurlCommand
                cta_label="Download"
                cta_href="/product/eliya.html">
                <div class="bento-watermark bento-watermark-eliya">
                    <#assign eliya_theme = "watermark">
                    <#assign eliya_trigger = "hover">
                    <#assign eliya_rounds = "1">
                    <#include "/partial/brand/eliya-brand.ftl">
                </div>
            </@renderBentoCard>
        </div>

        <p class="bento-industries">Eliya documentation by industry:
            <a href="/product/eliya/industries/telecom" class="org-link org-link--inline org-link--internal">telecom</a>,
            <a href="/product/eliya/industries/financial-services" class="org-link org-link--inline org-link--internal">financial services</a>,
            <a href="/product/eliya/industries/healthcare" class="org-link org-link--inline org-link--internal">healthcare</a>, and
            <a href="/product/eliya/industries/government" class="org-link org-link--inline org-link--internal">government</a>.</p>

        <!-- Market context -->
        <div class="market-context">
            <p>Dial research starts with <strong>TM Forum Open Digital Architecture</strong>. Our founder has worked in telecom software architecture for more than 15 years.</p>

            <div class="market-image-wrapper">
                <img src="/images/oda-simplified.png" alt="ODA Simplified Mapping" class="market-img" />
            </div>

            <div class="stats-grid stats-grid--inline">
                <div class="stat-item">
                    <span class="stat-number">186</span>
                    <span class="stat-label">ODA Signatories</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">18</span>
                    <span class="stat-label">CSPs on ODA</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">2B+</span>
                    <span class="stat-label">Subscribers</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">1,700+</span>
                    <span class="stat-label">API Deployments</span>
                </div>
            </div>
            <p class="stats-source">Source: <a href="https://www.tmforum.org/oda" target="_blank" rel="noopener" class="org-link org-link--inline org-link--external">TM Forum</a></p>
        </div>
    </div>
</section>

<!-- Methodology -->
<section class="pipeline-section fade-in">
    <div class="container">
        <div class="section-intro">
            <span class="section-kicker">The Methodology</span>
            <h2>Rethinking Compliance</h2>
            <p>A specification can describe a component name, an interaction between systems or an operating procedure. Each calls for different evidence.</p>
        </div>
        <div class="pipeline-grid">
            <@renderPipelineStep
                number="01"
                title="Model a component"
                text="Our research begins with the component and the rule that applies to it." />
            <div class="pipeline-connector"></div>
            <@renderPipelineStep
                number="02"
                title="Check an identifier"
                text="The Dial prototype checks component identifiers against its catalog." />
            <div class="pipeline-connector"></div>
            <@renderPipelineStep
                number="03"
                title="Verify operation"
                text="A claim about interoperability needs a test against another system. A claim about operating controls needs operating evidence." />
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
