<#include "mcelements.ftl">
<#-- @formatter:off -->
if(${input$entity} instanceof ServerPlayer _ent) {
	BlockPos _bpos = ${toBlockPos(input$x,input$y,input$z)};
	_ent.openMenu(new MenuProvider() {

		@Override public Component getDisplayName() {
			return Component.literal("${field$guiname}");
		}

		@Override public boolean shouldCloseCurrentScreen() {
			return false;
		}

		@Override public AbstractContainerMenu createMenu(int id, Inventory inventory, Player player) {
			FriendlyByteBuf _buf = new FriendlyByteBuf(Unpooled.buffer()).writeBlockPos(_bpos);
			if (_ent.level().getBlockEntity(_bpos) instanceof net.minecraft.world.Container _container) {
				return new ${(field$guiname)}Menu(id, inventory, _container, _buf);
			}
			return new ${(field$guiname)}Menu(id, inventory, _buf);
		}


	});
}
<#-- @formatter:on -->
