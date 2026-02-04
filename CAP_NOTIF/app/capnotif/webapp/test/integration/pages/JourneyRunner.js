sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"capnotif/test/integration/pages/MaintainanceItemList",
	"capnotif/test/integration/pages/MaintainanceItemObjectPage"
], function (JourneyRunner, MaintainanceItemList, MaintainanceItemObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('capnotif') + '/test/flp.html#app-preview',
        pages: {
			onTheMaintainanceItemList: MaintainanceItemList,
			onTheMaintainanceItemObjectPage: MaintainanceItemObjectPage
        },
        async: true
    });

    return runner;
});

