{ customization, misc }:
{
  staticLibraryTab = customization.navigationBar.defaultTab;
  ytStyleButtonSwitcher = misc.ytStylePlayerButtonSwitcher;
  preferredSearchType = misc.preferredSearchTab;
  jellysPalette = misc.jellysInvasion.colors.enable;
  jellysInvasion = misc.jellysInvasion.enable;
  inherit (misc)
    tapToScroll
    enhancedDragToScroll
    smoothScrolling
    tiltingCardsEffect
    ;
}
