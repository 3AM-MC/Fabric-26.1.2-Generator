<#-- @formatter:off -->
package ${package}.client.renderer;

import com.mojang.math.Axis;

public class ${name}Renderer extends EntityRenderer<${name}Entity, LivingEntityRenderState> {

	private static final Identifier texture = Identifier.parse("${modid}:textures/entities/${data.customModelTexture}");

	private final ${data.entityModel} model;

	public ${name}Renderer(EntityRendererProvider.Context context) {
		super(context);
		model = new ${data.entityModel}(context.bakeLayer(${data.entityModel}.LAYER_LOCATION));
	}

	@Override public void submit(LivingEntityRenderState state, PoseStack poseStack, SubmitNodeCollector submitNodeCollector, CameraRenderState camera) {
		poseStack.pushPose();
		poseStack.mulPose(Axis.YP.rotationDegrees(state.yRot - 90));
		poseStack.mulPose(Axis.ZP.rotationDegrees(90 + state.xRot));
		model.setupAnim(state);
		submitNodeCollector.submitModel(this.model, state, poseStack, texture, state.lightCoords, OverlayTexture.NO_OVERLAY, state.outlineColor, null);
		poseStack.popPose();

		super.submit(state, poseStack, submitNodeCollector, camera);
	}

	@Override public LivingEntityRenderState createRenderState() {
		return new LivingEntityRenderState();
	}

	@Override public void extractRenderState(${name}Entity entity, LivingEntityRenderState state, float partialTicks) {
		super.extractRenderState(entity, state, partialTicks);
		state.xRot = entity.getXRot(partialTicks);
		state.yRot = entity.getYRot(partialTicks);
	}

}
<#-- @formatter:on -->