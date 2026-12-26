<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:atom="http://www.w3.org/2005/Atom">
  <xsl:output method="html" version="1.0" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <html lang="zh-CN">
      <head>
        <meta charset="utf-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1"/>
        <meta name="color-scheme" content="light dark"/>
        <title><xsl:value-of select="/rss/channel/title"/> · RSS</title>
        <style>
          :root {
            --paper: #fcf8f0;
            --ink: #18181b;
            --muted: #686e79;
            --secondary: #52525b;
            --rule: #e4e4e7;
            --accent: #3559d8;
            --accent-soft: color-mix(in srgb, var(--accent) 8%, var(--paper));
          }
          @media (prefers-color-scheme: dark) {
            :root {
              --paper: #1b1a1d;
              --ink: #d9dce2;
              --muted: #949da9;
              --secondary: #b3b9c4;
              --rule: #3e444e;
            }
          }
          * { box-sizing: border-box; }
          body {
            margin: 0;
            background: var(--paper);
            color: var(--ink);
            font: 15px/1.65 system-ui, -apple-system, "Microsoft YaHei", sans-serif;
          }
          main {
            width: min(calc(100% - 2rem), 720px);
            margin: 0 auto;
            padding: 2.5rem 0 4rem;
          }
          header {
            padding-bottom: 1.5rem;
            border-bottom: 1px solid var(--rule);
          }
          h1 {
            margin: 0 0 0.4rem;
            font-size: 1.75rem;
            line-height: 1.3;
          }
          .desc {
            margin: 0 0 1rem;
            color: var(--secondary);
          }
          .banner {
            padding: 0.9rem 1.1rem;
            border: 1px solid var(--rule);
            border-radius: 8px;
            background: var(--accent-soft);
            font-size: 0.9rem;
          }
          .banner p {
            margin: 0 0 0.5rem;
            color: var(--secondary);
          }
          .feed-url {
            display: block;
            padding: 0.45rem 0.65rem;
            border-radius: 6px;
            border: 1px solid var(--rule);
            background: var(--paper);
            color: var(--ink);
            font: 0.85rem/1.4 ui-monospace, Consolas, monospace;
            overflow-wrap: anywhere;
            user-select: all;
          }
          .site-link {
            display: inline-block;
            margin-top: 0.85rem;
            color: var(--accent);
            text-decoration: underline;
            text-underline-offset: 0.22em;
            font-size: 0.9rem;
          }
          ul {
            list-style: none;
            margin: 1.5rem 0 0;
            padding: 0;
          }
          li {
            padding: 1rem 0;
            border-bottom: 1px solid var(--rule);
          }
          .item-title {
            color: var(--ink);
            font-size: 1.05rem;
            font-weight: 500;
            text-decoration: none;
          }
          .item-title:hover,
          .item-title:focus-visible {
            color: var(--accent);
            text-decoration: underline;
            text-underline-offset: 0.22em;
          }
          .item-date {
            margin-top: 0.25rem;
            color: var(--muted);
            font-size: 0.82rem;
            font-variant-numeric: tabular-nums;
          }
          .item-desc {
            margin: 0.45rem 0 0;
            color: var(--secondary);
            font-size: 0.93rem;
          }
          .tags {
            display: flex;
            flex-wrap: wrap;
            gap: 0.4rem;
            margin-top: 0.45rem;
          }
          .tag {
            padding: 0.1rem 0.45rem;
            border-radius: 4px;
            background: var(--accent-soft);
            color: var(--muted);
            font-size: 0.78rem;
          }
        </style>
      </head>
      <body>
        <main>
          <header>
            <h1><xsl:value-of select="/rss/channel/title"/></h1>
            <p class="desc"><xsl:value-of select="/rss/channel/description"/></p>
            <div class="banner">
              <p>这是一个 RSS 订阅源，复制地址到任意 RSS 阅读器即可订阅。</p>
              <code class="feed-url"><xsl:value-of select="/rss/channel/atom:link/@href"/></code>
            </div>
            <a class="site-link">
              <xsl:attribute name="href"><xsl:value-of select="/rss/channel/link"/></xsl:attribute>
              返回站点
            </a>
          </header>
          <ul>
            <xsl:for-each select="/rss/channel/item">
              <li>
                <a class="item-title">
                  <xsl:attribute name="href"><xsl:value-of select="link"/></xsl:attribute>
                  <xsl:value-of select="title"/>
                </a>
                <xsl:if test="pubDate">
                  <div class="item-date"><xsl:value-of select="pubDate"/></div>
                </xsl:if>
                <xsl:if test="description and description != title">
                  <p class="item-desc"><xsl:value-of select="description"/></p>
                </xsl:if>
                <xsl:if test="category">
                  <div class="tags">
                    <xsl:for-each select="category">
                      <span class="tag">#<xsl:value-of select="."/></span>
                    </xsl:for-each>
                  </div>
                </xsl:if>
              </li>
            </xsl:for-each>
          </ul>
        </main>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
