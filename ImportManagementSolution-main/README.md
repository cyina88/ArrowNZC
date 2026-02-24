// import management setup steps

1) Download and extract the importmangement main code branch
2) edit build.properties in a text editor and add the DeployUsername DeployURL and Deploypassword ( deploy password is password + security token no space in between)
3) run ~ ant deploy 
	Tests that need to run for production deploy are 
		NZC_ConsumptionSettingsMTDTest
		NZC_DynamicSobjectTest
		NZC_ImportCustomSettingsTest
		NZC_ImportRecordBatchTest
		NZC_ImportRecordDataGatewayTest
		NZC_ImportRecordManagerTest
		NZC_ImportRecordProcessingControllerTest
		NZC_ImportRecordServiceTest
		NZC_ImportUtilsTest
		NZC_LoggingTest
		NZC_UnitConversionUtilTest
		NZC_ImportRecordTriggerTest

4) metadata should now be in the Org, create a custom setting to enable triggers to fire or logging: record name NZCMasterSettings__c with fields DoLog__c, ShouldDerateRecords__c, ShouldTriggerOnInsert__c, ShouldTriggerOnUpdate__c populated to accomadate clients needs.
5) Create metadata rules to split import records apart: Object ConsumptionSetting__mdt, some examples ship with the package
