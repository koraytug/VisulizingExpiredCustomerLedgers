codeunit 50501 "Threshold Setup Management SOC"
{
    InherentPermissions = X;

    internal procedure RunThresholdSetup(var ThresholdSetupNotification: Notification)
    var
        ThresholdSetupPage: Page "Threshold Setup SOC";
    begin
        ThresholdSetupPage.Run();
    end;
}
