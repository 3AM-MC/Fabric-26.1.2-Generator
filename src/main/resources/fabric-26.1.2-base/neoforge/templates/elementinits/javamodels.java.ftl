<#-- @formatter:off -->

/*
 *    MCreator note: This file will be REGENERATED on each build.
 */

package ${package}.init;

<#assign specialentities = w.getGElementsOfType("specialentity")>
@EventBusSubscriber(Dist.CLIENT) public class ${JavaModName}Models {
	<#list specialentities as entity>
	public static final ModelLayerLocation ${entity.getModElement().getRegistryNameUpper()}_LAYER_LOCATION =
			new ModelLayerLocation(Identifier.parse("${modid}:<#if entity.isBoatChestVariant()>chest_</#if>boat/${entity.getModElement().getRegistryName()}"), "main");
	</#list>

	@SubscribeEvent public static void registerLayerDefinitions(EntityRenderersEvent.RegisterLayerDefinitions event) {
		<#list javamodels as model>
		event.registerLayerDefinition(${model.getReadableName()}.LAYER_LOCATION, ${model.getReadableName()}::createBodyLayer);
		</#list>
		<#list specialentities as entity>
		event.registerLayerDefinition(${entity.getModElement().getRegistryNameUpper()}_LAYER_LOCATION, <#if entity.isAnyRaft()>Raft<#else>Boat</#if>Model::create${entity.entityType}Model);
		</#list>
	}

}

<#-- @formatter:on -->