codeunit 50481 "VIC Drillback Management"
{
    procedure OpenDrillback(DrillbackID: Integer)
    var
        Drillback: Record VICDrillback;
    begin
        Drillback.SetRange("Drillback ID", DrillbackID);

        if not Drillback.FindFirst() then
            Error('Drillback ID %1 is not configured.', DrillbackID);

        if Drillback."Drillback Hyperlink" = '' then
            Error('Drillback ID %1 has no URL configured.', DrillbackID);

        Hyperlink(Drillback."Drillback Hyperlink");
    end;
}