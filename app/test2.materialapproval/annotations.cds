using RisksManagmentService as service from '../../srv/service';
annotate service.MaterialApprovalSummary with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'Evaluation_ID',
                Value : Evaluation_ID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Material',
                Value : Material,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Plant',
                Value : Plant,
            },
            {
                $Type : 'UI.DataField',
                Label : 'BPA_WF',
                Value : BPA_WF,
            },
            {
                $Type : 'UI.DataField',
                Label : 'SourcingStatus',
                Value : SourcingStatus,
            },
            {
                $Type : 'UI.DataField',
                Label : 'QualityStatus',
                Value : QualityStatus,
            },
            {
                $Type : 'UI.DataField',
                Label : 'RegulatoryStatus',
                Value : RegulatoryStatus,
            },
            {
                $Type : 'UI.DataField',
                Label : 'WarehouseStatus',
                Value : WarehouseStatus,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'BPA_WF',
            Value : BPA_WF,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Plant',
            Value : Plant,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Material',
            Value : Material,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Evaluation_ID',
            Value : Evaluation_ID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'SourcingStatus',
            Value : SourcingStatus,
        },
    ],
);

