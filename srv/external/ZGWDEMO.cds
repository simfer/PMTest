/* checksum : bfdd2f7525f55a17c562cca910bbbe59 */
@cds.external : true
@m.IsDefaultEntityContainer : 'true'
@sap.supported.formats : 'atom json xlsx'
service ZGWDEMO {
  @cds.external : true
  @cds.persistence.skip : true
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.addressable : 'false'
  @sap.content.version : '1'
  entity SalesOrderLineItemCollection {
    @sap.label : 'SO Item Key'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key SalesOrderItemKey : String(32) not null;
    @sap.label : 'Sales Order Key'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key SalesOrderKey : String(32) not null;
    @sap.label : 'Currency'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CurrencyCodeDescription : String(255);
    @sap.label : 'Opportunity Item Position'
    @sap.updatable : 'false'
    OpportunityItemPosition : String(10);
    @sap.label : 'Product Name'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    ProductName : String(255);
    @sap.label : 'Net Sum'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    NetSum : Decimal(15, 2);
    @sap.label : 'Total Sum'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    TotalSum : Decimal(15, 2);
    @sap.label : 'Sales Order Item'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    SalesOrderItem : String(10);
    @sap.label : 'Currency'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.semantics : 'currency-code'
    Currency : String(5);
    @sap.label : 'Product Key'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    ProductKey : String(32);
    @sap.label : 'Product ID'
    @sap.updatable : 'false'
    ProductID : String(10);
    @sap.label : 'Availability'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    Availability : String(15);
    @sap.label : 'Tax'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    Tax : Decimal(15, 2);
    @sap.label : 'Note'
    @sap.updatable : 'false'
    Note : String(255);
    Product : Association to ProductCollection {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity SalesOrderCollection {
    @sap.label : 'Sales Order Key'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key SalesOrderKey : String(32) not null;
    @m.FC_TargetPath : 'SyndicationTitle'
    @m.FC_KeepInContent : 'true'
    @sap.label : 'Sales Order ID'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    SalesOrderID : String(10);
    @sap.label : 'Created By (Employee Last Name)'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.semantics : 'familyname'
    CreatedByEmployeeLastName : String(40);
    @sap.label : 'Status'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    Status : String(1);
    @sap.label : 'Last Changed By (Employee Last Name)'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.semantics : 'familyname'
    ChangedByEmployeeLastName : String(40);
    @sap.label : 'Last Changed By (Employee User ID)'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    ChangedByEmployeeUserID : String(12);
    @sap.label : 'Net Sum'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    NetSum : Decimal(15, 2);
    @sap.label : 'Customer Key'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CustomerKey : String(32);
    @sap.label : 'Created By (Employee User ID)'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CreatedByEmployeeUserID : String(12);
    @sap.label : 'Delivery Status'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    DeliveryStatus : String(1);
    @sap.label : 'Currency'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CurrencyCodeDescription : String(255);
    @sap.label : 'Status'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    StatusDescription : String(60);
    @sap.label : 'Last Changed By (Customer Name)'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.semantics : 'org'
    ChangedByCustomerName : String(80);
    @sap.label : 'Created By (Employee First Name)'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.semantics : 'givenname'
    CreatedByEmployeeFirstName : String(40);
    @sap.label : 'Delivery Status'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    DeliveryStatusDescription : String(60);
    @sap.label : 'Note'
    Note : String(255);
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @sap.label : 'Created On'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CreatedAt : Timestamp;
    @sap.label : 'Tax'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    Tax : Decimal(15, 2);
    @sap.label : 'Total Sum'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    TotalSum : Decimal(15, 2);
    @sap.label : 'Created By (Customer Name)'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.semantics : 'org'
    CreatedByCustomerName : String(80);
    @sap.label : 'Last Changed By (Employee First Name)'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.semantics : 'givenname'
    ChangedByEmployeeFirstName : String(40);
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @m.FC_TargetPath : 'SyndicationUpdated'
    @m.FC_KeepInContent : 'false'
    @sap.label : 'Changed On'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    ChangedAt : Timestamp;
    @sap.label : 'Customer ID'
    @sap.updatable : 'false'
    CustomerID : String(10);
    @sap.label : 'Customer Name'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.semantics : 'org'
    CustomerName : String(80);
    @sap.label : 'Billing Status'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    BillingStatus : String(1);
    @sap.label : 'Billing Status'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    BillingStatusDescription : String(60);
    @sap.label : 'Currency'
    @sap.semantics : 'currency-code'
    Currency : String(5);
    salesorderlineitems : Association to many SalesOrderLineItemCollection {  };
    SalesOrderStatus : Association to many StatusCollection {  };
    SalesOrderDeliveryStatus : Association to many DeliveryStatusCollection {  };
    SalesOrderBillingStatus : Association to many BillingStatusCollection {  };
    SalesOrderCurrency : Association to many CurrencyCollection {  };
    BusinessPartner : Association to BusinessPartnerCollection {  };
  } actions {
    action ConfirmSalesOrder() returns SalesOrderCollection;
    action CancelSalesOrder() returns SalesOrderCollection;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity StatusCollection {
    @sap.label : 'Status'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key StatusCode : String not null;
    @sap.label : 'Status'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    StatusDescription : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity DeliveryStatusCollection {
    @sap.label : 'Delivery Status'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key DeliveryStatusCode : String not null;
    @sap.label : 'Delivery Status'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    DeliveryStatusDescription : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity BillingStatusCollection {
    @sap.label : 'Billing Status'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key BillingStatusCode : String not null;
    @sap.label : 'Billing Status'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    BillingStatusDescription : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity CurrencyCollection {
    @sap.label : 'Currency'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key CurrencyCode : String not null;
    @sap.label : 'Currency'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CurrencyDescription : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.addressable : 'false'
  @sap.content.version : '1'
  entity ContactPersonCollection {
    @sap.label : 'Partner GUID'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key ContactKey : String(32) not null;
    @sap.label : 'Address Type'
    AddressTypeCode : String(2);
    @sap.label : 'Address ID'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    AddressKey : String(32) not null;
    @m.FC_TargetPath : 'SyndicationTitle'
    @m.FC_KeepInContent : 'true'
    @sap.label : 'Full Name'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.semantics : 'FullName'
    FullName : String(40);
    @sap.label : 'Title'
    @sap.semantics : 'honorific'
    Title : String(10);
    @sap.label : 'Partner GUID'
    @sap.updatable : 'false'
    BusinessPartnerKey : String(32);
    @sap.label : 'Language'
    LanguageCode : String(2);
    @sap.label : 'Country'
    CountryCode : String(3);
    @sap.label : 'Nickname'
    @sap.semantics : 'nickname'
    NickName : String(40);
    @sap.label : 'Building'
    Building : String(10);
    @sap.label : 'Postal Code'
    @sap.semantics : 'zip'
    PostalCode : String(10);
    @sap.label : 'Last Name'
    @sap.semantics : 'familyname'
    LastName : String(40);
    @sap.label : 'City'
    @sap.semantics : 'city'
    City : String(40);
    @sap.label : 'Text'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    GenderText : String(60);
    @sap.label : 'Initials'
    Initials : String(10);
    @sap.label : 'First Name'
    @sap.semantics : 'FirstName'
    FirstName : String(40);
    @sap.label : 'Text'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    LanguageText : String(60);
    @sap.label : 'Street'
    @sap.semantics : 'street'
    Street : String(60);
    @sap.label : 'E-Mail Address'
    @sap.semantics : 'email'
    EmailAddress : String(255);
    @sap.label : 'Middle Name'
    @sap.semantics : 'middlename'
    MiddleName : String(40);
    @sap.label : 'Fax Number'
    FaxNumber : String(30);
    @sap.label : 'Text'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    AddressTypeText : String(60);
    @sap.label : 'Telephone Number'
    @sap.semantics : 'tel'
    TelephoneNumber : String(30);
    @sap.label : 'Gender'
    GenderCode : String(1);
    @sap.label : 'Text'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CountryText : String(60);
    Country : Association to many CountryCollection {  };
    AddressType : Association to many AddressTypeCollection {  };
    Gender : Association to many GenderCollection {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity BusinessPartnerCollection {
    @sap.label : 'Business Partner ID'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key BusinessPartnerKey : String(32) not null;
    Address : Address not null;
    @sap.label : 'Business Partner ID'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    BusinessPartnerID : String(10);
    @m.FC_TargetPath : 'SyndicationTitle'
    @m.FC_KeepInContent : 'true'
    @sap.label : 'Company Name'
    @sap.creatable : 'false'
    @sap.semantics : 'org'
    Company : String(80);
    @sap.label : 'Text'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.semantics : 'org-role'
    BusinessPartnerRoleText : String(60);
    @sap.label : 'Text'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CurrencyText : String(60);
    @sap.label : 'Web Address'
    @sap.creatable : 'false'
    @sap.semantics : 'url'
    WebAddress : String(60);
    @sap.label : 'Role'
    @sap.creatable : 'false'
    @sap.semantics : 'org-role'
    BusinessPartnerRoleCode : String(3);
    @sap.label : 'Fax Number'
    @sap.creatable : 'false'
    FaxNumber : String(30);
    @sap.label : 'Legal Form'
    @sap.creatable : 'false'
    LegalForm : String(10);
    @sap.label : 'E-Mail Address'
    @sap.creatable : 'false'
    @sap.semantics : 'email'
    EmailAddress : String(255);
    @sap.label : 'Telephone Number'
    @sap.creatable : 'false'
    @sap.semantics : 'tel'
    TelephoneNumber : String(30);
    @sap.label : 'Currency'
    @sap.creatable : 'false'
    @sap.semantics : 'currency-code'
    CurrencyCode : String(5);
    @sap.label : 'Country'
    @sap.creatable : 'false'
    CountryCode : String(3);
    @sap.label : 'Gender'
    @sap.creatable : 'false'
    GenderCode : String(1);
    RelatedContacts : Association to many ContactPersonCollection {  };
    BusinessPartnerRole : Association to many BusinessPartnerRoleCollection {  };
    Gender : Association to many GenderCollection {  };
    Country : Association to many CountryCollection {  };
    Currency : Association to many CurrencyCollection {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity AddressTypeCollection {
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key AddressTypeCode : String not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    AddressTypeText : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity BusinessPartnerRoleCollection {
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key BusinessPartnerRoleCode : String not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    BusinessPartnerRoleText : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity GenderCollection {
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key GenderCode : String not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    GenderText : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity CountryCollection {
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key CountryCode : String not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CountryText : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity LanguageCollection {
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key LanguageCode : String not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    LanguageText : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  entity ProductCollection {
    @sap.label : 'Product Key'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key ProductKey : String(32) not null;
    @m.FC_TargetPath : 'SyndicationTitle'
    @m.FC_KeepInContent : 'true'
    @sap.label : 'Product Name'
    ProductName : String(255);
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @m.FC_TargetPath : 'SyndicationUpdated'
    @m.FC_KeepInContent : 'true'
    @sap.label : 'Changed At'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    ChangedAt : Timestamp;
    @sap.label : 'Tax Tariff'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    TaxTariffText : String(255);
    @sap.label : 'Product ID'
    ProductID : String(10);
    @sap.label : 'Dimension Unit'
    @sap.semantics : 'unit-of-measure'
    DimensionUnit : String(3);
    @sap.label : 'Weight Unit'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    WeightUnitText : String(255);
    @sap.unit : 'CurrencyCode'
    @sap.label : 'Unit Price'
    UnitPrice : Decimal(15, 2);
    @sap.unit : 'WeightUnitCode'
    @sap.label : 'Weight Measure'
    WeightMeasure : Decimal(13, 3);
    @sap.unit : 'DimensionUnit'
    @sap.label : 'Product Width'
    ProductWidth : Decimal(13, 3);
    @sap.label : 'Dimension Unit'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    DimensionUnitText : String(255);
    @sap.label : 'Supplier ID'
    SupplierID : String(10);
    @sap.label : 'Product Description'
    ProductDescription : String(255);
    @sap.label : 'Product Category'
    ProductCategory : String(40);
    @odata.Type : 'Edm.Byte'
    @sap.label : 'Tax Tariff'
    TaxTariffCode : Integer;
    @sap.label : 'Quantity Unit'
    @sap.semantics : 'unit-of-measure'
    QuantityUnit : String(3);
    @sap.label : 'Product Type'
    ProductTypeCode : String(2);
    @sap.label : 'Quantity Unit'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    QuantityUnitText : String(255);
    @sap.label : 'Weight Unit'
    @sap.semantics : 'unit-of-measure'
    WeightUnitCode : String(3);
    @sap.label : 'Supplier Name'
    @sap.updatable : 'false'
    SupplierName : String(80);
    @sap.label : 'Currency Code'
    @sap.semantics : 'currency-code'
    CurrencyCode : String(5);
    @sap.unit : 'DimensionUnit'
    @sap.label : 'Product Height'
    ProductHeight : Decimal(13, 3);
    @sap.label : 'Currency Description'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CurrencyText : String(255);
    @sap.unit : 'DimensionUnit'
    @sap.label : 'Product Depth'
    ProductDepth : Decimal(13, 3);
    @sap.label : 'Supplier Guid'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    SupplierGuid : String(32);
    ConversionFactors : Association to many ConversionFactorCollection {  };
    TaxTariff : Association to many TariffCollection {  };
    WeightUnits : Association to many WeightUnitCollection {  };
    DimensionUnits : Association to many DimensionUnitCollection {  };
    QuantityUnits : Association to many QuantityUnitCollection {  };
    ProductTypes : Association to many ProductTypeCollection {  };
    ProductCategories : Association to many ProductCategoryCollection {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.addressable : 'false'
  @sap.content.version : '1'
  entity ConversionFactorCollection {
    @sap.label : 'Product Key'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key ProductKey : String(32) not null;
    @sap.label : 'Conver Factor Key'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key ConversionFactorKey : String(32) not null;
    @sap.label : 'Source Unit'
    @sap.updatable : 'false'
    @sap.semantics : 'unit-of-measure'
    SourceUnitCode : String(3);
    @sap.label : 'Target Unit'
    @sap.updatable : 'false'
    @sap.semantics : 'unit-of-measure'
    TargetUnitCode : String(3);
    @sap.label : 'Source Unit'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    SourceUnitText : String(255);
    @sap.label : 'Numerator'
    Numerator : Integer;
    @sap.label : 'Target Unit'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    TargetUnitText : String(255);
    @sap.label : 'Denominator'
    Denominator : Integer;
    SourceUnits : Association to many SourceUnitCollection {  };
    TargetUnits : Association to many TargetUnitCollection {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity TariffCollection {
    @odata.Type : 'Edm.Byte'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key TaxTariffCode : Integer not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    TariffText : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity WeightUnitCollection {
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key WeightUnitCode : String not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    WeightUnitText : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity DimensionUnitCollection {
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key DimensionUnitCode : String not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    DimensionUnitText : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity QuantityUnitCollection {
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key QuantityUnitCode : String not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    QuantityUnitText : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity SourceUnitCollection {
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key SourceUnitCode : String not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    SourceUnitText : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity TargetUnitCollection {
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key TargetUnitCode : String not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    TargetUnitText : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity ProductTypeCollection {
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key ProductTypeCode : String not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    ProductTypeText : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity ProductCategoryCollection {
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    key ProductCategoryCode : String not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    ProductCategoryText : String;
  };

  @cds.external : true
  type Address {
    @sap.label : 'Street'
    Street : String(60);
    @sap.label : 'City'
    City : String(40);
    @sap.label : 'Address Type'
    AddressTypeCode : String(2);
    @sap.label : 'Postal Code'
    PostalCode : String(10);
    @sap.label : 'Country'
    CountryText : String(60);
    @sap.label : 'Building'
    Building : String(10);
    @sap.label : 'Text'
    AddressTypeText : String(60);
    @sap.label : 'Country'
    CountryCode : String(3);
    @sap.label : 'Address ID'
    AddressKey : String(32);
  };
};

