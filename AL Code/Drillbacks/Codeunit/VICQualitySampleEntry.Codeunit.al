codeunit 50487 "VIC Quality Sample Drillback"
{
    trigger OnRun()
    var
        DrillbackMgt: Codeunit "VIC Drillback Management";
    begin
        DrillbackMgt.OpenDrillback(6);
    end;
}