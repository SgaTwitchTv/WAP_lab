<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:myspace="http://books.com" exclude-result-prefixes="myspace">

  <xsl:output method="html" indent="yes"/>

  <!-- Match defines where we currently are located in -->
  <!-- Here we are in "root"... -->
  <xsl:template match="/">
    <html>
      <head>
        <title>References</title>
      </head>

      <body>
        <p>References</p>
        <table>
          <thead>
            <tr>
              <th scope="col">Title</th>
              <th scope="col">Author(s)</th>
              <th scope="col">Chapter(s)</th>
            </tr>
          </thead>
          
          <tbody>
            <!-- Here it selects from where to take the data, then the data is taken in the xml and printed in the template created for it, just like functions in cpp for example -->
            <xsl:apply-templates select="myspace:books/myspace:book[@category='IT']">
              <xsl:sort select="myspace:title" data-type="text" order="ascending"/>
            </xsl:apply-templates>
          </tbody>
        </table>
      </body>
    </html>
  </xsl:template>

  <xsl:template match="myspace:book">
    <tr>
      <td>
        <xsl:value-of select="myspace:title"/>
      </td>

      <td>
        <ul>
          <xsl:apply-templates select="myspace:author"/>
        </ul>
      </td>

      <td>
        <table>
          <thead>
            <tr>
              <th scope="col">Number</th>
              <th scope="col">Title</th>
            </tr>
          </thead>

          <tbody>
            <xsl:apply-templates select="myspace:chapter"/>
          </tbody>
        </table>
      </td>
    </tr>
  </xsl:template>

  <xsl:template match="myspace:author">
    <li>
      <xsl:value-of select="."/>
    </li>
  </xsl:template>

  <xsl:template match="myspace:chapter">
    <tr>
      <td>
        <xsl:value-of select="@number"/>
      </td>

      <td>
        <xsl:value-of select="@title"/>
      </td>
    </tr>
  </xsl:template>

  <!-- ...but here we are in myspace:book automatically - so not need to navigate via myspace:publications/myspace:book, since initially we are already there -->
</xsl:stylesheet>