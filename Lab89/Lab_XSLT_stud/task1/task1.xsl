<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:myspace="http://www.publications.com" exclude-result-prefixes="myspace">

  <xsl:output method="html" indent="yes"/>

  <!-- Match defines where we currently are located in -->
  <!-- Here we are in "root"... -->
  <xsl:template match="/">
    <html>
      <head>
        <title>References</title>
        <link rel="stylesheet" href="style.css"/>
      </head>

      <body>
        <h2>References</h2>
        <xsl:apply-templates select="myspace:publications/*"/>
      </body>
    </html>
  </xsl:template>

  <!-- ...but here we are in myspace:book automatically - so not need to navigate via myspace:publications/myspace:book, since initially we are already there -->
  <xsl:template match="myspace:book">
    <table border="1">
      <thead>
        <tr>
          <th scope="col">Title</th>
          <th scope="col">Author</th>
          <th scope="col">Country</th>
        </tr>
      </thead>

      <tbody>
        <tr>
          <td>
            <!-- value-of is an XSLT instruction. myspace:title is an expression selecting an xml element -->
            <xsl:value-of select="myspace:title"/>
            <!-- Here it means: select this *title* and write its text into the output -->
          </td>
          <td>
            <xsl:value-of select="myspace:author"/>
          </td>
          <td>
            <xsl:value-of select="myspace:country"/>
          </td>
        </tr>
      </tbody>
    </table>
  </xsl:template>

  <!-- And here we go for the magazine -->
  <xsl:template match="myspace:magazine">
    <table border="1">
      <thead>
        <tr>
          <th scope="col">Title</th>
          <th scope="col">Year</th>
          <th scope="col">Issue</th>
        </tr>
      </thead>

      <tbody>
        <tr>
          <td class="title">
            <xsl:value-of select="myspace:title"/>
          </td>
          <td>
            <xsl:value-of select="@year"/>
          </td>
          <td>
            <a href="https://ww2.mini.pw.edu.pl/">
              <xsl:value-of select="@issue"/>
            </a>
          </td>
        </tr>
      </tbody>
    </table>
  </xsl:template>
  
</xsl:stylesheet>