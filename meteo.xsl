<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    version="3.0">
    <xsl:template match="/">
        <html>
            <head>
                <title>Prévisions Météo - Maroc</title>
                <meta charset="UTF-8"/>
                <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
                <link rel="stylesheet" href="meteo.css"/>
            </head>
            <body>
                <div class="container">
                    <header>
                        <h1>🌤️ Prévisions Météorologiques du Maroc</h1>
                        <p class="subtitle">Données en temps réel des principales villes</p>
                    </header>
                    
                    <div class="svg-section">
                        <h2 class="svg-title">📊 Histogramme des Températures</h2>
                        
                        <!-- SVG INLINE INTÉGRÉ -->
                        <svg width="100%" height="500" viewBox="0 0 1200 500" xmlns="http://www.w3.org/2000/svg">
                            
                            <xsl:for-each select="meteo/mesure">
                                <xsl:variable name="yOffset" select="(position() - 1) * 250"/>
                                
                                <!-- Titre de la date -->
                                <text x="600" y="{30 + $yOffset}" 
                                    font-size="18" font-weight="600" 
                                    text-anchor="middle" fill="#667eea">
                                    <xsl:value-of select="@date"/>
                                </text>
                                
                                <!-- Axes -->
                                <line x1="80" y1="{60 + $yOffset}" 
                                    x2="80" y2="{180 + $yOffset}" 
                                    stroke="#333" stroke-width="2"/>
                                
                                <line x1="80" y1="{180 + $yOffset}" 
                                    x2="1120" y2="{180 + $yOffset}" 
                                    stroke="#333" stroke-width="2"/>
                                
                                <!-- Graduations Y -->
                                <text x="70" y="{185 + $yOffset}" font-size="11" text-anchor="end" fill="#666">0</text>
                                <text x="70" y="{145 + $yOffset}" font-size="11" text-anchor="end" fill="#666">20</text>
                                <text x="70" y="{105 + $yOffset}" font-size="11" text-anchor="end" fill="#666">40</text>
                                
                                <!-- Barres -->
                                <xsl:for-each select="ville">
                                    <xsl:variable name="pos" select="position()"/>
                                    <xsl:variable name="temp" select="@temperature"/>
                                    <xsl:variable name="barHeight" select="$temp * 3"/>
                                    <xsl:variable name="xPos" select="100 + ($pos - 1) * 115"/>
                                    <xsl:variable name="yPos" select="180 + $yOffset - $barHeight"/>
                                    
                                    <!-- Couleur dynamique -->
                                    <xsl:variable name="color">
                                        <xsl:choose>
                                            <xsl:when test="$temp &gt;= 35">#ff4757</xsl:when>
                                            <xsl:when test="$temp &gt;= 30">#ff6348</xsl:when>
                                            <xsl:when test="$temp &gt;= 25">#ffa502</xsl:when>
                                            <xsl:when test="$temp &gt;= 20">#26de81</xsl:when>
                                            <xsl:otherwise>#20bf6b</xsl:otherwise>
                                        </xsl:choose>
                                    </xsl:variable>
                                    
                                    <!-- Barre animée -->
                                    <rect x="{$xPos}" y="{180 + $yOffset}" 
                                        width="80" height="0" 
                                        fill="{$color}" rx="5" opacity="0.8">
                                        <animate attributeName="height" 
                                            from="0" to="{$barHeight}" 
                                            begin="{($pos - 1) * 0.15}s" 
                                            dur="0.8s" fill="freeze"/>
                                        <animate attributeName="y" 
                                            from="{180 + $yOffset}" to="{$yPos}" 
                                            begin="{($pos - 1) * 0.15}s" 
                                            dur="0.8s" fill="freeze"/>
                                    </rect>
                                    
                                    <!-- Température au-dessus -->
                                    <text x="{$xPos + 40}" y="{$yPos - 5}" 
                                        font-size="14" font-weight="bold" 
                                        text-anchor="middle" fill="#333">
                                        <xsl:value-of select="$temp"/>°C
                                        <animate attributeName="opacity" 
                                            from="0" to="1" 
                                            begin="{($pos - 1) * 0.15 + 0.4}s" 
                                            dur="0.4s" fill="freeze"/>
                                    </text>
                                    
                                    <!-- Nom de ville -->
                                    <text x="{$xPos + 40}" y="{200 + $yOffset}" 
                                        font-size="11" font-weight="600" 
                                        text-anchor="middle" fill="#555">
                                        <xsl:value-of select="@nom"/>
                                    </text>
                                </xsl:for-each>
                            </xsl:for-each>
                            
                        </svg>
                    </div>
                    
                    <xsl:for-each select="meteo/mesure">
                        <div class="date-section">
                            <div class="date-header">
                                <span>📅</span>
                                <span><xsl:value-of select="@date"/></span>
                            </div>
                            
                            <div class="cities-grid">
                                <xsl:for-each select="ville">
                                    <div class="city-card">
                                        <div class="weather-icon">
                                            <xsl:choose>
                                                <xsl:when test="@temperature &gt;= 35">🔥</xsl:when>
                                                <xsl:when test="@temperature &gt;= 30">🌡️</xsl:when>
                                                <xsl:when test="@temperature &gt;= 25">☀️</xsl:when>
                                                <xsl:when test="@temperature &gt;= 20">🌤️</xsl:when>
                                                <xsl:otherwise>🌥️</xsl:otherwise>
                                            </xsl:choose>
                                        </div>
                                        <h3 class="city-name">
                                            <xsl:value-of select="@nom"/>
                                        </h3>
                                        <div class="temperature">
                                            <xsl:value-of select="@temperature"/>
                                            <span class="degree">°C</span>
                                        </div>
                                        <span>
                                            <xsl:attribute name="class">
                                                <xsl:text>temp-label </xsl:text>
                                                <xsl:choose>
                                                    <xsl:when test="@temperature &gt;= 35">very-hot</xsl:when>
                                                    <xsl:when test="@temperature &gt;= 30">hot</xsl:when>
                                                    <xsl:when test="@temperature &gt;= 25">warm</xsl:when>
                                                    <xsl:when test="@temperature &gt;= 20">mild</xsl:when>
                                                    <xsl:otherwise>cool</xsl:otherwise>
                                                </xsl:choose>
                                            </xsl:attribute>
                                            <xsl:choose>
                                                <xsl:when test="@temperature &gt;= 35">Très Chaud</xsl:when>
                                                <xsl:when test="@temperature &gt;= 30">Chaud</xsl:when>
                                                <xsl:when test="@temperature &gt;= 25">Agréable</xsl:when>
                                                <xsl:when test="@temperature &gt;= 20">Doux</xsl:when>
                                                <xsl:otherwise>Frais</xsl:otherwise>
                                            </xsl:choose>
                                        </span>
                                    </div>
                                </xsl:for-each>
                            </div>
                            
                            <div class="stats-bar">
                                <div class="stat-item">
                                    <div class="stat-value">
                                        <xsl:value-of select="format-number(sum(ville/@temperature) div count(ville), '0.0')"/>°C
                                    </div>
                                    <div class="stat-label">Température Moyenne</div>
                                </div>
                                <div class="stat-item">
                                    <div class="stat-value">
                                        <xsl:for-each select="ville/@temperature">
                                            <xsl:sort select="." data-type="number" order="descending"/>
                                            <xsl:if test="position() = 1">
                                                <xsl:value-of select="."/>°C
                                            </xsl:if>
                                        </xsl:for-each>
                                    </div>
                                    <div class="stat-label">Maximum</div>
                                </div>
                                <div class="stat-item">
                                    <div class="stat-value">
                                        <xsl:for-each select="ville/@temperature">
                                            <xsl:sort select="." data-type="number" order="ascending"/>
                                            <xsl:if test="position() = 1">
                                                <xsl:value-of select="."/>°C
                                            </xsl:if>
                                        </xsl:for-each>
                                    </div>
                                    <div class="stat-label">Minimum</div>
                                </div>
                            </div>
                        </div>
                    </xsl:for-each>
                   
                </div>
            </body>
        </html>
    </xsl:template>
    
    
</xsl:stylesheet>