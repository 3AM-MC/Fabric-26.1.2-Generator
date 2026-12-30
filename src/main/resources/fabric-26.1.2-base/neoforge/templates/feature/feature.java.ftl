<#-- @formatter:off -->
<#include "../procedures.java.ftl">

package ${package}.world.features;

<#assign configuration = generator.map(featuretype, "features", 1)>

<@javacompress>
public class ${name}Feature extends ${generator.map(featuretype, "features")} {

	public ${name}Feature() {
		super(${configuration}.CODEC);
	}

	public boolean place(FeaturePlaceContext<${configuration}> context) {
		<#if hasProcedure(data.generateCondition)>
		<#-- #4781 - we need to use WorldGenLevel instead of Level, or one can run incompatible procedures in condition -->
		WorldGenLevel world = context.level();
		int x = context.origin().getX();
		int y = context.origin().getY();
		int z = context.origin().getZ();
		if (!<@procedureOBJToConditionCode data.generateCondition/>)
			return false;
		</#if>

		return super.place(context);
	}
}</@javacompress>