<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/">
    <html>
      <head>
        <meta charset="UTF-8"/>
        <title>Просто домашнее задание</title>
      </head>
      <body>
        <p>Комплекс Курская: всего занятий<xsl:value-of select="count(/timeTable/lessons/lesson[@complex = 'KY'])"/></p>
        <p>Комплекс ВДНХ: всего занятий<xsl:value-of select="count(/timeTable/lessons/lesson[@complex = 'BT'])"/></p>
        <p>Занятий в 10:00<xsl:value-of select="count(/timeTable/lessons/lesson[time = '10:00'])"/></p>
        <p>Занятий в 15:30 <xsl:value-of select="count(/timeTable/lessons/lesson[time = '15:30'])"/>
        </p><p>Занятий в 17:20<xsl:value-of select="count(/timeTable/lessons/lesson[time = '17:20'])"/>
        </p>
        <p><xsl:value-of select="concat('Первое занятие: ', /timeTable/lessons/lesson[1]/theme, ' состоялось ', /timeTable/lessons/lesson[1]/date)"/></p>
        <p><xsl:value-of select="concat('Последнее занятие: ', /timeTable/lessons/lesson[last()]/theme, ' состоялось ', /timeTable/lessons/lesson[last()]/date)"/>
        </p><p> Занятий по DTD<xsl:value-of select="count(/timeTable/lessons/lesson[contains(theme, 'DTD')])"/></p>
        <p> Чётных занятий на Курской<xsl:value-of select="count(/timeTable/lessons/lesson[@complex = 'KY'][@no mod 2 = 0])"/>
        </p><p>
          Нечётных занятий на ВДНХ<xsl:value-of select="count(/timeTable/lessons/lesson[@complex = 'BT'][@no mod 2 = 1])"/>
        </p>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
