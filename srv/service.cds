using { BusinessPartnerA2X } from './external/BusinessPartnerA2X.cds';

using { RisksManagment as my } from '../db/schema.cds';

@path : '/service/RisksManagmentService'
service RisksManagmentService
{
    @cds.redirection.target
    @odata.draft.enabled
    entity Risks as
        projection on my.Risks;

    @cds.redirection.target
    @odata.draft.enabled
    entity Mitigations as
        projection on my.Mitigations;

    @cds.redirection.target
    @odata.draft.enabled
    entity MaterialFMD_status as
        projection on my.MaterialFMD_status;

    @cds.redirection.target
    @odata.draft.enabled
    entity User_Role_Mapping as
        projection on my.User_Role_Mapping;

    @cds.redirection.target
    entity A_BusinessPartner as
        projection on BusinessPartnerA2X.A_BusinessPartner
        {
            BusinessPartner,
            Customer,
            Supplier,
            BusinessPartnerCategory,
            BusinessPartnerFullName,
            BusinessPartnerIsBlocked
        };

    @cds.persistence.skip
    entity MaterialApprovalSummary
    {
        key Evaluation_ID : String(10);
        key Material : String(12);
        key Plant : String(4);
        key BPA_WF : String(10);
        SourcingStatus : String(8);
        QualityStatus : String(8);
        RegulatoryStatus : String(8);
        WarehouseStatus : String(8);
    }
}

annotate RisksManagmentService with @requires :
[
    'authenticated-user',
    'RiskViewer'
];
