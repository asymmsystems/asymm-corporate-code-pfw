<#assign uri = (content.uri)!"">
<#include "/partial/menu/menu-data.ftl">
<#include "/partial/menu/menu-render.ftl">

<#-- Resolve current items: first matching context wins, else default -->
<#assign currentItems = menuDefault>
<#list menuContexts as ctx>
    <#if uri?starts_with(ctx.match)>
        <#assign currentItems = ctx.items>
        <#break>
    </#if>
</#list>

<div class="ide-status-bar">
    <!-- Desktop -->
    <div class="status-left desktop-only">
        <a href="/" class="status-item" style="color: #BA6E8F; font-family: 'Alegreya', serif; font-size: 1.5rem; font-weight: 600; padding: 0.7rem; margin-top: -0.2rem; letter-spacing: 0.05em;">
            [ }
        </a>
        <a href="/product/eliya.html" class="status-item">
            <img src="/images/eliya-logo-short.png" class="status-icon-img" alt="Eliya" /> Eliya
        </a>
        <a href="/product/jira-governance.html" class="status-item">
            <img src="/images/product/jira-governance/ledgerseal/icon.png" class="status-icon-img" alt="Jira Governance" /> Jira Governance
        </a>
        <a href="/product/dial.html" class="status-item">
            <img src="/images/dial-logo-short.png" class="status-icon-img" alt="" /> Dial Lang
        </a>
    </div>
    <div class="status-right desktop-only">
        <@renderStatusItems items=currentItems />
        <#-- Sitewide meta items - present on every page regardless of context.
             Mobile mirrors live in the drawer footer below. Each is a single
             source of truth shared between desktop bar and mobile drawer. -->
        <a href="https://www.youtube.com/@asymmsystems" class="status-item status-item--meta" aria-label="Asymm Systems on YouTube" rel="noopener" target="_blank">YouTube</a>
        <a href="/privacy.html" class="status-item status-item--meta" aria-label="Privacy policy">Privacy</a>
        <a href="/security.html" class="status-item status-item--meta" aria-label="Security policy">Security</a>
        <span class="status-item status-item--meta" aria-hidden="true">&copy; 2026 Asymm</span>
    </div>

    <!-- Mobile -->
    <div class="mobile-status-bar mobile-only">
        <a href="/" class="status-item" style="color: #BA6E8F; font-family: 'Alegreya', serif; font-size: 1.5rem; font-weight: 600; padding: 0 1.2rem; letter-spacing: 0.05em;">
            [ }
        </a>
        <button class="terminal-toggle" id="terminal-toggle" aria-label="Toggle Navigation">
            <span style="font-family: 'Fira Code', monospace; font-size: 1.1rem;">&gt;_</span>
        </button>
    </div>
</div>

<!-- Mobile Terminal Drawer -->
<div class="terminal-drawer" id="terminal-drawer">
    <div class="drawer-header">
        <span style="color: #BA6E8F; font-family: 'Alegreya', serif; font-size: 1.5rem; font-weight: 600; padding: 0 1.2rem; letter-spacing: 0.05em; padding-bottom: 3px; display: flex; align-items: center;">
            [ }
        </span>
        <button class="terminal-toggle" id="terminal-close" aria-label="Close Navigation">
            <span style="font-family: 'Fira Code', monospace; font-size: 1.2rem;">×</span>
        </button>
    </div>
    <div class="drawer-content">
        <div class="drawer-section">
            <span class="drawer-label">// PRODUCTS</span>
            <a href="/product/eliya.html" class="drawer-link">
                <img src="/images/eliya-logo-short.png" class="status-icon-img" style="margin-right: 0.7rem;" alt="Eliya" /> Eliya
            </a>
            <a href="/product/jira-governance.html" class="drawer-link">
                <img src="/images/product/jira-governance/ledgerseal/icon.png" class="status-icon-img" style="margin-right: 0.7rem;" alt="Jira Governance" /> Jira Governance
            </a>
            <a href="/product/dial.html" class="drawer-link">
                <img src="/images/dial-logo-short.png" class="status-icon-img" style="margin-right: 0.7rem;" alt="" /> Dial Lang
            </a>
        </div>
        <div class="drawer-section">
            <@renderDrawerItems items=currentItems />
        </div>
        <div class="drawer-footer">
            <a href="https://www.youtube.com/@asymmsystems" class="drawer-link" style="font-size: 0.8rem; margin-bottom: 0.5rem; opacity: 0.7;" rel="noopener" target="_blank">YouTube</a>
            <a href="/privacy.html" class="drawer-link" style="font-size: 0.8rem; margin-bottom: 0.5rem; opacity: 0.7;">Privacy Policy</a>
            <a href="/security.html" class="drawer-link" style="font-size: 0.8rem; margin-bottom: 0.5rem; opacity: 0.7;">Security Policy</a>
            <span style="opacity: 0.5;">© 2026 Asymm Systems</span>
        </div>
    </div>
</div>

<script>
    window.addEventListener('DOMContentLoaded', () => {
        const toggle = document.getElementById('terminal-toggle');
        const closeBtn = document.getElementById('terminal-close');
        const drawer = document.getElementById('terminal-drawer');

        if (toggle && closeBtn && drawer) {
            toggle.addEventListener('click', (e) => {
                e.preventDefault();
                drawer.classList.add('open');
                document.body.style.overflow = 'hidden';
            });
            closeBtn.addEventListener('click', (e) => {
                e.preventDefault();
                drawer.classList.remove('open');
                document.body.style.overflow = '';
            });
        }

        // Status-bar hierarchical submenus (hover + click + keyboard)
        const submenus = document.querySelectorAll('.ide-status-bar .has-submenu');
        if (submenus.length) {
            const VIEWPORT_PAD = 8; // px gap from window edge when flipping
            const positionSubmenu = (el) => {
                const trigger = el.querySelector('.status-trigger');
                const submenu = el.querySelector('.submenu');
                const triggerRect = trigger.getBoundingClientRect();
                const submenuWidth = submenu.offsetWidth;
                const viewportWidth = window.innerWidth;
                // If left-aligning would overflow the right edge, right-align to the trigger.
                let left;
                if (triggerRect.left + submenuWidth + VIEWPORT_PAD > viewportWidth) {
                    left = Math.max(VIEWPORT_PAD, triggerRect.right - submenuWidth);
                } else {
                    left = triggerRect.left;
                }
                submenu.style.left = left + 'px';
            };
            let closeTimer = null;
            const closeAll = () => submenus.forEach(s => {
                s.dataset.open = 'false';
                s.querySelector('.status-trigger').setAttribute('aria-expanded', 'false');
            });
            const open = (el) => {
                closeAll();
                el.dataset.open = 'true';
                el.querySelector('.status-trigger').setAttribute('aria-expanded', 'true');
                // Position AFTER setting data-open so the submenu is display:block and offsetWidth is real.
                positionSubmenu(el);
            };
            submenus.forEach(el => {
                el.addEventListener('mouseenter', () => { clearTimeout(closeTimer); open(el); });
                el.addEventListener('mouseleave', () => { closeTimer = setTimeout(closeAll, 150); });
                el.querySelector('.status-trigger').addEventListener('click', e => {
                    e.preventDefault();
                    el.dataset.open === 'true' ? closeAll() : open(el);
                });
            });
            document.addEventListener('keydown', e => { if (e.key === 'Escape') closeAll(); });
            document.addEventListener('click', e => {
                if (!e.target.closest('.has-submenu')) closeAll();
            });
            window.addEventListener('resize', () => {
                submenus.forEach(s => {
                    if (s.dataset.open === 'true') positionSubmenu(s);
                });
            });
        }
    });

    function copyToClipboard(text, ev) {
        // Capture the button synchronously - by the time the clipboard
        // promise resolves, the original click event is gone.
        const e = ev || window.event;
        const btn = (e && e.currentTarget) ||
                    (e && e.target && e.target.closest('.inline-terminal'));
        const indicator = btn && btn.querySelector('.copy-btn');
        const original = indicator ? indicator.innerText : null;
        navigator.clipboard.writeText(text).then(() => {
            if (!indicator) return;
            indicator.innerText = '✓ Copied';
            indicator.classList.add('copy-btn--success');
            setTimeout(() => {
                indicator.innerText = original;
                indicator.classList.remove('copy-btn--success');
            }, 1800);
        }).catch(err => {
            console.error('Copy to clipboard failed:', err);
        });
    }
</script>
