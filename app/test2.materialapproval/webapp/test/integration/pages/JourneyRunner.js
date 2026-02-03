sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"test2/materialapproval/test/integration/pages/MaterialApprovalSummaryList",
	"test2/materialapproval/test/integration/pages/MaterialApprovalSummaryObjectPage"
], function (JourneyRunner, MaterialApprovalSummaryList, MaterialApprovalSummaryObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('test2/materialapproval') + '/test/flpSandbox.html#test2materialapproval-tile',
        pages: {
			onTheMaterialApprovalSummaryList: MaterialApprovalSummaryList,
			onTheMaterialApprovalSummaryObjectPage: MaterialApprovalSummaryObjectPage
        },
        async: true
    });

    return runner;
});

