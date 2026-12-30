<#-- @formatter:off -->
package ${package}.mixin;

@Mixin(Commands.class)
public abstract class CommandsMixin {
	@Inject(require = 0, method = "performCommand(Lcom/mojang/brigadier/ParseResults;Ljava/lang/String;)V", at = @At("HEAD"), cancellable = true)
	public void performCommand(ParseResults<CommandSourceStack> parseResults, String string, CallbackInfo ci) {
		if (!MiscEvents.COMMAND_EXECUTE.invoker().onCommandExecuted(parseResults))
			ci.cancel();
	}
}
<#-- @formatter:on -->