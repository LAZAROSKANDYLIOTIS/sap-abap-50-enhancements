@AbapCatalog.sqlViewAppendName: 'ZXE46EPOITEM'
@EndUserText.label: 'ENH_46 - Project code on E_PurchasingDocumentItem'
extend view E_PurchasingDocumentItem with ZE46_X_E_PO_ITEM
{
  Persistence.zzproject_code as ZZProjectCode
}
