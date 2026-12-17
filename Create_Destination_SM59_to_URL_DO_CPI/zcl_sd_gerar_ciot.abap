CLASS zcl_sd_ciot DEFINITION
  PUBLIC
  CREATE PUBLIC .

*---------------------------------------------------------------------*
* Declaração dos Dados Públicos da Classe
*---------------------------------------------------------------------*
  PUBLIC SECTION.

* Declaração dos Types Públicos da Classe ----------------------------"
    TYPES:
*     IDE ------------------------------------------------------------"
      BEGIN OF ty_ide,
        tms                TYPE string,
        cnpj               TYPE string,
        serie              TYPE string,
        numero             TYPE string,
        dtinicio           TYPE string,    " campo no payload (JSON) -> dtInicio
        dtfim              TYPE string,    " campo no payload (JSON) -> dtFim
        ptemissor          TYPE string,    " campo no payload (JSON) -> ptEmissor
        gerpgtofin         TYPE i,         " campo no payload (JSON) -> gerPgtoFin
        retornovazio       TYPE xsdboolean, "abap_bool " campo no payload (JSON) -> retornoVazio
        tipooperacao       TYPE i,         " campo no payload (JSON) -> tipoOperacao
        altodesempenho     TYPE xsdboolean, " campo no payload (JSON) -> altoDesempenho
        composicaoveicular TYPE xsdboolean, " campo no payload (JSON) -> composicaoVeicular
      END OF ty_ide,

*     ENDERECO --------------------------------------------------------"
      BEGIN OF ty_carga_endereco,
        uf              TYPE string, " campo no payload (JSON) -> UF
        cep             TYPE string, " campo no payload (JSON) -> CEP
        bairro          TYPE string,
        cidade          TYPE string,
        numero          TYPE string,
        logradouro      TYPE string,
        complemento     TYPE string,
        codigomunicipio TYPE string, " campo no payload (JSON) -> codigoMunicipio
      END OF ty_carga_endereco,

*     PARTE (REMETENTE / DESTINATARIO) --------------------------------"
      BEGIN OF ty_parte,
        nome     TYPE string,
        cpfcnpj  TYPE string, " campo no payload (JSON) -> cpfCnpj
        endereco TYPE ty_carga_endereco,
      END OF ty_parte,

*     Carga -----------------------------------------------------------"
      BEGIN OF ty_carga,
        codigosh            TYPE string, " campo no payload (JSON) -> codigoSH
        remetente           TYPE ty_parte,
        destinatario        TYPE ty_parte,
        quantidade          TYPE p LENGTH 16 DECIMALS 2,
        codigotipocarga     TYPE i, " campo no payload (JSON) -> codigoTipoCarga
        distanciapercorrida TYPE i, " campo no payload (JSON) -> distanciaPercorrida
      END OF ty_carga,

*     TRANSPORTADOR->CADASTRO->ENDERECO -------------------------------"
      BEGIN OF ty_transp_cad_endereco,
        uf              TYPE string, " campo no payload (JSON) -> UF
        codigomunicipio TYPE string, " campo no payload (JSON) -> codigoMunicipio
        cidade          TYPE string,
        bairro          TYPE string,
        logradouro      TYPE string,
        numero          TYPE string,
        complemento     TYPE string,
        cep             TYPE string, " campo no payload (JSON) -> CEP
      END OF ty_transp_cad_endereco,

*   DADOS PJ ---------------------------------------------------------"
      BEGIN OF ty_dados_pj,
        nomecompleto   TYPE string, " campo no payload (JSON) -> nomeCompleto
        nomemae        TYPE string, " campo no payload (JSON) -> nomeMae
        datanascimento TYPE string, " campo no payload (JSON) -> dataNascimento
        cpf            TYPE string,
        identidade     TYPE string,
        telefone       TYPE string,
        endereco       TYPE ty_transp_cad_endereco,
      END OF ty_dados_pj,

      tt_dados_pj TYPE STANDARD TABLE OF ty_dados_pj WITH DEFAULT KEY,

*     TRANSPORTADOR->CADASTRO -----------------------------------------"
      BEGIN OF ty_transp_cadastro,
        nomerazao          TYPE string, " campo no payload (JSON) -> nomeCompleto
        telefone           TYPE string,
        tipo               TYPE i,
        inscestadual       TYPE string, " campo no payload (JSON) -> inscEstadual
        endereco           TYPE ty_transp_cad_endereco,
        atividadeprincipal TYPE string, " campo no payload (JSON) -> atividadePrincipal
        formaconstituicao  TYPE string, " campo no payload (JSON) -> formaConstituicao
        dataconstituicao   TYPE string, " campo no payload (JSON) -> dataConstituicao
        dadospj            TYPE tt_dados_pj, " campo no payload (JSON) -> dadosPJ
      END OF ty_transp_cadastro,

*     TRANSPORTADOR ---------------------------------------------------"
      BEGIN OF ty_transp,
        rntrc    TYPE string,
        cpfcnpj  TYPE string, " campo no payload (JSON) -> cpfCnpj
        cadastro TYPE ty_transp_cadastro,
      END OF ty_transp,

*     RETENCOES -------------------------------------------------------"
      BEGIN OF ty_retencoes,
        inss      TYPE p LENGTH 16 DECIMALS 2,
        irrf      TYPE p LENGTH 16 DECIMALS 2,
        sestsenat TYPE p LENGTH 16 DECIMALS 2,
      END OF ty_retencoes,

*     VALORES ---------------------------------------------------------"
      BEGIN OF ty_valores,
        vlrfrete   TYPE p LENGTH 16 DECIMALS 2, " campo no payload (JSON) -> vlrFrete
        descontos  TYPE string,
        retencoes  TYPE ty_retencoes,
        tiporateio TYPE i, " campo no payload (JSON) -> tipoRateio
      END OF ty_valores,

*     CADASTRO VEICULO ----------------------------------------------"
      BEGIN OF ty_cadastro_veiculo,
        tipo   TYPE i,
        modelo TYPE string,
      END OF ty_cadastro_veiculo,

*     VEICULO --------------------------------------------------------"
      BEGIN OF ty_veiculo,
        eixos              TYPE i,
        placa              TYPE string,
        cadastro           TYPE ty_cadastro_veiculo,
        rntrctransportador TYPE string, " campo no payload (JSON) -> RNTRCTransportador
      END OF ty_veiculo,

      tt_veiculos TYPE STANDARD TABLE OF ty_veiculo WITH DEFAULT KEY,

*     PAYLOAD --------------------------------------------------------"
      BEGIN OF ty_payload,
        ide      TYPE ty_ide,
        carga    TYPE ty_carga,
        transp   TYPE ty_transp,
        valores  TYPE ty_valores,
        veiculos TYPE tt_veiculos,
      END OF ty_payload,

*INI 11.12.2026
*     TIPOS PARA ERROS DA API ------------------------------------------"

*     ERROS VINCULADOS AO RETORNO DE SUCESSO --------------------------"
        BEGIN OF ty_erro_ot,
          codigo   TYPE string,
          mensagem TYPE string,
        END OF ty_erro_ot,

        tt_erros_ot TYPE STANDARD TABLE OF ty_erro_ot
          WITH DEFAULT KEY,

*     RETORNO OUTPUT DA API - SUCESSO ---------------------------------"
        BEGIN OF ty_retorno_ot,
          numero             TYPE string,
          serie              TYPE string,
          sucesso            TYPE abap_bool,
          erros              TYPE tt_erros_ot,
          ciot               TYPE string,
          ciotcodverificador TYPE string,
        END OF ty_retorno_ot,

        tt_retorno_ot TYPE STANDARD TABLE OF ty_retorno_ot
          WITH DEFAULT KEY,

*     RETORNO DA API - SUCESSO ----------------------------------------"
        BEGIN OF ty_retorno_api,
          retornoloteot TYPE tt_retorno_ot,
          concluido     TYPE abap_bool,
        END OF ty_retorno_api,

*     ITEM DO RETORNO DA API - ERRO -----------------------------------"
        BEGIN OF ty_erro_api,
          campo    TYPE string,
          mensagem TYPE string,
        END OF ty_erro_api,

        tt_erros_api TYPE STANDARD TABLE OF ty_erro_api
          WITH DEFAULT KEY,

*     RETORNO DA API - ERRO -------------------------------------------"
        BEGIN OF ty_retorno_erro_api,
          erros TYPE tt_erros_api,
        END OF ty_retorno_erro_api,

* teste 2
        BEGIN OF ty_erro,
          campo    TYPE string,
          codigo   TYPE string,
          mensagem TYPE string,
        END OF ty_erro,
*
        tt_erros TYPE STANDARD TABLE OF ty_erro
          WITH DEFAULT KEY,
*
**     RETORNO OUTPUT DA API --------------------------------------------"
*        BEGIN OF ty_retorno_ot,
*          numero             TYPE string,
*          serie              TYPE string,
*          sucesso            TYPE abap_bool,
*          erros              TYPE tt_erros,
*          ciot               TYPE string,
*          ciotcodverificador TYPE string,
*        END OF ty_retorno_ot,
*
*        tt_retorno_ot TYPE STANDARD TABLE OF ty_retorno_ot
*          WITH DEFAULT KEY,
*
**     RETORNO DA API ---------------------------------------------------"
*        BEGIN OF ty_retorno_api,
*          retornoloteot TYPE tt_retorno_ot,
*          concluido     TYPE abap_bool,
*          erros         TYPE tt_erros,
*          mensagem      TYPE string,
*        END OF ty_retorno_api,

**     TIPOS p/ ERRO -------------------------------------------"
*      BEGIN OF ty_erro,
*        codigo   TYPE string,
*        mensagem TYPE string,
*      END OF ty_erro,
*
*      tt_erros TYPE STANDARD TABLE OF ty_erro
*           WITH DEFAULT KEY,
*
**     RETORNO OUTPUT DA API ------------------------------------"
*      BEGIN OF ty_retorno_ot,
*        numero             TYPE string,
*        serie              TYPE string,
*        sucesso            TYPE abap_bool,
*        erros              TYPE tt_erros,
*        ciot               TYPE string,
*        ciotcodverificador TYPE string,
*      END OF ty_retorno_ot,
*
*      tt_retorno_ot TYPE STANDARD TABLE OF ty_retorno_ot WITH DEFAULT KEY,
*
**     RETORNO DA API -------------------------------------------------"
*      BEGIN OF ty_retorno_api,
*        retornoloteot TYPE tt_retorno_ot,
*        concluido     TYPE abap_bool,
*      END OF ty_retorno_api,
*FIM 11.12.2026

*     Tipo da tabela -------------------------------------------------"
      tt_bdcdata TYPE TABLE OF bdcdata.

* Métodos Estáticos da Classe ----------------------------------------*
    CLASS-METHODS:
      gerar_ciot
        IMPORTING
          !iv_vbeln        TYPE vbeln_va
        EXPORTING
          !ev_ciot         TYPE string
          !ev_sucesso      TYPE abap_bool
          !ev_mensagem_alv TYPE string.


*---------------------------------------------------------------------*
* Declaração dos Dados Privados da Classe
*---------------------------------------------------------------------*
private section.

* Métodos Estáticos da Classe ----------------------------------------*
  class-methods PREENCHER_PAYLOAD
    importing
      !IV_VBELN type VBELN_VA
    exporting
      value(EV_JSON_REQ) type STRING
      value(EV_CNPJ_CIOT) type ZTBSD0050-CNPJPROP
      value(EV_CPF_CIOT) type ZTBSD0050-CPFPROP
      value(EV_NUM_AGDTO) type ZTBTD002-NUM_AGDTO
    returning
      value(RV_ERROR) type SAP_BOOL .
  class-methods CHAMAR_API_GERAR_CIOT
    importing
      !IV_VBELN type VBELN_VA
      !IV_JSON_REQ type STRING
    exporting
      !EV_CIOT type STRING
    returning
      value(RV_ERROR) type SAP_BOOL .
      " UTILIZA SHDB PARA ATUALIZAÇÃO INDIRETA NA VBAK POR MEIO DA VA02
  class-methods ATUALIZAR_CIOT_NA_OV
    importing
      !IV_VBELN type VBELN_VA
      !IV_CIOT type STRING
      !IV_CNPJ_CIOT type ZTBSD0050-CNPJPROP
      !IV_CPF_CIOT type ZTBSD0050-CPFPROP
    returning
      value(RV_ERROR) type SAP_BOOL .
  class-methods ATUALIZAR_CIOT_ZTBTD002
    importing
      !IV_VBELN type VBELN_VA
      !IV_CIOT type STRING
      !IV_CNPJ_CIOT type ZTBSD0050-CNPJPROP
      !IV_NUM_AGDTO type ZTBTD002-NUM_AGDTO
    returning
      value(RV_ERROR) type SAP_BOOL .
  class-methods REGISTRAR_LOG_CIOT
    importing
      !IV_VBELN type VBELN_VA
      !IV_NUMERO type STRING optional
      !IV_SERIE type STRING optional
      !IV_NUM_CIOT type STRING optional
      !IV_COD_VERIF type STRING optional
      !IV_STATUS type ZTBSD_LOG_CIOT-STATUS
      !IV_ORIGEM type ZTBSD_LOG_CIOT-ORIGEM optional
      !IV_SUCESSO type XFELD
      !IV_HTTP_CODE type I optional
      !IV_HTTP_REASON type STRING optional
      !IV_COD_MSG type STRING optional
      !IV_MENSAGEM type STRING optional
      !IV_QTD_MENSAGENS type ZTBSD_LOG_CIOT-QTD_MENSAGENS default 0
      !IV_JSON_REQ type STRING optional
      !IV_JSON_RESP type STRING optional
    returning
      value(RV_ERROR) type SAP_BOOL .
  class-methods PREENCHER_BDCDATA_SCREEN
    importing
      !IM_PROGRAM type BDC_PROG
      !IM_DYNPRO type BDC_DYNR
      !IM_DYNBEGIN type BDC_START
    changing
      !CT_BDCDATA type TT_BDCDATA .
  class-methods PREENCHER_BDCDATA_FIELD
    importing
      !IM_FNAM type FNAM_____4
      !CH_FVAL type BDC_FVAL
    changing
      !CT_BDCDATA type TT_BDCDATA .
  class-methods EXECUTAR_BDC
    importing
      !IT_BDCDATA type TT_BDCDATA
    returning
      value(RV_ERROR) type SAP_BOOL .
  class-methods NORMALIZAR_NUMERO_ENDERECO
    importing
      !IV_NUMERO type STRING
    returning
      value(RV_NUMERO) type STRING .
ENDCLASS.



CLASS ZCL_SD_CIOT IMPLEMENTATION.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Private Method ZCL_SD_CIOT=>ATUALIZAR_CIOT_NA_OV
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_VBELN                       TYPE        VBELN_VA
* | [--->] IV_CIOT                        TYPE        STRING
* | [--->] IV_CNPJ_CIOT                   TYPE        ZTBSD0050-CNPJPROP
* | [--->] IV_CPF_CIOT                    TYPE        ZTBSD0050-CPFPROP
* | [<-()] RV_ERROR                       TYPE        SAP_BOOL
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD atualizar_ciot_na_ov.
*---------------------------------------------------------------------*
* ATUALIZAR CIOT NA OV - Variavies Local
*---------------------------------------------------------------------*
    DATA:
      l_fval     TYPE bdc_fval,
      it_bdcdata TYPE tt_bdcdata.

    CLEAR rv_error.

    " Valida se a OV, Nº do CIOT e CNPJ do CIOT existem --------------"
    IF iv_vbeln IS INITIAL
      OR iv_ciot IS INITIAL
      OR iv_cnpj_ciot IS INITIAL.

      rv_error = abap_true.
      RETURN.
    ENDIF.

*---------------------------------------------------------------------*
* TELA INICIAL
*---------------------------------------------------------------------*
    preencher_bdcdata_screen( EXPORTING im_program = 'SAPMV45A'     im_dynpro = '0102' im_dynbegin = abap_true  CHANGING ct_bdcdata = it_bdcdata ).
    preencher_bdcdata_field( EXPORTING im_fnam = 'BDC_OKCODE'         ch_fval = '/00'                           CHANGING ct_bdcdata = it_bdcdata ).

    CLEAR l_fval. l_fval = iv_vbeln.
    preencher_bdcdata_field( EXPORTING im_fnam = 'VBAK-VBELN'         ch_fval = l_fval                         CHANGING ct_bdcdata = it_bdcdata ).

*---------------------------------------------------------------------*
* CABEÇALHO
*---------------------------------------------------------------------*
    preencher_bdcdata_screen( EXPORTING im_program = 'SAPMV45A'     im_dynpro = '8080' im_dynbegin = abap_true  CHANGING ct_bdcdata = it_bdcdata ).
    preencher_bdcdata_field( EXPORTING im_fnam = 'BDC_OKCODE'         ch_fval = '=HEAD'                         CHANGING ct_bdcdata = it_bdcdata ).

*---------------------------------------------------------------------*
* Aba Dados Adicionais B
*---------------------------------------------------------------------*
    preencher_bdcdata_screen( EXPORTING im_program = 'SAPMV45A'     im_dynpro = '4002' im_dynbegin = abap_true  CHANGING ct_bdcdata = it_bdcdata ).
    preencher_bdcdata_field( EXPORTING im_fnam = 'BDC_OKCODE'         ch_fval = '=T\12'                         CHANGING ct_bdcdata = it_bdcdata ).


*---------------------------------------------------------------------*
* Salva a ordem
*---------------------------------------------------------------------*
    preencher_bdcdata_screen( EXPORTING im_program = 'SAPMV45A'     im_dynpro = '4002' im_dynbegin = abap_true  CHANGING ct_bdcdata = it_bdcdata ).
    preencher_bdcdata_field( EXPORTING im_fnam = 'BDC_OKCODE'         ch_fval = '=SICH'                         CHANGING ct_bdcdata = it_bdcdata ).

    CLEAR l_fval. l_fval = iv_ciot.
    preencher_bdcdata_field( EXPORTING im_fnam = 'WA_VBAK-ZZNUMCIOT'  ch_fval = l_fval                          CHANGING ct_bdcdata = it_bdcdata ).

    IF iv_cpf_ciot IS NOT INITIAL.
      CLEAR l_fval. l_fval = iv_cpf_ciot.
      preencher_bdcdata_field( EXPORTING im_fnam = 'WA_VBAK-ZZCPFCIOT'  ch_fval = l_fval                          CHANGING ct_bdcdata = it_bdcdata ).
    ENDIF.

    IF iv_cnpj_ciot IS NOT INITIAL.
      CLEAR l_fval. l_fval = iv_cnpj_ciot.
      preencher_bdcdata_field( EXPORTING im_fnam = 'WA_VBAK-ZZCNPJCIOT'  ch_fval = l_fval                         CHANGING ct_bdcdata = it_bdcdata ).
    ENDIF.

**---------------------------------------------------------------------*
** SAIR DA ordem
**---------------------------------------------------------------------*
*    preencher_bdcdata_screen( EXPORTING im_program = 'SAPMV45A'     im_dynpro = '4002' im_dynbegin = abap_true  CHANGING ct_bdcdata = it_bdcdata ).
*    preencher_bdcdata_field( EXPORTING im_fnam = 'BDC_OKCODE'         ch_fval = '=EXIT'                         CHANGING ct_bdcdata = it_bdcdata ).

*---------------------------------------------------------------------*
* Executar SHDB
*---------------------------------------------------------------------*
    rv_error = executar_bdc( it_bdcdata = it_bdcdata ).

    IF rv_error = abap_true.
      " A VA02 não conseguiu gravar o CIOT informado na OV
      RETURN.
    ENDIF.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Private Method ZCL_SD_CIOT=>ATUALIZAR_CIOT_ZTBTD002
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_VBELN                       TYPE        VBELN_VA
* | [--->] IV_CIOT                        TYPE        STRING
* | [--->] IV_CNPJ_CIOT                   TYPE        ZTBSD0050-CNPJPROP
* | [--->] IV_NUM_AGDTO                   TYPE        ZTBTD002-NUM_AGDTO
* | [<-()] RV_ERROR                       TYPE        SAP_BOOL
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD atualizar_ciot_ztbtd002.

    DATA:
      l_num_check TYPE ztbtd002-num_agdto.

    CLEAR rv_error.

*---------------------------------------------------------------------*
* Valida os dados obrigatórios
*---------------------------------------------------------------------*
    IF iv_vbeln IS INITIAL
       OR iv_ciot IS INITIAL
       OR iv_cnpj_ciot IS INITIAL
       OR iv_num_agdto IS INITIAL.

      rv_error = abap_true.
      RETURN.

    ENDIF.

*---------------------------------------------------------------------*
* Verifica se existe um registro para o agendamento
*---------------------------------------------------------------------*
    SELECT num_agdto
      FROM ztbtd002
      INTO l_num_check
     WHERE num_agdto = iv_num_agdto
      ORDER BY PRIMARY KEY. "#EC CI_NOFIELD
    ENDSELECT.

    IF sy-subrc <> 0.
      rv_error = abap_true.
      RETURN.
    ENDIF.

*---------------------------------------------------------------------*
* Atualiza os campos do CIOT
*---------------------------------------------------------------------*
    UPDATE ztbtd002
       SET ciot     = iv_ciot
           cgc_ciot = iv_cnpj_ciot
     WHERE num_agdto = iv_num_agdto. "#EC CI_NOFIELD

    IF sy-subrc <> 0.
      rv_error = abap_true.
      RETURN.
    ENDIF.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Private Method ZCL_SD_CIOT=>CHAMAR_API_GERAR_CIOT
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_VBELN                       TYPE        VBELN_VA
* | [--->] IV_JSON_REQ                    TYPE        STRING
* | [<---] EV_CIOT                        TYPE        STRING
* | [<-()] RV_ERROR                       TYPE        SAP_BOOL
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD chamar_api_gerar_ciot.


*---------------------------------------------------------------------*
* GERAR CIOT - VARIÁVEIS LOCAIS
*---------------------------------------------------------------------*
  DATA:
    lro_http_client TYPE REF TO if_http_client,
    lro_erro        TYPE REF TO cx_root,
    l_http_code     TYPE i,
    l_http_reason   TYPE string,
    l_json_resp     TYPE string,
    l_status        TYPE ztbsd_log_ciot-status,
    l_cod_msg       TYPE string,
    l_mensagem      TYPE string,
    l_msg_item      TYPE string,
    l_qtd_mensagens TYPE ztbsd_log_ciot-qtd_mensagens,
    l_log_error     TYPE sap_bool,
*    l_url           TYPE string,
*    l_auth          TYPE string,
*    l_base64        TYPE string,
*    l_xstring       TYPE xstring,
    l_sucesso_log   TYPE xfeld,
    wa_retorno      TYPE ty_retorno_api,
    wa_retorno_erro TYPE ty_retorno_erro_api,
    wa_ot           TYPE ty_retorno_ot,
    wa_erro      TYPE ty_erro,
    wa_erro_ot      TYPE ty_erro,
    wa_erro_api     TYPE ty_erro_api.

  CLEAR:
    rv_error,
    ev_ciot,
    l_http_code,
    l_http_reason,
    l_json_resp,
    l_status,
    l_cod_msg,
    l_mensagem,
    l_msg_item,
    l_qtd_mensagens,
    l_log_error,
*    l_url,
*    l_auth,
*    l_base64,
*    l_xstring,
    l_sucesso_log,
    wa_retorno,
    wa_retorno_erro,
    wa_ot,
*    wa_erro,
    wa_erro_api.

  rv_error     = abap_false.
  l_sucesso_log = abap_false.

**---------------------------------------------------------------------*
** HTTP CLIENT - URL
**---------------------------------------------------------------------*
** A URL não deve permanecer gravada no código-fonte.
** Após a criação do destino HTTP na SM59, substituir esta implementação
** por CL_HTTP_CLIENT=>CREATE_BY_DESTINATION.
**---------------------------------------------------------------------*
*  l_url =
*    'https://devtranspetro.it-cpi008-rt.cfapps.br10.hana.ondemand.com/http/DEV/NDD_ENVIAR_LOTE'.

**---------------------------------------------------------------------*
** HTTP CLIENT - BASIC AUTH
**---------------------------------------------------------------------*
** Manter temporariamente aqui a credencial já utilizada no método.
** Por segurança, a credencial original não está reproduzida nesta
** resposta. Depois, mover autenticação e URL para um destino HTTP SM59.
**---------------------------------------------------------------------*
*    l_auth =
*      'sb-c965acca-3dad-42f1-a76c-5680a7bd08b6!b141|it-rt-devtranspetro!b106:1426c361-c700-4ac7-83ce-4b6e4df26184$WGvr87Hl3qnxhCn2cOPDIyNt4av3GSbpZw21ihMRdDo='.
*
*
*  CALL FUNCTION 'SCMS_STRING_TO_XSTRING'
*    EXPORTING
*      text   = l_auth
*    IMPORTING
*      buffer = l_xstring.
*
*  CALL FUNCTION 'SCMS_BASE64_ENCODE_STR'
*    EXPORTING
*      input  = l_xstring
*    IMPORTING
*      output = l_base64.

**---------------------------------------------------------------------*
** HTTP CLIENT - CRIAÇÃO
**---------------------------------------------------------------------*
*  CALL METHOD cl_http_client=>create_by_url
*    EXPORTING
*      url                = l_url
*    IMPORTING
*      client             = lro_http_client
*    EXCEPTIONS
*      argument_not_found = 1
*      plugin_not_active  = 2
*      internal_error     = 3
*      OTHERS             = 4.

*---------------------------------------------------------------------*
* HTTP CLIENT - CRIAÇÃO VIA DESTINO SM59
*---------------------------------------------------------------------*
* Substitui a criação por URL e a codificação manual de Basic Auth.
* O destino 'ZCPI_NDD_LOTE' deve ser criado previamente na SM59.
*---------------------------------------------------------------------*
  DATA: lv_destination TYPE rfcdest VALUE 'CIOT_NDD'.

  CALL METHOD cl_http_client=>create_by_destination
    EXPORTING
      destination        = lv_destination
    IMPORTING
      client             = lro_http_client
    EXCEPTIONS
      argument_not_found = 1
      destination_not_found = 2
      destination_no_authority = 3
      plugin_not_active  = 4
      internal_error     = 5
      OTHERS             = 6.

  IF sy-subrc <> 0 OR lro_http_client IS NOT BOUND.

    rv_error   = abap_true.
    l_status   = 'ERRO'.
    l_cod_msg  = 'HTTP_CLIENT'.
    l_mensagem =
      |Não foi possível criar o cliente HTTP. SY-SUBRC: { sy-subrc }|.

    l_log_error = registrar_log_ciot(
      iv_vbeln         = iv_vbeln
      iv_status        = l_status
      iv_sucesso       = abap_false
      iv_cod_msg       = l_cod_msg
      iv_mensagem      = l_mensagem
      iv_qtd_mensagens = 1
      iv_json_req      = iv_json_req ).

    RETURN.

  ENDIF.

*---------------------------------------------------------------------*
* HTTP CLIENT - CONFIGURAÇÃO DA REQUISIÇÃO
*---------------------------------------------------------------------*
  lro_http_client->request->set_method(
    if_http_request=>co_request_method_post ).

  lro_http_client->request->set_header_field(
    name  = 'Content-Type'
    value = 'application/json' ).

  lro_http_client->request->set_header_field(
    name  = 'Accept'
    value = 'application/json' ).

*  lro_http_client->request->set_header_field(
*    name  = 'Authorization'
*    value = |Basic { l_base64 }| ).

  lro_http_client->request->set_cdata( iv_json_req ).

*---------------------------------------------------------------------*
* HTTP CLIENT - ENVIO DA REQUISIÇÃO
*---------------------------------------------------------------------*
  CALL METHOD lro_http_client->send
    EXCEPTIONS
      http_communication_failure = 1
      http_invalid_state         = 2
      http_processing_failed     = 3
      http_invalid_timeout       = 4
      OTHERS                     = 5.

  IF sy-subrc <> 0.

    rv_error   = abap_true.
    l_status   = 'ERRO'.
    l_cod_msg  = 'HTTP_SEND'.
    l_mensagem =
      |Erro no envio da requisição HTTP. SY-SUBRC: { sy-subrc }|.

    l_log_error = registrar_log_ciot(
      iv_vbeln         = iv_vbeln
      iv_status        = l_status
      iv_sucesso       = abap_false
      iv_cod_msg       = l_cod_msg
      iv_mensagem      = l_mensagem
      iv_qtd_mensagens = 1
      iv_json_req      = iv_json_req ).

    IF lro_http_client IS BOUND.
      lro_http_client->close( ).
    ENDIF.

    RETURN.

  ENDIF.

*---------------------------------------------------------------------*
* HTTP CLIENT - RECEBIMENTO DA RESPOSTA
*---------------------------------------------------------------------*
  CALL METHOD lro_http_client->receive
    EXCEPTIONS
      http_communication_failure = 1
      http_invalid_state         = 2
      http_processing_failed     = 3
      OTHERS                     = 4.

  IF sy-subrc <> 0.

    rv_error   = abap_true.
    l_status   = 'ERRO'.
    l_cod_msg  = 'HTTP_RECEIVE'.
    l_mensagem =
      |Erro no recebimento da resposta HTTP. SY-SUBRC: { sy-subrc }|.

    l_log_error = registrar_log_ciot(
      iv_vbeln         = iv_vbeln
      iv_status        = l_status
      iv_sucesso       = abap_false
      iv_cod_msg       = l_cod_msg
      iv_mensagem      = l_mensagem
      iv_qtd_mensagens = 1
      iv_json_req      = iv_json_req ).

    IF lro_http_client IS BOUND.
      lro_http_client->close( ).
    ENDIF.

    RETURN.

  ENDIF.

*---------------------------------------------------------------------*
* HTTP CLIENT - LEITURA DA RESPOSTA
*---------------------------------------------------------------------*
  l_json_resp = lro_http_client->response->get_cdata( ).

  lro_http_client->response->get_status(
    IMPORTING
      code   = l_http_code
      reason = l_http_reason ).

*---------------------------------------------------------------------*
* VALIDA SE A API RETORNOU ALGUM CONTEÚDO
*---------------------------------------------------------------------*
  IF l_json_resp IS INITIAL.

    rv_error         = abap_true.
    l_status         = 'ERRO'.
    l_cod_msg        = |HTTP_{ l_http_code }|.
    l_qtd_mensagens  = 1.

    IF l_http_reason IS NOT INITIAL.
      l_mensagem =
        |A integração não retornou conteúdo. HTTP { l_http_code }: { l_http_reason }|.
    ELSE.
      l_mensagem =
        |A integração não retornou conteúdo. HTTP { l_http_code }|.
    ENDIF.

  ELSE.

*---------------------------------------------------------------------*
* PRIMEIRA LEITURA: CONTRATO DE SUCESSO
*
* A desserialização pode não lançar exceção quando o JSON recebido
* possui outra estrutura. Por isso, depois da desserialização, também
* é obrigatório verificar se RETORNOLOTEOT foi preenchido.
*---------------------------------------------------------------------*
    CLEAR wa_retorno.

    TRY.

        /ui2/cl_json=>deserialize(
          EXPORTING
            json = l_json_resp
          CHANGING
            data = wa_retorno ).

      CATCH cx_root INTO lro_erro.

        CLEAR wa_retorno.

    ENDTRY.

*---------------------------------------------------------------------*
* PROCESSA O CONTRATO DE SUCESSO
*---------------------------------------------------------------------*
    IF wa_retorno-retornoloteot IS NOT INITIAL.

      READ TABLE wa_retorno-retornoloteot
        INTO wa_ot
        INDEX 1.

      IF sy-subrc = 0.

*---------------------------------------------------------------------*
* RETORNO PROCESSADO COM SUCESSO
*---------------------------------------------------------------------*
        IF wa_ot-sucesso = abap_true
           AND wa_ot-ciot IS NOT INITIAL.

          ev_ciot       = wa_ot-ciot.
          l_status      = 'GERADO'.
          l_sucesso_log = abap_true.
          rv_error      = abap_false.

*---------------------------------------------------------------------*
* CONTRATO DE SUCESSO RECEBIDO, MAS O ITEM INDICOU ERRO
*---------------------------------------------------------------------*
        ELSE.

          rv_error       = abap_true.
          l_status       = 'ERRO'.
          l_sucesso_log  = abap_false.

FIELD-SYMBOLS:
  <fs_erro_ot> LIKE LINE OF wa_ot-erros.

          IF wa_ot-erros IS NOT INITIAL.

            l_qtd_mensagens = lines( wa_ot-erros ).

            LOOP AT wa_ot-erros ASSIGNING <fs_erro_ot>.

              CLEAR l_msg_item.

              IF l_cod_msg IS INITIAL.

                IF <fs_erro_ot>-codigo IS NOT INITIAL.
                  l_cod_msg = <fs_erro_ot>-codigo.
                ELSE.
                  l_cod_msg = 'ERRO_NDD'.
                ENDIF.

              ENDIF.

              IF <fs_erro_ot>-codigo IS NOT INITIAL
                 AND <fs_erro_ot>-mensagem IS NOT INITIAL.

                l_msg_item =
                  |{ <fs_erro_ot>-codigo }: { <fs_erro_ot>-mensagem }|.

              ELSEIF <fs_erro_ot>-mensagem IS NOT INITIAL.

                l_msg_item = <fs_erro_ot>-mensagem.

              ELSEIF <fs_erro_ot>-codigo IS NOT INITIAL.

                l_msg_item = <fs_erro_ot>-codigo.

              ENDIF.

              IF l_msg_item IS NOT INITIAL.

                IF l_mensagem IS INITIAL.
                  l_mensagem = l_msg_item.
                ELSE.
                  l_mensagem =
                    |{ l_mensagem }; { l_msg_item }|.
                ENDIF.

              ENDIF.

            ENDLOOP.

          ENDIF.

*          IF wa_ot-erros IS NOT INITIAL.
*
*            l_qtd_mensagens = lines( wa_ot-erros ).
*
*            LOOP AT wa_ot-erros INTO wa_erro.
*
*              CLEAR l_msg_item.
*
*              IF l_cod_msg IS INITIAL.
*
*                IF wa_erro-codigo IS NOT INITIAL.
*                  l_cod_msg = wa_erro-codigo.
*                ELSE.
*                  l_cod_msg = 'ERRO_NDD'.
*                ENDIF.
*
*              ENDIF.
*
*              IF wa_erro-codigo IS NOT INITIAL
*                 AND wa_erro-mensagem IS NOT INITIAL.
*
*                l_msg_item =
*                  |{ wa_erro-codigo }: { wa_erro-mensagem }|.
*
*              ELSEIF wa_erro-mensagem IS NOT INITIAL.
*
*                l_msg_item = wa_erro-mensagem.
*
*              ELSEIF wa_erro-codigo IS NOT INITIAL.
*
*                l_msg_item = wa_erro-codigo.
*
*              ENDIF.
*
*              IF l_msg_item IS NOT INITIAL.
*
*                IF l_mensagem IS INITIAL.
*                  l_mensagem = l_msg_item.
*                ELSE.
*                  l_mensagem =
*                    |{ l_mensagem }; { l_msg_item }|.
*                ENDIF.
*
*              ENDIF.
*
*            ENDLOOP.
*
*          ENDIF.

*---------------------------------------------------------------------*
* GARANTE UMA MENSAGEM PARA SUCESSO = FALSE SEM LISTA DE ERROS
*---------------------------------------------------------------------*
          IF l_mensagem IS INITIAL.

            l_qtd_mensagens = 1.

            IF l_http_reason IS NOT INITIAL.
              l_cod_msg  = |HTTP_{ l_http_code }|.
              l_mensagem =
                |A NDD Cargo não gerou o CIOT. HTTP { l_http_code }: { l_http_reason }|.
            ELSE.
              l_cod_msg  = 'CIOT_NAO_GERADO'.
              l_mensagem =
                'A NDD Cargo processou a solicitação, mas não gerou o CIOT.'.
            ENDIF.

          ENDIF.

        ENDIF.

*---------------------------------------------------------------------*
* RETORNOLOTEOT EXISTE, MAS NÃO FOI POSSÍVEL LER O PRIMEIRO ITEM
*---------------------------------------------------------------------*
      ELSE.

        rv_error         = abap_true.
        l_status         = 'ERRO'.
        l_sucesso_log    = abap_false.
        l_cod_msg        = 'RETORNO_SEM_ITEM'.
        l_qtd_mensagens  = 1.
        l_mensagem       =
          'A resposta da API possui retornoLoteOT, mas não contém um item válido.'.

      ENDIF.

*---------------------------------------------------------------------*
* NÃO É O CONTRATO DE SUCESSO
* SEGUNDA LEITURA: CONTRATO EXCLUSIVO DE ERRO
*---------------------------------------------------------------------*
    ELSE.

      CLEAR:
        wa_retorno_erro,
        lro_erro.

      TRY.

          /ui2/cl_json=>deserialize(
            EXPORTING
              json = l_json_resp
            CHANGING
              data = wa_retorno_erro ).

        CATCH cx_root INTO lro_erro.

          rv_error         = abap_true.
          l_status         = 'ERRO'.
          l_sucesso_log    = abap_false.
          l_cod_msg        = 'JSON_INVALIDO'.
          l_qtd_mensagens  = 1.

          IF lro_erro IS BOUND.
            l_mensagem = lro_erro->get_text( ).
          ELSE.
            l_mensagem =
              'Não foi possível interpretar o JSON retornado pela integração.'.
          ENDIF.

      ENDTRY.

*---------------------------------------------------------------------*
* PROCESSA O JSON DE ERRO
*
* Formato esperado:
*
* {
*   "erros": [
*     {
*       "campo": "veiculos[0].eixos",
*       "mensagem": "O campo eixos deve estar entre 1 e 4"
*     }
*   ]
* }
*---------------------------------------------------------------------*
      IF lro_erro IS NOT BOUND
         AND wa_retorno_erro-erros IS NOT INITIAL.

        rv_error         = abap_true.
        l_status         = 'ERRO'.
        l_sucesso_log    = abap_false.
        l_qtd_mensagens  = lines( wa_retorno_erro-erros ).

        LOOP AT wa_retorno_erro-erros INTO wa_erro_api.

          CLEAR l_msg_item.

*---------------------------------------------------------------------*
* Usa o primeiro campo como código principal do log
*---------------------------------------------------------------------*
          IF l_cod_msg IS INITIAL.

            IF wa_erro_api-campo IS NOT INITIAL.
              l_cod_msg = wa_erro_api-campo.
            ELSE.
              l_cod_msg = 'ERRO_VALIDACAO_NDD'.
            ENDIF.

          ENDIF.

*---------------------------------------------------------------------*
* Monta o texto individual do erro
*---------------------------------------------------------------------*
          IF wa_erro_api-campo IS NOT INITIAL
             AND wa_erro_api-mensagem IS NOT INITIAL.

            l_msg_item =
              |{ wa_erro_api-campo }: { wa_erro_api-mensagem }|.

          ELSEIF wa_erro_api-mensagem IS NOT INITIAL.

            l_msg_item = wa_erro_api-mensagem.

          ELSEIF wa_erro_api-campo IS NOT INITIAL.

            l_msg_item = wa_erro_api-campo.

          ENDIF.

*---------------------------------------------------------------------*
* Concatena todos os erros retornados pela NDD Cargo
*---------------------------------------------------------------------*
          IF l_msg_item IS NOT INITIAL.

            IF l_mensagem IS INITIAL.
              l_mensagem = l_msg_item.
            ELSE.
              l_mensagem =
                |{ l_mensagem }; { l_msg_item }|.
            ENDIF.

          ENDIF.

        ENDLOOP.

*---------------------------------------------------------------------*
* GARANTE UMA MENSAGEM CASO OS ITENS ESTEJAM VAZIOS
*---------------------------------------------------------------------*
        IF l_mensagem IS INITIAL.

          l_cod_msg       = 'ERRO_VALIDACAO_NDD'.
          l_qtd_mensagens = 1.
          l_mensagem      =
            'A NDD Cargo retornou uma lista de erros sem mensagens preenchidas.'.

        ENDIF.

*---------------------------------------------------------------------*
* JSON VÁLIDO, MAS NÃO SEGUE OS CONTRATOS DE SUCESSO OU ERRO
*---------------------------------------------------------------------*
      ELSEIF lro_erro IS NOT BOUND.

        rv_error         = abap_true.
        l_status         = 'ERRO'.
        l_sucesso_log    = abap_false.
        l_cod_msg        = |HTTP_{ l_http_code }|.
        l_qtd_mensagens  = 1.

        IF l_json_resp IS NOT INITIAL.
          l_mensagem = l_json_resp.
        ELSEIF l_http_reason IS NOT INITIAL.
          l_mensagem = l_http_reason.
        ELSE.
          l_mensagem =
            'A integração retornou uma resposta fora dos formatos esperados.'.
        ENDIF.

      ENDIF.

    ENDIF.

  ENDIF.

*---------------------------------------------------------------------*
* VALIDA O STATUS HTTP
*
* Mesmo que tenha sido possível interpretar o body, HTTP fora da faixa
* 200 a 299 deve continuar sendo registrado como erro.
*---------------------------------------------------------------------*
  IF l_http_code < 200 OR l_http_code >= 300.

    rv_error      = abap_true.
    l_status      = 'ERRO'.
    l_sucesso_log = abap_false.

    IF l_cod_msg IS INITIAL.
      l_cod_msg = |HTTP_{ l_http_code }|.
    ENDIF.

    IF l_mensagem IS INITIAL.

      IF l_json_resp IS NOT INITIAL.
        l_mensagem = l_json_resp.
      ELSEIF l_http_reason IS NOT INITIAL.
        l_mensagem =
          |HTTP { l_http_code }: { l_http_reason }|.
      ELSE.
        l_mensagem =
          |A integração retornou o status HTTP { l_http_code } sem detalhes.|.
      ENDIF.

    ENDIF.

    IF l_qtd_mensagens IS INITIAL.
      l_qtd_mensagens = 1.
    ENDIF.

  ENDIF.

*---------------------------------------------------------------------*
* GARANTE O PREENCHIMENTO DOS DADOS DE ERRO
*---------------------------------------------------------------------*
  IF rv_error = abap_true.

    IF l_status IS INITIAL.
      l_status = 'ERRO'.
    ENDIF.

    l_sucesso_log = abap_false.

    IF l_cod_msg IS INITIAL.

      IF l_http_code IS NOT INITIAL.
        l_cod_msg = |HTTP_{ l_http_code }|.
      ELSE.
        l_cod_msg = 'ERRO_INTEGRACAO'.
      ENDIF.

    ENDIF.

    IF l_mensagem IS INITIAL.

      IF l_json_resp IS NOT INITIAL.
        l_mensagem = l_json_resp.
      ELSEIF l_http_reason IS NOT INITIAL.
        l_mensagem = l_http_reason.
      ELSE.
        l_mensagem =
          'A integração não retornou detalhes do erro.'.
      ENDIF.

    ENDIF.

    IF l_qtd_mensagens IS INITIAL.
      l_qtd_mensagens = 1.
    ENDIF.

  ENDIF.

*---------------------------------------------------------------------*
* REGISTRA O RESULTADO DA INTEGRAÇÃO
*---------------------------------------------------------------------*
  l_log_error = registrar_log_ciot(
    iv_vbeln         = iv_vbeln
    iv_numero        = wa_ot-numero
    iv_serie         = wa_ot-serie
    iv_num_ciot      = ev_ciot
    iv_cod_verif     = wa_ot-ciotcodverificador
    iv_status        = l_status
    iv_sucesso       = l_sucesso_log
    iv_http_code     = l_http_code
    iv_http_reason   = l_http_reason
    iv_cod_msg       = l_cod_msg
    iv_mensagem      = l_mensagem
    iv_qtd_mensagens = l_qtd_mensagens
    iv_json_req      = iv_json_req
    iv_json_resp     = l_json_resp ).

*---------------------------------------------------------------------*
* FALHA NA GRAVAÇÃO DO LOG
*---------------------------------------------------------------------*
  IF l_log_error = abap_true
     AND ev_ciot IS INITIAL.

    rv_error = abap_true.

  ENDIF.

*---------------------------------------------------------------------*
* FECHA A CONEXÃO HTTP
*---------------------------------------------------------------------*
  IF lro_http_client IS BOUND.
    lro_http_client->close( ).
  ENDIF.



  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Private Method ZCL_SD_CIOT=>EXECUTAR_BDC
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_BDCDATA                     TYPE        TT_BDCDATA
* | [<-()] RV_ERROR                       TYPE        SAP_BOOL
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD executar_bdc.
    DATA: l_mode      TYPE ctu_params-dismode,
          l_update    TYPE ctu_params-updmode,
          it_messages TYPE TABLE OF bdcmsgcoll,
          wa_message  TYPE bdcmsgcoll,
          l_texto     TYPE string.

    CLEAR rv_error.

*---------------------------------------------------------------------*
* Executa a VA02 sem exibição das telas
*---------------------------------------------------------------------*
    l_mode   = 'N'. "N = Background; A = Exibe todas as telas
    l_update = 'S'. "Atualização síncrona

    CALL TRANSACTION 'VA02' USING it_bdcdata MODE l_mode UPDATE l_update MESSAGES INTO it_messages.

    IF sy-subrc <> 0.
      rv_error = abap_true.
    ENDIF.

    "SUCESSO
    LOOP AT it_messages INTO wa_message WHERE msgtyp = 'S' AND MSGID = 'V1' AND MSGNR = '311'.
      rv_error = abap_false.
      RETURN. "Sair do método atual
    ENDLOOP.

    "ERRO
    LOOP AT it_messages INTO wa_message WHERE msgtyp = 'E' OR msgtyp = 'A' OR msgtyp = 'X'.

*      MESSAGE ID wa_message-msgid TYPE wa_message-msgtyp NUMBER wa_message-msgnr
*        WITH wa_message-msgv1 wa_message-msgv2 wa_message-msgv3 wa_message-msgv4 INTO l_texto.

      rv_error = abap_true.
*      MESSAGE |Erro na VA02: { l_texto }| TYPE 'S' DISPLAY LIKE 'E'.
      EXIT.
    ENDLOOP.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_SD_CIOT=>GERAR_CIOT
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_VBELN                       TYPE        VBELN_VA
* | [<---] EV_CIOT                        TYPE        STRING
* | [<---] EV_SUCESSO                     TYPE        ABAP_BOOL
* | [<---] EV_MENSAGEM_ALV                TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD gerar_ciot.
*---------------------------------------------------------------------*
* GERAR CIOT - Variaveis Local
*---------------------------------------------------------------------*
    DATA:
      l_json_req  TYPE string,
      l_ciot      TYPE string,
      l_cnpj_ciot TYPE ztbsd0050-cnpjprop,
      l_cpf_ciot TYPE ztbsd0050-cpfprop,
      l_num_agdto TYPE ztbtd002-num_agdto,
      l_error     TYPE sap_bool,
      l_log_error TYPE sap_bool.


    CLEAR:
      ev_ciot,
      ev_sucesso,
      ev_mensagem_alv,
      l_cnpj_ciot,
      l_num_agdto.

    ev_sucesso = abap_false.

*---------------------------------------------------------------------*
* Preenche o payload
*---------------------------------------------------------------------*
    l_error = preencher_payload(
      EXPORTING
        iv_vbeln     = iv_vbeln
      IMPORTING
        ev_json_req  = l_json_req
        ev_cnpj_ciot = l_cnpj_ciot
        ev_cpf_ciot = l_cpf_ciot
        ev_num_agdto = l_num_agdto ).

    IF l_error = abap_true.
      ev_mensagem_alv = 'Erro ao Gerar CIOT [Ver log CIOT]'.
      RETURN.
    ENDIF.

*---------------------------------------------------------------------*
* Chama a API de geração
*---------------------------------------------------------------------*
    l_error = chamar_api_gerar_ciot(
      EXPORTING
        iv_vbeln    = iv_vbeln
        iv_json_req = l_json_req
      IMPORTING
        ev_ciot     = l_ciot ).

    IF l_error = abap_true.
      ev_mensagem_alv = 'Erro ao Gerar CIOT [Ver log CIOT]'.
      RETURN.
    ENDIF.

*---------------------------------------------------------------------*
* Valida o número retornado
*---------------------------------------------------------------------*
    IF l_ciot IS INITIAL.

      l_log_error = registrar_log_ciot(
        iv_vbeln    = iv_vbeln
        iv_status   = 'ERRO'
        iv_sucesso  = abap_false
        iv_cod_msg  = 'CIOT_SEM_NUMERO'
        iv_mensagem = 'A API concluiu o processamento sem retornar o número do CIOT.'
        iv_json_req = l_json_req ).

      ev_mensagem_alv = 'Erro ao Gerar CIOT [Ver log CIOT]'.
      RETURN.

    ENDIF.

*---------------------------------------------------------------------*
* Atualiza VBAK pela VA02 (SHDB)
*---------------------------------------------------------------------*
    l_error = atualizar_ciot_na_ov(
      iv_vbeln     = iv_vbeln
      iv_ciot      = l_ciot
      iv_cnpj_ciot = l_cnpj_ciot
      iv_cpf_ciot = l_cpf_ciot
      ).

    IF l_error = abap_true.

      l_log_error = registrar_log_ciot(
        iv_vbeln    = iv_vbeln
        iv_num_ciot = l_ciot
        iv_status   = 'ERRO'
        iv_sucesso  = abap_false
        iv_cod_msg  = 'NAO_ATUALIZOU_OV'
        iv_mensagem = 'O CIOT foi gerado, mas não foi gravado na ordem de venda. Verifique a OV.' ).

      ev_mensagem_alv = 'CIOT { l_ciot } gerado com pendência de atualização [Ver log CIOT]'.
      "RETURN. O programa deve continuar a execução mesmo que a atualização dê erro.
    ENDIF.

*---------------------------------------------------------------------*
* Atualiza a tabela ZTBTD002
*---------------------------------------------------------------------*
    l_error = atualizar_ciot_ztbtd002(
      iv_vbeln     = iv_vbeln
      iv_ciot      = l_ciot
      iv_cnpj_ciot = l_cnpj_ciot
      iv_num_agdto = l_num_agdto ).

    IF l_error = abap_true.

      l_log_error = registrar_log_ciot(
        iv_vbeln    = iv_vbeln
        iv_num_ciot = l_ciot
        iv_status   = 'ERRO'
        iv_sucesso  = abap_false
        iv_cod_msg  = 'NAO_ATUALIZOU_ZTBTD002'
        iv_mensagem = 'O CIOT foi gerado, mas a atualização da ZTBTD002 falhou.' ).

      ev_mensagem_alv = 'CIOT { l_ciot } gerado com pendência de atualização [Ver log CIOT]'.
      "RETURN. O programa deve continuar a execução mesmo que a atualização dê erro.
    ENDIF.

*---------------------------------------------------------------------*
* Sucesso
*---------------------------------------------------------------------*
IF l_error = abap_false.
    COMMIT WORK AND WAIT.
endif.

    ev_ciot         = l_ciot.
    ev_sucesso      = abap_true.
    ev_mensagem_alv = |CIOT gerado: { l_ciot }|.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Private Method ZCL_SD_CIOT=>NORMALIZAR_NUMERO_ENDERECO
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_NUMERO                      TYPE        STRING
* | [<-()] RV_NUMERO                      TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD normalizar_numero_endereco.

    rv_numero = iv_numero.

    " Remove espaços e normaliza letras para maiúsculas
    CONDENSE rv_numero NO-GAPS.
    TRANSLATE rv_numero TO UPPER CASE.

    " Endereço sem número
    IF rv_numero IS INITIAL
       OR rv_numero = 'S/N'
       OR rv_numero = 'SN'.

      rv_numero = '0'.
      RETURN.

    ENDIF.

    " Remove o prefixo KM
    IF rv_numero CP 'KM*'.

      REPLACE FIRST OCCURRENCE OF 'KM'
        IN rv_numero
        WITH ''.

    ENDIF.

    " Depois do tratamento, apenas dígitos são aceitos
    IF rv_numero CN '0123456789'.
      CLEAR rv_numero.
    ENDIF.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Private Method ZCL_SD_CIOT=>PREENCHER_BDCDATA_FIELD
* +-------------------------------------------------------------------------------------------------+
* | [--->] IM_FNAM                        TYPE        FNAM_____4
* | [--->] CH_FVAL                        TYPE        BDC_FVAL
* | [<-->] CT_BDCDATA                     TYPE        TT_BDCDATA
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD preencher_bdcdata_field.

    DATA: l_fval TYPE bdc_fval.

    FIELD-SYMBOLS <fs_bdcdata> LIKE LINE OF ct_bdcdata.

    APPEND INITIAL LINE TO ct_bdcdata ASSIGNING <fs_bdcdata>.
    IF <fs_bdcdata> IS ASSIGNED.
      l_fval = ch_fval.
      CONDENSE l_fval.
      <fs_bdcdata>-fnam = im_fnam.
      <fs_bdcdata>-fval = l_fval.
    ENDIF.

    UNASSIGN <fs_bdcdata>.

  ENDMETHOD.  "fill_bdcdata_field


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Private Method ZCL_SD_CIOT=>PREENCHER_BDCDATA_SCREEN
* +-------------------------------------------------------------------------------------------------+
* | [--->] IM_PROGRAM                     TYPE        BDC_PROG
* | [--->] IM_DYNPRO                      TYPE        BDC_DYNR
* | [--->] IM_DYNBEGIN                    TYPE        BDC_START
* | [<-->] CT_BDCDATA                     TYPE        TT_BDCDATA
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD preencher_bdcdata_screen.

    FIELD-SYMBOLS <fs_bdcdata> LIKE LINE OF ct_bdcdata.

    APPEND INITIAL LINE TO ct_bdcdata ASSIGNING <fs_bdcdata>.
    IF <fs_bdcdata> IS ASSIGNED.
      <fs_bdcdata>-program  = im_program.
      <fs_bdcdata>-dynpro   = im_dynpro.
      <fs_bdcdata>-dynbegin = im_dynbegin.
    ENDIF.

    UNASSIGN <fs_bdcdata>.

  ENDMETHOD.  "fill_bdcdata_screen


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Private Method ZCL_SD_CIOT=>PREENCHER_PAYLOAD
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_VBELN                       TYPE        VBELN_VA
* | [<---] EV_JSON_REQ                    TYPE        STRING
* | [<---] EV_CNPJ_CIOT                   TYPE        ZTBSD0050-CNPJPROP
* | [<---] EV_CPF_CIOT                    TYPE        ZTBSD0050-CPFPROP
* | [<---] EV_NUM_AGDTO                   TYPE        ZTBTD002-NUM_AGDTO
* | [<-()] RV_ERROR                       TYPE        SAP_BOOL
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD preencher_payload.
*---------------------------------------------------------------------*
* PAYLOAD - Variavies Locais
*---------------------------------------------------------------------*
    DATA:
      " Variaveis para conexão com a API
      lro_http_client  TYPE REF TO if_http_client,
      l_url            TYPE string,
      l_json_req       TYPE string,
      lv_json_resp     TYPE string,
      lv_auth          TYPE string,
      l_base64         TYPE string,
      l_xstring        TYPE xstring,

      " Variaveis para montagem do payload
      ls_payload       TYPE ty_payload,
*      ls_documento        TYPE ty_documento,
*      ls_municipio        TYPE ty_municipio,
      ls_veiculo       TYPE ty_veiculo,
      lv_numero        TYPE char10,

      " Variaveis para localizar dados de origem
      lv_ort01_origem  TYPE t001w-ort01,
      lv_regio_origem  TYPE t001w-regio,
      lv_cityc_origem  TYPE t001w-cityc,

      " Variaveis para localizar dados de destino
      lv_ort01_destino TYPE t001w-ort01,
      lv_regio_destino TYPE t001w-regio,
      lv_cityc_destino TYPE t001w-cityc,

      " Variáveis utilizadas para localizar a distância percorrida
      lv_c_muncar      TYPE char4, "ztbsd0051-c_muncar,
      lv_c_mundes      TYPE char4, "ztbsd0051-c_mundes,
      lv_distkm        TYPE ztbsd0051-distkm,
      lv_distancia_km  TYPE i,

      " Variáveis utilizadas para dtInicio e dtFim
      lv_dt_inicio     TYPE d,
      lv_dt_fim        TYPE d,

      " Variaveis para buscar dados do endereço do transportador
      lv_adrnr         TYPE lfa1-adrnr,
      lv_txjcd         TYPE lfa1-txjcd,
      ls_adrc          TYPE adrc,

      " Variavel para buscar os dados dos sócios (pessoa jurídica) | Obrigatório quando o tipo do transportador for ETC ou CTC.
      ls_dados_pj      TYPE ty_dados_pj,

      " Variaveis para capturar erros de execução
      l_cod_msg        TYPE string,
      l_mensagem       TYPE string,
      l_log_error      TYPE sap_bool.

    CLEAR:
      rv_error,
      ev_json_req,
      ev_cnpj_ciot,
      ev_num_agdto.

*---------------------------------------------------------------------*
* PAYLOAD - Gerar Nº p/ enviar p/API criar CIOT
* preenche o campo {ide->"numero"}
*---------------------------------------------------------------------*
    CALL FUNCTION 'NUMBER_GET_NEXT'
      EXPORTING
        nr_range_nr             = '01'
        object                  = 'ZNUM_CTE'
      IMPORTING
        number                  = lv_numero
      EXCEPTIONS
        interval_not_found      = 1
        number_range_not_intern = 2
        object_not_found        = 3
        quantity_is_0           = 4
        quantity_is_not_1       = 5
        interval_overflow       = 6
        buffer_overflow         = 7
        OTHERS                  = 8.

    IF sy-subrc = 0.
      "retirar zeros à esquerda
      SHIFT lv_numero LEFT DELETING LEADING '0'.
    ELSE.
      rv_error   = abap_true.
      l_cod_msg  = 'PAYLOAD_NUMERO'.
      l_mensagem =
        |Erro ao gerar CIOT. O nº sequecial não foi gerado.|.

      l_log_error = registrar_log_ciot(
        iv_vbeln    = iv_vbeln
        iv_status   = 'ERRO'
        iv_sucesso  = abap_false
        iv_cod_msg  = l_cod_msg
        iv_mensagem = l_mensagem ).

      RETURN.
    ENDIF.

*---------------------------------------------------------------------*
* PAYLOAD - BUSCAR DADOS PARA PREENCHER OS CAMPOS -> "ide": {}
*---------------------------------------------------------------------*



    SELECT bstkd
      FROM vbkd
      INTO @DATA(lv_bstkd)
     WHERE vbeln = @iv_vbeln
      ORDER BY PRIMARY KEY.
    ENDSELECT.

    IF sy-subrc <> 0.
      rv_error   = abap_true.
      l_cod_msg  = 'PAYLOAD_AGENDAMENTO'.
      l_mensagem =
        |O nº de agendamento não foi encontrado para a OV { iv_vbeln }.|.

      l_log_error = registrar_log_ciot(
        iv_vbeln    = iv_vbeln
        iv_status   = 'ERRO'
        iv_sucesso  = abap_false
        iv_cod_msg  = l_cod_msg
        iv_mensagem = l_mensagem ).

      RETURN.
    ENDIF.

    " Disponibiliza o agendamento para as etapas posteriores do processo
    ev_num_agdto = lv_bstkd.

    SELECT protc, gjahr
      FROM ztbmm_protcab
      INTO (@DATA(lv_protc), @DATA(lv_gjahr))
     WHERE num_agdto = @lv_bstkd
     ORDER BY PRIMARY KEY.
    ENDSELECT                          "#EC CI_NOFIELD. "#EC CI_NOFIELD
    .
*    SELECT SINGLE protc, gjahr
*      FROM ztbmm_protcab
*      INTO (@DATA(lv_protc), @DATA(lv_gjahr))
*     WHERE num_agdto = @lv_bstkd. "@iv_gjahr

    IF sy-subrc <> 0.
      rv_error   = abap_true.
      l_cod_msg  = 'PAYLOAD_PROTOCOLO'.
      l_mensagem =
        |Erro ao gerar CIOT. O protocolo e o exercício não foram encontrados para o nº de agendamento informado: { lv_bstkd }.|.

      l_log_error = registrar_log_ciot(
        iv_vbeln    = iv_vbeln
        iv_status   = 'ERRO'
        iv_sucesso  = abap_false
        iv_cod_msg  = l_cod_msg
        iv_mensagem = l_mensagem ).

      RETURN.
    ENDIF.

    SELECT SINGLE zzplaca
      FROM vbak
      INTO @DATA(lv_placa)
     WHERE vbeln = @iv_vbeln.

    IF sy-subrc <> 0.
      rv_error   = abap_true.
      l_cod_msg  = 'PAYLOAD_PLACA'.
      l_mensagem =
        |Erro ao gerar CIOT. A placa não foi encontrada para a OV: { iv_vbeln }.|.

      l_log_error = registrar_log_ciot(
        iv_vbeln    = iv_vbeln
        iv_status   = 'ERRO'
        iv_sucesso  = abap_false
        iv_cod_msg  = l_cod_msg
        iv_mensagem = l_mensagem ).

      RETURN.
    ENDIF.

    " Localiza o item correspondente ao produto da rota
    SELECT SINGLE vbap~matnr,
           mara~matkl,
           vbap~netwr
      FROM vbap
      INNER JOIN mara
        ON mara~matnr = vbap~matnr
      INTO (@DATA(lv_matnr), @DATA(lv_matkl), @DATA(lv_netwr))
     WHERE vbap~vbeln = @iv_vbeln
       AND vbap~matnr <> @space.

    IF sy-subrc <> 0.
      rv_error   = abap_true.
      l_cod_msg  = 'PAYLOAD_MATERIAL'.
      l_mensagem =
        |Erro ao gerar CIOT. O material não foi encontrado para a OV: { iv_vbeln }.|.

      l_log_error = registrar_log_ciot(
        iv_vbeln    = iv_vbeln
        iv_status   = 'ERRO'
        iv_sucesso  = abap_false
        iv_cod_msg  = l_cod_msg
        iv_mensagem = l_mensagem ).

      RETURN.
    ENDIF.

*---------------------------------------------------------------------*
* PAYLOAD - PREENCHER CAMPOS -> "ide": {}
*---------------------------------------------------------------------*
    ls_payload-ide-tms                = 'SAP ECC Transpetro'.
    ls_payload-ide-cnpj               = '02709449000159'.
    ls_payload-ide-serie              = '001'.
    ls_payload-ide-numero             = lv_numero. "SNRO

    " Data inicial obtida da ZTBMM_PROTCAB-BLDAT
*    lv_dt_inicio = ls_protcab-bldat.

    " Data de inicio igual a data atual do sistema pois no CPI o campo não pode estar no passado.
    lv_dt_inicio = sy-datum.

    " Soma três dias corridos
    lv_dt_fim = lv_dt_inicio + 3.

    " Converte DATS AAAAMMDD para o formato ISO AAAA-MM-DD
    ls_payload-ide-dtinicio =
      |{ lv_dt_inicio+0(4) }-{ lv_dt_inicio+4(2) }-{ lv_dt_inicio+6(2) }|.

    ls_payload-ide-dtfim =
      |{ lv_dt_fim+0(4) }-{ lv_dt_fim+4(2) }-{ lv_dt_fim+6(2) }|.

    ls_payload-ide-ptemissor          = '02709449000159'.
    ls_payload-ide-gerpgtofin         = 5.

    " Lógica para validar e preencher o campo retornoVazio
    CASE lv_matkl.
      WHEN 'RVAZIOSIM'.
        ls_payload-ide-retornovazio = abap_true.

      WHEN 'RVAZIONAO'.
        ls_payload-ide-retornovazio = abap_false.

      WHEN OTHERS.
        rv_error   = abap_true.
        l_cod_msg  = 'PAYLOAD_MATKL'.
        l_mensagem =
          |Erro ao gerar CIOT. O grupo de mercadorias (MATKL) não possui classificação válida para a NDD Cargo.|.

        l_log_error = registrar_log_ciot(
          iv_vbeln    = iv_vbeln
          iv_status   = 'ERRO'
          iv_sucesso  = abap_false
          iv_cod_msg  = l_cod_msg
          iv_mensagem = l_mensagem ).

        RETURN.
    ENDCASE.

    ls_payload-ide-tipooperacao       = 1. "Ref. Lotação
    ls_payload-ide-altodesempenho     = abap_false.
    ls_payload-ide-composicaoveicular = abap_true.
*    ls_payload-ide-integrarantt       = abap_false.

*---------------------------------------------------------------------*
* PAYLOAD - BUSCAR DADOS PARA PREENCHER OS CAMPOS -> "carga": {}
*---------------------------------------------------------------------*
    SELECT SINGLE p_ncm, p_qcom
      FROM ztbmm_xmlnfeit
      INTO (@DATA(lv_ncm), @DATA(lv_p_qcom))
     WHERE protc = @lv_protc. "@iv_protc.

    IF sy-subrc <> 0.
      rv_error   = abap_true.
      l_cod_msg  = 'PAYLOAD_NCM'.
      l_mensagem =
        |Erro ao gerar CIOT. O NCM e a quantidade do produto não foram encontrados para o protocolo informado: { lv_protc }.|.

      l_log_error = registrar_log_ciot(
        iv_vbeln    = iv_vbeln
        iv_status   = 'ERRO'
        iv_sucesso  = abap_false
        iv_cod_msg  = l_cod_msg
        iv_mensagem = l_mensagem ).

      RETURN.
    ENDIF.

    DATA:
      lv_e_cmun   TYPE string,
      lv_e_bairro TYPE string,
      lv_d_cmun   TYPE string,
      lv_d_bairro TYPE string.

* Busca os dados de carga->remetente{} e carga->destinatario{} ---------"
    SELECT SINGLE
           " Campos do remetente
           e_cnpj, e_nome, e_uf, e_cmun, e_xmun, e_bairro,
           e_lgr, e_nro, e_cep, e_xcpl,

           " Campos do destinatário
           d_cnpj, d_nome, d_uf, d_cmun, d_mun, d_bairro,
           d_lgr, d_nro, d_cep, d_xcpl

      FROM ztbmm_xmlnfecb
      INTO (@DATA(lv_e_cnpj), @DATA(lv_e_nome), @DATA(lv_e_uf), @lv_e_cmun, @DATA(lv_e_xmun), @lv_e_bairro,
            @DATA(lv_e_lgr), @DATA(lv_e_nro), @DATA(lv_e_cep), @DATA(lv_e_xcpl),

            @DATA(lv_d_cnpj), @DATA(lv_d_nome), @DATA(lv_d_uf), @lv_d_cmun, @DATA(lv_d_mun), @lv_d_bairro,
            @DATA(lv_d_lgr), @DATA(lv_d_nro), @DATA(lv_d_cep), @DATA(lv_d_xcpl)
            )
     WHERE protc = @lv_protc. "@iv_protc.

    IF sy-subrc <> 0.
      rv_error   = abap_true.
      l_cod_msg  = 'PAYLOAD_REMETENTE_DESTINATARIO'.
      l_mensagem =
        |Erro ao gerar CIOT. Os campos de remetente e destinatário não foram encontrados para o protocolo informado: { lv_protc }.|.

      l_log_error = registrar_log_ciot(
        iv_vbeln    = iv_vbeln
        iv_status   = 'ERRO'
        iv_sucesso  = abap_false
        iv_cod_msg  = l_cod_msg
        iv_mensagem = l_mensagem ).

      RETURN.
    ENDIF.

*---------------------------------------------------------------------*
* Prepara os dados da origem recebidos do XML
*---------------------------------------------------------------------*
    DATA(lv_e_txjcd) = |{ lv_e_uf } { lv_e_cmun }|.

* Localiza o código da cidade de origem ------------------------------"
    SELECT SINGLE cityc
      FROM t001w
      INTO @lv_cityc_origem
     WHERE txjcd = @lv_e_txjcd.

    IF sy-subrc <> 0 OR lv_cityc_origem IS INITIAL.
      rv_error   = abap_true.
      l_cod_msg  = 'PAYLOAD_MUN_ORIGEM'.
      l_mensagem =
        |Erro ao gerar CIOT. O código do munícipio de origem não foi encontrado para o dominio fiscal informado: { lv_e_txjcd }.|.

      l_log_error = registrar_log_ciot(
        iv_vbeln    = iv_vbeln
        iv_status   = 'ERRO'
        iv_sucesso  = abap_false
        iv_cod_msg  = l_cod_msg
        iv_mensagem = l_mensagem ).

      RETURN.
    ENDIF.

*---------------------------------------------------------------------*
* Prepara os dados do destino recebidos do XML
*---------------------------------------------------------------------*
    DATA(lv_d_txjcd) = |{ lv_d_uf } { lv_d_cmun }|.

* Localiza o código da cidade de destino -----------------------------"
    SELECT SINGLE cityc
      FROM t001w
      INTO @lv_cityc_destino
     WHERE txjcd = @lv_d_txjcd.

    IF sy-subrc <> 0 OR lv_cityc_destino IS INITIAL.
      rv_error   = abap_true.
      l_cod_msg  = 'PAYLOAD_MUN_DESTINO'.
      l_mensagem =
        |Erro ao gerar CIOT. O código do munícipio de destino não foi encontrado para o dominio fiscal informado: { lv_e_txjcd }.|.

      l_log_error = registrar_log_ciot(
        iv_vbeln    = iv_vbeln
        iv_status   = 'ERRO'
        iv_sucesso  = abap_false
        iv_cod_msg  = l_cod_msg
        iv_mensagem = l_mensagem ).

      RETURN.
    ENDIF.

*---------------------------------------------------------------------*
* Converte CITYC para os campos da tabela de distâncias
*---------------------------------------------------------------------*
    lv_c_muncar = CONV ztbsd0051-c_muncar( lv_cityc_origem ).
    lv_c_mundes = CONV ztbsd0051-c_mundes( lv_cityc_destino ).

* Localiza a distância entre origem e destino ------------------------"
    SELECT SINGLE distkm
      FROM ztbsd0051
      INTO @lv_distkm
     WHERE c_muncar = @lv_c_muncar
       AND c_mundes = @lv_c_mundes.

    IF sy-subrc <> 0 OR lv_distkm IS INITIAL.
      rv_error   = abap_true.
      l_cod_msg  = 'PAYLOAD_DISTANCIA'.
      l_mensagem =
        |Erro ao gerar CIOT. A distancia percorrida não foi encontrada para o código do munícipio de origem ({ lv_c_muncar }) ou destinatário ({ lv_c_muncar }) informado. { lv_d_txjcd }.|.

      l_log_error = registrar_log_ciot(
        iv_vbeln    = iv_vbeln
        iv_status   = 'ERRO'
        iv_sucesso  = abap_false
        iv_cod_msg  = l_cod_msg
        iv_mensagem = l_mensagem ).

      RETURN.
    ENDIF.

*---------------------------------------------------------------------*
* PAYLOAD - PREENCHER CAMPOS: carga->remetente{}
*---------------------------------------------------------------------*
    ls_payload-carga-remetente-cpfcnpj = lv_e_cnpj.
    ls_payload-carga-remetente-nome = lv_e_nome.

    SHIFT lv_e_cmun LEFT DELETING LEADING space.

    SHIFT lv_e_bairro LEFT DELETING LEADING space.

    ls_payload-carga-remetente-endereco-uf              = lv_e_uf.
    ls_payload-carga-remetente-endereco-codigomunicipio = lv_e_cmun.
    ls_payload-carga-remetente-endereco-cidade = lv_e_xmun.
    ls_payload-carga-remetente-endereco-bairro          = lv_e_bairro.
    ls_payload-carga-remetente-endereco-logradouro      = lv_e_lgr.

    " Normaliza campo de numero de endereço pois a API não aceita registro que contenha caractere
*    ls_payload-carga-remetente-endereco-numero          = lv_e_nro.
    ls_payload-carga-remetente-endereco-numero          = normalizar_numero_endereco( CONV string( lv_e_nro ) ).

    ls_payload-carga-remetente-endereco-cep             = lv_e_cep.
    ls_payload-carga-remetente-endereco-complemento     = lv_e_xcpl. " Validar se a string é vazia e esconder campo no payload ou informar como NULL

*---------------------------------------------------------------------*
* PAYLOAD - PREENCHER CAMPOS: carga->destinatario{}
*---------------------------------------------------------------------*
    ls_payload-carga-destinatario-cpfcnpj = lv_d_cnpj.
    ls_payload-carga-destinatario-nome = lv_d_nome.

    SHIFT lv_d_cmun LEFT DELETING LEADING space.

    SHIFT lv_d_bairro LEFT DELETING LEADING space.

    ls_payload-carga-destinatario-endereco-uf              = lv_d_uf.
    ls_payload-carga-destinatario-endereco-codigomunicipio = lv_d_cmun.
    ls_payload-carga-destinatario-endereco-cidade = lv_d_mun.
    ls_payload-carga-destinatario-endereco-bairro          = lv_d_bairro.
    ls_payload-carga-destinatario-endereco-logradouro      = lv_d_lgr.

    " Normaliza campo de numero de endereço pois a API não aceita registro que contenha caractere
*    ls_payload-carga-destinatario-endereco-numero          = lv_e_nro.
    ls_payload-carga-destinatario-endereco-numero          = normalizar_numero_endereco( CONV string( lv_d_nro ) ).

    ls_payload-carga-destinatario-endereco-cep             = lv_d_cep.
    ls_payload-carga-destinatario-endereco-complemento     = lv_d_xcpl. " Validar se a string é vazia e esconder campo no payload ou informar como NULL

*---------------------------------------------------------------------*
* Valida e converte DISTKM para número inteiro
*---------------------------------------------------------------------*
    IF lv_distkm CN '0123456789'.
      rv_error   = abap_true.
      l_cod_msg  = 'PAYLOAD_DISTANCIA'.
      l_mensagem =
        |Erro ao gerar CIOT. A distancia percorrida foi encontrada com erro de cadastro.|.

      l_log_error = registrar_log_ciot(
        iv_vbeln    = iv_vbeln
        iv_status   = 'ERRO'
        iv_sucesso  = abap_false
        iv_cod_msg  = l_cod_msg
        iv_mensagem = l_mensagem ).

      RETURN.
    ENDIF.

    lv_distancia_km = CONV i( lv_distkm ).

    IF lv_distancia_km <= 0.
      rv_error   = abap_true.
      l_cod_msg  = 'PAYLOAD_DISTANCIA'.
      l_mensagem =
        |Erro ao gerar CIOT. A distância percorrida informada é menor ou igual a 0.|.

      l_log_error = registrar_log_ciot(
        iv_vbeln    = iv_vbeln
        iv_status   = 'ERRO'
        iv_sucesso  = abap_false
        iv_cod_msg  = l_cod_msg
        iv_mensagem = l_mensagem ).

      RETURN.
    ENDIF.

*---------------------------------------------------------------------*
* PAYLOAD - PREENCHER CAMPOS -> "carga": {}
*---------------------------------------------------------------------*
    ls_payload-carga-codigosh = lv_ncm(4).
    ls_payload-carga-quantidade          = lv_p_qcom.
    ls_payload-carga-codigotipocarga     = 8.
    ls_payload-carga-distanciapercorrida = lv_distancia_km.

*---------------------------------------------------------------------*
* PAYLOAD - BUSCAR DADOS PARA PREENCHER OS CAMPOS -> "transp": {}
*---------------------------------------------------------------------*

* Busca os dados gerais do(a) transportador(a) -----------------------"
    SELECT SINGLE nomeprop, cpfprop,
                  cnpjprop, tipoveic, tiporod, tipoprop, rntrc, ieprop, eixos
      FROM ztbsd0050
      INTO ( @DATA(lv_nomeprop),
             @DATA(lv_cpfprop),
             @DATA(lv_cnpjprop),
             @DATA(lv_tipoveic),
             @DATA(lv_tiporod),
             @DATA(lv_tipoprop),
             @DATA(lv_rntrc),
             @DATA(lv_ieprop),
             @DATA(lv_eixos)
           )
     WHERE placa = @lv_placa. "@iv_t_placa.

    IF sy-subrc <> 0.
      rv_error   = abap_true.
      l_cod_msg  = 'PAYLOAD_TRANSPORTADOR'.
      l_mensagem =
        |Erro ao gerar CIOT. Dados gerais do(a) transpostador(a) não foram encontradas para a placa informada: { lv_placa }.|.

      l_log_error = registrar_log_ciot(
        iv_vbeln    = iv_vbeln
        iv_status   = 'ERRO'
        iv_sucesso  = abap_false
        iv_cod_msg  = l_cod_msg
        iv_mensagem = l_mensagem ).

      RETURN.
    ENDIF.

* Busca os dados de endereço do(a) transportador(a) -----------------"

    IF lv_cpfprop IS NOT INITIAL.
      SELECT SINGLE
             lfa1~adrnr,
             lfa1~txjcd,
             adrc~region,
             adrc~post_code1,
             adrc~city2,
             adrc~city1,
             adrc~house_num1,
             adrc~street,
             adrc~country,
             adrc~city_code
        FROM lfa1
        INNER JOIN adrc
          ON adrc~addrnumber = lfa1~adrnr
        INTO (
               @lv_adrnr,
               @lv_txjcd,
               @ls_adrc-region,
               @ls_adrc-post_code1,
               @ls_adrc-city2,
               @ls_adrc-city1,
               @ls_adrc-house_num1,
               @ls_adrc-street,
               @ls_adrc-country,
               @ls_adrc-city_code
             )
       WHERE lfa1~stcd2 = @lv_cpfprop.

      IF sy-subrc = 0.
        "retirar brancos do início das variáveis de endereço
        SHIFT lv_adrnr LEFT DELETING LEADING space.
        SHIFT lv_txjcd LEFT DELETING LEADING space.
        SHIFT ls_adrc-region LEFT DELETING LEADING space.
        SHIFT ls_adrc-post_code1 LEFT DELETING LEADING space.
        SHIFT ls_adrc-house_num1 LEFT DELETING LEADING space.
        SHIFT ls_adrc-city1 LEFT DELETING LEADING space.
        SHIFT ls_adrc-city2 LEFT DELETING LEADING space.
        SHIFT ls_adrc-street LEFT DELETING LEADING space.
        SHIFT ls_adrc-country LEFT DELETING LEADING space.
        SHIFT ls_adrc-city_code LEFT DELETING LEADING space.

      ELSE.
        rv_error   = abap_true.
        l_cod_msg  = 'PAYLOAD_END_TRANSP'.
        l_mensagem =
          |Erro ao gerar CIOT. Dados de endereço do(a) transpostador(a) não foram encontradas para o CPF informado: { lv_cpfprop }.|.

        l_log_error = registrar_log_ciot(
          iv_vbeln    = iv_vbeln
          iv_status   = 'ERRO'
          iv_sucesso  = abap_false
          iv_cod_msg  = l_cod_msg
          iv_mensagem = l_mensagem ).

        RETURN.
      ENDIF.

*---------------------------------------------------------------------*
* Normaliza o CPF utilizado no payload e nas atualizações do SAP
*---------------------------------------------------------------------*
      REPLACE ALL OCCURRENCES OF '.' IN lv_cpfprop WITH ''.
      REPLACE ALL OCCURRENCES OF '-' IN lv_cpfprop WITH ''.
      CONDENSE lv_cpfprop NO-GAPS.

      IF lv_cpfprop IS NOT INITIAL AND
        ( lv_cpfprop CN '0123456789'
         OR strlen( lv_cpfprop ) <> 11 ).

        rv_error   = abap_true.
        l_cod_msg  = 'PAYLOAD_CPF_TRANSPORTADOR'.
        l_mensagem =
          |PPF inválido para o transportador da placa { lv_placa }.|.

        l_log_error = registrar_log_ciot(
          iv_vbeln         = iv_vbeln
          iv_status        = 'ERRO'
          iv_sucesso       = abap_false
          iv_cod_msg       = l_cod_msg
          iv_mensagem      = l_mensagem
          iv_qtd_mensagens = 1 ).

        RETURN.

      ENDIF.

    ELSEIF lv_cnpjprop IS NOT INITIAL.
      SELECT SINGLE
             lfa1~adrnr,
             lfa1~txjcd,
             adrc~region,
             adrc~post_code1,
             adrc~city2,
             adrc~city1,
             adrc~house_num1,
             adrc~street,
             adrc~country,
             adrc~city_code
        FROM lfa1
        INNER JOIN adrc
          ON adrc~addrnumber = lfa1~adrnr
        INTO (
               @lv_adrnr,
               @lv_txjcd,
               @ls_adrc-region,
               @ls_adrc-post_code1,
               @ls_adrc-city2,
               @ls_adrc-city1,
               @ls_adrc-house_num1,
               @ls_adrc-street,
               @ls_adrc-country,
               @ls_adrc-city_code
             )
       WHERE lfa1~stcd1 = @lv_cnpjprop.

      IF sy-subrc = 0.
        "retirar brancos do início das variáveis de endereço
        SHIFT lv_adrnr LEFT DELETING LEADING space.
        SHIFT lv_txjcd LEFT DELETING LEADING space.
        SHIFT ls_adrc-region LEFT DELETING LEADING space.
        SHIFT ls_adrc-post_code1 LEFT DELETING LEADING space.
        SHIFT ls_adrc-house_num1 LEFT DELETING LEADING space.
        SHIFT ls_adrc-city1 LEFT DELETING LEADING space.
        SHIFT ls_adrc-city2 LEFT DELETING LEADING space.
        SHIFT ls_adrc-street LEFT DELETING LEADING space.
        SHIFT ls_adrc-country LEFT DELETING LEADING space.
        SHIFT ls_adrc-city_code LEFT DELETING LEADING space.
      ELSE.
        rv_error   = abap_true.
        l_cod_msg  = 'PAYLOAD_END_TRANSP'.
        l_mensagem =
          |Erro ao gerar CIOT. Dados de endereço do(a) transpostador(a) não foram encontradas para o CNPJ informado: { lv_cnpjprop }.|.

        l_log_error = registrar_log_ciot(
          iv_vbeln    = iv_vbeln
          iv_status   = 'ERRO'
          iv_sucesso  = abap_false
          iv_cod_msg  = l_cod_msg
          iv_mensagem = l_mensagem ).

        RETURN.
      ENDIF.

*---------------------------------------------------------------------*
* Normaliza o CNPJ utilizado no payload e nas atualizações do SAP
*---------------------------------------------------------------------*
      REPLACE ALL OCCURRENCES OF '.' IN lv_cnpjprop WITH ''.
      REPLACE ALL OCCURRENCES OF '/' IN lv_cnpjprop WITH ''.
      REPLACE ALL OCCURRENCES OF '-' IN lv_cnpjprop WITH ''.
      CONDENSE lv_cnpjprop NO-GAPS.

      IF lv_cnpjprop CN '0123456789'
         OR strlen( lv_cnpjprop ) <> 14.

        rv_error   = abap_true.
        l_cod_msg  = 'PAYLOAD_CNPJ_TRANSPORTADOR'.
        l_mensagem =
          |CNPJ inválido para o transportador da placa { lv_placa }.|.

        l_log_error = registrar_log_ciot(
          iv_vbeln         = iv_vbeln
          iv_status        = 'ERRO'
          iv_sucesso       = abap_false
          iv_cod_msg       = l_cod_msg
          iv_mensagem      = l_mensagem
          iv_qtd_mensagens = 1 ).

        RETURN.

      ENDIF.

    ENDIF.

*    SELECT SINGLE
*           lfa1~adrnr,
*           lfa1~txjcd,
*           adrc~region,
*           adrc~post_code1,
*           adrc~city2,
*           adrc~city1,
*           adrc~house_num1,
*           adrc~street,
*           adrc~country,
*           adrc~city_code
*      FROM lfa1
*      INNER JOIN adrc
*        ON adrc~addrnumber = lfa1~adrnr
*      INTO (
*             @lv_adrnr,
*             @lv_txjcd,
*             @ls_adrc-region,
*             @ls_adrc-post_code1,
*             @ls_adrc-city2,
*             @ls_adrc-city1,
*             @ls_adrc-house_num1,
*             @ls_adrc-street,
*             @ls_adrc-country,
*             @ls_adrc-city_code
*           )
*     WHERE lfa1~stcd1 = @lv_cnpjprop.
*
*    IF sy-subrc <> 0.
*      rv_error   = abap_true.
*      l_cod_msg  = 'PAYLOAD_END_TRANSP'.
*      l_mensagem =
*        |Erro ao gerar CIOT. Dados de endereço do(a) transpostador(a) não foram encontradas para o CNPJ/CPF informado: { lv_cnpjprop }.|.
*
*      l_log_error = registrar_log_ciot(
*        iv_vbeln    = iv_vbeln
*        iv_status   = 'ERRO'
*        iv_sucesso  = abap_false
*        iv_cod_msg  = l_cod_msg
*        iv_mensagem = l_mensagem ).
*
*      RETURN.
*    ENDIF.

*---------------------------------------------------------------------*
* PAYLOAD - PREENCHER CAMPOS -> "transp": {}
*---------------------------------------------------------------------*
    ls_payload-transp-rntrc    = lv_rntrc.

**---------------------------------------------------------------------*
** Normaliza o CNPJ utilizado no payload e nas atualizações do SAP
**---------------------------------------------------------------------*
*    REPLACE ALL OCCURRENCES OF '.' IN lv_cnpjprop WITH ''.
*    REPLACE ALL OCCURRENCES OF '/' IN lv_cnpjprop WITH ''.
*    REPLACE ALL OCCURRENCES OF '-' IN lv_cnpjprop WITH ''.
*    CONDENSE lv_cnpjprop NO-GAPS.
*
*    IF lv_cnpjprop CN '0123456789'
*       OR strlen( lv_cnpjprop ) <> 14.
*
*      rv_error   = abap_true.
*      l_cod_msg  = 'PAYLOAD_CNPJ_TRANSPORTADOR'.
*      l_mensagem =
*        |CNPJ inválido para o transportador da placa { lv_placa }.|.
*
*      l_log_error = registrar_log_ciot(
*        iv_vbeln         = iv_vbeln
*        iv_status        = 'ERRO'
*        iv_sucesso       = abap_false
*        iv_cod_msg       = l_cod_msg
*        iv_mensagem      = l_mensagem
*        iv_qtd_mensagens = 1 ).
*
*      RETURN.
*
*    ENDIF.

*---------------------------------------------------------------------*
* Devolve o CNPJ para o método orquestrador
*---------------------------------------------------------------------*
    ev_cnpj_ciot = lv_cnpjprop.
    ev_cpf_ciot  = lv_cpfprop.

    IF lv_cpfprop IS NOT INITIAL.
      ls_payload-transp-cpfcnpj  = lv_cpfprop.
    ELSE.
      ls_payload-transp-cpfcnpj  = lv_cnpjprop.
    ENDIF.
*   ls_payload-transp-cpfcnpj  = ev_cnpj_ciot.
*---------------------------------------------------------------------*
* PAYLOAD - PREENCHER CAMPOS: transp->cadastro{}
*---------------------------------------------------------------------*

    ls_payload-transp-cadastro-telefone           = '11999999999'.
    ls_payload-transp-cadastro-nomerazao          = lv_nomeprop.
    ls_payload-transp-cadastro-inscestadual       = lv_ieprop.
    ls_payload-transp-cadastro-dataconstituicao   = '1997-08-06'. "'1985-06-15'.
    ls_payload-transp-cadastro-formaconstituicao  = '205-4'. "Ref. SA Fechada
    ls_payload-transp-cadastro-atividadeprincipal = '49'. "Ref. TRANSPORTE TERRESTRE

*---------------------------------------------------------------------*
* PAYLOAD - PREENCHER CAMPOS: transp->cadastro->endereço{}
*---------------------------------------------------------------------*
    ls_payload-transp-cadastro-endereco-uf              = ls_adrc-region.

* Normaliza o Campo de CEP -------------------------------------------*
    REPLACE ALL OCCURRENCES OF '-' IN ls_adrc-post_code1 WITH ''.
    CONDENSE ls_adrc-post_code1 NO-GAPS.

    ls_payload-transp-cadastro-endereco-cep             = ls_adrc-post_code1.
    ls_payload-transp-cadastro-endereco-bairro          = ls_adrc-city2.
    ls_payload-transp-cadastro-endereco-cidade          = ls_adrc-city1.
    ls_payload-transp-cadastro-endereco-numero          = normalizar_numero_endereco( CONV string( ls_adrc-house_num1 ) ).
    ls_payload-transp-cadastro-endereco-logradouro      = ls_adrc-street.
*     ls_payload-transp-cadastro-endereco-complemento     = ''. Utilizar NULL ou não informar o campo
    ls_payload-transp-cadastro-endereco-codigomunicipio = lv_txjcd.

*---------------------------------------------------------------------*
* PAYLOAD - PREENCHER CAMPOS: transp->cadastro->dadosPJ{}
*---------------------------------------------------------------------*
    CASE lv_tipoprop.
      WHEN '0' OR '1'.
        ls_payload-transp-cadastro-tipo  = 1.
        ls_dados_pj-cpf                  = ''.
        ls_dados_pj-identidade           = ''.
        ls_dados_pj-nomecompleto         = ''.
        ls_dados_pj-nomemae              = ''.
        ls_dados_pj-datanascimento       = ''.
        ls_dados_pj-telefone             = ''.
        ls_dados_pj-endereco-uf          = ''.
        ls_dados_pj-endereco-cidade      = ''.
        ls_dados_pj-endereco-bairro      = ''.
        ls_dados_pj-endereco-logradouro  = ''.
        ls_dados_pj-endereco-numero      = ''.
        ls_dados_pj-endereco-cep         = ''.
        INSERT ls_dados_pj INTO TABLE ls_payload-transp-cadastro-dadospj.

      WHEN '2'.
        ls_payload-transp-cadastro-tipo  = 2.
*---------------------------------------------------------------------*
* OBSERVAÇÃO SOBRE OS DADOS FICTÍCIOS SETADOS NO CÓDIGO
*---------------------------------------------------------------------*
* Foi acordado com o cliente e com a NDD Cargo que as tags de cadastro
* de sócio ainda são obrigatórias, porém não são validadas pela NDD Cargo.
* Até a definição dos dados definitivos, deverão ser enviados valores
* fixos (fictícios) na lógica da integração.
*---------------------------------------------------------------------*
        ls_dados_pj-cpf            = '35402074062'.
        ls_dados_pj-identidade     = '111111111'.
        ls_dados_pj-nomecompleto   = 'Jose Ficticio'.
        ls_dados_pj-nomemae        = 'Maria Ficticia'.
        ls_dados_pj-datanascimento = '1900-01-01'.
        ls_dados_pj-telefone       = '2155555555'.
        ls_dados_pj-endereco-uf             = 'RJ'.
        ls_dados_pj-endereco-cidade         = 'Rio de Janeiro'.
        ls_dados_pj-endereco-bairro         = 'Taquara'.
        ls_dados_pj-endereco-logradouro     = 'Rua do Ficticio'.
        ls_dados_pj-endereco-numero         = '1'.
        ls_dados_pj-endereco-cep            = '55555555'.
        INSERT ls_dados_pj INTO TABLE ls_payload-transp-cadastro-dadospj.
      WHEN '3'.
        ls_payload-transp-cadastro-tipo  = 3.
*---------------------------------------------------------------------*
* OBSERVAÇÃO SOBRE OS DADOS FICTÍCIOS SETADOS NO CÓDIGO -
*---------------------------------------------------------------------*
* Foi acordado com o cliente e com a NDD Cargo que as tags de cadastro
* de sócio ainda são obrigatórias, porém não são validadas pela NDD Cargo.
* Até a definição dos dados definitivos, deverão ser enviados valores
* fixos (fictícios) na lógica da integração.
*---------------------------------------------------------------------*
        ls_dados_pj-cpf            = '35402074062'.
        ls_dados_pj-identidade     = '111111111'.
        ls_dados_pj-nomecompleto   = 'Jose Ficticio'.
        ls_dados_pj-nomemae        = 'maria ficticia'.
        ls_dados_pj-datanascimento = '1900-01-01'.
        ls_dados_pj-telefone       = '2155555555'.
        ls_dados_pj-endereco-uf             = 'RJ'.
        ls_dados_pj-endereco-cidade         = 'Rio de Janeiro'.
        ls_dados_pj-endereco-bairro         = 'Taquara'.
        ls_dados_pj-endereco-logradouro     = 'Rua do Ficticio'.
        ls_dados_pj-endereco-numero         = '1'.
        ls_dados_pj-endereco-cep            = '55555555'.
        INSERT ls_dados_pj INTO TABLE ls_payload-transp-cadastro-dadospj.
      WHEN OTHERS.
        ls_payload-transp-cadastro-tipo  = ''.
    ENDCASE.

*---------------------------------------------------------------------*
* PAYLOAD - PREENCHER CAMPOS: "valores": {}
*---------------------------------------------------------------------*

    " Adicionar validação para o valor do frete, pois ele tem que ser maior que zero.
    ls_payload-valores-vlrfrete = lv_netwr. " Valor Líquido do Item da Ordem de Venda (valor final do frete).
    ls_payload-valores-tiporateio = 5.

    ls_payload-valores-retencoes-inss      = 0.
    ls_payload-valores-retencoes-irrf      = 0.
    ls_payload-valores-retencoes-sestsenat = 0.

*---------------------------------------------------------------------*
* PAYLOAD - BUSCAR DADOS PARA PREENCHER OS CAMPOS -> "veiculos": {}
*---------------------------------------------------------------------*
* Busca descrição do domínio do campo ZTBSD0050-tiporod, em seguida
* busca o valor do dominio a partir do campo lv_tiporod e coloca a
* descrição do domínio no campo modelo
*---------------------------------------------------------------------*
    SELECT b~ddtext
      INTO @DATA(lv_descricao_tiporod)
      FROM dd07l AS a
      INNER JOIN dd07t AS b                       "#EC "#EC CI_BUFFJOIN
        ON b~domname = a~domname
       AND b~valpos  = a~valpos
     WHERE b~ddlanguage = @sy-langu
       AND a~domname    = 'ZDTIPOROD' "'ZDTIPOPROP' "
       AND a~domvalue_l = @lv_tiporod             "#EC "#EC CI_BUFFJOIN
      ORDER BY a~domname,
               a~as4local,
               a~valpos,
               a~as4vers.
    ENDSELECT.

    IF sy-subrc <> 0.
      rv_error   = abap_true.
      l_cod_msg  = 'PAYLOAD_VEICULO'.
      l_mensagem =
        |Erro ao gerar CIOT. O modelo do veículo do(a) transportador(a) não foi encontrado.|.

      l_log_error = registrar_log_ciot(
        iv_vbeln    = iv_vbeln
        iv_status   = 'ERRO'
        iv_sucesso  = abap_false
        iv_cod_msg  = l_cod_msg
        iv_mensagem = l_mensagem ).

      RETURN.
    ENDIF.

*---------------------------------------------------------------------*
* PAYLOAD - PREENCHER CAMPOS: "veiculos": [{}]
*---------------------------------------------------------------------*
    CLEAR ls_veiculo.

*    ls_veiculo-eixos = '02'.
    ls_veiculo-eixos = lv_eixos.
    ls_veiculo-placa = lv_placa.

    CASE lv_tipoveic.
      WHEN '0'.
        ls_veiculo-cadastro-tipo   = 1.
      WHEN '1'.
        ls_veiculo-cadastro-tipo   = 2.
    ENDCASE.

    ls_veiculo-cadastro-modelo = lv_descricao_tiporod.
    ls_veiculo-rntrctransportador = lv_rntrc.

    APPEND ls_veiculo TO ls_payload-veiculos.

*---------------------------------------------------------------------*
* SERIALIZA JSON
*---------------------------------------------------------------------*

    /ui2/cl_json=>serialize(
      EXPORTING
        data        = ls_payload
        compress    = abap_false
        pretty_name = /ui2/cl_json=>pretty_mode-none
*    pretty_name = /ui2/cl_json=>pretty_mode-camel_case
      RECEIVING
        r_json      = l_json_req ).

*---------------------------------------------------------------------*
* TRATAMENTO DE CAMPOS OPCIONAIS
*---------------------------------------------------------------------*
    " O contrato aceita complemento null, mas não aceita string vazia
    REPLACE ALL OCCURRENCES OF
      '"COMPLEMENTO":""'
      IN l_json_req
      WITH '"COMPLEMENTO":null'.

*---------------------------------------------------------------------*
* MAPEAMENTO DOS CAMPOS DO PAYLOAD
*---------------------------------------------------------------------*
* Converte todos os campos do payload ABAP (formato UPPER CASE)
* para o formato do payload (camelCase)
*---------------------------------------------------------------------*

*---------------------------------------------------------------------*
* CAMPOS "ide": {}
*---------------------------------------------------------------------*
    REPLACE ALL OCCURRENCES OF '"IDE"' IN l_json_req WITH '"ide"'.
    REPLACE ALL OCCURRENCES OF '"TMS"' IN l_json_req WITH '"tms"'.
    REPLACE ALL OCCURRENCES OF '"CNPJ"' IN l_json_req WITH '"cnpj"'.
    REPLACE ALL OCCURRENCES OF '"SERIE"' IN l_json_req WITH '"serie"'.
    REPLACE ALL OCCURRENCES OF '"NUMERO"' IN l_json_req WITH '"numero"'.
    REPLACE ALL OCCURRENCES OF '"DTINICIO"' IN l_json_req WITH '"dtInicio"'.
    REPLACE ALL OCCURRENCES OF '"DTFIM"' IN l_json_req WITH '"dtFim"'.
    REPLACE ALL OCCURRENCES OF '"PTEMISSOR"' IN l_json_req WITH '"ptEmissor"'.
    REPLACE ALL OCCURRENCES OF '"GERPGTOFIN"' IN l_json_req WITH '"gerPgtoFin"'.
    REPLACE ALL OCCURRENCES OF '"RETORNOVAZIO"' IN l_json_req WITH '"retornoVazio"'.
    REPLACE ALL OCCURRENCES OF '"TIPOOPERACAO"' IN l_json_req WITH '"tipoOperacao"'.
    REPLACE ALL OCCURRENCES OF '"ALTODESEMPENHO"' IN l_json_req WITH '"altoDesempenho"'.
    REPLACE ALL OCCURRENCES OF '"COMPOSICAOVEICULAR"' IN l_json_req WITH '"composicaoVeicular"'.

*---------------------------------------------------------------------*
* CAMPOS "carga": {}
*---------------------------------------------------------------------*
    REPLACE ALL OCCURRENCES OF '"CARGA"' IN l_json_req WITH '"carga"'.
    REPLACE ALL OCCURRENCES OF '"CODIGOSH"' IN l_json_req WITH '"codigoSH"'.
    REPLACE ALL OCCURRENCES OF '"REMETENTE"' IN l_json_req WITH '"remetente"'.
    REPLACE ALL OCCURRENCES OF '"DESTINATARIO"' IN l_json_req WITH '"destinatario"'.
    REPLACE ALL OCCURRENCES OF '"QUANTIDADE"' IN l_json_req WITH '"quantidade"'.
    REPLACE ALL OCCURRENCES OF '"CODIGOTIPOCARGA"' IN l_json_req WITH '"CodigoTipoCarga"'.
    REPLACE ALL OCCURRENCES OF '"DISTANCIAPERCORRIDA"' IN l_json_req WITH '"distanciaPercorrida"'.

*---------------------------------------------------------------------*
* CAMPOS carga->"remetente": {}
*---------------------------------------------------------------------*
    REPLACE ALL OCCURRENCES OF '"NOME"' IN l_json_req WITH '"nome"'.
    REPLACE ALL OCCURRENCES OF '"CPFCNPJ"' IN l_json_req WITH '"cpfCnpj"'.
    REPLACE ALL OCCURRENCES OF '"ENDERECO"' IN l_json_req WITH '"endereco"'.

*---------------------------------------------------------------------*
* CAMPOS "endereco": {}
*---------------------------------------------------------------------*
*    REPLACE ALL OCCURRENCES OF '"UF"' IN l_json_req WITH '"uf"'. " Manter UF em maiusculo.
    REPLACE ALL OCCURRENCES OF '"CODIGOMUNICIPIO"' IN l_json_req WITH '"codigoMunicipio"'.
    REPLACE ALL OCCURRENCES OF '"CIDADE"' IN l_json_req WITH '"cidade"'.
    REPLACE ALL OCCURRENCES OF '"BAIRRO"' IN l_json_req WITH '"bairro"'.
    REPLACE ALL OCCURRENCES OF '"LOGRADOURO"' IN l_json_req WITH '"logradouro"'.
    REPLACE ALL OCCURRENCES OF '"COMPLEMENTO"' IN l_json_req WITH '"complemento"'.
*    REPLACE ALL OCCURRENCES OF '"CEP"' IN l_json_req WITH '"cep"'. " Manter CEP em maiusculo.

*---------------------------------------------------------------------*
* CAMPOS "transp": {}
*---------------------------------------------------------------------*
    REPLACE ALL OCCURRENCES OF '"TRANSP"' IN l_json_req WITH '"transp"'.
    REPLACE ALL OCCURRENCES OF '"RNTRC"' IN l_json_req WITH '"rntrc"'.
    REPLACE ALL OCCURRENCES OF '"CADASTRO"' IN l_json_req WITH '"cadastro"'.

*---------------------------------------------------------------------*
* CAMPOS transp->"cadastro": {}
*---------------------------------------------------------------------*
    REPLACE ALL OCCURRENCES OF '"NOMERAZAO"' IN l_json_req WITH '"nomeRazao"'.
    REPLACE ALL OCCURRENCES OF '"TELEFONE"' IN l_json_req WITH '"telefone"'.
    REPLACE ALL OCCURRENCES OF '"TIPO"' IN l_json_req WITH '"tipo"'.
    REPLACE ALL OCCURRENCES OF '"INSCESTADUAL"' IN l_json_req WITH '"inscEstadual"'.
    REPLACE ALL OCCURRENCES OF '"ATIVIDADEPRINCIPAL"' IN l_json_req WITH '"atividadePrincipal"'.
    REPLACE ALL OCCURRENCES OF '"FORMACONSTITUICAO"' IN l_json_req WITH '"formaConstituicao"'.
    REPLACE ALL OCCURRENCES OF '"DATACONSTITUICAO"' IN l_json_req WITH '"dataConstituicao"'.
    REPLACE ALL OCCURRENCES OF '"DADOSPJ"' IN l_json_req WITH '"dadosPJ"'.

*---------------------------------------------------------------------*
* CAMPOS transp->cadastro->"dadosPJ": [{}]
*---------------------------------------------------------------------*
    REPLACE ALL OCCURRENCES OF '"NOMECOMPLETO"' IN l_json_req WITH '"nomeCompleto"'.
    REPLACE ALL OCCURRENCES OF '"NOMEMAE"' IN l_json_req WITH '"nomeMae"'.
    REPLACE ALL OCCURRENCES OF '"DATANASCIMENTO"' IN l_json_req WITH '"dataNascimento"'.
    REPLACE ALL OCCURRENCES OF '"CPF"' IN l_json_req WITH '"cpf"'.
    REPLACE ALL OCCURRENCES OF '"IDENTIDADE"' IN l_json_req WITH '"identidade"'.

*---------------------------------------------------------------------*
* CAMPOS "valores": {}
*---------------------------------------------------------------------*
    REPLACE ALL OCCURRENCES OF '"VALORES"' IN l_json_req WITH '"valores"'.
    REPLACE ALL OCCURRENCES OF '"VLRFRETE"' IN l_json_req WITH '"vlrFrete"'.
    REPLACE ALL OCCURRENCES OF '"DESCONTOS"' IN l_json_req WITH '"descontos"'.
    REPLACE ALL OCCURRENCES OF '"RETENCOES"' IN l_json_req WITH '"retencoes"'.
    REPLACE ALL OCCURRENCES OF '"TIPORATEIO"' IN l_json_req WITH '"tipoRateio"'.

*---------------------------------------------------------------------*
* CAMPOS valores->"retencoes": {}
*---------------------------------------------------------------------*
    REPLACE ALL OCCURRENCES OF '"INSS"' IN l_json_req WITH '"inss"'.
    REPLACE ALL OCCURRENCES OF '"IRRF"' IN l_json_req WITH '"irrf"'.
    REPLACE ALL OCCURRENCES OF '"SESTSENAT"' IN l_json_req WITH '"sestsenat"'.

*---------------------------------------------------------------------*
* CAMPOS "veiculos": [{}]
*---------------------------------------------------------------------*
    REPLACE ALL OCCURRENCES OF '"VEICULOS"' IN l_json_req WITH '"veiculos"'.
    REPLACE ALL OCCURRENCES OF '"EIXOS"' IN l_json_req WITH '"eixos"'.
    REPLACE ALL OCCURRENCES OF '"PLACA"' IN l_json_req WITH '"placa"'.
    REPLACE ALL OCCURRENCES OF '"MODELO"' IN l_json_req WITH '"modelo"'.
    REPLACE ALL OCCURRENCES OF '"RNTRCTRANSPORTADOR"' IN l_json_req WITH '"RNTRCTransportador"'.

    ev_json_req = l_json_req.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Private Method ZCL_SD_CIOT=>REGISTRAR_LOG_CIOT
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_VBELN                       TYPE        VBELN_VA
* | [--->] IV_NUMERO                      TYPE        STRING(optional)
* | [--->] IV_SERIE                       TYPE        STRING(optional)
* | [--->] IV_NUM_CIOT                    TYPE        STRING(optional)
* | [--->] IV_COD_VERIF                   TYPE        STRING(optional)
* | [--->] IV_STATUS                      TYPE        ZTBSD_LOG_CIOT-STATUS
* | [--->] IV_ORIGEM                      TYPE        ZTBSD_LOG_CIOT-ORIGEM(optional)
* | [--->] IV_SUCESSO                     TYPE        XFELD
* | [--->] IV_HTTP_CODE                   TYPE        I(optional)
* | [--->] IV_HTTP_REASON                 TYPE        STRING(optional)
* | [--->] IV_COD_MSG                     TYPE        STRING(optional)
* | [--->] IV_MENSAGEM                    TYPE        STRING(optional)
* | [--->] IV_QTD_MENSAGENS               TYPE        ZTBSD_LOG_CIOT-QTD_MENSAGENS (default =0)
* | [--->] IV_JSON_REQ                    TYPE        STRING(optional)
* | [--->] IV_JSON_RESP                   TYPE        STRING(optional)
* | [<-()] RV_ERROR                       TYPE        SAP_BOOL
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD registrar_log_ciot.
    DATA:
      wa_log      TYPE ztbsd_log_ciot,
      wa_payload  TYPE ztbsd_ciot_payl,
      l_id_log    TYPE ztbsd_log_ciot-id_log,
      l_num_agend TYPE ztbsd_log_ciot-num_agend,
      l_num_protc TYPE ztbsd_log_ciot-num_protc,
      l_rntrc     TYPE ztbsd_log_ciot-rntrc,
      l_tentativa TYPE ztbsd_log_ciot-tentativa,
      l_offset    TYPE i,
      l_sequencia TYPE i,
      l_tamanho   TYPE i,
      l_restante  TYPE i,
      l_fragmento TYPE c LENGTH 255.

    CLEAR:
      rv_error,
      wa_log,
      wa_payload,
      l_id_log,
      l_num_agend,
      l_num_protc,
      l_rntrc,
      l_tentativa.

*---------------------------------------------------------------------*
* Busca o número do agendamento da ordem de venda
*---------------------------------------------------------------------*
    SELECT SINGLE bstkd
      FROM vbkd
      INTO l_num_agend
     WHERE vbeln = iv_vbeln
       AND posnr = '000000'.

    IF sy-subrc <> 0.
      CLEAR l_num_agend.
    ENDIF.

*---------------------------------------------------------------------*
* Busca o protocolo relacionado ao agendamento
*---------------------------------------------------------------------*
    IF l_num_agend IS NOT INITIAL.
      SELECT protc
        FROM ztbmm_protcab
        INTO l_num_protc
       WHERE num_agdto = l_num_agend
       ORDER BY PRIMARY KEY.
      ENDSELECT.                                        "#EC CI_NOFIELD
*      SELECT SINGLE protc
*        FROM ztbmm_protcab
*        INTO l_num_protc
*       WHERE num_agdto = l_num_agend.

      IF sy-subrc <> 0.
        CLEAR l_num_protc.
      ENDIF.
    ENDIF.

*---------------------------------------------------------------------*
* Busca o RNTRC relacionado ao veículo da ordem de venda
*---------------------------------------------------------------------*
    SELECT b~rntrc
      FROM vbak AS a
      INNER JOIN ztbsd0050 AS b
        ON b~placa = a~zzplaca
      INTO l_rntrc
     WHERE a~vbeln = iv_vbeln
      ORDER BY a~vbeln.
    ENDSELECT.

    IF sy-subrc <> 0.
      CLEAR l_rntrc.
    ENDIF.

*---------------------------------------------------------------------*
* Gera a chave técnica do registro de log
*---------------------------------------------------------------------*
    TRY.
        l_id_log = cl_system_uuid=>create_uuid_c32_static( ).
      CATCH cx_uuid_error.
        rv_error = abap_true.
        RETURN.
    ENDTRY.

*---------------------------------------------------------------------*
* Determina o número da tentativa por ordem e operação
*---------------------------------------------------------------------*
    SELECT MAX( tentativa )
      FROM ztbsd_log_ciot
      INTO l_tentativa
     WHERE vbeln    = iv_vbeln.

    IF l_tentativa IS INITIAL.
      l_tentativa = 1.
    ELSE.
      ADD 1 TO l_tentativa.
    ENDIF.

*---------------------------------------------------------------------*
* Monta o registro principal do log
*---------------------------------------------------------------------*
    wa_log-mandt         = sy-mandt.
    wa_log-id_log        = l_id_log.
    wa_log-vbeln         = iv_vbeln.
    wa_log-num_agend     = l_num_agend.
    wa_log-num_protc     = l_num_protc.
    wa_log-numero        = iv_numero.
    wa_log-serie         = iv_serie.
    wa_log-rntrc         = l_rntrc.
    wa_log-num_ciot      = iv_num_ciot.
    wa_log-cod_verif     = iv_cod_verif.
    wa_log-status        = iv_status.

    IF sy-tcode IS NOT INITIAL.
      wa_log-origem = sy-tcode.
    ELSE.
      wa_log-origem = sy-cprog.
    ENDIF.

    wa_log-tentativa     = l_tentativa.
    wa_log-sucesso       = iv_sucesso.
    wa_log-http_code     = iv_http_code.
    wa_log-http_reason   = iv_http_reason.
    wa_log-cod_mensagem  = iv_cod_msg.
    wa_log-mensagem      = iv_mensagem.
    wa_log-qtd_mensagens = iv_qtd_mensagens.
    wa_log-erdat         = sy-datum.
    wa_log-erzet         = sy-uzeit.
    wa_log-ernam         = sy-uname.

    IF iv_json_req IS NOT INITIAL.
      wa_log-tem_request = abap_true.
    ENDIF.

    IF iv_json_resp IS NOT INITIAL.
      wa_log-tem_response = abap_true.
    ENDIF.

*---------------------------------------------------------------------*
* Insere uma ocorrência por tentativa. Não utilizar MODIFY neste log.
*---------------------------------------------------------------------*
    INSERT ztbsd_log_ciot FROM wa_log.
    IF sy-subrc <> 0.
      rv_error = abap_true.
      RETURN.
    ENDIF.

*---------------------------------------------------------------------*
* Grava o payload de requisição em fragmentos de 255 caracteres
*---------------------------------------------------------------------*
    l_tamanho = strlen( iv_json_req ).
    l_offset = 0.
    l_sequencia = 0.

    WHILE l_offset < l_tamanho.
      l_restante = l_tamanho - l_offset.
      CLEAR l_fragmento.

      IF l_restante > 255.
        l_fragmento = iv_json_req+l_offset(255).
      ELSE.
        l_fragmento = substring(
          val = iv_json_req
          off = l_offset
          len = l_restante ).
      ENDIF.

      ADD 1 TO l_sequencia.
      CLEAR wa_payload.
      wa_payload-mandt        = sy-mandt.
      wa_payload-id_log       = l_id_log.
      wa_payload-tipo_payload = 'REQ'.
      wa_payload-sequencia    = l_sequencia.
      wa_payload-conteudo     = l_fragmento.

      INSERT ztbsd_ciot_payl FROM wa_payload.
      IF sy-subrc <> 0.
        rv_error = abap_true.
        RETURN.
      ENDIF.

      ADD 255 TO l_offset.
    ENDWHILE.

*---------------------------------------------------------------------*
* Grava o payload de resposta em fragmentos de 255 caracteres
*---------------------------------------------------------------------*
    l_tamanho = strlen( iv_json_resp ).
    l_offset = 0.
    l_sequencia = 0.

    WHILE l_offset < l_tamanho.
      l_restante = l_tamanho - l_offset.
      CLEAR l_fragmento.

      IF l_restante > 255.
        l_fragmento = iv_json_resp+l_offset(255).
      ELSE.
        l_fragmento = substring(
          val = iv_json_resp
          off = l_offset
          len = l_restante ).
      ENDIF.

      ADD 1 TO l_sequencia.
      CLEAR wa_payload.
      wa_payload-mandt        = sy-mandt.
      wa_payload-id_log       = l_id_log.
      wa_payload-tipo_payload = 'RES'.
      wa_payload-sequencia    = l_sequencia.
      wa_payload-conteudo     = l_fragmento.

      INSERT ztbsd_ciot_payl FROM wa_payload.
      IF sy-subrc <> 0.
        rv_error = abap_true.
        RETURN.
      ENDIF.

      ADD 255 TO l_offset.
    ENDWHILE.

* O COMMIT WORK deve ser controlado pela unidade chamadora.
  ENDMETHOD.
ENDCLASS.
