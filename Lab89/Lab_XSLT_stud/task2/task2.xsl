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
              <tr>
                <xsl:value-of />
              </tr>
          </tbody>
        </table>
      </body>
    </html>
  </xsl:template>

  <!-- ...but here we are in myspace:book automatically - so not need to navigate via myspace:publications/myspace:book, since initially we are already there -->
</xsl:stylesheet>