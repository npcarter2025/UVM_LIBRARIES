<?xml version="1.0" encoding="ISO-8859-1"?>
<!DOCTYPE xsl:stylesheet [ <!ENTITY nbsp "&#160;"> ]>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="html"></xsl:output>
<xsl:template match="/">
<html>
<head>
<title>VCS Constraints Solver Trace</title>
<link rel="stylesheet" type="text/css" href="mktree.css"/>
<script type="text/javascript" src="mktree.js"></script>
</head>
<xsl:apply-templates/>
</html>
</xsl:template>

<xsl:template match="trace">
<body>
<xsl:apply-templates/>
</body>
</xsl:template>

<xsl:template match="randomize_result">
  <xsl:if test ="*[.!='']">
    <li>Randomize result:
      <UL>
      <xsl:apply-templates/>
      </UL>
    </li>
  </xsl:if>
</xsl:template>

<xsl:template match="fog_static_solved">
  <li>Static solved variables:
    <UL>
      <xsl:apply-templates/>
    </UL>
  </li>
</xsl:template>

<xsl:template match="when_decision">
  <li> Turning when_block <xsl:value-of select="when_id"/> ::
    <xsl:choose>
      <xsl:when test="when_mode = 'ON'">
	<FONT COLOR="#008000"> &nbsp; <xsl:value-of select="when_mode"/></FONT>
      </xsl:when>
      <xsl:when test="when_mode = 'OFF'">
	<FONT COLOR="#FF0000"> &nbsp; <xsl:value-of select="when_mode"/></FONT>
      </xsl:when>
      <xsl:otherwise>
	&nbsp; <xsl:value-of select="when_mode"/>
      </xsl:otherwise>
    </xsl:choose>
    <xsl:value-of select="when_determinant"/>
    <xsl:apply-templates select="when_content"/>
  </li>
</xsl:template>

<xsl:template match="unfiltered">
  <li>Unfiltered constraint problem in
    <xsl:choose>
      <xsl:when test="elaboration_phase = 0">
        allocation phase <xsl:value-of select="allocation_phase"/>
      </xsl:when>
      <xsl:otherwise>
        allocation phase <xsl:value-of select="allocation_phase"/> elaboration phase <xsl:value-of select="elaboration_phase"/>
      </xsl:otherwise>
    </xsl:choose>
    <UL>
      <xsl:apply-templates select="constraint_block"/>
      <xsl:apply-templates select="when_block"/>
    </UL>
  </li>
</xsl:template>

<xsl:template match="filtered">
  <li>Filtered constraint problem in 
    <xsl:choose>
      <xsl:when test="elaboration_phase = 0">
	allocation phase <xsl:value-of select="allocation_phase"/>
      </xsl:when>
      <xsl:otherwise>
	allocation phase <xsl:value-of select="allocation_phase"/> elaboration phase <xsl:value-of select="elaboration_phase"/>
      </xsl:otherwise>
    </xsl:choose>
    <UL>
      <xsl:apply-templates select="constraint_block"/>
      <xsl:apply-templates select="when_block"/>
    </UL>
  </li>
<xsl:apply-templates select="GP_problem"/>
<xsl:apply-templates select="fog_fp_scalar_problem"/>
</xsl:template>

<xsl:template match="GP_problem">
  <li>Solving Problem:
  <UL>
      <xsl:apply-templates/>
  </UL>
  </li>
</xsl:template>

<xsl:template match="when_fe_iter">
  <li>Problem Generation Iteration <xsl:value-of select="when_fe_iter_count"/>:
  <UL>
    <xsl:apply-templates/>
  </UL>
  </li>
</xsl:template>

<xsl:template match="constructor_call">
  <li>Calling constructor for object <xsl:value-of select="constructor_object"/>
  <UL>
    <li>Function called: <xsl:value-of select="function_called"/></li>
    <li>Actual Evaluation: <xsl:value-of select="function_actual"/></li>
  </UL>
  </li>
</xsl:template>

<xsl:template match="constructed_object">
  <li>Constructed object <xsl:value-of select="constructed_object_name"/> with id <xsl:value-of select="constructed_object_id"/>
  </li>
</xsl:template>

<xsl:template match="aliased_object">
  <li>Aliased object <xsl:value-of select="aliased_object_name"/> with id <xsl:value-of select="aliased_object_id"/>
  </li>
</xsl:template>

<xsl:template match="discharging_object">
  <li>Discharging object <xsl:value-of select="discharging_object_type"/> <xsl:value-of select="discharging_object_name"/> 
  </li>
</xsl:template>

<xsl:template match="object_array_resize">
  <li>New size of object array <xsl:value-of select="object_array_name"/> = <xsl:value-of select="object_array_size"/> 
  </li>
</xsl:template>

<xsl:template match="randomize_content">
  <xsl:apply-templates/>
</xsl:template>

<xsl:template match="nested_randomize">
  <li><a name="randomize_{file}:{line}@{visit}">Nested Randomize <xsl:value-of select="file"/>:<xsl:value-of select="line"/>@<xsl:value-of select="visit"/></a>
    class <xsl:value-of select="class"/>,
    serial <xsl:value-of select="randomize_serial"/>,
    time <xsl:value-of select="randomize_utime"/> seconds,
    start mem <xsl:value-of select="randomize_start_mem"/> KB,
    end mem <xsl:value-of select="randomize_end_mem"/> KB
    <UL>
      <li>RNG state: <xsl:value-of select="RNG_state"/></li>
      <li>Number of FE blocks: <xsl:value-of select="fe_blocks"/></li>
      <xsl:apply-templates select="randomize_content"/>
    </UL>
  </li>
</xsl:template>

<xsl:template match="Randomize">
  <ul class="mktree" ID="tree_{randomize_serial}">
  <li><a name="randomize_{file}:{line}@{visit}">Randomize <xsl:value-of select="file"/>:<xsl:value-of select="line"/>@<xsl:value-of select="visit"/></a>
    class <xsl:value-of select="class"/>,
    serial <xsl:value-of select="randomize_serial"/>,
    time <xsl:value-of select="randomize_utime"/> seconds,
    start mem <xsl:value-of select="randomize_start_mem"/> KB,
    end mem <xsl:value-of select="randomize_end_mem"/> KB
    <UL>
      <li>RNG state: <xsl:value-of select="RNG_state"/></li>
      <li>Number of FE blocks: <xsl:value-of select="fe_blocks"/></li>
      <xsl:apply-templates select="randomize_content"/>
    </UL>
  </li>
  </ul>
</xsl:template>

<xsl:template match="gp_fail_problem">
  <li><xsl:value-of select="gp_mode"/> failed for problem:
    <UL>
      <xsl:apply-templates select="rand_var_list"/>
      <xsl:apply-templates select="constraint_block_list"/>
    </UL>
  </li>
</xsl:template>

<xsl:template match="gp_timeout_problem">
  <li><xsl:value-of select="gp_mode"/> timed out for problem:
    <UL>
      <xsl:apply-templates select="rand_var_list"/>
      <xsl:apply-templates select="constraint_block_list"/>
    </UL>
  </li>
</xsl:template>

<xsl:template match="gp_fail_normal_constraint">
  <li><xsl:value-of select="gp_mode"/> failed for constraints:
    <UL>
      <xsl:apply-templates select="gp_debug_partial_constraints"/>
    </UL>
  </li>
</xsl:template>

<xsl:template match="gp_debug_partial_constraints">
  <xsl:apply-templates/>
</xsl:template>

<xsl:template match="fog_fp_scalar_problem">
  <li>Scalar problem
    <UL>
      <xsl:apply-templates select="function_eval"/>
      <xsl:apply-templates select="GP_problem"/>
      <xsl:apply-templates select="partition"/>
      <xsl:apply-templates select="randomize_result"/>
      <xsl:apply-templates select="gp_fail_problem"/>
      <xsl:apply-templates select="gp_fail_normal_constraint"/>
      <xsl:apply-templates select="gp_timeout_problem"/>
    </UL>
  </li>
</xsl:template>

<xsl:template match="function_eval">
  <li>Function called: <xsl:value-of select="function_called"/>
    <UL>
      <li>Actual Evaluation: <xsl:value-of select="function_actual"/></li>
      <li>Return Value: <xsl:value-of select="function_return_value"/></li>
    </UL>
  </li>
</xsl:template>

<xsl:template match="partition">
  <li ID="rand_{randomize_serial}_gp_{partition_id}"><a name="rand_{randomize_serial}_gp_{partition_id}">Solving
      Randomize <xsl:value-of select="randomize_serial"/>
      Partition <xsl:value-of select="partition_id"/> :
    <xsl:value-of select="partition_solve_time"/> seconds,
    solver_mode = <xsl:value-of select="solver_mode"/>, 
    start mem = <xsl:value-of select="partition_start_mem"/> KB,
    end mem = <xsl:value-of select="partition_end_mem"/> KB</a>
    <UL>
      <li>RNG state: <xsl:value-of select="RNG_state"/></li>
      <xsl:apply-templates select="rand_var_list"/>
      <xsl:apply-templates select="constraint_block_list"/>
    </UL>
  </li>
</xsl:template>

<xsl:template match="constraint_block_list">
<li>constraints:
<UL>
<xsl:apply-templates/>
</UL>
</li>
</xsl:template>


<xsl:template match="when_member">
  <LI> <xsl:value-of select="when_member_type"/>: <xsl:value-of select="when_member_name"/>
    <xsl:choose>
      <xsl:when test="when_member_mode = 'ON'">
	<FONT COLOR="#008000"> &nbsp; <xsl:value-of select="when_member_mode"/></FONT>
      </xsl:when>
      <xsl:when test="when_member_mode = 'OFF'">
	<FONT COLOR="#FF0000"> &nbsp; <xsl:value-of select="when_member_mode"/></FONT>
      </xsl:when>
      <xsl:when test="when_member_mode = 'turning OFF'">
	<FONT COLOR="#FF0000"> &nbsp; <xsl:value-of select="when_member_mode"/></FONT>
      </xsl:when>
      <xsl:otherwise>
	&nbsp; <xsl:value-of select="when_member_mode"/>
      </xsl:otherwise>
    </xsl:choose>
  </LI>
</xsl:template>

<xsl:template match="when_members">
  <LI>members:
    <UL>
      <xsl:apply-templates select="when_member"/>
    </UL>
  </LI>
</xsl:template>

<xsl:template match="when_removed_constraints">
  <LI><FONT COLOR="#FF0000">Removing constraints:</FONT>
    <UL>
      <xsl:apply-templates select="constraint_block"/>
    </UL>
  </LI>
</xsl:template>

<xsl:template match="when_content_constraints">
  <LI>constraints:
    <UL>
      <xsl:apply-templates select="constraint_block"/>
    </UL>
  </LI>
</xsl:template>

<xsl:template match="when_content">
  <UL>
    <xsl:apply-templates select="when_members"/>
    <xsl:apply-templates select="when_removed_constraints"/>
    <xsl:apply-templates select="when_content_constraints"/>
  </UL>
</xsl:template>

<xsl:template match="when_block">
  <LI>
    when_block <xsl:value-of select="when_id"/>
    <xsl:choose>
      <xsl:when test="when_mode = 'ON'">
	<FONT COLOR="#008000"> &nbsp; <xsl:value-of select="when_mode"/></FONT>
      </xsl:when>
      <xsl:when test="when_mode = 'OFF'">
	<FONT COLOR="#FF0000"> &nbsp; <xsl:value-of select="when_mode"/></FONT>
      </xsl:when>
      <xsl:otherwise>
	&nbsp; <xsl:value-of select="when_mode"/>
      </xsl:otherwise>
    </xsl:choose>
    ::
    <xsl:value-of select="when_determinant"/>
    <xsl:apply-templates select="when_content"/>
  </LI>
</xsl:template>

<xsl:template match="constraint_block">
  <LI>
    <xsl:value-of select="constraint_block_type"/> <xsl:value-of select="block_name"/> : 
    <xsl:choose>
      <xsl:when test="constraint_mode = 'ON'">
	<FONT COLOR="#008000">constraint_mode = <xsl:value-of select="constraint_mode"/></FONT>
      </xsl:when>
      <xsl:otherwise>
	<FONT COLOR="#FF0000">constraint_mode = <xsl:value-of select="constraint_mode"/></FONT>
      </xsl:otherwise>
    </xsl:choose>
    <xsl:if test="file[.!='']">
      (<xsl:value-of select="file"/>:<xsl:value-of select="line"/>)
    </xsl:if>
    <xsl:for-each select="constraint">
    <pre><xsl:value-of select="constraint_content"/></pre>
    </xsl:for-each>
  </LI>
</xsl:template>

<xsl:template match="rand_var_list">
<li>variables:
<UL>
<xsl:apply-templates/>
</UL>
</li>
</xsl:template>

<xsl:template match="rand_var">
<LI>
  <xsl:value-of select="rand_type"/>&nbsp;
  <xsl:choose>
    <xsl:when test="rand_value[.!='']">
      <xsl:value-of select="rand_name"/> = <xsl:value-of select = "rand_value"/>;
    </xsl:when>
    <xsl:otherwise>
      <xsl:value-of select="rand_name"/>;
    </xsl:otherwise>  
  </xsl:choose>
    <xsl:choose>
      <xsl:when test="rand_mode = 'ON'">
	<FONT COLOR="#008000">rand_mode = <xsl:value-of select="rand_mode"/></FONT>
      </xsl:when>
      <xsl:when test="rand_mode = 'OFF'">
	<FONT COLOR="#FF0000">rand_mode = <xsl:value-of select="rand_mode"/></FONT>
      </xsl:when>
    </xsl:choose>
</LI>
</xsl:template>

<xsl:template match="assignment">
<LI>
<xsl:value-of select="rand_name"/>
=
<xsl:value-of select="rand_value"/>
</LI>
</xsl:template>

<xsl:template match="simulation">
  <pre><xsl:value-of select="."/></pre>
</xsl:template>

</xsl:stylesheet>
