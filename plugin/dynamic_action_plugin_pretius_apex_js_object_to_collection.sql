prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.11'
,p_default_workspace_id=>8205260902819239028
,p_default_application_id=>222930
,p_default_id_offset=>0
,p_default_owner=>'LUFCMATTYLAD'
);
end;
/
 
prompt APPLICATION 222930 - Banish Page Items
--
-- Application Export:
--   Application:     222930
--   Name:            Banish Page Items
--   Date and Time:   14:59 Monday February 2, 2026
--   Exported By:     LUFC
--   Flashback:       0
--   Export Type:     Component Export
--   Manifest
--     PLUGIN: 400492468197009688787
--   Manifest End
--   Version:         24.2.11
--   Instance ID:     63113759365424
--

begin
  -- replace components
  wwv_flow_imp.g_mode := 'REPLACE';
end;
/
prompt --application/shared_components/plugins/dynamic_action/pretius_apex_js_object_to_collection
begin
wwv_flow_imp_shared.create_plugin(
 p_id=>wwv_flow_imp.id(400492468197009688787)
,p_plugin_type=>'DYNAMIC ACTION'
,p_name=>'PRETIUS_APEX_JS_OBJECT_TO_COLLECTION'
,p_display_name=>'Pretius JS Object to Collection'
,p_category=>'EXECUTE'
,p_javascript_file_urls=>'#PLUGIN_FILES#pretiusJsObjectToCollection#MIN#.js'
,p_plsql_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function render',
'    ( p_dynamic_action in apex_plugin.t_dynamic_action',
'    , p_plugin         in apex_plugin.t_plugin',
'    )',
'return apex_plugin.t_dynamic_action_render_result',
'as',
'    l_result                    apex_plugin.t_dynamic_action_render_result;',
'begin',
'    -- Debug',
'    apex_plugin_util.debug_dynamic_action',
'        ( p_plugin         => p_plugin',
'        , p_dynamic_action => p_dynamic_action',
'        );',
'',
'    ',
'    -- Generate Client-Side JavaScript',
'    l_result.javascript_function := apex_string.format(q''[',
'    function() {',
'        pretiusJsObjectToCollection.render(this)',
'    }',
'    ]''',
'    );',
'',
'    -- Settings',
'    l_result.attribute_01 := p_dynamic_action.attribute_01;',
'    l_result.attribute_02 := p_dynamic_action.attribute_02;',
'    l_result.attribute_03 := p_dynamic_action.attribute_03;',
'    l_result.attribute_04 := p_dynamic_action.attribute_04;',
'',
'    -- Result',
'    l_result.ajax_identifier := apex_plugin.get_ajax_identifier;  ',
'',
'    return l_result;',
'end render;',
'',
'function ajax',
'    ( p_dynamic_action in apex_plugin.t_dynamic_action',
'    , p_plugin         in apex_plugin.t_plugin',
'    )',
'return apex_plugin.t_dynamic_action_ajax_result',
'as',
'    l_result apex_plugin.t_dynamic_action_ajax_result;',
'',
'    l_obj                     p_dynamic_action.attribute_01%TYPE DEFAULT p_dynamic_action.attribute_01;',
'    l_collection_name         p_dynamic_action.attribute_02%TYPE DEFAULT UPPER(p_dynamic_action.attribute_02);',
'    l_collection_idx          p_dynamic_action.attribute_03%TYPE DEFAULT p_dynamic_action.attribute_03;   ',
'    l_objValue                apex_application.g_clob_01%TYPE DEFAULT apex_application.g_clob_01;  ',
'',
'    l_seq             NUMBER;',
'',
'begin',
'    -- Debug',
'    apex_plugin_util.debug_dynamic_action',
'        ( p_plugin         => p_plugin',
'        , p_dynamic_action => p_dynamic_action',
'        );',
'',
'    -- Check if collection exists',
'    IF NOT APEX_COLLECTION.COLLECTION_EXISTS(l_collection_name) THEN',
'        APEX_COLLECTION.CREATE_COLLECTION(l_collection_name);',
'        apex_debug.info(''Created new collection %s'', l_collection_name);',
'    END IF;',
'',
'    BEGIN',
'        SELECT seq_id ',
'          INTO l_seq ',
'          FROM apex_collections ',
'         WHERE collection_name = l_collection_name ',
'           AND c001 = l_collection_idx;',
'        ',
'        -- Collection exists for this index, update member',
'        APEX_COLLECTION.UPDATE_MEMBER(',
'            p_collection_name => l_collection_name,',
'            p_seq => l_seq,',
'            p_c001 => l_collection_idx,',
'            p_d001 => CURRENT_TIMESTAMP,',
'            p_clob001 => l_objValue',
'        );',
'        apex_debug.info(''Updated collection member %s seq %s'', l_collection_name, l_seq);',
'        ',
'    EXCEPTION',
'        WHEN NO_DATA_FOUND THEN      ',
'            l_seq := APEX_COLLECTION.ADD_MEMBER(',
'                p_collection_name => l_collection_name,',
'                p_c001 => l_collection_idx,',
'                p_d001 => CURRENT_TIMESTAMP,',
'                p_clob001 => l_objValue',
'            ); ',
'            apex_debug.info(''Added new member to collection %s seq %s'', l_collection_name, l_seq);',
'    END;',
'    ',
'    -- Return sequence to client',
'    apex_json.open_object;',
'    apex_json.write(''sequence'', l_seq);',
'    apex_json.close_object;',
'',
'    return l_result;',
'end ajax;'))
,p_api_version=>1
,p_render_function=>'render'
,p_ajax_function=>'ajax'
,p_standard_attributes=>'WAIT_FOR_RESULT'
,p_substitute_attributes=>true
,p_version_scn=>15712861547745
,p_subscribe_plugin_settings=>true
,p_version_identifier=>'24.2.2'
,p_about_url=>'https://github.com/Pretius/Pretius-APEX-JS-Object-to-Collection'
,p_files_version=>57
);
wwv_flow_imp_shared.create_plugin_attr_group(
 p_id=>wwv_flow_imp.id(400609905166233267696)
,p_plugin_id=>wwv_flow_imp.id(400492468197009688787)
,p_title=>unistr('\2692\FE0F Settings')
,p_display_sequence=>10
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(400507716924754499985)
,p_plugin_id=>wwv_flow_imp.id(400492468197009688787)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>1
,p_display_sequence=>10
,p_prompt=>'JS Object Name'
,p_attribute_type=>'TEXT'
,p_is_required=>true
,p_default_value=>'apex.env'
,p_is_translatable=>false
,p_attribute_group_id=>wwv_flow_imp.id(400609905166233267696)
,p_help_text=>'A JavaScript Object from the page'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(400507937590195878703)
,p_plugin_id=>wwv_flow_imp.id(400492468197009688787)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>2
,p_display_sequence=>20
,p_prompt=>'CollectionName'
,p_attribute_type=>'TEXT'
,p_is_required=>true
,p_default_value=>'JS_OBJECT_COLLECTION'
,p_is_translatable=>false
,p_attribute_group_id=>wwv_flow_imp.id(400609905166233267696)
,p_help_text=>'The collection name for where the Object value will be stored in CLOB001'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(400508242067867510406)
,p_plugin_id=>wwv_flow_imp.id(400492468197009688787)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>3
,p_display_sequence=>30
,p_prompt=>'C001 Index Name'
,p_attribute_type=>'TEXT'
,p_is_required=>false
,p_default_value=>'apex.env'
,p_is_translatable=>false
,p_attribute_group_id=>wwv_flow_imp.id(400609905166233267696)
,p_help_text=>'C001 is used as the collection index. For each call to this plugin, the CLOB001 of the associated index will be updated. This is useful for when the collection can be reused for storing several objects.'
);
wwv_flow_imp_shared.create_plugin_attribute(
 p_id=>wwv_flow_imp.id(400609432978410261449)
,p_plugin_id=>wwv_flow_imp.id(400492468197009688787)
,p_attribute_scope=>'COMPONENT'
,p_attribute_sequence=>4
,p_display_sequence=>40
,p_prompt=>'Show Spinner'
,p_attribute_type=>'CHECKBOX'
,p_is_required=>false
,p_default_value=>'Y'
,p_is_translatable=>false
,p_attribute_group_id=>wwv_flow_imp.id(400609905166233267696)
,p_help_text=>'When enabled a spinner is shown on the triggeringEvent.'
);
end;
/
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '76617220707265746975734A734F626A656374546F436F6C6C656374696F6E3D7B72656E6465723A66756E6374696F6E2872297B76617220652C742C693D722C6E3D692E616374696F6E2E61747472696275746530313B66756E6374696F6E206F287229';
wwv_flow_imp.g_varchar2_table(2) := '7B72657475726E206E65772046756E6374696F6E282272657475726E20222B722928297D6966282259223D3D692E616374696F6E2E6174747269627574653034297472797B653D617065782E7574696C2E73686F775370696E6E657228692E7472696767';
wwv_flow_imp.g_varchar2_table(3) := '6572696E67456C656D656E74297D63617463682872297B653D617065782E7574696C2E73686F775370696E6E657228297D66756E6374696F6E20612872297B652626652E72656D6F766528292C692E616374696F6E2E77616974466F72526573756C7426';
wwv_flow_imp.g_varchar2_table(4) := '26617065782E64612E726573756D6528692E726573756D6543616C6C6261636B2C21303D3D3D72297D76617220753D21313B7472797B743D6F286E292C753D21307D63617463682872297B72657475726E20636F6E736F6C652E6C6F6728225072657469';
wwv_flow_imp.g_varchar2_table(5) := '757320506C7567696E3A204F626A65637420646F6573206E6F7420657869737422292C766F69642061282131297D69662875297B76617220633B6966286E756C6C3D3D7429633D22223B656C7365207472797B633D6F28224A534F4E2E737472696E6769';
wwv_flow_imp.g_varchar2_table(6) := '667928222B6E2B222922297D63617463682872297B72657475726E20636F6E736F6C652E6572726F7228225072657469757320506C7567696E3A204A534F4E20737472696E67696679206572726F7220666F72207661726961626C653A20222B6E2C7229';
wwv_flow_imp.g_varchar2_table(7) := '2C766F69642061282131297D617065782E7365727665722E706C7567696E28692E616374696F6E2E616A61784964656E7469666965722C7B705F636C6F625F30313A637D2C7B64617461547970653A226A736F6E222C737563636573733A66756E637469';
wwv_flow_imp.g_varchar2_table(8) := '6F6E2872297B61282131297D2C6572726F723A66756E6374696F6E28722C652C74297B636F6E736F6C652E6572726F7228225072657469757320506C7567696E3A204C6F6164204572726F7220666F72207661726961626C653A20222B6E2C652C74292C';
wwv_flow_imp.g_varchar2_table(9) := '61282130297D7D297D7D7D3B';
end;
/
begin
wwv_flow_imp_shared.create_plugin_file(
 p_id=>wwv_flow_imp.id(133922339450167881259)
,p_plugin_id=>wwv_flow_imp.id(400492468197009688787)
,p_file_name=>'pretiusJsObjectToCollection.min.js'
,p_mime_type=>'text/javascript'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '76617220707265746975734A734F626A656374546F436F6C6C656374696F6E203D202866756E6374696F6E202829207B0D0A0D0A2020202066756E6374696F6E2072656E64657228705468697329207B0D0A2020202020202020766172206461203D2070';
wwv_flow_imp.g_varchar2_table(2) := '546869733B0D0A2020202020202020766172206F626A566172203D2064612E616374696F6E2E61747472696275746530313B0D0A20202020202020207661722069734F626A3B0D0A2020202020202020766172206C73686F775370696E6E6572203D2064';
wwv_flow_imp.g_varchar2_table(3) := '612E616374696F6E2E61747472696275746530343B0D0A0D0A20202020202020202F2F2068747470733A2F2F737461636B6F766572666C6F772E636F6D2F612F31383038323137350D0A202020202020202066756E6374696F6E206576696C28666E2920';
wwv_flow_imp.g_varchar2_table(4) := '7B0D0A20202020202020202020202072657475726E206E65772046756E6374696F6E282772657475726E2027202B20666E2928293B0D0A20202020202020207D0D0A0D0A20202020202020202F2F207370696E6E65720D0A202020202020202076617220';
wwv_flow_imp.g_varchar2_table(5) := '7370696E6E65723B0D0A2020202020202020696620286C73686F775370696E6E6572203D3D2027592729207B0D0A202020202020202020202020747279207B0D0A202020202020202020202020202020207370696E6E6572203D20617065782E7574696C';
wwv_flow_imp.g_varchar2_table(6) := '2E73686F775370696E6E65722864612E74726967676572696E67456C656D656E74293B0D0A2020202020202020202020207D20636174636820286572726F7229207B0D0A202020202020202020202020202020207370696E6E6572203D20617065782E75';
wwv_flow_imp.g_varchar2_table(7) := '74696C2E73686F775370696E6E657228293B0D0A2020202020202020202020207D0D0A20202020202020207D0D0A0D0A202020202020202066756E6374696F6E2066696E616C697A652873686F756C6453746F7029207B0D0A2020202020202020202020';
wwv_flow_imp.g_varchar2_table(8) := '20696620287370696E6E657229207370696E6E65722E72656D6F766528293B0D0A2020202020202020202020206966202864612E616374696F6E2E77616974466F72526573756C7429207B0D0A20202020202020202020202020202020617065782E6461';
wwv_flow_imp.g_varchar2_table(9) := '2E726573756D652864612E726573756D6543616C6C6261636B2C2073686F756C6453746F70203D3D3D2074727565293B0D0A2020202020202020202020207D0D0A20202020202020207D0D0A0D0A2020202020202020766172206F626A56616C75653B0D';
wwv_flow_imp.g_varchar2_table(10) := '0A20202020202020207661722069734F626A203D2066616C73653B0D0A0D0A20202020202020202F2F2054727920746F2061636365737320746865207661726961626C65202D20746869732077696C6C206661696C2069662069742773206E6576657220';
wwv_flow_imp.g_varchar2_table(11) := '6465636C617265640D0A2020202020202020747279207B0D0A2020202020202020202020206F626A56616C7565203D206576696C286F626A566172293B0D0A20202020202020202020202069734F626A203D20747275653B0D0A20202020202020207D20';
wwv_flow_imp.g_varchar2_table(12) := '636174636820286572726F7229207B0D0A202020202020202020202020636F6E736F6C652E6C6F6728275072657469757320506C7567696E3A204F626A65637420646F6573206E6F7420657869737427293B0D0A20202020202020202020202066696E61';
wwv_flow_imp.g_varchar2_table(13) := '6C697A652866616C7365293B0D0A20202020202020202020202072657475726E3B0D0A20202020202020207D0D0A0D0A20202020202020206966202869734F626A29207B0D0A202020202020202020202020766172206F624A546578743B0D0A20202020';
wwv_flow_imp.g_varchar2_table(14) := '20202020202020200D0A2020202020202020202020202F2F2049662076616C7565206973206E756C6C206F7220756E646566696E65642C207061737320656D70747920737472696E670D0A202020202020202020202020696620286F626A56616C756520';
wwv_flow_imp.g_varchar2_table(15) := '3D3D3D206E756C6C207C7C206F626A56616C7565203D3D3D20756E646566696E656429207B0D0A202020202020202020202020202020206F624A54657874203D2027273B0D0A2020202020202020202020207D20656C7365207B0D0A2020202020202020';
wwv_flow_imp.g_varchar2_table(16) := '2020202020202020747279207B0D0A20202020202020202020202020202020202020206F624A54657874203D206576696C28274A534F4E2E737472696E676966792827202B206F626A566172202B20272927293B0D0A2020202020202020202020202020';
wwv_flow_imp.g_varchar2_table(17) := '20207D20636174636820286572726F7229207B0D0A2020202020202020202020202020202020202020636F6E736F6C652E6572726F7228225072657469757320506C7567696E3A204A534F4E20737472696E67696679206572726F7220666F7220766172';
wwv_flow_imp.g_varchar2_table(18) := '6961626C653A2022202B206F626A5661722C206572726F72293B0D0A202020202020202020202020202020202020202066696E616C697A652866616C7365293B0D0A202020202020202020202020202020202020202072657475726E3B0D0A2020202020';
wwv_flow_imp.g_varchar2_table(19) := '20202020202020202020207D0D0A2020202020202020202020207D0D0A0D0A202020202020202020202020617065782E7365727665722E706C7567696E280D0A2020202020202020202020202020202064612E616374696F6E2E616A61784964656E7469';
wwv_flow_imp.g_varchar2_table(20) := '666965722C0D0A202020202020202020202020202020207B0D0A2020202020202020202020202020202020202020705F636C6F625F30313A206F624A546578740D0A202020202020202020202020202020207D2C0D0A2020202020202020202020202020';
wwv_flow_imp.g_varchar2_table(21) := '20207B0D0A202020202020202020202020202020202020202064617461547970653A20226A736F6E222C202F2F20457870656374696E67204A534F4E0D0A2020202020202020202020202020202020202020737563636573733A2066756E6374696F6E20';
wwv_flow_imp.g_varchar2_table(22) := '28704461746129207B0D0A20202020202020202020202020202020202020202020202066696E616C697A652866616C7365293B0D0A20202020202020202020202020202020202020207D2C0D0A2020202020202020202020202020202020202020657272';
wwv_flow_imp.g_varchar2_table(23) := '6F723A2066756E6374696F6E20286A715848522C20746578745374617475732C206572726F725468726F776E29207B0D0A202020202020202020202020202020202020202020202020636F6E736F6C652E6572726F7228225072657469757320506C7567';
wwv_flow_imp.g_varchar2_table(24) := '696E3A204C6F6164204572726F7220666F72207661726961626C653A2022202B206F626A5661722C20746578745374617475732C206572726F725468726F776E293B0D0A2020202020202020202020202020202020202020202020202F2F207061737320';
wwv_flow_imp.g_varchar2_table(25) := '7472756520746F2053746F7020457865637574696F6E206F6E204572726F720D0A20202020202020202020202020202020202020202020202066696E616C697A652874727565293B0D0A20202020202020202020202020202020202020207D0D0A202020';
wwv_flow_imp.g_varchar2_table(26) := '202020202020202020202020207D0D0A202020202020202020202020293B0D0A20202020202020207D0D0A202020207D0D0A0D0A202020202F2F205075626C6963204150490D0A2020202072657475726E207B0D0A202020202020202072656E6465723A';
wwv_flow_imp.g_varchar2_table(27) := '2072656E6465720D0A202020207D3B0D0A0D0A7D2928293B';
end;
/
begin
wwv_flow_imp_shared.create_plugin_file(
 p_id=>wwv_flow_imp.id(400494452925867717185)
,p_plugin_id=>wwv_flow_imp.id(400492468197009688787)
,p_file_name=>'pretiusJsObjectToCollection.js'
,p_mime_type=>'text/javascript'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
