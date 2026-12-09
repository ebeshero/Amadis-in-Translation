<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    xpath-default-namespace="http://www.tei-c.org/ns/1.0"
    xmlns="http://www.w3.org/1999/xhtml"
    exclude-result-prefixes="xs math"
    version="3.0">
    
    <xsl:output method="xhtml" html-version="5" omit-xml-declaration="yes" 
        include-content-type="no" indent="yes"/>
    
    <xsl:variable name="Montalvo" as="document-node()+" 
        select="collection('../XMLandSchemas/Montalvo/?select=*.xml')"/>
    
    <xsl:variable name="Southey" as="document-node()+" 
        select="collection('../XMLandSchemas/Southey/?select=*.xml')"/>
    
    <xsl:template match="/">
        <xsl:result-document href="../docs/rv/rv.html">
        <html>
            <head>
                <title>Montalvo’s Amadís de Gaula and Southey’s Translation</title>
                <link rel="stylesheet" href="rv.css" />
            </head>
            
            <body>
                <h1>Montalvo’s Amadís de Gaula and Southey’s Translation</h1>
                
                <main>
                    <!--change to "cl" for Montalvo and "s" for Southey -->
                    <!--ebb: We'll let the Montalvo collection set the stage for the paired
                    up reading view. -->
                    <xsl:for-each select="$Montalvo">
                        <xsl:sort select="current() ! base-uri() ! tokenize(., '_')[last()] 
                            ! substring-before(., '.xml') ! number()"/>
                        <!--ebb: This sorts the files based on the last number portion of the filename.
                            Montalvo_Amadis_1547_6.xml is trimmed to 6 and cast to a number for sorting. 
                        -->
                    <div class="capitulo">
                        <xsl:apply-templates select="descendant::body/div"/> 
                    </div>
                    </xsl:for-each>
                </main>
            </body>
        </html>
        </xsl:result-document>
    </xsl:template>
    <xsl:template match="div/head">
        <h2><xsl:apply-templates/></h2>
    </xsl:template>
    
    <xsl:template match="argument">
        <section class="argument">
            <xsl:apply-templates/>
        </section>
    </xsl:template>
    
    <xsl:template match="p[not(ancestor::p)] | p[cl]">
        <div class="paragraph">
            <xsl:choose>
               <xsl:when test="cl">
                   <xsl:apply-templates/>
               </xsl:when>
               <xsl:otherwise>
                   <section class="unmarked">
                       <xsl:apply-templates/>
                   </section>
               </xsl:otherwise>
            </xsl:choose>        
        </div>
    </xsl:template>
    <xsl:template match="p[ancestor::p][not(cl)]">
        <span class="nestedP">
            <xsl:apply-templates/>
        </span>
    </xsl:template>
    
    <xsl:template match="cl">
        <!-- ebb: Relocated this from cro's original XSLT  -->
        <section>
            <xsl:attribute name="class">
                <xsl:text>clause</xsl:text>
                
                <xsl:if test="descendant::milestone[@unit='said'][@ana='start']">
                    <xsl:text> dialogue</xsl:text>
                </xsl:if>
            </xsl:attribute>
            
            <span class="locus-id">
                <xsl:value-of select="@xml:id"/>
            </span>
            
            <span class="montalvoText">
                <xsl:if test="$Southey//anchor[@ana='start']
                    [@corresp ! substring-after(., '#')=current()/@xml:id]"> 
                   
                   <xsl:attribute name="title">
                       <xsl:value-of select="$Southey//anchor[@ana='start']
                           [@corresp ! substring-after(., '#')=current()/@xml:id]/following-sibling::node()[not(name() = 'anchor')][following-sibling::anchor[@ana='end'][1]] ! normalize-space()
                           => string-join(' ')"/>
                </xsl:attribute></xsl:if>
                <xsl:apply-templates/>
            </span>
        </section>
    </xsl:template>
    
    
    
    <!-- Styles the Character guys -->
    <xsl:template match="persName">
        <span class="person">
            <xsl:apply-templates/>
        </span>
    </xsl:template>
</xsl:stylesheet>
    
