<#-- @formatter:off -->
<#include "../procedures.java.ftl">

package ${package}.client.renderer.block;

@EventBusSubscriber(Dist.CLIENT) public class ${name}Renderer implements BlockEntityRenderer<${name}BlockEntity, ${name}Renderer.CustomRenderState> {

	private final CustomHierarchicalModel model;
	private final Identifier texture;

	${name}Renderer(BlockEntityRendererProvider.Context context) {
		this.model = new CustomHierarchicalModel(context.bakeLayer(${data.customModelName.split(":")[0]}.LAYER_LOCATION));
		this.texture = Identifier.parse("${data.texture.format("%s:textures/block/%s")}.png");
	}

	@Override public CustomRenderState createRenderState() {
		return new CustomRenderState();
	}

	@Override public void extractRenderState(${name}BlockEntity blockEntity, CustomRenderState state, float partialTicks, Vec3 cameraPosition, ModelFeatureRenderer.CrumblingOverlay breakProgress) {
		BlockEntityRenderState.extractBase(blockEntity, state, breakProgress);

		state.blockEntity = blockEntity;
		state.blockState = blockEntity.getBlockState();

		int tickCount = blockEntity.getTickCount();
		state.entityRenderState.ageInTicks = tickCount + partialTicks;

		<#list data.animations as animation>
			<#if hasProcedure(animation.condition)>
				blockEntity.animationState${animation?index}.animateWhen(<@procedureCode animation.condition, {
					"x": "blockEntity.getBlockPos().getX()",
					"y": "blockEntity.getBlockPos().getY()",
					"z": "blockEntity.getBlockPos().getZ()",
					"blockstate": "blockEntity.getBlockState()",
					"world": "blockEntity.getLevel()",
					"entity": (JavaModName + ".clientPlayer()")
				}, false/>, tickCount);
			<#else>
				blockEntity.animationState${animation?index}.animateWhen(true, tickCount);
			</#if>
		</#list>
	}

	@Override public void submit(CustomRenderState renderState, PoseStack poseStack, SubmitNodeCollector submitNodeCollector, CameraRenderState cameraRenderState) {
		<@javacompress>
		poseStack.pushPose();
		poseStack.scale(-1, -1, 1);
		poseStack.translate(-0.5, -0.5, 0.5);
		<#if data.rotationMode != 0>
			BlockState state = renderState.blockState;
			<#if data.rotationMode != 5>
				Direction facing = state.getValue(${name}Block.FACING);
				switch (facing) {
					case NORTH -> {}
					case EAST -> poseStack.mulPose(Axis.YP.rotationDegrees(90));
					case WEST -> poseStack.mulPose(Axis.YP.rotationDegrees(-90));
					case SOUTH -> poseStack.mulPose(Axis.YP.rotationDegrees(180));
					<#if data.rotationMode == 2 || data.rotationMode == 4>
						case UP -> poseStack.mulPose(Axis.XN.rotationDegrees(90));
						case DOWN -> poseStack.mulPose(Axis.XN.rotationDegrees(-90));
					</#if>
				}
				<#if data.enablePitch && (data.rotationMode == 1 || data.rotationMode == 3)>
				switch (state.getValue(${name}Block.FACE)) {
					case FLOOR -> {}
					case WALL -> poseStack.mulPose(Axis.XP.rotationDegrees(90));
					case CEILING -> poseStack.mulPose(Axis.XP.rotationDegrees(180));
				};
				</#if>
			<#else>
				switch (state.getValue(${name}Block.AXIS)) {
					case X -> poseStack.mulPose(Axis.ZN.rotationDegrees(90));
					case Y -> {}
					case Z -> poseStack.mulPose(Axis.XP.rotationDegrees(90));
				}
			</#if>
		</#if>
		poseStack.translate(0, -1, 0);
		model.setupBlockEntityAnim(renderState.blockEntity, renderState.entityRenderState);
		submitNodeCollector.submitModel(this.model, renderState.entityRenderState, poseStack, RenderTypes.entityCutout(texture), renderState.lightCoords, OverlayTexture.NO_OVERLAY, 0, null);
		poseStack.popPose();
		</@javacompress>
	}

	@SubscribeEvent public static void registerBlockEntityRenderers(EntityRenderersEvent.RegisterRenderers event) {
		event.registerBlockEntityRenderer(${JavaModName}BlockEntities.${REGISTRYNAME}.get(), ${name}Renderer::new);
	}

	public static class CustomRenderState extends BlockEntityRenderState {
		protected final LivingEntityRenderState entityRenderState = new LivingEntityRenderState();
		protected ${name}BlockEntity blockEntity;
		protected BlockState blockState;
	}

	private static final class CustomHierarchicalModel extends ${data.customModelName.split(":")[0]} {

		<#list data.animations as animation>
		private final KeyframeAnimation keyframeAnimation${animation?index};
		</#list>

		public CustomHierarchicalModel(ModelPart root) {
			super(root);
			<#list data.animations as animation>
			this.keyframeAnimation${animation?index} = safeBake(${animation.animation});
			</#list>
		}

		<#-- ideally we would not do this, but many users use animations that animate parts
			 that don't exist in their model and then complain the game is crashing -->
		private KeyframeAnimation safeBake(AnimationDefinition source) {
			try {
				return source.bake(root);
			} catch (IllegalArgumentException e) {
				return new AnimationDefinition(0, false, Map.of()).bake(root);
			}
		}

		public void setupBlockEntityAnim(${name}BlockEntity blockEntity, LivingEntityRenderState state) {
			this.root().getAllParts().forEach(ModelPart::resetPose);
			<#list data.animations as animation>
			this.keyframeAnimation${animation?index}.apply(blockEntity.animationState${animation?index}, state.ageInTicks, ${animation.speed}f);
			</#list>
			super.setupAnim(state);
		}

	}

}

<#-- @formatter:on -->