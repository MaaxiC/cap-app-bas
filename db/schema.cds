namespace RisksManagment;

using { BusinessPartnerA2X } from '../srv/external/BusinessPartnerA2X.cds';

entity MaterialFMD_status
{
    key Evaluation_ID : String(10);
    key Material : String(12);
    key Plant : String(4);
    key BPA_WF : String(10);
    key Material_Stage : String(4);
    key Approval_Level : String(2);
    key Approver_Role : String(50);
    Approval_Status : String(8);
}

entity User_Role_Mapping
{
    key User_ID : String(50);
    key Plant : String(4);
    key Approver_Role : String(50);
    Active : Boolean;
}

entity Risks
{
    key ID : UUID;
    title : String(100);
    prio : String(5);
    descr : String(100);
    impact : Integer;
    criticality : Integer;
    miti : Association to one Mitigations;
    supplier : Association to one BusinessPartnerA2X.A_BusinessPartner;
}

entity Mitigations
{
    key ID : UUID;
    createdAt : String(100);
    createdBy : String(100);
    description : String(100);
    owner : String(100);
    timeline : String(100);
    risks : Association to many Risks on risks.miti = $self;
}
