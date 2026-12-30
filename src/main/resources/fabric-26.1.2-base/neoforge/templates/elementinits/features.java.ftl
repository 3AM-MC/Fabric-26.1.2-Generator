<#-- @formatter:off -->

/*
 *    MCreator note: This file will be REGENERATED on each build.
 */

package ${package}.init;

public class ${JavaModName}Features {

	public static final DeferredRegister<Feature<?>> REGISTRY = DeferredRegister.create(Registries.FEATURE, ${JavaModName}.MODID);

	<#list features as feature>
	public static final DeferredHolder<Feature<?>, Feature<?>> ${feature.getModElement().getRegistryNameUpper()} =
		REGISTRY.register("${feature.getModElement().getRegistryName()}", ${feature.getModElement().getName()}Feature::new);
	</#list>

}

<#-- @formatter:on -->