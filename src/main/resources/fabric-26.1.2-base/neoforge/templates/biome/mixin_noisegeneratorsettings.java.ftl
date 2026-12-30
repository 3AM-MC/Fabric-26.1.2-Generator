<#-- @formatter:off -->

package ${package}.mixin;

import org.spongepowered.asm.mixin.Unique;

@Mixin(NoiseGeneratorSettings.class) public class NoiseGeneratorSettingsMixin implements ${JavaModName}Biomes.${JavaModName}NoiseGeneratorSettings {

	@Unique private Holder<DimensionType> ${modid}_dimensionTypeReference;

	@WrapMethod(method = "surfaceRule")
	public SurfaceRules.RuleSource surfaceRule(Operation<SurfaceRules.RuleSource> original) {
		SurfaceRules.RuleSource retval = original.call();
		if (this.${modid}_dimensionTypeReference != null) {
			retval = ${JavaModName}Biomes.adaptSurfaceRule(retval, this.${modid}_dimensionTypeReference);
		}
		return retval;
	}

	@Override public void set${modid}DimensionTypeReference(Holder<DimensionType> dimensionType) {
		this.${modid}_dimensionTypeReference = dimensionType;
	}

}
