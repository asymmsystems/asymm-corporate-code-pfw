<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
<#list published_content as content>
    <#-- Omit direct-link pages and the error page. -->
    <#if (content.type!"") != "survey" && content.uri != "404.html" && !(content.robots!"")?contains("noindex")>
    <#assign loc = content.uri>
    <#if loc?ends_with("index.html")><#assign loc = loc?substring(0, loc?length - 10)><#elseif loc?ends_with(".html")><#assign loc = loc?substring(0, loc?length - 5)></#if>
    <url>
        <loc>${config.site_host}/${loc}</loc>
        <#if content.date??><lastmod>${content.date?string("yyyy-MM-dd")}</lastmod></#if>
    </url>
    </#if>
</#list>
</urlset>
