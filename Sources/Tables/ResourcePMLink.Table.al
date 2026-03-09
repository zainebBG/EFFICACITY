table 50110 "Resource PM Link"
{
    DataClassification = ToBeClassified;
    //Caption = 'Resource PM Link';
    Description = 'Links Resources to Project Managers';

    fields
    {
        field(1; "Resource No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Resource;
            Caption = 'Resource No.';
        }
        field(2; "PM User ID"; Code[50])
        {
            Caption = 'PM User ID';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = "User Setup";
        }
        field(3; "PM User Name"; Code[50])
        {
            FieldClass = FlowField;
            Caption = 'PM User Name';
            CalcFormula = Lookup(User."User Name" WHERE("User Security ID" = FIELD("PM User ID")));
        }
        field(4; "Project No."; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Project No.';
            TableRelation = Job;
        }
        field(5; "Resource Group No."; Code[20])
        {
            Caption = 'Resource Group No.';
            FieldClass = FlowField;
            CalcFormula = Lookup(Resource."Resource Group No." WHERE("No." = FIELD("Resource No.")));
        }
        field(6; "Resource Name"; Text[100])
        {
            Caption = 'Resource Name';
            FieldClass = FlowField;
            CalcFormula = Lookup(Resource.Name WHERE("No." = FIELD("Resource No.")));
        }
    }

    keys
    {
        key(Key1; "PM User ID", "Resource No.")
        {
            Clustered = true;
        }
    }
}