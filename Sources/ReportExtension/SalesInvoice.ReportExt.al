reportextension 50100 "Sales Invoice Ext" extends "Standard Sales - Invoice"
{

    dataset
    {
        add(Header)
        {
            column(CompVATRegNo; 'TVA Intra : ' + CompanyInfo.GetVATRegistrationNumber())
            {
            }
            column(CompRegNo; 'SIRET : ' + CompanyInfo.GetRegistrationNumber())
            {
            }
            column(CustName; header."Sell-to Customer Name")
            {
            }
            column(CustAddress1; header."Sell-to Address")
            {
            }
            column(CustAddress2; header."Sell-to Address 2")
            {
            }
            column(CustPostCode; header."Sell-to Post Code" + ' ' + header."Sell-to City")
            {
            }
            column(CustCountry; CountryName)
            {
            }

        }
        modify(Header)
        {
            trigger OnAfterAfterGetRecord()
            begin
                CountryName := '';
                CountryRec.reset();
                if CountryRec.Get(Header."Sell-to Country/Region Code") then
                    CountryName := CountryRec.Name;
            end;
        }
    }
    var
        CountryRec: Record "Country/Region";
        CountryName: Text[100];
}

