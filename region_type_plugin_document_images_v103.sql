prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
-- Oracle APEX component export format
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.0'
,p_default_workspace_id=>1
,p_default_application_id=>100
,p_default_id_offset=>0
,p_default_owner=>'APEX_PLUGIN'
);
end;
/
prompt APPLICATION 100 - Document Images Clean
--
-- Application Export:
--   Application:     100
--   Name:            Document Images Clean
--   Export Type:     Component Export
--   Manifest
--     PLUGIN: 781230010000001
--   Manifest End
--   Version:         24.2.0
--   Instance ID:     1
--
begin
wwv_flow_imp.g_mode := 'REPLACE';
end;
/
prompt --application/shared_components/plugins/region_type/com_clean_document_images
begin
wwv_flow_imp_shared.create_plugin(
 p_id=>wwv_flow_imp.id(781230010000001)
,p_plugin_type=>'REGION TYPE'
,p_name=>'COM.CLEAN.DOCUMENT.IMAGES'
,p_display_name=>'Document Images Clean'
,p_supported_ui_types=>'DESKTOP'
,p_plsql_code=>wwv_flow_string.join(wwv_flow_t_varchar2('function render(p_region in apex_plugin.t_region,p_plugin in apex_plugin.t_plugin,p_is_printer_friendly in boolean) return apex_plugin.t_region_render_result is',
' l_result apex_plugin.t_region_render_result;',
' l_id varchar2(200):=''di_''||p_region.id;',
'begin',
' sys.htp.p(''<div class="di-root" id="''||l_id||''"></div>'');',
' apex_javascript.add_onload_code(''ApexDocumentRegion.init(''||apex_javascript.add_value(l_id)||apex_javascript.add_value(apex_plugin.get_ajax_identifier)||apex_javascript.add_value(p_region.attribute_01,false)||'');'');',
' return l_result;',
'end;',
'function ajax(p_region in apex_plugin.t_region,p_plugin in apex_plugin.t_plugin) return apex_plugin.t_region_ajax_result is',
' l_result apex_plugin.t_region_ajax_result;',
' l_ctx apex_exec.t_context; l_open boolean:=false;',
' l_request varchar2(4000):=apex_util.get_session_state(p_region.attribute_01);',
' l_id varchar2(4000); l_state varchar2(4000); l_edit varchar2(4000); l_mime varchar2(4000); l_blob blob; l_content clob; l_part varchar2(32767); l_bytes number; l_code varchar2(4000); l_user varchar2(4000); l_tech varchar2(4000); l_proc varchar2(4000); l_found number:=0; l_image blob; l_has boolean;',
' l_stage varchar2(40):=''INIT'';',
' function col(p_name varchar2) return pls_integer is begin return apex_exec.get_column_position(l_ctx,p_name); end;',
' function val(p_name varchar2) return varchar2 is begin return apex_exec.get_varchar2(l_ctx,col(p_name)); end;',
' function yes(p varchar2) return boolean is begin return nvl(upper(trim(p)),''N'') in (''Y'',''S'',''1'',''TRUE''); end;',
' procedure close_ctx is begin if l_open then apex_exec.close(l_ctx); l_open:=false; end if; end;',
' procedure cleanup is begin close_ctx; if dbms_lob.istemporary(l_blob)=1 then dbms_lob.freetemporary(l_blob); end if; if dbms_lob.istemporary(l_content)=1 then dbms_lob.freetemporary(l_content); end if; end;',
'begin',
' savepoint di_save;',
' l_stage:=''REQUEST'';',
' if l_request is null then raise_application_error(-20001,''Solicitud requerida''); end if;',
' l_stage:=''QUERY'';',
' l_ctx:=apex_exec.open_query_context(p_location=>apex_exec.c_location_local_db,p_sql_query=>p_region.source); l_open:=true;',
' if apex_application.g_x01=''LIST'' then',
' apex_json.initialize_clob_output; apex_json.open_object; apex_json.write(''ok'',true); apex_json.write(''summary'',yes(p_region.attribute_16)); apex_json.write(''empty'',nvl(p_region.attribute_17,''No hay documentos disponibles'')); apex_json.open_array(''rows'');',
' while apex_exec.next_row(l_ctx) loop',
' if val(p_region.attribute_04)=l_request then',
' l_image:=apex_exec.get_blob(l_ctx,apex_exec.get_column_position(p_context=>l_ctx,p_column_name=>p_region.attribute_06,p_data_type=>apex_exec.c_data_type_blob)); l_mime:=lower(val(p_region.attribute_07)); l_has:=l_image is not null and dbms_lob.getlength(l_image)>0;',
' apex_json.open_object; apex_json.write(''id'',val(p_region.attribute_03)); apex_json.write(''request'',l_request); apex_json.write(''title'',val(p_region.attribute_05)); apex_json.write(''description'',val(p_region.attribute_11)); apex_json.write(''editable'',yes(val(p_region.attribute_09)) and p_region.attribute_02=''UPLOAD''); apex_json.write(''correction'',yes(val(p_region.attribute_10))); apex_json.write(''reason'',val(p_region.attribute_13)); apex_json.write(''mime'',l_mime); apex_json.write(''filename'',val(p_region.attribute_08));',
' if l_has and l_mime in (''image/jpeg'',''image/png'',''image/webp'',''image/gif'') and dbms_lob.getlength(l_image)<=500000 then apex_json.write(''image'',apex_web_service.blob2clobbase64(l_image)); end if;',
' apex_json.close_object; end if; end loop; close_ctx; apex_json.close_array; apex_json.close_object;',
' l_content:=apex_json.get_clob_output; for i in 0..trunc((dbms_lob.getlength(l_content)-1)/8000) loop sys.htp.prn(dbms_lob.substr(l_content,8000,i*8000+1)); end loop; apex_json.free_output; return l_result;',
' end if;',
' l_stage:=''ACTION'';',
' if apex_application.g_x01<>''SAVE'' or p_region.attribute_02<>''UPLOAD'' or apex_application.g_x03<>l_request or apex_application.g_x03 is null then raise_application_error(-20001,''Operación inválida''); end if;',
' l_stage:=''AUTH'';',
' while apex_exec.next_row(l_ctx) loop',
' if val(p_region.attribute_04)=l_request and val(p_region.attribute_03)=apex_application.g_x02 then l_found:=l_found+1; l_id:=val(p_region.attribute_03); l_state:=val(p_region.attribute_12); l_edit:=val(p_region.attribute_09); end if; end loop; close_ctx;',
' l_stage:=''AUTH'';',
' if l_found<>1 or not yes(l_edit) then raise_application_error(-20001,''Documento no autorizado''); end if;',
' l_stage:=''SIZE'';',
' if not regexp_like(apex_application.g_x05,''^[0-9]{1,6}$'') or apex_application.g_x05 is null then raise_application_error(-20001,''Tamaño inválido''); end if;',
' l_bytes:=to_number(apex_application.g_x05);',
' if l_bytes not between 4 and 500000 or apex_application.g_f01.count not between 1 and 28 then raise_application_error(-20001,''Carga inválida''); end if;',
' l_stage:=''BASE64'';',
' dbms_lob.createtemporary(l_content,true);',
' for i in 1..apex_application.g_f01.count loop l_part:=apex_application.g_f01(i); if l_part is null or length(l_part)>24000 or mod(length(l_part),4)<>0 or not regexp_like(l_part,''^[A-Za-z0-9+/]+={0,2}$'') or (i<apex_application.g_f01.count and instr(l_part,''='')>0) then raise_application_error(-20001,''Fragmento inválido''); end if; dbms_lob.writeappend(l_content,length(l_part),l_part); end loop;',
' if dbms_lob.getlength(l_content)<>4*ceil(l_bytes/3) then raise_application_error(-20001,''Longitud inválida''); end if;',
' l_stage:=''JPEG'';',
' l_blob:=apex_web_service.clobbase642blob(l_content);',
' if dbms_lob.getlength(l_blob)<>l_bytes or dbms_lob.substr(l_blob,3,1)<>hextoraw(''FFD8FF'') or dbms_lob.substr(l_blob,2,l_bytes-1)<>hextoraw(''FFD9'') then raise_application_error(-20001,''JPEG inválido''); end if;',
' l_stage:=''CONFIG'';',
' if p_region.attribute_18 is null or p_region.attribute_19 is null or p_region.attribute_15 is null or p_region.attribute_20<>''Y'' or p_region.attribute_20 is null then raise_application_error(-20001,''Persistencia no habilitada''); end if;',
' l_stage:=''PROCEDURE'';',
' l_proc:=dbms_assert.qualified_sql_name(p_region.attribute_15);',
' l_stage:=''CORE_CALL'';',
' execute immediate ''begin ''||l_proc||''(:a,:b,:c,:d,:e,:f,:g,:h,:i,:j,:k,:l,:m); end;'' using in l_id,in l_request,in ''documento.jpg'',in l_bytes,in ''jpg'',in ''image/jpeg'',in l_content,in l_state,in p_region.attribute_14,in p_region.attribute_18,out l_code,out l_user,out l_tech;',
' l_stage:=''CORE_RESULT'';',
' if l_code is null or l_code<>p_region.attribute_19 then raise_application_error(-20001,''CORE rechazó la operación''); end if;',
' cleanup; apex_json.open_object; apex_json.write(''ok'',true); apex_json.close_object; return l_result;',
'exception when others then',
' apex_debug.error(''Document Images stage=%s SQLCODE=%s'',l_stage,to_char(sqlcode)); begin rollback to di_save; exception when others then null; end; cleanup; begin apex_json.free_output; exception when others then null; end; apex_json.open_object; apex_json.write(''ok'',false); apex_json.write(''message'',case l_stage when ''CONFIG'' then ''Configure atributos 15, 18, 19 y habilite 20.'' when ''AUTH'' then ''Documento no autorizado o no editable.'' when ''CORE_RESULT'' then ''CORE rechazó la operación; revise código de éxito.'' when ''CORE_CALL'' then ''Error al ejecutar CORE; consulte Debug.'' else ''Error de carga: ''||l_stage end); apex_json.write(''stage'',l_stage); apex_json.close_object; return l_result;',
'end;'))
,p_api_version=>1
,p_render_function=>'render'
,p_ajax_function=>'ajax'
,p_standard_attributes=>'SOURCE_SQL'
,p_substitute_attributes=>false
,p_version_identifier=>'1.0.3'
,p_files_version=>4
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2('#PLUGIN_FILES#image-processor.js',
'#PLUGIN_FILES#image-persistence.js',
'#PLUGIN_FILES#image-region.js'))
,p_css_file_urls=>'#PLUGIN_FILES#image-region.css');
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000002)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>1
,p_display_sequence=>10
,p_prompt=>'Solicitud / Request Item'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_is_translatable=>false
,p_default_value=>'P10_NUM_SOLICITUD');
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000003)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>2
,p_display_sequence=>20
,p_prompt=>'Tipo de componente (UPLOAD / VIEW)'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_is_translatable=>false
,p_default_value=>'UPLOAD');
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000004)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>3
,p_display_sequence=>30
,p_prompt=>'ID imagen'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_is_translatable=>false
,p_default_value=>'CSC_IMAGEN');
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000005)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>4
,p_display_sequence=>40
,p_prompt=>'ID solicitud'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_is_translatable=>false
,p_default_value=>'NUM_SOLICITUD');
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000006)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>5
,p_display_sequence=>50
,p_prompt=>'Descripción / título'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_is_translatable=>false
,p_default_value=>'DES_IMAGEN');
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000007)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>6
,p_display_sequence=>60
,p_prompt=>'Imagen BLOB'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_is_translatable=>false
,p_default_value=>'IMAGE');
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000008)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>7
,p_display_sequence=>70
,p_prompt=>'MIME type'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_is_translatable=>false
,p_default_value=>'TIP_ARCHIVO');
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000009)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>8
,p_display_sequence=>80
,p_prompt=>'Nombre archivo'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_is_translatable=>false
,p_default_value=>'NOM_ARCHIVO');
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000010)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>9
,p_display_sequence=>90
,p_prompt=>'Indicador editable'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_is_translatable=>false
,p_default_value=>'ES_EDITABLE');
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000011)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>10
,p_display_sequence=>100
,p_prompt=>'Requiere corrección'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_is_translatable=>false
,p_default_value=>'REQUIERE_CORRECCION');
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000012)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>11
,p_display_sequence=>110
,p_prompt=>'Descripción estado'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_is_translatable=>false
,p_default_value=>'DESCRIPCION_ESTADO');
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000013)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>12
,p_display_sequence=>120
,p_prompt=>'Estado imagen'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_is_translatable=>false
,p_default_value=>'ESTADO_IMAGEN');
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000014)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>13
,p_display_sequence=>130
,p_prompt=>'Motivo corrección'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_is_translatable=>false
,p_default_value=>'MOTIVO_CORRECCION');
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000015)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>14
,p_display_sequence=>140
,p_prompt=>'Estado nuevo'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_is_translatable=>false
,p_default_value=>'P');
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000016)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>15
,p_display_sequence=>150
,p_prompt=>'Procedimiento de persistencia'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_is_translatable=>false);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000017)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>16
,p_display_sequence=>160
,p_prompt=>'Mostrar resumen'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_is_translatable=>false
,p_default_value=>'N');
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000018)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>17
,p_display_sequence=>170
,p_prompt=>'HTML sin registros'
,p_attribute_type=>'TEXTAREA'
,p_is_required=>false
,p_is_translatable=>false
,p_default_value=>'No hay documentos disponibles');
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000019)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>18
,p_display_sequence=>180
,p_prompt=>'Operación CORE'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_is_translatable=>false);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000020)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>19
,p_display_sequence=>190
,p_prompt=>'Código de éxito CORE'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_is_translatable=>false);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(781230010000021)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>20
,p_display_sequence=>200
,p_prompt=>'Habilitar persistencia (tras revisión)'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_is_translatable=>false
,p_default_value=>'N');
end;
/
begin
wwv_flow_imp.g_varchar2_table.delete;
wwv_flow_imp.g_varchar2_table(1):='2866756E6374696F6E2867297B2775736520737472696374273B6C657420627573793D66616C73653B6173796E632066756E6374696F6E207361766528616A617849642C726F772C66696C652C70726F67726573733D28293D3E7B7D2C6974656D297B69';
wwv_flow_imp.g_varchar2_table(2):='662862757379297468726F77204572726F72282748617920756E6120636172676120656E20637572736F27293B627573793D747275653B7472797B636F6E737420623D617761697420672E41706578496D61676550726F636573736F722E70726F636573';
wwv_flow_imp.g_varchar2_table(3):='732866696C652C70726F6772657373293B70726F67726573732827436F6469666963616E646F27293B636F6E73742070617274733D617761697420672E41706578496D61676550726F636573736F722E6368756E6B732862293B70726F67726573732827';
wwv_flow_imp.g_varchar2_table(4):='4775617264616E646F27293B636F6E737420726573756C743D6177616974206E65772050726F6D69736528287265736F6C76652C72656A656374293D3E617065782E7365727665722E706C7567696E28616A617849642C7B7830313A2753415645272C78';
wwv_flow_imp.g_varchar2_table(5):='30323A537472696E6728726F772E6964292C7830333A537472696E6728726F772E72657175657374292C7830343A27646F63756D656E746F2E6A7067272C7830353A537472696E6728622E73697A65292C6630313A70617274732C706167654974656D73';
wwv_flow_imp.g_varchar2_table(6):='3A6974656D3F2723272B6974656D3A756E646566696E65647D2C7B64617461547970653A276A736F6E272C737563636573733A7265736F6C76652C6572726F723A28293D3E72656A656374284572726F7228274E6F20736520636F6E6669726DC3B3206C';
wwv_flow_imp.g_varchar2_table(7):='612063617267613B20636F6E73756C746520656C2065737461646F20616E746573206465207265696E74656E7461722729297D29293B69662821726573756C747C7C726573756C742E6F6B213D3D74727565297468726F77204572726F7228726573756C';
wwv_flow_imp.g_varchar2_table(8):='743F2E6D6573736167657C7C274E6F20736520636F6E6669726DC3B320656C20677561726461646F27293B72657475726E20726573756C743B7D66696E616C6C797B627573793D66616C73653B7D7D672E41706578496D61676550657273697374656E63';
wwv_flow_imp.g_varchar2_table(9):='653D7B736176657D3B7D292877696E646F77293B0A';
wwv_flow_imp_shared.create_plugin_file(
 p_id=>wwv_flow_imp.id(781230010000101)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_file_name=>'image-persistence.js'
,p_mime_type=>'text/javascript'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table));
end;
/
begin
wwv_flow_imp.g_varchar2_table.delete;
wwv_flow_imp.g_varchar2_table(1):='2866756E6374696F6E2867297B2775736520737472696374273B0A636F6E7374204C494D49543D3530303030302C204D41583D34302A313032342A313032343B0A66756E6374696F6E206572726F7228636F64652C6D7367297B72657475726E204F626A';
wwv_flow_imp.g_varchar2_table(2):='6563742E61737369676E286E6577204572726F72286D7367292C7B636F64657D293B7D0A66756E6374696F6E2074696D656428702C6D732C636F6465297B6C657420743B72657475726E2050726F6D6973652E72616365285B702C6E65772050726F6D69';
wwv_flow_imp.g_varchar2_table(3):='736528285F2C72656A656374293D3E7B743D73657454696D656F75742828293D3E72656A656374286572726F7228636F64652C275469656D706F2061676F7461646F2729292C6D73293B7D295D292E66696E616C6C792828293D3E636C65617254696D65';
wwv_flow_imp.g_varchar2_table(4):='6F7574287429293B7D0A6173796E632066756E6374696F6E206465636F64652866696C65297B636F6E73742075726C3D55524C2E6372656174654F626A65637455524C2866696C65292C20696D3D6E657720496D61676528293B7472797B617761697420';
wwv_flow_imp.g_varchar2_table(5):='74696D6564286E65772050726F6D69736528287265736F6C76652C72656A656374293D3E7B696D2E6F6E6C6F61643D7265736F6C76653B696D2E6F6E6572726F723D28293D3E72656A656374286572726F7228274445434F4445272C27466F726D61746F';
wwv_flow_imp.g_varchar2_table(6):='206E6F20636F6D70617469626C65206F20696D6167656E206461C3B16164612729293B696D2E7372633D75726C3B7D292C33303030302C274445434F444527293B72657475726E207B736F757263653A696D2C773A696D2E6E61747572616C5769647468';
wwv_flow_imp.g_varchar2_table(7):='2C683A696D2E6E61747572616C4865696768742C636C6F736528297B696D2E6F6E6C6F61643D696D2E6F6E6572726F723D6E756C6C3B696D2E72656D6F7665417474726962757465282773726327293B55524C2E7265766F6B654F626A65637455524C28';
wwv_flow_imp.g_varchar2_table(8):='75726C293B7D7D3B7D63617463682865297B696D2E6F6E6C6F61643D696D2E6F6E6572726F723D6E756C6C3B696D2E72656D6F7665417474726962757465282773726327293B55524C2E7265766F6B654F626A65637455524C2875726C293B7468726F77';
wwv_flow_imp.g_varchar2_table(9):='20653B7D7D0A6173796E632066756E6374696F6E2070726F636573732866696C652C70726F67726573733D28293D3E7B7D297B6966282166696C657C7C2166696C652E73697A657C7C66696C652E73697A653E4D41587C7C2866696C652E747970652626';
wwv_flow_imp.g_varchar2_table(10):='212F5E696D6167655C2F2F692E746573742866696C652E747970652929297468726F77206572726F722827494E505554272C2753656C656363696F6E6520756E6120696D6167656E206465206861737461203430204D694227293B6C6574207372632C63';
wwv_flow_imp.g_varchar2_table(11):='616E7661733D646F63756D656E742E637265617465456C656D656E74282763616E76617327293B7472797B70726F677265737328274465636F6469666963616E646F27293B7372633D6177616974206465636F64652866696C65293B696628217372632E';
wwv_flow_imp.g_varchar2_table(12):='777C7C217372632E68297468726F77206572726F7228274445434F4445272C2744696D656E73696F6E657320696E76C3A16C6964617327293B6C657420656467653D4D6174682E6D696E28313830302C4D6174682E6D6178287372632E772C7372632E68';
wwv_flow_imp.g_varchar2_table(13):='29293B6C657420726174696F3D656467652F4D6174682E6D6178287372632E772C7372632E68293B63616E7661732E77696474683D4D6174682E6D617828312C4D6174682E726F756E64287372632E772A726174696F29293B63616E7661732E68656967';
wwv_flow_imp.g_varchar2_table(14):='68743D4D6174682E6D617828312C4D6174682E726F756E64287372632E682A726174696F29293B6C6574206374783D63616E7661732E676574436F6E7465787428273264272C7B616C7068613A66616C73657D293B69662821637478297468726F772065';
wwv_flow_imp.g_varchar2_table(15):='72726F72282743414E564153272C2743616E766173206E6F20646973706F6E69626C6527293B6374782E66696C6C5374796C653D2723666666273B6374782E66696C6C5265637428302C302C63616E7661732E77696474682C63616E7661732E68656967';
wwv_flow_imp.g_varchar2_table(16):='6874293B6374782E64726177496D616765287372632E736F757263652C302C302C63616E7661732E77696474682C63616E7661732E686569676874293B7372632E636C6F736528293B7372633D6E756C6C3B70726F67726573732827436F6D7072696D69';
wwv_flow_imp.g_varchar2_table(17):='656E646F27293B666F72286C657420693D303B693C353B692B2B297B666F7228636F6E73742071206F66205B2E38382C2E37382C2E36385D297B636F6E737420623D61776169742074696D6564286E65772050726F6D69736528287265736F6C76652C72';
wwv_flow_imp.g_varchar2_table(18):='656A656374293D3E7B7472797B63616E7661732E746F426C6F6228763D3E762626762E73697A652626762E747970653D3D3D27696D6167652F6A706567273F7265736F6C76652876293A72656A656374286572726F722827454E434F4445272C27436F64';
wwv_flow_imp.g_varchar2_table(19):='6966696361646F72204A504547206E6F20646973706F6E69626C652729292C27696D6167652F6A706567272C71293B7D63617463682865297B72656A656374286572726F722827454E434F4445272C652E6D65737361676529293B7D7D292C3330303030';
wwv_flow_imp.g_varchar2_table(20):='2C27454E434F444527293B696628622E73697A653C3D4C494D49542972657475726E20623B7D636F6E7374206E6578743D646F63756D656E742E637265617465456C656D656E74282763616E76617327293B6E6578742E77696474683D4D6174682E6D61';
wwv_flow_imp.g_varchar2_table(21):='7828312C4D6174682E726F756E642863616E7661732E77696474682A2E3829293B6E6578742E6865696768743D4D6174682E6D617828312C4D6174682E726F756E642863616E7661732E6865696768742A2E3829293B7472797B636F6E737420633D6E65';
wwv_flow_imp.g_varchar2_table(22):='78742E676574436F6E7465787428273264272C7B616C7068613A66616C73657D293B6966282163297468726F77206572726F72282743414E564153272C2743616E766173206E6F20646973706F6E69626C6527293B632E64726177496D6167652863616E';
wwv_flow_imp.g_varchar2_table(23):='7661732C302C302C6E6578742E77696474682C6E6578742E686569676874293B7D63617463682865297B6E6578742E77696474683D6E6578742E6865696768743D303B7468726F7720653B7D63616E7661732E77696474683D63616E7661732E68656967';
wwv_flow_imp.g_varchar2_table(24):='68743D303B63616E7661733D6E6578743B7D7468726F77206572726F7228274C494D4954272C274E6F20736520616C63616E7AC3B320656C206CC3AD6D69746520646520353030204B4227293B7D66696E616C6C797B696628737263297372632E636C6F';
wwv_flow_imp.g_varchar2_table(25):='736528293B63616E7661732E77696474683D63616E7661732E6865696768743D303B7D7D0A6173796E632066756E6374696F6E206368756E6B7328626C6F62297B69662821626C6F627C7C626C6F622E73697A653E4C494D49547C7C626C6F622E747970';
wwv_flow_imp.g_varchar2_table(26):='65213D3D27696D6167652F6A70656727297468726F77206572726F722827494E505554272C274A50454720636F6D7072696D69646F20696E76C3A16C69646F27293B636F6E7374206F75743D5B5D3B666F72286C6574206F66667365743D303B6F666673';
wwv_flow_imp.g_varchar2_table(27):='65743C626C6F622E73697A653B6F66667365742B3D3138303030297B636F6E737420706172743D626C6F622E736C696365286F66667365742C6F66667365742B3138303030293B636F6E737420646174613D61776169742074696D6564286E6577205072';
wwv_flow_imp.g_varchar2_table(28):='6F6D69736528287265736F6C76652C72656A656374293D3E7B636F6E737420723D6E65772046696C6552656164657228293B722E6F6E6C6F61643D28293D3E7265736F6C766528537472696E6728722E726573756C74292E73706C697428272C27295B31';
wwv_flow_imp.g_varchar2_table(29):='5D293B722E6F6E6572726F723D722E6F6E61626F72743D28293D3E72656A656374286572726F722827424153453634272C274572726F72206465206C6563747572612729293B722E7265616441734461746155524C2870617274293B7D292C3135303030';
wwv_flow_imp.g_varchar2_table(30):='2C2742415345363427293B6F75742E707573682864617461293B7D72657475726E206F75743B7D0A672E41706578496D61676550726F636573736F723D7B70726F636573732C6368756E6B737D3B7D292877696E646F77293B0A';
wwv_flow_imp_shared.create_plugin_file(
 p_id=>wwv_flow_imp.id(781230010000102)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_file_name=>'image-processor.js'
,p_mime_type=>'text/javascript'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table));
end;
/
begin
wwv_flow_imp.g_varchar2_table.delete;
wwv_flow_imp.g_varchar2_table(1):='2E64692D677269647B646973706C61793A677269643B677269642D74656D706C6174652D636F6C756D6E733A72657065617428322C6D696E6D617828302C31667229293B6761703A312E323572656D7D2E64692D636172647B706F736974696F6E3A7265';
wwv_flow_imp.g_varchar2_table(2):='6C61746976653B6D696E2D77696474683A303B646973706C61793A666C65783B666C65782D646972656374696F6E3A636F6C756D6E3B6761703A2E3472656D3B70616464696E673A2E3572656D7D2E64692D707265766965777B6173706563742D726174';
wwv_flow_imp.g_varchar2_table(3):='696F3A312E313B646973706C61793A666C65783B666C65782D646972656374696F6E3A636F6C756D6E3B616C69676E2D6974656D733A63656E7465723B6A7573746966792D636F6E74656E743A63656E7465723B6761703A2E3672656D3B6261636B6772';
wwv_flow_imp.g_varchar2_table(4):='6F756E643A236635663666353B626F726465722D7261646975733A313070783B6F766572666C6F773A68696464656E3B636F6C6F723A233038373334657D2E64692D7072657669657720696D677B77696474683A313030253B6865696768743A31303025';
wwv_flow_imp.g_varchar2_table(5):='3B6F626A6563742D6669743A636F6E7461696E7D2E64692D70726576696577202E66617B666F6E742D73697A653A3272656D7D2E64692D6164647B616C69676E2D73656C663A666C65782D656E643B6D617267696E2D746F703A2D312E3872656D3B7A2D';
wwv_flow_imp.g_varchar2_table(6):='696E6465783A313B626F726465723A303B626F726465722D7261646975733A3530253B77696474683A343870783B6865696768743A343870783B6261636B67726F756E643A233030363734373B636F6C6F723A77686974653B666F6E742D73697A653A32';
wwv_flow_imp.g_varchar2_table(7):='3870783B637572736F723A706F696E7465727D2E64692D6D656E757B6261636B67726F756E643A77686974653B626F726465723A31707820736F6C696420236464643B626F726465722D7261646975733A3870783B70616464696E673A3670783B7A2D69';
wwv_flow_imp.g_varchar2_table(8):='6E6465783A327D2E64692D6D656E7520627574746F6E7B646973706C61793A626C6F636B3B77696474683A313030253B70616464696E673A313270783B746578742D616C69676E3A6C6566743B6261636B67726F756E643A77686974653B626F72646572';
wwv_flow_imp.g_varchar2_table(9):='3A303B636F6C6F723A233137346333397D2E64692D6361726420736D616C6C7B636F6C6F723A233636367D2E64692D63617264202E64692D636F7272656374696F6E7B636F6C6F723A236131326232307D2E64692D7374617475737B70616464696E673A';
wwv_flow_imp.g_varchar2_table(10):='2E3572656D3B6F766572666C6F772D777261703A616E7977686572657D2E64692D63617264207374726F6E677B6F766572666C6F772D777261703A616E7977686572657D2E64692D726F6F745B617269612D627573793D747275655D202E64692D616464';
wwv_flow_imp.g_varchar2_table(11):='7B706F696E7465722D6576656E74733A6E6F6E653B6F7061636974793A2E357D406D65646961286D696E2D77696474683A3930307078297B2E64692D677269647B677269642D74656D706C6174652D636F6C756D6E733A72657065617428342C6D696E6D';
wwv_flow_imp.g_varchar2_table(12):='617828302C31667229297D7D406D65646961286D61782D77696474683A3332307078297B2E64692D677269647B6761703A2E3472656D7D2E64692D636172647B70616464696E673A2E3272656D7D7D0A0A2E64692D6D656E755B68696464656E5D7B6469';
wwv_flow_imp.g_varchar2_table(13):='73706C61793A6E6F6E6521696D706F7274616E747D2E64692D6D656E757B706F736974696F6E3A6162736F6C7574653B72696768743A303B626F74746F6D3A3572656D3B6D696E2D77696474683A31373070783B6D61782D77696474683A63616C632831';
wwv_flow_imp.g_varchar2_table(14):='30307677202D2032347078293B7A2D696E6465783A313030303B6261636B67726F756E643A236666663B626F726465723A31707820736F6C696420236536653865373B626F726465722D7261646975733A313270783B626F782D736861646F773A302038';
wwv_flow_imp.g_varchar2_table(15):='707820323870782023303030323B70616464696E673A3670787D2E64692D6D656E7520627574746F6E7B646973706C61793A666C65783B616C69676E2D6974656D733A63656E7465723B6761703A313470783B70616464696E673A313470782031327078';
wwv_flow_imp.g_varchar2_table(16):='3B636F6C6F723A233232323B666F6E742D73697A653A313670783B626F726465722D7261646975733A3870787D2E64692D6D656E7520627574746F6E3A686F7665722C2E64692D6D656E7520627574746F6E3A666F6375732D76697369626C657B626163';
wwv_flow_imp.g_varchar2_table(17):='6B67726F756E643A236564663566307D2E64692D6D656E75202E66617B636F6C6F723A233030363734373B666F6E742D73697A653A323070787D2E64692D636172643A686173282E64692D6D656E753A6E6F74285B68696464656E5D29297B7A2D696E64';
wwv_flow_imp.g_varchar2_table(18):='65783A31307D0A';
wwv_flow_imp_shared.create_plugin_file(
 p_id=>wwv_flow_imp.id(781230010000103)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_file_name=>'image-region.css'
,p_mime_type=>'text/css'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table));
end;
/
begin
wwv_flow_imp.g_varchar2_table.delete;
wwv_flow_imp.g_varchar2_table(1):='2866756E6374696F6E28297B2775736520737472696374273B0A66756E6374696F6E20656C287461672C636C732C74657874297B636F6E737420653D646F63756D656E742E637265617465456C656D656E7428746167293B696628636C7329652E636C61';
wwv_flow_imp.g_varchar2_table(2):='73734E616D653D636C733B6966287465787429652E74657874436F6E74656E743D746578743B72657475726E20653B7D0A6173796E632066756E6374696F6E20696E69742869642C616A61782C6974656D297B636F6E737420726F6F743D646F63756D65';
wwv_flow_imp.g_varchar2_table(3):='6E742E676574456C656D656E7442794964286964293B69662821726F6F742972657475726E3B6C657420627573793D66616C73653B636F6E7374207374617475733D656C2827646976272C2764692D73746174757327293B7374617475732E7365744174';
wwv_flow_imp.g_varchar2_table(4):='747269627574652827726F6C65272C2773746174757327293B636F6E737420677269643D656C2827646976272C2764692D6772696427293B726F6F742E7265706C6163654368696C6472656E287374617475732C67726964293B6173796E632066756E63';
wwv_flow_imp.g_varchar2_table(5):='74696F6E206C6F616428297B636F6E737420646174613D617761697420617065782E7365727665722E706C7567696E28616A61782C7B7830313A274C495354272C706167654974656D733A2723272B6974656D7D2C7B64617461547970653A276A736F6E';
wwv_flow_imp.g_varchar2_table(6):='277D293B69662821646174612E6F6B297468726F77204572726F7228646174612E6D657373616765293B677269642E7265706C6163654368696C6472656E28293B69662821646174612E726F77732E6C656E677468297B636F6E737420656D7074793D65';
wwv_flow_imp.g_varchar2_table(7):='6C282764697627293B656D7074792E696E6E657248544D4C3D646174612E656D7074793B677269642E617070656E6428656D707479293B7D696628646174612E73756D6D617279297374617475732E74657874436F6E74656E743D646174612E726F7773';
wwv_flow_imp.g_varchar2_table(8):='2E66696C74657228723D3E722E696D616765292E6C656E6774682B27202F20272B646174612E726F77732E6C656E6774682B27206361726761646F73273B666F7228636F6E737420726F77206F6620646174612E726F7773297B636F6E73742063617264';
wwv_flow_imp.g_varchar2_table(9):='3D656C2827646976272C2764692D6361726427292C707265766965773D656C2827646976272C2764692D7072657669657727293B696628726F772E696D616765297B636F6E737420696D673D656C2827696D6727293B696D672E7372633D27646174613A';
wwv_flow_imp.g_varchar2_table(10):='272B726F772E6D696D652B273B6261736536342C272B726F772E696D6167653B696D672E616C743D726F772E7469746C653B707265766965772E617070656E6428696D67293B7D656C73657B707265766965772E617070656E6428656C28277370616E27';
wwv_flow_imp.g_varchar2_table(11):='2C2766612066612D66696C652D696D6167652D6F27292C656C28277370616E272C27272C2753696E20696D6167656E2729293B7D636172642E617070656E642870726576696577293B696628726F772E6564697461626C65297B636F6E7374206164643D';
wwv_flow_imp.g_varchar2_table(12):='656C2827627574746F6E272C2764692D616464272C726F772E696D6167653F27E286BB273A272B27293B6164642E747970653D27627574746F6E273B6164642E7365744174747269627574652827617269612D6C6162656C272C2743617267617220272B';
wwv_flow_imp.g_varchar2_table(13):='726F772E7469746C65293B636F6E7374206D656E753D656C2827646976272C2764692D6D656E7527293B6D656E752E68696464656E3D747275653B6164642E6F6E636C69636B3D28293D3E7B6966282162757379297B636F6E7374206F70656E696E673D';
wwv_flow_imp.g_varchar2_table(14):='6D656E752E68696464656E3B726F6F742E717565727953656C6563746F72416C6C28272E64692D6D656E7527292E666F7245616368286D3D3E6D2E68696464656E3D74727565293B6D656E752E68696464656E3D216F70656E696E673B7D7D3B63617264';
wwv_flow_imp.g_varchar2_table(15):='2E617070656E64286164642C6D656E75293B666F7228636F6E73742063616D657261206F66205B66616C73652C747275655D297B636F6E737420623D656C2827627574746F6E272C27272C63616D6572613F2743C3A16D617261273A2747616C6572C3AD';
wwv_flow_imp.g_varchar2_table(16):='6127293B622E747970653D27627574746F6E273B622E70726570656E6428656C28277370616E272C63616D6572613F2766612066612D63616D657261273A2766612066612D696D6167652729293B636F6E737420696E7075743D656C2827696E70757427';
wwv_flow_imp.g_varchar2_table(17):='293B696E7075742E747970653D2766696C65273B696E7075742E6163636570743D27696D6167652F2A273B696E7075742E68696464656E3D747275653B69662863616D65726129696E7075742E736574417474726962757465282763617074757265272C';
wwv_flow_imp.g_varchar2_table(18):='27656E7669726F6E6D656E7427293B622E6F6E636C69636B3D28293D3E7B6D656E752E68696464656E3D747275653B696E7075742E636C69636B28293B7D3B696E7075742E6F6E6368616E67653D6173796E6328293D3E7B636F6E73742066696C653D69';
wwv_flow_imp.g_varchar2_table(19):='6E7075742E66696C65735B305D3B696E7075742E76616C75653D27273B6966282166696C657C7C627573792972657475726E3B627573793D747275653B726F6F742E7365744174747269627574652827617269612D62757379272C277472756527293B74';
wwv_flow_imp.g_varchar2_table(20):='72797B61776169742041706578496D61676550657273697374656E63652E7361766528616A61782C726F772C66696C652C6D3D3E7374617475732E74657874436F6E74656E743D6D2C6974656D293B7374617475732E74657874436F6E74656E743D2744';
wwv_flow_imp.g_varchar2_table(21):='6F63756D656E746F20677561726461646F273B6177616974206C6F616428293B7D63617463682865297B7374617475732E74657874436F6E74656E743D28652E636F64653F652E636F64652B273A20273A2727292B652E6D6573736167653B7D66696E61';
wwv_flow_imp.g_varchar2_table(22):='6C6C797B627573793D66616C73653B726F6F742E7365744174747269627574652827617269612D62757379272C2766616C736527293B7D7D3B6D656E752E617070656E6428622C696E707574293B7D7D636172642E617070656E6428656C28277374726F';
wwv_flow_imp.g_varchar2_table(23):='6E67272C27272C726F772E7469746C65292C656C2827736D616C6C272C27272C726F772E6465736372697074696F6E7C7C28726F772E696D6167653F274361726761646F273A2750656E6469656E7465272929293B696628726F772E636F727265637469';
wwv_flow_imp.g_varchar2_table(24):='6F6E29636172642E617070656E6428656C2827736D616C6C272C2764692D636F7272656374696F6E272C726F772E726561736F6E7C7C27526571756965726520636F727265636369C3B36E2729293B677269642E617070656E642863617264293B7D7D74';
wwv_flow_imp.g_varchar2_table(25):='72797B6177616974206C6F616428293B7D63617463682865297B7374617475732E74657874436F6E74656E743D274E6F207365207075646965726F6E206C6973746172206C6F7320646F63756D656E746F73273B7D207D0A77696E646F772E4170657844';
wwv_flow_imp.g_varchar2_table(26):='6F63756D656E74526567696F6E3D7B696E69747D3B7D2928293B0A';
wwv_flow_imp_shared.create_plugin_file(
 p_id=>wwv_flow_imp.id(781230010000104)
,p_plugin_id=>wwv_flow_imp.id(781230010000001)
,p_file_name=>'image-region.js'
,p_mime_type=>'text/javascript'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table));
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(
 p_auto_install_sup_obj=>false
,p_is_component_import=>true
);
commit;
end;
/
set define on verify on feedback on
