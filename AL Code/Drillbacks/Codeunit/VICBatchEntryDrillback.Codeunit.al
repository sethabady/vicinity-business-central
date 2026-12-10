codeunit 50482 "VIC Batch Entry Drillback"
{
    trigger OnRun()
    var
        DrillbackMgt: Codeunit "VIC Drillback Management";
    begin
        DrillbackMgt.OpenDrillback(1);
    end;
}