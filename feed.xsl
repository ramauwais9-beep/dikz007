<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:atom="http://www.w3.org/2005/Atom"
  exclude-result-prefixes="atom">

  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/">
    <xsl:variable name="feed" select="rss/channel"/>
    <xsl:variable name="self" select="string($feed/atom:link[@rel='self']/@href)"/>
    <xsl:variable name="feedUrl">
      <xsl:choose>
        <xsl:when test="$self != ''"><xsl:value-of select="$self"/></xsl:when>
        <xsl:otherwise>https://dikz007.abc.sd/feed.xml</xsl:otherwise>
      </xsl:choose>
    </xsl:variable>

    <xsl:text disable-output-escaping="yes">&lt;!DOCTYPE html&gt;</xsl:text>
    <html lang="id">
      <head>
        <meta charset="UTF-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <meta name="robots" content="noindex"/>
        <title><xsl:value-of select="$feed/title"/> — Arsip feed RSS</title>
        <link rel="alternate" type="application/rss+xml" title="dikz007 RSS" href="{$feedUrl}"/>
        <style>
          @font-face { font-family: 'Inter'; font-style: normal; font-weight: 400; font-display: swap; src: url('assets/fonts/inter-latin-400-normal.woff2') format('woff2'); }
          @font-face { font-family: 'Inter'; font-style: normal; font-weight: 700; font-display: swap; src: url('assets/fonts/inter-latin-700-normal.woff2') format('woff2'); }
          * { box-sizing: border-box; margin: 0; padding: 0; }
          body { font-family: 'Inter', system-ui, sans-serif; background: #0b1020; color: #e5e7eb; line-height: 1.65; }
          .wrap { max-width: 760px; margin: 0 auto; padding: 2.5rem 1rem 3rem; }
          header { padding: 2rem 0 1.5rem; background: radial-gradient(ellipse at top, #1e293b, transparent 70%); text-align: center; }
          .kicker { letter-spacing: .25em; text-transform: uppercase; font-size: .72rem; color: #38bdf8; font-weight: 700; }
          h1 { font-size: clamp(1.6rem, 5vw, 2.4rem); margin: .5rem 0; line-height: 1.25; }
          .lead { color: #94a3b8; }
          h2 { font-size: 1.15rem; margin-bottom: .5rem; }
          .card { background: #111827; border: 1px solid #1f2937; border-radius: 14px; padding: 1.25rem; margin-top: 1.5rem; }
          .card p { color: #cbd5e1; font-size: .95rem; }
          .card p + p { margin-top: .6rem; }
          .url { display: block; margin: .9rem 0; padding: .7rem .85rem; background: #0b1020; border: 1px solid #334155; border-radius: 10px; font-size: .85rem; overflow-wrap: anywhere; }
          .url code { color: #a5f3fc; font-family: ui-monospace, SFMono-Regular, Menlo, monospace; }
          a { color: #38bdf8; }
          .items { list-style: none; margin-top: 1rem; }
          .item { background: #111827; border: 1px solid #1f2937; border-radius: 14px; padding: 1.25rem; }
          .item + .item { margin-top: .85rem; }
          .item h3 { font-size: 1.1rem; line-height: 1.4; margin-bottom: .35rem; }
          .item h3 a { text-decoration: none; }
          .item h3 a:hover { text-decoration: underline; }
          .meta { color: #94a3b8; font-size: .82rem; margin-bottom: .5rem; }
          .desc { color: #cbd5e1; font-size: .95rem; }
          footer { margin-top: 2.5rem; padding-top: 1.5rem; border-top: 1px solid #1f2937; color: #64748b; font-size: .85rem; text-align: center; }
          footer a { color: #38bdf8; text-decoration: none; }
          @media (prefers-color-scheme: light) {
            body { background: #f8fafc; color: #0f172a; }
            header { background: radial-gradient(ellipse at top, #e0f2fe, transparent 70%); }
            .lead, .meta, footer { color: #475569; }
            .card, .item { background: #ffffff; border-color: #e2e8f0; }
            .card p, .desc { color: #334155; }
            .url { background: #f1f5f9; border-color: #cbd5e1; }
            .url code { color: #0e7490; }
            a, footer a { color: #0369a1; }
          }
        </style>
      </head>
      <body>
        <div class="wrap">
          <header>
            <p class="kicker">Sindikasi RSS dikz007</p>
            <h1><xsl:value-of select="$feed/title"/></h1>
            <p class="lead"><xsl:value-of select="$feed/description"/></p>
          </header>

          <section class="card">
            <h2>Cara berlangganan</h2>
            <p>Halaman ini adalah tampilan feed RSS dikz007 dalam bentuk yang enak dibaca. Isinya sama persis dengan yang diterima aplikasi pembaca feed.</p>
            <p>Untuk mendapatkan artikel baru secara otomatis, salin alamat feed di bawah ini, lalu tempelkan ke aplikasi pembaca feed (feed reader) seperti Feedly, Inoreader, NetNewsWire, atau aplikasi RSS lain. Cari kolom “Tambah feed” atau “Subscribe by URL”, tempel, lalu simpan.</p>
            <span class="url"><code><xsl:value-of select="$feedUrl"/></code></span>
            <p><a href="{$feedUrl}">Buka feed.xml langsung</a> — pembaca feed akan memeriksa alamat itu secara berkala, jadi artikel baru muncul sendiri tanpa perlu membuka situs satu per satu.</p>
          </section>

          <section>
            <h2>Artikel terbaru</h2>
            <p class="lead"><xsl:value-of select="count($feed/item)"/> artikel, terbaru di atas.</p>
            <ol class="items">
              <xsl:for-each select="$feed/item">
                <li class="item">
                  <h3><a href="{link}"><xsl:value-of select="title"/></a></h3>
                  <p class="meta"><xsl:call-template name="tanggal"><xsl:with-param name="d" select="pubDate"/></xsl:call-template></p>
                  <xsl:if test="description != ''">
                    <p class="desc"><xsl:value-of select="description"/></p>
                  </xsl:if>
                </li>
              </xsl:for-each>
            </ol>
          </section>

          <footer>
            <p>&#169; 2026 dikz007 — Jurnal, Misteri &amp; Berita. <a href="{$feed/link}">Kembali ke beranda</a></p>
            <xsl:if test="$feed/lastBuildDate != ''">
              <p>Feed terakhir diperbarui:
                <xsl:call-template name="tanggal"><xsl:with-param name="d" select="$feed/lastBuildDate"/></xsl:call-template>
              </p>
            </xsl:if>
          </footer>
        </div>
      </body>
    </html>
  </xsl:template>

  <xsl:template name="tanggal">
    <xsl:param name="d" select="''"/>
    <xsl:variable name="hari" select="substring-before($d, ',')"/>
    <xsl:variable name="sisa" select="substring-after($d, ', ')"/>
    <xsl:variable name="tgl" select="substring-before($sisa, ' ')"/>
    <xsl:variable name="s2" select="substring-after($sisa, ' ')"/>
    <xsl:variable name="bulan" select="substring-before($s2, ' ')"/>
    <xsl:variable name="s3" select="substring-after($s2, ' ')"/>
    <xsl:variable name="tahun" select="substring-before($s3, ' ')"/>
    <xsl:variable name="s4" select="substring-after($s3, ' ')"/>
    <xsl:variable name="jam" select="substring-before($s4, ' ')"/>
    <xsl:variable name="zona" select="substring-after($s4, ' ')"/>
    <xsl:choose>
      <xsl:when test="string(number($tgl)) != 'NaN' and string-length($bulan) = 3 and string-length($tahun) = 4 and string-length($hari) &gt; 0">
        <xsl:call-template name="nama-hari"><xsl:with-param name="kode" select="$hari"/></xsl:call-template>
        <xsl:text>, </xsl:text>
        <xsl:value-of select="$tgl"/>
        <xsl:text> </xsl:text>
        <xsl:call-template name="nama-bulan"><xsl:with-param name="kode" select="$bulan"/></xsl:call-template>
        <xsl:text> </xsl:text>
        <xsl:value-of select="$tahun"/>
        <xsl:if test="string-length($jam) &gt; 0">
          <xsl:text> · </xsl:text>
          <xsl:value-of select="translate(substring($jam, 1, 5), ':', '.')"/>
          <xsl:text> </xsl:text>
          <xsl:choose>
            <xsl:when test="$zona = '+0700'">WIB</xsl:when>
            <xsl:when test="$zona = '+0000' or $zona = '-0000'">UTC</xsl:when>
            <xsl:when test="string-length($zona) = 5">UTC<xsl:value-of select="$zona"/></xsl:when>
            <xsl:otherwise><xsl:value-of select="$zona"/></xsl:otherwise>
          </xsl:choose>
        </xsl:if>
      </xsl:when>
      <xsl:otherwise>
        <xsl:value-of select="$d"/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template name="nama-hari">
    <xsl:param name="kode" select="''"/>
    <xsl:choose>
      <xsl:when test="$kode = 'Mon'">Senin</xsl:when>
      <xsl:when test="$kode = 'Tue'">Selasa</xsl:when>
      <xsl:when test="$kode = 'Wed'">Rabu</xsl:when>
      <xsl:when test="$kode = 'Thu'">Kamis</xsl:when>
      <xsl:when test="$kode = 'Fri'">Jumat</xsl:when>
      <xsl:when test="$kode = 'Sat'">Sabtu</xsl:when>
      <xsl:when test="$kode = 'Sun'">Minggu</xsl:when>
      <xsl:otherwise><xsl:value-of select="$kode"/></xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template name="nama-bulan">
    <xsl:param name="kode" select="''"/>
    <xsl:choose>
      <xsl:when test="$kode = 'Jan'">Januari</xsl:when>
      <xsl:when test="$kode = 'Feb'">Februari</xsl:when>
      <xsl:when test="$kode = 'Mar'">Maret</xsl:when>
      <xsl:when test="$kode = 'Apr'">April</xsl:when>
      <xsl:when test="$kode = 'May'">Mei</xsl:when>
      <xsl:when test="$kode = 'Jun'">Juni</xsl:when>
      <xsl:when test="$kode = 'Jul'">Juli</xsl:when>
      <xsl:when test="$kode = 'Aug'">Agustus</xsl:when>
      <xsl:when test="$kode = 'Sep'">September</xsl:when>
      <xsl:when test="$kode = 'Oct'">Oktober</xsl:when>
      <xsl:when test="$kode = 'Nov'">November</xsl:when>
      <xsl:when test="$kode = 'Dec'">Desember</xsl:when>
      <xsl:otherwise><xsl:value-of select="$kode"/></xsl:otherwise>
    </xsl:choose>
  </xsl:template>

</xsl:stylesheet>
