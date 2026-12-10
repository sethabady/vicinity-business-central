codeunit 50486 "VIC Plan Workbench Drillback"
{
    trigger OnRun()
    var
        DrillbackMgt: Codeunit "VIC Drillback Management";
    begin
        DrillbackMgt.OpenDrillback(5);
    end;
}