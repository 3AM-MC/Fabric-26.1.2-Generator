<#-- @formatter:off -->

/*
 *    MCreator note: This file will be REGENERATED on each build.
 */

package ${package}.init;

<#assign hasTintedBlocks = false>
<#list blocks as block>
	<#if block.getModElement().getTypeString() == "block">
		<#if block.tintType != "No tint">
			<#assign hasTintedBlocks = true>
		</#if>
	<#elseif block.getModElement().getTypeString() == "plant">
		<#if block.tintType != "No tint">
			<#assign hasTintedBlocks = true>
		</#if>
	</#if>
</#list>

<#assign chunks = blocks?chunk(2500)>
<#assign has_chunks = chunks?size gt 1>

<#assign signs = w.getGElementsOfType("block")?filter(e -> e.isSign())>

<#if signs?size != 0>@EventBusSubscriber </#if>public class ${JavaModName}Blocks {

	public static final DeferredRegister.Blocks REGISTRY = DeferredRegister.createBlocks(${JavaModName}.MODID);

	<@javacompress>
	<#list blocks as block>
		<#if block.getModElement().getTypeString() == "dimension">
			public static <#if !has_chunks>final</#if> DeferredBlock<Block> ${block.getModElement().getRegistryNameUpper()}_PORTAL;
		<#else>
			public static <#if !has_chunks>final</#if> DeferredBlock<Block> ${block.getModElement().getRegistryNameUpper()};
			<#if (block.getModElement().getTypeString() == "block") && block.isSign()>
				public static <#if !has_chunks>final</#if> DeferredBlock<Block> ${block.getWallRegistryNameUpper()};
			</#if>
		</#if>
	</#list>
	</@javacompress>

	<#list chunks as sub_blocks>
	<#if has_chunks>public static void register${sub_blocks?index}()<#else>static</#if> {
		<#list sub_blocks as block>
			<#if block.getModElement().getTypeString() == "dimension">
				${block.getModElement().getRegistryNameUpper()}_PORTAL =
					register("${block.getModElement().getRegistryName()}_portal", ${block.getModElement().getName()}PortalBlock::new);
			<#else>
				${block.getModElement().getRegistryNameUpper()} =
					register("${block.getModElement().getRegistryName()}", ${block.getModElement().getName()}Block::new);
				<#if (block.getModElement().getTypeString() == "block") && block.isSign()>
					${block.getWallRegistryNameUpper()} =
						register("${block.getWallRegistryName()}", ${block.getWallName()}Block::new);
				</#if>
			</#if>
		</#list>
	}
	</#list>

	<#if has_chunks>
	static {
		<#list 0..chunks?size-1 as i>register${i}();</#list>
	}
	</#if>

	// Start of user code block custom blocks
	// End of user code block custom blocks

	private static <B extends Block> DeferredBlock<B> register(String name, Function<BlockBehaviour.Properties, ? extends B> supplier) {
		return REGISTRY.registerBlock(name, supplier);
	}

	<#if hasTintedBlocks || (signs?size != 0)>
	@EventBusSubscriber(Dist.CLIENT) public static class BlocksClientSideHandler {
		<#if hasTintedBlocks>
		@SubscribeEvent public static void blockColorLoad(RegisterColorHandlersEvent.BlockTintSources event) {
			<#list blocks as block>
				<#if block.getModElement().getTypeString() == "block" || block.getModElement().getTypeString() == "plant">
					<#if block.tintType != "No tint">
						 ${block.getModElement().getName()}Block.blockColorLoad(event);
					</#if>
				</#if>
			</#list>
		}
		</#if>

		<#if signs?size != 0>
		@SubscribeEvent public static void clientSetup(FMLClientSetupEvent event) {
			<#list signs as block>
				Sheets.addWoodType(${JavaModName}WoodTypes.${block.getModElement().getRegistryNameUpper()}_WOOD_TYPE);
			</#list>
		}
		</#if>
	}
	</#if>

	<#if signs?size != 0>
	@SubscribeEvent public static void registerSigns(BlockEntityTypeAddBlocksEvent event) {
		<#list signs as block>
			event.modify(BlockEntityType.<#if block.blockBase == "HangingSign">HANGING_</#if>SIGN,
					${block.getModElement().getRegistryNameUpper()}.get(), ${block.getWallRegistryNameUpper()}.get());
		</#list>
	}
	</#if>

}

<#-- @formatter:on -->