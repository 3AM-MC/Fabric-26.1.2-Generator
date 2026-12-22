<#--
 # This file is part of Fabric-Generator-MCreator.
 # Copyright (C) 2012-2020, Pylo
 # Copyright (C) 2020-2025, Pylo, opensource contributors
 # Copyright (C) 2020-2026, Goldorion, opensource contributors
-->

<#-- @formatter:off -->
/*
 *	MCreator note: This file will be REGENERATED on each build.
 */

<#macro makeBiomeSelector biomesList>
	<#local selectorMethod = "includeByKey">
	<#local resourceKey = "ResourceKey">
	<#local filteredBiomes = w.filterBrokenReferences(biomesList)>
	<#if filteredBiomes?has_content>
		<#list filteredBiomes as restrictionBiome>
			<#if restrictionBiome?contains("#")>
				<#local selectorMethod = "tag">
				<#local resourceKey = "TagKey">
				<#break>
			</#if>
		</#list>
		BiomeSelectors.${selectorMethod}(
			<#list filteredBiomes as restrictionBiome>
				${resourceKey}.create(Registries.BIOME, Identifier.parse("${restrictionBiome?replace("#", "")}"))<#sep>,
			</#list>
		)
	<#else>
		BiomeSelectors.all()
	</#if>
</#macro>

<#assign hasStructureFeatureClass = w.getElementsOfType("feature")?filter(e -> e.getMetadata("has_nbt_structure")??)?size != 0>

package ${package}.init;

<@javacompress>
public class ${JavaModName}Features {

	public static void load() {
		<#-- 1. Alle Feature-Elemente -->
		<#list w.getElementsOfType("feature") as featureElement>
			<#assign feature = featureElement.getGeneratableElement()>
			<#if feature.hasGenerationConditions()>
				register("${featureElement.getRegistryName()}", new ${featureElement.getName()}Feature()<#if feature.hasPlacedFeature()>,
					${featureElement.getName()}Feature.GENERATE_BIOMES, GenerationStep.Decoration.${generator.map(feature.generationStep, "generationsteps")?upper_case}</#if>);
			<#elseif feature.hasPlacedFeature()>
				BiomeModifications.addFeature(
					<@makeBiomeSelector feature.restrictionBiomes/>,
					GenerationStep.Decoration.${generator.map(feature.generationStep, "generationsteps")?upper_case},
					ResourceKey.create(Registries.PLACED_FEATURE, Identifier.fromNamespaceAndPath(${JavaModName}.MODID, "${featureElement.getRegistryName()}"))
				);
			</#if>
		</#list>

		<#-- 2. Custom StructureFeature für .nbt-Strukturen -->
		<#if hasStructureFeatureClass>
			register("structure_feature", new StructureFeature(StructureFeatureConfiguration.CODEC));
		</#if>

		<#-- 3. Alle Erz-Blöcke mit Weltgenerierung -->
		<#list w.getElementsOfType("block") as blockElement>
			<#assign block = blockElement.getGeneratableElement()>
			<#if (block.generateFeature!false) || (block.hasGenerationConditions?? && block.hasGenerationConditions())>
				BiomeModifications.addFeature(
					<@makeBiomeSelector block.restrictionBiomes/>,
					GenerationStep.Decoration.UNDERGROUND_ORES,
					ResourceKey.create(Registries.PLACED_FEATURE, Identifier.fromNamespaceAndPath(${JavaModName}.MODID, "${blockElement.getRegistryName()}"))
				);
			</#if>
		</#list>

		<#-- 4. Alle Pflanzen mit Weltgenerierung -->
		<#list w.getElementsOfType("plant") as plantElement>
			<#assign plant = plantElement.getGeneratableElement()>
			<#if (plant.generateFeature!false) || (plant.hasGenerationConditions?? && plant.hasGenerationConditions())>
				BiomeModifications.addFeature(
					<@makeBiomeSelector plant.restrictionBiomes/>,
					GenerationStep.Decoration.VEGETAL_DECORATION,
					ResourceKey.create(Registries.PLACED_FEATURE, Identifier.fromNamespaceAndPath(${JavaModName}.MODID, "${plantElement.getRegistryName()}"))
				);
			</#if>
		</#list>
	}

	private static void register(String registryname, Feature feature, Predicate<BiomeSelectionContext> biomes, GenerationStep.Decoration stage) {
		register(registryname, feature);
	 	BiomeModifications.addFeature(biomes, stage, ResourceKey.create(Registries.PLACED_FEATURE, Identifier.fromNamespaceAndPath(${JavaModName}.MODID, registryname)));
	}

	private static void register(String registryname, Feature feature) {
		Registry.register(BuiltInRegistries.FEATURE, Identifier.fromNamespaceAndPath(${JavaModName}.MODID, registryname), feature);
	}
}
</@javacompress>
<#-- @formatter:on -->
