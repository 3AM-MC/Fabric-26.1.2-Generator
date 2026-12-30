<#-- @formatter:off -->

<#include "../mcitems.ftl">
<#include "../procedures.java.ftl">

/*
 *	MCreator note: This file will be REGENERATED on each build.
 */

package ${package}.init;

@EventBusSubscriber public class ${JavaModName}Fuels {

	@SubscribeEvent public static void furnaceFuelBurnTimeEvent(FurnaceFuelBurnTimeEvent event) {
		<@javacompress>
		ItemStack itemstack = event.getItemStack();
		<#list itemextensions?filter(e -> e.enableFuel) as extension>
			if (itemstack.getItem() == ${mappedMCItemToItem(extension.item)}
			<#if hasProcedure(extension.fuelSuccessCondition)>&& <@procedureOBJToConditionCode extension.fuelSuccessCondition/></#if>)
				<#if hasProcedure(extension.fuelPower)>
					event.setBurnTime((int) <@procedureOBJToNumberCode extension.fuelPower/>);
				<#else>
					event.setBurnTime(${extension.fuelPower.getFixedValue()});
				</#if>
			<#sep>else
		</#list>
		</@javacompress>
	}
}
<#-- @formatter:on -->