# Chamar CPI API com senha e user no hardcode

            zcl_sd_ciot=>gerar_ciot(
              EXPORTING
                iv_vbeln        = lc_vbeln
              IMPORTING
                ev_ciot         = lv_ciot
                ev_sucesso      = lv_ciot_sucesso
                ev_mensagem_alv = lv_ciot_msg_alv ).
