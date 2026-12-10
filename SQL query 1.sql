CREATE SCHEMA CONFIGURATION;

CREATE TABLE CONFIGURATION.OBJECTS_CONFIGURATION_TABLE
(
    ID INT,
    OBJECT_NAME VARCHAR(255),
    SOURCE_SCHEMA VARCHAR(255),
    INCREMENTAL_COLUMN VARCHAR(255),
    FOLDER_PATH VARCHAR(255),
    FILE_NAME VARCHAR(255),
    IS_RUN INT,
    IS_FULL_LOAD INT,
    LAST_SUCCESSFUL_RUN DATETIME2(6),
    ADDED_BY VARCHAR(100),
    ADDED_ON DATETIME2(6)
);

CREATE TABLE CONFIGURATION.[pipeline_run_status]
(
    [id] INT NULL,
    [pipeline_name] VARCHAR(200) NULL,
    [is_last_run_completed] INT NULL,
    [added_by] VARCHAR(100) NULL,
    [added_on] DATETIME2(6) NULL
);

INSERT INTO CONFIGURATION.[pipeline_run_status] VALUES(1,'file_data_master_pl',1,'System',CURRENT_TIMESTAMP);
INSERT INTO CONFIGURATION.[pipeline_run_status] VALUES(2,'api_master_pl',1,'System',CURRENT_TIMESTAMP);

SELECT is_last_run_completed
FROM CONFIGURATION.[pipeline_run_status]
WHERE pipeline_name = 'file_data_master_pl';

CREATE TABLE [CONFIGURATION].[SILVER_CONFIGURATION_TABLE]
(
    [ID] [int] NULL,
    [OBJECT_NAME] [varchar](100) NULL,
    [IS_RUN] [bit] NULL,
    [BRONZE_COLUMN_NAMES] [varchar](max) NULL,
    [SILVER_COLUMN_NAMES] [varchar](max) NULL,
    [KEY_COLUMN_NAME] [varchar](100) NULL,
    [FREQUENCY_IN_MINUTES] [int] NULL,
    [SOURCE_NAME] [varchar](100) NULL,
    [OPERATION_TYPE] [varchar](20) NULL,
    [BRONZE_TABLE_NAME] [varchar](200) NULL,
    [SILVER_TABLE_NAME] [varchar](200) NULL,
    [IS_FULL_LOAD] [int] NULL,
    [MODIFIED_ON] [datetime2](0) NULL,
    [MODIFIED_BY] [varchar](100) NULL
);

CREATE TABLE CONFIGURATION.Column_Mapping
(
    ID                INT NOT NULL,
    SOURCE_SYSTEM     VARCHAR(100),
    SOURCE_SCHEMA     VARCHAR(100),
    SOURCE_TABLE      VARCHAR(100),
    SOURCE_COLUMN     VARCHAR(100),
    SOURCE_DATATYPE   VARCHAR(50),
    TARGET_SCHEMA     VARCHAR(100),
    TARGET_TABLE      VARCHAR(100),
    TARGET_COLUMN     VARCHAR(100),
    TARGET_DATATYPE   VARCHAR(50),
    IS_RUN            BIT,
    VALUE             VARCHAR(255),
    CREATED_ON        DATETIME2(6)
);

CREATE TABLE [CONFIGURATION].[GOLD_OBJECTS_CONFIGURATION]
(
    ID INT,
    OBJECT_NAME VARCHAR(100),
    IS_RUN BIT,
    GOLD_KEY_COLUMN_NAME VARCHAR(50),
    GOLD_COLUMN_NAMES VARCHAR(8000),
    GOLD_TABLE_NAME VARCHAR(200),
    OPERATION_TYPE VARCHAR(20),
    IS_FULL_LOAD INT,
    MODIFIED_ON DATETIME2(0),
    MODIFIED_BY VARCHAR(100)
);

INSERT INTO CONFIGURATION.OBJECTS_CONFIGURATION_TABLE VALUES
(1,'Account','dbo','SystemModstamp','Files/Raw/in/Account','Account',1,1,CURRENT_TIMESTAMP,'System',CURRENT_TIMESTAMP),
(2,'Equipment','dbo','SystemModstamp','Files/Raw/in/Equipment','Equipment',1,1,CURRENT_TIMESTAMP,'System',CURRENT_TIMESTAMP);

INSERT INTO CONFIGURATION.[SILVER_CONFIGURATION_TABLE] VALUES
(1,'Account',1,'Id,IsDeleted,MasterRecordId,Name,Type,ParentId,BillingStreet,BillingCity,BillingState,BillingPostalCode,BillingCountry,BillingStateCode,BillingCountryCode,BillingLatitude,BillingLongitude,BillingGeocodeAccuracy,ShippingStreet,ShippingCity,ShippingState,ShippingPostalCode,ShippingCountry,ShippingStateCode,ShippingCountryCode,ShippingLatitude,ShippingLongitude,ShippingGeocodeAccuracy,Phone,Fax,AccountNumber,Website,PhotoUrl,Sic,Industry,AnnualRevenue,NumberOfEmployees,Ownership,TickerSymbol,Description,Rating,Site,CurrencyIsoCode,OwnerId,CreatedDate,CreatedById,LastModifiedDate,LastModifiedById,SystemModstamp,LastActivityDate,LastViewedDate,LastReferencedDate,IsPartner,IsCustomerPortal,ChannelProgramName,ChannelProgramLevelName,Jigsaw,JigsawCompanyId,AccountSource,SicDesc,rtms__TMS_Type__c,rtms__TMS_Type_for_Sharing__c,rtms__Transportation_Profile__c,rtms__UN_Location_Code__c,Account_Supported_by_Team__c,Remit_To__c,Is_Remit_To__c,AcctSeed__Account_Payable_Terms__c,AcctSeed__Accounting_Active__c,AcctSeed__Accounting_Type__c,AcctSeed__Activity_Statement_Format__c,AcctSeed__Alternate_Payee_Name__c,AcctSeed__Billing_Contact__c,AcctSeed__Billing_Days_Due__c,AcctSeed__Billing_Discount_Days_Due__c,AcctSeed__Billing_Discount_Percent__c,AcctSeed__Billing_Format__c,AcctSeed__Billing_Terms_Name__c,AcctSeed__Credit_Card_Vendor__c,AcctSeed__Default_1099_Box__c,AcctSeed__Default_Expense_GL_Account__c,AcctSeed__Discount_Days_Due__c,AcctSeed__Discount_Percent__c,AcctSeed__File_Import_Match_Name__c,AcctSeed__GL_Account_Variable_1__c,AcctSeed__GL_Account_Variable_2__c,AcctSeed__GL_Account_Variable_3__c,AcctSeed__GL_Account_Variable_4__c,AcctSeed__Outstanding_Statement_Format__c,AcctSeed__Shipping_Contact__c,AcctSeed__Stripe_Customer_Id__c,AcctSeed__Taxpayer_Identification_Number__c,AcctSeed__X1099_Vendor__c,Customer_Abbreviation__c,Bill_To_Abbreviation__c,Mail_To_Abbreviation__c,Salesperson__c,Territory__c,Is_Bill_To__c,Is_Mail_To__c,Do_Not_Use__c,Payment_Type__c,Contract_Date__c,Remittance_Account_Abbr__c,Inside_Sales_Rep__c,Customer_Sales_Rep2__c,New_Customer_Date__c,Carrier_Abbreviation__c,Vendor_Abbreviation__c,Payment_Type_Notes__c,AcctSeed__Last_Statement_Sent__c,AcctSeed__Statement_Needed__c,Billing_Type__c,AcctSeed__Entity_Use_Code__c,AcctSeed__Exemption_Number__c,AcctSeed__VAT_Business_Identification_Number__c,Shipping_State_Code__c,Carrier_Approved_Date__c,Client_SCAC_ID__c,FourKites_Customer_Load_Tracking__c,rtms__DBA_Name__c,MC__c,US_DOT__c,Macropoint_ELD_Value__c,Trimble_Customer_Load_Tracking__c,BDS_Group_Email__c,DOZISF__ZoomInfo_First_Updated__c,rtms__Default_Payment_Method__c,includeStopInformation__c,AcctSeed__Default_Form_1099_Box__c,AcctSeed__Default_Form_Category_Id__c,DOZISF__ZoomInfo_Id__c,DOZISF__ZoomInfo_Last_Updated__c,EDI_Customer__c,EDI_Trading_Partner_ID__c,Total_Reward_Points__c,Total_Carrier_Load_Points__c,DRIV_Password__c,rtms__Customer_Sales_Rep__c,rtms__Posting_City__c,rtms__Posting_State_Province__c,ShippingPostalCode_5__c,Carrier_18_char_ID__c,rtms__Timezone__c,Total_Loads_MTD__c,Customer_Account_Type__c,factor_uuid__c,Quickpay__c,ACCTID__c,rtms__Accounting_Status__c,Auto_ID__c,rtms__Shipping_Latitude_for_Reports__c,rtms__Shipping_Longitude_for_Reports__c,Payment_Method_Type__c,AcctSeed__AS_Pay_Type__c,AcctSeed__Aggregate_by_Payee__c,AcctSeed__Enable_Payment_Services__c,AcctSeed__Last_Payment_Services_Sync_Date__c,AcctSeed__Payment_Services_Enrollment_Status__c','Id,IsDeleted,MasterRecordId,Name,Type,ParentId,BillingStreet,BillingCity,BillingState,BillingPostalCode,BillingCountry,BillingStateCode,BillingCountryCode,BillingLatitude,BillingLongitude,BillingGeocodeAccuracy,ShippingStreet,ShippingCity,ShippingState,ShippingPostalCode,ShippingCountry,ShippingStateCode,ShippingCountryCode,ShippingLatitude,ShippingLongitude,ShippingGeocodeAccuracy,Phone,Fax,AccountNumber,Website,PhotoUrl,Sic,Industry,AnnualRevenue,NumberOfEmployees,Ownership,TickerSymbol,Description,Rating,Site,CurrencyIsoCode,OwnerId,CreatedDate,CreatedById,LastModifiedDate,LastModifiedById,SystemModstamp,LastActivityDate,LastViewedDate,LastReferencedDate,IsPartner,IsCustomerPortal,ChannelProgramName,ChannelProgramLevelName,Jigsaw,JigsawCompanyId,AccountSource,SicDesc,rtms__TMS_Type__c,rtms__TMS_Type_for_Sharing__c,rtms__Transportation_Profile__c,rtms__UN_Location_Code__c,Account_Supported_by_Team__c,Remit_To__c,Is_Remit_To__c,AcctSeed__Account_Payable_Terms__c,AcctSeed__Accounting_Active__c,AcctSeed__Accounting_Type__c,AcctSeed__Activity_Statement_Format__c,AcctSeed__Alternate_Payee_Name__c,AcctSeed__Billing_Contact__c,AcctSeed__Billing_Days_Due__c,AcctSeed__Billing_Discount_Days_Due__c,AcctSeed__Billing_Discount_Percent__c,AcctSeed__Billing_Format__c,AcctSeed__Billing_Terms_Name__c,AcctSeed__Credit_Card_Vendor__c,AcctSeed__Default_1099_Box__c,AcctSeed__Default_Expense_GL_Account__c,AcctSeed__Discount_Days_Due__c,AcctSeed__Discount_Percent__c,AcctSeed__File_Import_Match_Name__c,AcctSeed__GL_Account_Variable_1__c,AcctSeed__GL_Account_Variable_2__c,AcctSeed__GL_Account_Variable_3__c,AcctSeed__GL_Account_Variable_4__c,AcctSeed__Outstanding_Statement_Format__c,AcctSeed__Shipping_Contact__c,AcctSeed__Stripe_Customer_Id__c,AcctSeed__Taxpayer_Identification_Number__c,AcctSeed__X1099_Vendor__c,Customer_Abbreviation__c,Bill_To_Abbreviation__c,Mail_To_Abbreviation__c,Salesperson__c,Territory__c,Is_Bill_To__c,Is_Mail_To__c,Do_Not_Use__c,Payment_Type__c,Contract_Date__c,Remittance_Account_Abbr__c,Inside_Sales_Rep__c,Customer_Sales_Rep2__c,New_Customer_Date__c,Carrier_Abbreviation__c,Vendor_Abbreviation__c,Payment_Type_Notes__c,AcctSeed__Last_Statement_Sent__c,AcctSeed__Statement_Needed__c,Billing_Type__c,AcctSeed__Entity_Use_Code__c,AcctSeed__Exemption_Number__c,AcctSeed__VAT_Business_Identification_Number__c,Shipping_State_Code__c,Carrier_Approved_Date__c,Client_SCAC_ID__c,FourKites_Customer_Load_Tracking__c,rtms__DBA_Name__c,MC__c,US_DOT__c,Macropoint_ELD_Value__c,Trimble_Customer_Load_Tracking__c,BDS_Group_Email__c,DOZISF__ZoomInfo_First_Updated__c,rtms__Default_Payment_Method__c,includeStopInformation__c,AcctSeed__Default_Form_1099_Box__c,AcctSeed__Default_Form_Category_Id__c,DOZISF__ZoomInfo_Id__c,DOZISF__ZoomInfo_Last_Updated__c,EDI_Customer__c,EDI_Trading_Partner_ID__c,Total_Reward_Points__c,Total_Carrier_Load_Points__c,DRIV_Password__c,rtms__Customer_Sales_Rep__c,rtms__Posting_City__c,rtms__Posting_State_Province__c,ShippingPostalCode_5__c,Carrier_18_char_ID__c,rtms__Timezone__c,Total_Loads_MTD__c,Customer_Account_Type__c,factor_uuid__c,Quickpay__c,ACCTID__c,rtms__Accounting_Status__c,Auto_ID__c,rtms__Shipping_Latitude_for_Reports__c,rtms__Shipping_Longitude_for_Reports__c,Payment_Method_Type__c,AcctSeed__AS_Pay_Type__c,AcctSeed__Aggregate_by_Payee__c,AcctSeed__Enable_Payment_Services__c,AcctSeed__Last_Payment_Services_Sync_Date__c,AcctSeed__Payment_Services_Enrollment_Status__c','Id',60,'Salesforce','MERGE','bronze_account','silver_account',0,CURRENT_TIMESTAMP,'System');
