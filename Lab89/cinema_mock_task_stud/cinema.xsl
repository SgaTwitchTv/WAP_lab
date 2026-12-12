<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:myspace="urn:cinema" exclude-result-prefixes="myspace">

    <xsl:output method="html" indent="yes"/>

    <xsl:template match="/">
        <html>
            <head>
                <title>Cinema</title>
                <link rel="stylesheet" href="cinema.css"/>
            </head>

            <body>
                <h2>Movie list</h2>

                <ul>
                    <xsl:apply-templates select="myspace:cinema/myspace:movie">
                        <xsl:sort select="myspace:rating/@scale" data-type="number" order="descending"/>
                    </xsl:apply-templates>
                </ul>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="myspace:movie">
        <li>
            <strong>Title: </strong><xsl:value-of select="myspace:title"/>
            <ul>
                <li>
                    <strong>Genre: </strong> <xsl:value-of select="@genre"/> <strong> | Rating: </strong> <xsl:value-of select="myspace:rating/@scale"/>
                </li>

                <li>
                    <strong>Screening: </strong> <xsl:apply-templates select="myspace:screening"/>
                </li>

                <li>
                    <span class="muted">
                        <xsl:choose>
                            <xsl:when test="@language">
                                <xsl:text>Original language: </xsl:text>
                                <xsl:value-of select="@language"/>
                            </xsl:when>
                            <xsl:otherwise>Original language not specified</xsl:otherwise>
                        </xsl:choose>
                    </span>
                </li>
            </ul>
        </li>
    </xsl:template>

    <xsl:template match="myspace:screening">
        <xsl:value-of select="."/>
    </xsl:template>

</xsl:stylesheet>