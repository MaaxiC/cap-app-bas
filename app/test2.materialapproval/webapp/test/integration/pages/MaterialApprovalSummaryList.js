sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'test2.materialapproval',
            componentId: 'MaterialApprovalSummaryList',
            contextPath: '/MaterialApprovalSummary'
        },
        CustomPageDefinitions
    );
});