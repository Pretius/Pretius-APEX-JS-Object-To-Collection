create or replace package body pretius_apex_js_object_to_coll
as

    function render
        ( p_dynamic_action in apex_plugin.t_dynamic_action
        , p_plugin         in apex_plugin.t_plugin
        )
    return apex_plugin.t_dynamic_action_render_result
    as
        l_result                    apex_plugin.t_dynamic_action_render_result;
    begin
        -- Debug
        apex_plugin_util.debug_dynamic_action
            ( p_plugin         => p_plugin
            , p_dynamic_action => p_dynamic_action
            );

        
        -- Generate Client-Side JavaScript
        l_result.javascript_function := apex_string.format(q'[
        function() {
            pretiusJsObjectToCollection.render(this)
        }
        ]'
        );

        -- Settings
        l_result.attribute_01 := p_dynamic_action.attribute_01;
        l_result.attribute_02 := p_dynamic_action.attribute_02;
        l_result.attribute_03 := p_dynamic_action.attribute_03;
        l_result.attribute_04 := p_dynamic_action.attribute_04;

        -- Result
        l_result.ajax_identifier := apex_plugin.get_ajax_identifier;  

        return l_result;
    end render;

    function ajax
        ( p_dynamic_action in apex_plugin.t_dynamic_action
        , p_plugin         in apex_plugin.t_plugin
        )
    return apex_plugin.t_dynamic_action_ajax_result
    as
        l_result apex_plugin.t_dynamic_action_ajax_result;

        l_obj                     p_dynamic_action.attribute_01%TYPE DEFAULT p_dynamic_action.attribute_01;
        l_collection_name         p_dynamic_action.attribute_02%TYPE DEFAULT UPPER(p_dynamic_action.attribute_02);
        l_collection_idx          p_dynamic_action.attribute_03%TYPE DEFAULT p_dynamic_action.attribute_03;   
        l_objValue                apex_application.g_clob_01%TYPE DEFAULT apex_application.g_clob_01;  

        l_seq             NUMBER;

    begin
        -- Debug
        apex_plugin_util.debug_dynamic_action
            ( p_plugin         => p_plugin
            , p_dynamic_action => p_dynamic_action
            );

        -- Check if collection exists
        IF NOT APEX_COLLECTION.COLLECTION_EXISTS(l_collection_name) THEN
            APEX_COLLECTION.CREATE_COLLECTION(l_collection_name);
            apex_debug.info('Created new collection %s', l_collection_name);
        END IF;

        BEGIN
            SELECT seq_id 
            INTO l_seq 
            FROM apex_collections 
            WHERE collection_name = l_collection_name 
            AND c001 = l_collection_idx;
            
            -- Collection exists for this index, update member
            APEX_COLLECTION.UPDATE_MEMBER(
                p_collection_name => l_collection_name,
                p_seq => l_seq,
                p_c001 => l_collection_idx,
                p_d001 => CURRENT_TIMESTAMP,
                p_clob001 => l_objValue
            );
            apex_debug.info('Updated collection member %s seq %s', l_collection_name, l_seq);
            
        EXCEPTION
            WHEN NO_DATA_FOUND THEN      
                l_seq := APEX_COLLECTION.ADD_MEMBER(
                    p_collection_name => l_collection_name,
                    p_c001 => l_collection_idx,
                    p_d001 => CURRENT_TIMESTAMP,
                    p_clob001 => l_objValue
                ); 
                apex_debug.info('Added new member to collection %s seq %s', l_collection_name, l_seq);
        END;
        
        -- Return sequence to client
        apex_json.open_object;
        apex_json.write('sequence', l_seq);
        apex_json.close_object;

        return l_result;
    end ajax;

end pretius_apex_js_object_to_coll;