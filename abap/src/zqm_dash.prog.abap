*&---------------------------------------------------------------------*
*& Report           ZQM_DASH
*&---------------------------------------------------------------------*
*& SAP QM Dashboards, QM Health Check und QM Fragen im SAP GUI öffnen.
*& Zeigt die Webanwendungen des HTTP-Dienstes /sap/bc/zqm_dash in einem
*& Browserfenster des SAP GUI. Die Anmeldung übernimmt das SAP GUI
*& (Anmeldeticket), ein Kennwort ist nicht nötig.
*& Welche Anwendung erscheint, entscheidet die Transaktion:
*&   ZQM_DASH   Dashboards und Abfrage-Baukasten
*&   ZQM_CHECK  QM Health Check
*&   ZQM_ASK    QM Fragen in normaler Sprache
*&---------------------------------------------------------------------*
REPORT zqm_dash.

SELECTION-SCREEN BEGIN OF SCREEN 1001.
SELECTION-SCREEN BEGIN OF LINE.
SELECTION-SCREEN COMMENT 1(60) c_hint.
SELECTION-SCREEN END OF LINE.
SELECTION-SCREEN END OF SCREEN 1001.

DATA go_html TYPE REF TO cl_gui_html_viewer.

AT SELECTION-SCREEN OUTPUT.
  IF go_html IS NOT BOUND.
    DATA lv_host TYPE string.
    DATA lv_port TYPE string.
    DATA lv_prot TYPE string.
    DATA lv_app TYPE string.
    DATA lv_url TYPE c LENGTH 1024.
    CASE sy-tcode.
      WHEN 'ZQM_CHECK'.
        lv_app = `check/`.
        c_hint = 'QM Health Check wird geladen ...'.
      WHEN 'ZQM_ASK'.
        lv_app = `ask/`.
        c_hint = 'QM Fragen wird geladen ...'.
      WHEN OTHERS.
        c_hint = 'QM Dashboards werden geladen ...'.
    ENDCASE.
    cl_http_server=>if_http_server~get_location(
      IMPORTING
        host         = lv_host
        port         = lv_port
        out_protocol = lv_prot ).
    lv_url = |{ to_lower( lv_prot ) }://{ lv_host }:{ lv_port }/sap/bc/zqm_dash/{ lv_app }?sap-client={ sy-mandt }|.
    go_html = NEW #( parent = cl_gui_container=>screen0 ).
    go_html->enable_sapsso( enabled = abap_true ).
    go_html->show_url( url = lv_url ).
  ENDIF.

START-OF-SELECTION.
  CALL SELECTION-SCREEN 1001.
