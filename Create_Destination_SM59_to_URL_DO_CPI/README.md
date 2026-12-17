# Como criar destination na SM59, que apontará para uma API do CPI BTP


<img width="1077" height="735" alt="image" src="https://github.com/user-attachments/assets/6cf557c5-011d-46a8-b1d6-5496b26ebaba" />

<img width="964" height="730" alt="image" src="https://github.com/user-attachments/assets/5c76ba94-60d1-4cba-9114-efebad8360ea" />

Preencher a senha da API do CPI

<img width="969" height="730" alt="image" src="https://github.com/user-attachments/assets/e81470a9-5a0b-4118-8b83-5d9a76b85109" />


chamada ABAP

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















