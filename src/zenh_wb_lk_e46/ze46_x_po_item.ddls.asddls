@AbapCatalog.sqlViewAppendName: 'ZXE46POITEM'
@EndUserText.label: 'ENH_46 - Project code on PO item view'
extend view I_PurchaseOrderItemAPI01 with ZE46_X_PO_ITEM
{
  _PurchaseOrderItemExtension.ZZProjectCode as ZZProjectCode
}
