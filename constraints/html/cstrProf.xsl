<?xml version="1.0"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="html"></xsl:output>
<xsl:template match="/">
<html>
<head>
<title>VCS Constraint Profiling</title>
<link rel="stylesheet" type="text/css" href="mktree.css"/>
<script type="text/javascript" src="mktree.js"></script>
</head>
<xsl:apply-templates/>
</html>
</xsl:template>

<xsl:template match="cnst_profile">
  <body>
    <h1>VCS Constraint Profiling</h1>
    <p>
      Total user time: <xsl:value-of select="total_utime"/> seconds
    </p>
    <p>
      Total system time: <xsl:value-of select="total_stime"/> seconds
    </p>
    <p>
      Total randomize time: <xsl:value-of select="total_randomize_utime"/> seconds
    </p>
    <p>
      Total randomize count: <xsl:value-of select="total_randomize_count"/>
    </p>
    <p>
      Largest memory increment: <xsl:value-of select="largest_inc_mem"/> KB
    </p>
    <xsl:apply-templates select="top_utime_randomize"/>
    <p/>
    <xsl:apply-templates select="top_agregate_utime_randomize"/>
    <p/>
    <xsl:apply-templates select="top_utime_partition"/>
    <p/>
    <xsl:apply-templates select="top_agregate_utime_part"/>
    <p/>
    <xsl:apply-templates select="top_mem_randomize"/>
    <p/>
    <xsl:apply-templates select="top_mem_line_randomize"/>
    <p/>
    <xsl:apply-templates select="top_context_profile_info"/>
    <p/>
    <xsl:apply-templates select="top_BDD_partition"/>
  </body>
</xsl:template>

<xsl:template match="top_context_profile_info">
  <table border="1">
    <caption>Constraint solver profile</caption>
    <tr>
      <th>Solver</th>
      <th>Time (sec)</th>
    </tr>
    <xsl:apply-templates/>
  </table>
</xsl:template>

<xsl:template match="context_profile_info">
  <tr>
    <td align="left"><xsl:value-of select="solver"/></td>
    <td align="right"><xsl:value-of select="ttime"/></td>
  </tr>
</xsl:template>

<xsl:template match="top_utime_randomize">
  <table border="1">
    <caption>Top randomize calls based on cpu runtime</caption>
    <tr>
      <th>File:line@visit</th>
      <th>serial#</th>
      <th>time (sec)</th>
      <th>variables</th>
      <th>constraints</th>
      <th>cnst blocks</th>
    </tr>
    <xsl:apply-templates/>
  </table>
</xsl:template>

<xsl:template match="utime_randomize">
  <tr>
    <xsl:choose>
      <xsl:when test="boolean(document('trace.xml'))">
	<td><a href="trace.xml#randomize_{file}:{line}@{visit}"><xsl:value-of select="file"/>:<xsl:value-of select="line"/>@<xsl:value-of select="visit"/></a></td>
      </xsl:when>                              
      <xsl:otherwise>
	<td align="right"><xsl:value-of select="file"/>:<xsl:value-of select="line"/>@<xsl:value-of select="visit"/></td>
      </xsl:otherwise>
    </xsl:choose>
    <td align="right"><xsl:value-of select="serial"/></td>
    <td align="right"><xsl:value-of select="utime"/></td>
    <td align="right"><xsl:value-of select="vars"/></td>
    <td align="right"><xsl:value-of select="cons"/></td>
    <td align="right"><xsl:value-of select="cblks"/></td>
  </tr>
</xsl:template>

<xsl:template match="top_mem_randomize">
  <table border="1">
    <caption>Top randomize calls based on memory increment</caption>
    <tr>
      <th>File:line@visit</th>
      <th>serial#</th>
      <th>mem incr (KB)</th>
      <th>variables</th>
      <th>constraints</th>
      <th>cnst blocks</th>
    </tr>
    <xsl:apply-templates/>
  </table>
</xsl:template>

<xsl:template match="mem_randomize">
  <tr>
    <xsl:choose>
      <xsl:when test="boolean(document('trace.xml'))">
	<td><a href="trace.xml#randomize_{file}:{line}@{visit}"><xsl:value-of select="file"/>:<xsl:value-of select="line"/>@<xsl:value-of select="visit"/></a></td>
      </xsl:when>                              
      <xsl:otherwise>
	<td align="right"><xsl:value-of select="file"/>:<xsl:value-of select="line"/>@<xsl:value-of select="visit"/></td>
      </xsl:otherwise>
    </xsl:choose>
    <td align="right"><xsl:value-of select="serial"/></td>
    <td align="right"><xsl:value-of select="mem"/></td>
    <td align="right"><xsl:value-of select="vars"/></td>
    <td align="right"><xsl:value-of select="cons"/></td>
    <td align="right"><xsl:value-of select="cblks"/></td>
  </tr>
</xsl:template>

<xsl:template match="top_utime_partition">
  <table border="1">
    <caption>Top partitions based on cpu time</caption>
    <tr>
      <th>File:line@visit</th>
      <th>Rand.Partition</th>
      <th>cpu time (sec)</th>
      <th>variables</th>
      <th>constraints</th>
      <th>cnst blocks</th>
    </tr>
    <xsl:apply-templates/>
  </table>
</xsl:template>

<xsl:template match="utime_partition">
  <tr>
    <td><xsl:value-of select="file"/>:<xsl:value-of select="line"/>@<xsl:value-of select="visit"/></td>
    <xsl:choose>
      <xsl:when test="boolean(document('trace.xml'))">
	<xsl:variable name="amper">
	  <xsl:text>&amp;</xsl:text>
	</xsl:variable>
	<td align="right"><a href="trace.xml?golist=tree_{serial}{$amper}goitem=rand_{serial}_gp_{partition_id}"><xsl:value-of select="serial"/>.<xsl:value-of select="partition_id"/></a></td>
      </xsl:when>                              
      <xsl:otherwise>
	<td align="right"><xsl:value-of select="serial"/>.<xsl:value-of select="partition_id"/></td>
      </xsl:otherwise>
    </xsl:choose>
    <td align="right"><xsl:value-of select="utime"/></td>
    <td align="right"><xsl:value-of select="vars"/></td>
    <td align="right"><xsl:value-of select="cons"/></td>
    <td align="right"><xsl:value-of select="cblks"/></td>
  </tr>
</xsl:template>

<xsl:template match="top_BDD_partition">
  <table border="1">
    <caption>Top partitions based on BDD size</caption>
    <tr>
      <th>File:line@visit</th>
      <th>Rand.Partition</th>
      <th>peak BDD size</th>
      <th>final BDD size</th>
      <th>variables</th>
      <th>constraints</th>
      <th>cnst blocks</th>
    </tr>
    <xsl:apply-templates/>
  </table>
</xsl:template>

<xsl:template match="BDD_partition">
  <tr>
    <td><xsl:value-of select="file"/>:<xsl:value-of select="line"/>@<xsl:value-of select="visit"/></td>
    <xsl:choose>
      <xsl:when test="boolean(document('trace.xml'))">
	<xsl:variable name="amper">
	  <xsl:text>&amp;</xsl:text>
	</xsl:variable>
	<td align="right"><a href="trace.xml?golist=tree_{serial}{$amper}goitem=rand_{serial}_gp_{partition_id}"><xsl:value-of select="serial"/>.<xsl:value-of select="partition_id"/></a></td>
      </xsl:when>                              
      <xsl:otherwise>
	<td align="right"><xsl:value-of select="serial"/>.<xsl:value-of select="partition_id"/></td>
      </xsl:otherwise>
    </xsl:choose>
    <td align="right"><xsl:value-of select="peak_bdd_size"/></td>
    <td align="right"><xsl:value-of select="final_bdd_size"/></td>
    <td align="right"><xsl:value-of select="vars"/></td>
    <td align="right"><xsl:value-of select="cons"/></td>
    <td align="right"><xsl:value-of select="cblks"/></td>
  </tr>
</xsl:template>

<xsl:template match="top_agregate_utime_randomize">
  <p/>Top randomize calls based on cumulative cpu runtime
  <table border="1">
    <tr>
      <th>File:line</th>
      <th>calls</th>
      <th>time (sec)</th>
    </tr>
    <xsl:apply-templates/>
  </table>
</xsl:template>

<xsl:template match="agregate_utime_randomize">
  <tr>
    <td><xsl:value-of select="file"/>:<xsl:value-of select="line"/></td>
    <td align="right"><xsl:value-of select="calls"/></td>
    <td align="right"><xsl:value-of select="utime"/></td>
  </tr>
</xsl:template>

<xsl:template match="top_agregate_utime_part">
  <p/>Top randomize partitions based on cumulative cpu runtime
  <table border="1">
    <tr>
      <th>File:line:part</th>
      <th>calls</th>
      <th>time (sec)</th>
    </tr>
    <xsl:apply-templates/>
  </table>
</xsl:template>

<xsl:template match="agregate_utime_part">
  <tr>
    <td><xsl:value-of select="file"/>:<xsl:value-of select="line"/>:<xsl:value-of select="part"/></td>
    <td align="right"><xsl:value-of select="calls"/></td>
    <td align="right"><xsl:value-of select="utime"/></td>
  </tr>
</xsl:template>

<xsl:template match="top_mem_line_randomize">
  <p/>Top recurring randomize calls based on memory increment
  <table border="1">
    <tr>
      <th>File:line</th>
      <th>calls</th>
      <th>mem incr (KB)</th>
    </tr>
    <xsl:apply-templates/>
  </table>
</xsl:template>

<xsl:template match="mem_line_randomize">
  <tr>
    <td><xsl:value-of select="file"/>:<xsl:value-of select="line"/></td>
    <td align="right"><xsl:value-of select="calls"/></td>
    <td align="right"><xsl:value-of select="mem"/></td>
  </tr>
</xsl:template>

</xsl:stylesheet>
