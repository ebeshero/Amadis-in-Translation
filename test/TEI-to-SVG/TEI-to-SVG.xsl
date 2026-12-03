<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    xpath-default-namespace="http://www.tei-c.org/ns/1.0"
    xmlns="http://www.w3.org/2000/svg"
    exclude-result-prefixes="xs math"
    version="3.0">
    <!-- ebb: Here's an XSLT file designed to read TEI and output SVG.
        Notice it has an xpath-default-namespace pointing to the TEI namespace. 
        We still need the SVG namespace to control the output in the XSLT root element:
        see the xmlns="http://www.w3.org/2000/svg" 

        I'm setting this up to process a TEI XML file from the Dandandan project last fall.
        This file is showing Season 1 Episode 1 of the Dandandan anime series. 

        Every <div> element is a scene location. You could plot something based on counts 
        of who or what is happening in the div elements: do some document analysis and see what
        makes sense! 
    -->
    
    
    <xsl:variable name="x-spacer" select="200"/>
    <xsl:variable name="y-spacer" select="50"/>
    <!-- Here (above) are the spacer variables we set up for a previous example. Change the numbers so they make sense for your plot. -->
    
    <xsl:output method="xml" indent="yes"/>
    
    
    <xsl:template match="/">
        <!--VIEWBOX--> 
        <svg width="100%" height="600" viewBox="0 0 900 600">
            <desc>SVG created from dialogue in Amadis de Gaula Chapter VI</desc>
            
            <!-- I'm applying transform="translate()" to anticipate that I need a plot with y values in the 500s.
                0,0 will move down the screen to 20, 500. 
            See https://www.w3schools.com/graphics/svg_transformations.asp 
            -->
            <text x="20" y="40" style="font: bold 28px serif;">
                Dialogue by Character (Amadis de Gaula) - Chapter VI
            </text>
            <g transform="translate(20 70)">
                <!-- this selects chapter VI -->
                <xsl:for-each select="descendant::div[@xml:id='M5']">
                    <xsl:variable name="chapter" select="."/>
                    <g class="event">
                        <xsl:variable name="xPos" select="position() * $x-spacer"/> 
                        <!-- find unique speakers from each <milestone> in Montalvo -->
                        <xsl:variable name="speakers" as="xs:string+"
                            select="descendant::milestone[@unit='said'][@ana='start'][@resp]/@resp
                            ! string() => distinct-values()"/>
                        
                        <!-- What will you plot ? Let's play with the stage elements, which show a change of setting. What are the changes in setting?-->
                        
                        <!-- Set up SVG element(s) to work with... I'm going to plot the distinct locations in each div, each in a circle. -->
                        
                        <!-- speakers instead of yours -->
                        <xsl:for-each select="$speakers">
                            <xsl:sort select="."/>
                            <g class="locations">  
                                <xsl:comment><xsl:value-of select="current()"/></xsl:comment>
                                <!-- Let's plot a small circle for each location 
                                    and superimpose the location name on the circle.  -->
                                
                                <!-- vertical position for speakers -->
                                <xsl:variable name="yPos" select="position() * $y-spacer"/>
                                <xsl:variable name="speaker" select="."/>
                                
                                <!-- counts speeches -->
                                <xsl:variable name="dialogueCount"
                                    select="count($chapter//milestone
                                    [@unit='said'][@ana='start'][@resp = $speaker])"/>
                                
                                <!-- character names! -->
                                <text x="{$xPos}" y="{$yPos}"
                                    style="font: 16px serif;">
                                    <xsl:choose>
                                        <xsl:when test="$speaker = '#anon'">
                                            Anonymous
                                        </xsl:when>
                                        <xsl:otherwise>
                                            <xsl:value-of select="replace(
                                                substring-after($speaker, '#'),
                                                '_', ' ')"/>
                                        </xsl:otherwise>
                                    </xsl:choose>
                                </text>
                                
                                <!-- made them rectangles instead of Dr. B's circles. -->
                                <rect x="{$xPos + 100}"
                                    y="{$yPos - 20}"
                                    width="{$dialogueCount * 10}"
                                    height="25"
                                    fill="thistle"/>
                                
                                <!-- displays the number of the speech. -->
                                <text x="{$xPos + 110 + ($dialogueCount * 10)}"
                                    y="{$yPos}"
                                    style="font: 16px serif;">
                                    <xsl:value-of select="$dialogueCount"/>
                                </text>
                            </g>
                        </xsl:for-each>
                    </g>
                </xsl:for-each>
            </g>
        </svg>  
    </xsl:template>
</xsl:stylesheet>