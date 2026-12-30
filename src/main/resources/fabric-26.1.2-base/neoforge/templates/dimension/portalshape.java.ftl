<#-- @formatter:off -->
<#include "../mcitems.ftl">

package ${package}.world.teleporter;

public class ${name}PortalShape ${mcc.getClassBody("net.minecraft.world.level.portal.PortalShape")
        .replace("private PortalShape", "public " + name + "PortalShape")
        .replace("new PortalShape(", "new " + name + "PortalShape(")
        .replace("Optional<PortalShape>", "Optional<" + name + "PortalShape>")
        .replace("Predicate<PortalShape>", "Predicate<" + name + "PortalShape>")
        .replace("static PortalShape ", "static " + name + "PortalShape ")
        .replace("state.is(BlockTags.FIRE) || state.is(Blocks.NETHER_PORTAL)", "state.is(" + JavaModName + "Blocks." + REGISTRYNAME + "_PORTAL.get())")
        .replace("state.is(Blocks.NETHER_PORTAL)", "state.is(" + JavaModName + "Blocks." + REGISTRYNAME + "_PORTAL.get())")
        .replace("Blocks.NETHER_PORTAL.defaultBlockState()", JavaModName + "Blocks." + REGISTRYNAME + "_PORTAL.get().defaultBlockState()")
        .replace("net.neoforged.neoforge.common.extensions.IBlockStateExtension::isPortalFrame;", "(state, level, pos) -> state.is(" + mappedBlockToBlock(data.portalFrame) + ");")}

<#-- @formatter:on -->