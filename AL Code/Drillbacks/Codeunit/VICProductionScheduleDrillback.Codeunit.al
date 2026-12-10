codeunit 50484 "VIC Prod Schedule Drillback"
{
    trigger OnRun()
    var
        DrillbackMgt: Codeunit "VIC Drillback Management";
    begin
        DrillbackMgt.OpenDrillback(3);
    end;
}