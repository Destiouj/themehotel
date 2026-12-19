/* Theme Hotel resources for Classic Mac OS 9: memory partition, menus, alerts. */
#include "Processes.r"
#include "Menus.r"
#include "Dialogs.r"
#include "Finder.r"

resource 'SIZE' (-1) {
	reserved,
	acceptSuspendResumeEvents,
	reserved,
	canBackground,
	doesActivateOnFGSwitch,
	backgroundAndForeground,
	dontGetFrontClicks,
	ignoreChildDiedEvents,
	is32BitCompatible,
	isHighLevelEventAware,
	onlyLocalHLEvents,
	notStationeryAware,
	dontUseTextEditServices,
	reserved,
	reserved,
	reserved,
	64 * 1024 * 1024,
	24 * 1024 * 1024
};

resource 'MBAR' (128) {
	{ 128, 129 }
};

resource 'MENU' (128) {
	128, textMenuProc, 0x7FFFFFFD, enabled, apple,
	{
		"About Theme Hotel...", noIcon, noKey, noMark, plain;
		"-", noIcon, noKey, noMark, plain
	}
};

resource 'MENU' (129) {
	129, textMenuProc, allEnabled, enabled, "File",
	{
		"Quit", noIcon, "Q", noMark, plain
	}
};

resource 'ALRT' (132) {
	{0, 0, 112, 380}, 132,
	{
		OK, visible, sound1;
		OK, visible, sound1;
		OK, visible, sound1;
		OK, visible, sound1
	},
	alertPositionMainScreen
};

resource 'DITL' (132) {
	{
		{78, 296, 98, 364}, Button { enabled, "OK" };
		{14, 70, 68, 364}, StaticText { disabled, "^0" }
	}
};

resource 'ALRT' (138) {
	{0, 0, 140, 390}, 138,
	{
		OK, visible, silent;
		OK, visible, silent;
		OK, visible, silent;
		OK, visible, silent
	},
	alertPositionMainScreen
};

resource 'DITL' (138) {
	{
		{106, 306, 126, 374}, Button { enabled, "OK" };
		{14, 72, 34, 374}, StaticText { disabled, "Theme Hotel ^0" };
		{38, 72, 98, 374}, StaticText { disabled,
			"Native C99 port for PowerPC Mac OS 9.\r"
			"Original game \xA9 2011 Toffee Games." }
	}
};
