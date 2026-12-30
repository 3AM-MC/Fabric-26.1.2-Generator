<#-- @formatter:off -->
package ${package};

@Environment(EnvType.CLIENT) public class ${JavaModName}Client implements ClientModInitializer {

	@Override
	public void onInitializeClient() {
		// Start of user code block mod constructor
		// End of user code block mod constructor

		<@javacompress>
		<#if w.hasJavaModels() || types.specialentities?has_content>${JavaModName}Models.clientLoad();</#if>
		<#if w.getGElementsOfType('block')?filter(e -> e.tintType != "No tint")?size != 0 || w.getGElementsOfType('plant')?filter(e -> e.tintType != "No tint")?size != 0>${JavaModName}Blocks.clientLoad();</#if>
		<#if types.armors?has_content>${JavaModName}ArmorModels.clientLoad();</#if>
		<#if w.getGElementsOfType("item")?filter(e -> e.getModels()?filter(a -> a.hasCustomJAVAModel())?has_content || e.hasCustomJAVAModel())?size != 0>${JavaModName}ItemRenderers.clientLoad();</#if>
		<#if w.getGElementsOfType("item")?filter(e -> e.getModels()?has_content)?size != 0>LegacyOverrideSelectItemModel.clientLoad();</#if>
		<#if w.getGElementsOfType("item")?filter(e -> e.customProperties?has_content)?size != 0>${JavaModName}ItemProperties.clientLoad();</#if>
		<#if types.base_entities?has_content>${JavaModName}EntityRenderers.clientLoad();</#if>
		<#if types.particles?has_content>${JavaModName}Particles.clientLoad();</#if>
		<#if types.fluids?has_content>${JavaModName}Fluids.clientLoad();</#if>
		<#if types.guis?has_content>
		${JavaModName}Screens.clientLoad();
		${JavaModName}Menus.clientLoad();
		</#if>
		<#if types.overlays?has_content>${JavaModName}Overlays.clientLoad();</#if>
		<#if w.getGElementsOfType("command")?filter(e -> e.type == "CLIENTSIDE")?size != 0>${JavaModName}Commands.clientLoad();</#if>
		<#if types.keybinds?has_content>${JavaModName}KeyMappings.clientLoad();</#if>
		<#if w.getGElementsOfType('dimension')?filter(e -> e.enableCustomSkyboxTextures || e.enableCustomSunMoonTextures)?size != 0>${JavaModName}SkyboxRenderer.renderSky();</#if>
		</@javacompress>

		<#if w.hasVariablesOfScope("GLOBAL_WORLD") || w.hasVariablesOfScope("GLOBAL_MAP")>
			ClientPlayNetworking.registerGlobalReceiver(${JavaModName}Variables.SavedDataSyncMessage.TYPE, ${JavaModName}Variables.SavedDataSyncMessage::handleData);
		</#if>

		<#if w.hasVariablesOfScope("PLAYER_LIFETIME") || w.hasVariablesOfScope("PLAYER_PERSISTENT")>
			ClientPlayNetworking.registerGlobalReceiver(${JavaModName}Variables.PlayerVariablesSyncMessage.TYPE, ${JavaModName}Variables.PlayerVariablesSyncMessage::handleData);
		</#if>

		// Start of user code block mod init
		// End of user code block mod init
	}

	// Start of user code block mod methods
	// End of user code block mod methods
}
<#-- @formatter:on -->