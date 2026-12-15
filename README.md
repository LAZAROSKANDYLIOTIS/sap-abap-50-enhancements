# SAP ABAP Enhancements – 50 Exercises

Fifty SAP ABAP enhancements built on an SAP S/4HANA (on-premise) development system. They cover the enhancement techniques used in ECC and S/4HANA projects across MM, SD and FI, from SD user exits to CDS extensions, key-user extensibility and ABAP Unit.

Each exercise starts from a business requirement written as a short functional specification with acceptance tests. The task is to find the right hook, implement it cleanly and test every channel (dialog, BAPI, IDoc, background).

📘 **Exercise workbook (PDF):** theory, the 50 requirements and step-by-step solutions. See [Releases](../../releases) or [`docs/`](docs/).

---

## Techniques covered

| Area | Techniques |
| --- | --- |
| Classic enhancements | SD user exits (MV45AFZZ, MV50AFZ1, RV60AFZZ), customer exits (function, screen, menu) via SMOD/CMOD |
| BAdIs | Classic and kernel BAdIs, own enhancement spots with filters, fallback class, single and multiple use |
| Enhancement Framework | Implicit enhancements, explicit enhancement points and sections, class enhancements (pre/post methods) |
| Configuration-driven code | VOFM routines (copy requirements, data transfer, pricing formulas, output requirements), BTEs, FI validations and substitutions |
| Data model | Append structures, customizing includes (CI_*), pricing and account determination communication structures, coding block (OXK3), search help appends |
| Integration | IDoc extensions (outbound ORDERS05, inbound ORDERS), BAPI extensions (EXTENSIONIN), workflow events |
| S/4HANA | CDS view extensions (VDM extension include views), key-user extensibility, released BAdIs, clean core |
| Quality | ABAP Unit with test doubles and dependency injection, application log (BAL), update-task-safe design |

## The 50 enhancements

| # | Enhancement | Area | Technique |
| --- | --- | --- | --- |
| 01 | Requisitioner mandatory on PRs | Purchase requisition | BAdI ME_PROCESS_REQ_CUST |
| 02 | Default Our Reference on PO create | Purchase order | BAdI ME_PROCESS_PO_CUST |
| 03 | PO item >10k needs requisitioner | Purchase order | BAdI ME_PROCESS_PO_CUST (CHECK) |
| 04 | Default order reason on SO | Sales order | SD user exit MV45AFZZ |
| 05 | MIRO header text mandatory | Invoice verification | BAdI MRM_HEADER_CHECK |
| 06 | MIGO default storage location | Goods movement | MIGO BAdI |
| 07 | Z table audit fields | Tools | Table maintenance events |
| 08 | F4 help: unblocked suppliers only | Tools | Search help exit |
| 09 | Hide one airline's flights for a user | Framework | Implicit enhancement |
| 10 | Expense line item text from cost center | Finance | FI substitution (GGB1) + exit |
| 11 | Block big SO without customer PO | Sales order | SD user exit MV45AFZZ |
| 12 | Delivery needs gross weight | Delivery | BAdI LE_SHP_DELIVERY_PROC |
| 13 | Log all 261 goods issues | Goods movement | BAdI MB_DOCUMENT_BADI (update task) |
| 14 | Invoice reference format check | Finance | FI validation (GGB0) + exit |
| 15 | MIRO reference into XREF3 | MM → FI | BAdI AC_DOCUMENT |
| 16 | PO payment terms check | Purchase order | Customer exit MM06E005 |
| 17 | Block delivery for customer group | Copy control | VOFM copy requirement |
| 18 | Copy customer PO no. into delivery | Copy control | VOFM data transfer routine |
| 19 | G/L postings: reference into XREF1 | Finance | BTE process 00001120 |
| 20 | Application log on sales order save | Framework | Explicit enhancement point |
| 21 | PO custom field on item level | Purchase order | Customer exit MM06E005 (screen + function exits) |
| 22 | PO custom field on header level | Purchase order | BAdIs ME_GUI_PO_CUST / ME_PROCESS_PO_CUST |
| 23 | MIGO item inspection note | Goods movement | BAdI MB_MIGO_BADI (item subscreen) |
| 24 | Carrier and truck on goods receipt | Goods movement | BAdI MB_MIGO_BADI (header subscreen) |
| 25 | Handling note on sales order items | Sales order | BAdI SLS_ITEM_SCR_CUS + user exits |
| 26 | Campaign code from order to billing | Order → billing | BAdI SLS_HEAD_SCR_CUS + VOFM data transfer |
| 27 | PR item budget code | Purchase requisition | Customer exit MEREQ001 |
| 28 | Transport history of a program | Tools | Menu exit SEUED001 |
| 29 | Business initiative on G/L line items | Finance | Coding block extension (OXK3) |
| 30 | Supplier search by purchasing org | Tools | Append search help on KRED |
| 31 | Pricing by customer segment | Pricing | KOMKAZ + pricing user exits + condition technique |
| 32 | Discount capped per item | Pricing | VOFM pricing formula |
| 33 | Project code into FI item text | Billing → FI | Customer exit SDVFX008 |
| 34 | Revenue account by campaign | Billing → FI | KOMKCV/KOMCV + account determination |
| 35 | PO approval by requester department | PO release | CEKKO + customer exit M06E0004 |
| 36 | Handling note from web shop orders | Sales order | BAPI extension (BAPE_VBAP) |
| 37 | Project code sent to suppliers | Interfaces | Outbound IDoc extension + MM06E001 |
| 38 | Customer project on incoming orders | Interfaces | Inbound IDoc extension + VEDA0001 |
| 39 | Order confirmation only for released orders | Output | VOFM output requirement |
| 40 | Notification when a PO is changed | Workflow | Class-based workflow event (IF_WORKFLOW) |
| 41 | Pluggable discount by country | Framework | Own kernel BAdI with filter and fallback |
| 42 | Pluggable checks before saving | Framework | Own multiple-use kernel BAdI |
| 43 | Log input and result of a standard method | Framework | Class enhancement (pre/post method) |
| 44 | Log when the PO list prints account assignment | Framework | Explicit enhancement section |
| 45 | Project code in purchasing lists | Reporting | BAdI ME_CHANGE_OUTTAB_CUS |
| 46 | Project code in PO item reporting | Reporting | CDS view extension |
| 47 | Delivery instruction on sales orders | Sales order | Key-user extensibility / released BAdI |
| 48 | Contract reference and project code from interface POs | Purchase order | BAPI extension (BAPI_TE_MEPO*) |
| 49 | Project code from PO to GR and FI | P2P end to end | BAdI MB_MIGO_BADI |
| 50 | Campaign code from order to FI | O2C end to end | Reusable class + ABAP Unit across SD/FI hooks |

Exercises 34, 35 and 47 depend on configuration or Fiori key-user apps. The development objects are in the repository, and the required configuration is documented step by step in the workbook.

## Repository structure

```
src/                     abapGit serialization of package ZENH_WORKBOOK_LK
  zenh_wb_lk_e01/ ...    one subpackage per enhancement (ZENH_WB_LK_E01 ... E50)
docs/                    exercise workbook (PDF)
```

**Naming conventions**

- One subpackage and one transport request per enhancement: `ZENH_WB_LK_Exx`.
- Objects: `ZExx_<OBJECT>_<PURPOSE>`, classes `ZCL_Exx_...` / `ZCL_IM_Exx_...`, message classes `ZMM_Exx` / `ZSD_Exx` / `ZFI_Exx`.
- Every commit is one enhancement: `ENH_xx: <title>` with requirement, hook, logic and tests in the description.

## What is not in abapGit

abapGit serializes repository objects, not configuration and not changes inside shared SAP includes. These are described in the workbook solutions:

- Configuration: GGB0/GGB1 with OB28/OBBH, FIBF products, VOFM assignments (VTLA/VTFL), condition technique (V/03–V/12, VK11, VKOA), output determination (NACE), OXK3, release strategy, IDoc partner profiles.
- Code in SAP-delivered includes and exit includes (e.g. MV45AFZZ, ZX* includes) where it is not an own enhancement implementation.

## Importing

1. Install [abapGit](https://abapgit.org) in your system.
2. Create package `ZENH_WORKBOOK_LK` and link this repository (online or offline).
3. Pull and activate. Then apply the configuration from the workbook for the exercises that need it.

Exit, BAdI and structure names can differ by release. Check them in SE18, SMOD and SE84 before you pull into another release.

## Author

**Lazaros Kandyliotis**, SAP Certified Developer / Technical Consultant

- LinkedIn: [linkedin.com/in/lazaroskandyliotis](https://www.linkedin.com/in/lazaroskandyliotis/)
- GitHub: [github.com/LAZAROSKANDYLIOTIS](https://github.com/LAZAROSKANDYLIOTIS)
- Email: [kandyliotisl@gmail.com](mailto:kandyliotisl@gmail.com)

---

<sub>SAP, ABAP, S/4HANA and other SAP products mentioned are trademarks of SAP SE. This is an independent project and is not affiliated with or endorsed by SAP SE.</sub>
