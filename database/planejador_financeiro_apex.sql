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
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.1'
,p_default_workspace_id=>24896485482393309207
,p_default_application_id=>158042
,p_default_id_offset=>25477737718158338396
,p_default_owner=>'WKSP_PROJETOINTEGRADOR'
);
end;
/
 
prompt APPLICATION 158042 - Planejador Financeiro
--
-- Application Export:
--   Application:     158042
--   Name:            Planejador Financeiro
--   Date and Time:   19:40 Sunday November 1, 2026
--   Exported By:     DANYELPINHEIRO@GMAIL.COM
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                     35
--       Items:                   74
--       Validations:              9
--       Processes:               42
--       Regions:                 84
--       Buttons:                 61
--       Dynamic Actions:         26
--     Shared Components:
--       Logic:
--         Items:                  2
--         Computations:           1
--         App Settings:           2
--         Build Options:          9
--       Navigation:
--         Lists:                  8
--         Breadcrumbs:            1
--           Entries:              5
--       Security:
--         Authentication:         1
--         Authorization:          3
--         ACL Roles:              3
--       User Interface:
--         Themes:                 1
--         Templates:
--         LOVs:                  13
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Included
--       Install scripts:          1
--   Version:         26.2.1
--   Instance ID:     63113759365424
--

prompt --application/delete_application
begin
wwv_flow_imp.remove_flow(wwv_flow.g_flow_id);
end;
/
prompt --application/create_application
begin
wwv_imp_workspace.create_flow(
 p_id=>wwv_flow.g_flow_id
,p_owner=>nvl(wwv_flow_application_install.get_schema,'WKSP_PROJETOINTEGRADOR')
,p_name=>nvl(wwv_flow_application_install.get_application_name,'Planejador Financeiro')
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'PLANEJADOR-FINANCEIRO')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'292DA1818D1B5A65740F2152A5880DEED5FDA03127987A592A444E0531329F8A'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'24.2'
,p_flow_language=>'pt-br'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(25633833081397353548)
,p_application_tab_set=>1
,p_logo_type=>'T'
,p_logo_text=>'Planejador Financeiro'
,p_proxy_server=>nvl(wwv_flow_application_install.get_proxy,'')
,p_no_proxy_domains=>nvl(wwv_flow_application_install.get_no_proxy_domains,'')
,p_flow_version=>'Release 1.0'
,p_flow_status=>'AVAILABLE_W_EDIT_LINK'
,p_browser_cache=>'N'
,p_browser_frame=>'D'
,p_runtime_api_usage=>'T'
,p_security_scheme=>wwv_flow_imp.id(25633902757050353581)
,p_rejoin_existing_sessions=>'N'
,p_csv_encoding=>'Y'
,p_substitution_string_01=>'APP_NAME'
,p_substitution_value_01=>'Planejador Financeiro'
,p_last_updated_on=>wwv_flow_imp.dz('20261011161132Z')
,p_last_updated_by=>'DANYELPINHEIRO@GMAIL.COM'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>6
,p_version_scn=>'15844588424644'
,p_print_server_type=>'NATIVE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'Y'
,p_pwa_manifest_display=>'standalone'
,p_pwa_manifest_orientation=>'any'
,p_pwa_is_push_enabled=>'Y'
,p_pwa_push_credential_id=>25636997255288354699
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_auto_dismiss_success_msg=>true
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(25633835346236353549)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2467739217141810545
,p_nav_list_template_options=>'#DEFAULT#:js-defaultCollapsed:js-navCollapsed--hidden:t-TreeNav--styleA'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(25633842742882353554)
,p_nav_bar_list_template_id=>2847543055748234966
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --workspace/credentials/app_218_push_notifications_credentials
begin
wwv_imp_workspace.create_credential(
 p_id=>25636997255288354699
,p_name=>'App 218 Push Notifications Credentials'
,p_static_id=>'App_218_Push_Notifications_Credentials'
,p_authentication_type=>'KEY_PAIR'
,p_prompt_on_install=>false
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(25633826506799353545)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'72401266110'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(25633831190092353548)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'72401266127'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(25633827627066353546)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'72401266117'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(25633828164363353546)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER',
  'show_coordinates', 'N')).to_clob
,p_version_scn=>'72401266118'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(25633830509060353547)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'72401266125'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(25633830162479353547)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'72401266122'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(25633831646867353548)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'72401266128'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(25633832126311353548)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'72401266129'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(25633829682593353547)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'72401266122'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(25633825631440353545)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'72401266108'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(25633829357594353547)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG',
  'auto_ir_reset_button', 'N')).to_clob
,p_version_scn=>'72401266122'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(25633828451685353547)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'72401266121'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(25633829052855353547)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'72401266122'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(25633828786266353547)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'72401266121'
);
end;
/
prompt --application/shared_components/navigation/lists/access_control
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(25636703752809354476)
,p_name=>'Access Control'
,p_static_id=>'access-control'
,p_required_patch=>wwv_flow_imp.id(25633896565646353579)
,p_version_scn=>'72401278653'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636704599471354477)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Access Control'
,p_static_id=>'access-control'
,p_list_item_link_target=>'f?p=&APP_ID.:10040:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-key'
,p_list_text_01=>'Change access control settings and disable access control'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636704119185354476)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Users'
,p_static_id=>'users'
,p_list_item_link_target=>'f?p=&APP_ID.:10041:&APP_SESSION.::&DEBUG.:RP::'
,p_list_item_icon=>'fa-users'
,p_list_text_01=>'Set level of access for authenticated users of this application'
,p_list_item_current_type=>'TARGET_PAGE'
);
end;
/
prompt --application/shared_components/navigation/lists/activity_reports
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(25636701061149354474)
,p_name=>'Activity Reports'
,p_static_id=>'activity-reports'
,p_required_patch=>wwv_flow_imp.id(25633896672845353579)
,p_version_scn=>'72401278645'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636702308393354474)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Application Error Log'
,p_static_id=>'application-error-log'
,p_list_item_link_target=>'f?p=&APP_ID.:10032:&APP_SESSION.::&DEBUG.:10032::'
,p_list_item_icon=>'fa-exclamation'
,p_list_text_01=>'Report of errors logged by this application'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636703511300354475)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Automations Log'
,p_static_id=>'automations-log'
,p_list_item_link_target=>'f?p=&APP_ID.:10035:&APP_SESSION.::&DEBUG.:RR,10035::'
,p_list_item_icon=>'fa-gears'
,p_list_item_disp_cond_type=>'EXISTS'
,p_list_item_disp_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'from apex_appl_automations a, apex_automation_log l',
'where a.automation_id = l.automation_id',
'and l.application_id = :APP_ID'))
,p_list_text_01=>'Report of automation executions and messages logged by this application'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636701437016354474)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Dashboard'
,p_static_id=>'dashboard'
,p_list_item_link_target=>'f?p=&APP_ID.:10030:&APP_SESSION.::&DEBUG.:10030::'
,p_list_item_icon=>'fa-area-chart'
,p_list_text_01=>'View application activity metrics'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636702651973354474)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Page Performance'
,p_static_id=>'page-performance'
,p_list_item_link_target=>'f?p=&APP_ID.:10033:&APP_SESSION.::&DEBUG.:10033::'
,p_list_item_icon=>'fa-file-chart'
,p_list_text_01=>'Report of activity and performance by application page'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636703095230354475)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Page Views'
,p_static_id=>'page-views'
,p_list_item_link_target=>'f?p=&APP_ID.:10034:&APP_SESSION.::&DEBUG.:RR,10034::'
,p_list_item_icon=>'fa-file-search'
,p_list_text_01=>'Report of each page view by user including date of access and elapsed time'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636701852629354474)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Top Users'
,p_static_id=>'top-users'
,p_list_item_link_target=>'f?p=&APP_ID.:10031:&APP_SESSION.::&DEBUG.:10031::'
,p_list_item_icon=>'fa-user-chart'
,p_list_text_01=>'Report of page views aggregated by user'
,p_list_item_current_type=>'TARGET_PAGE'
);
end;
/
prompt --application/shared_components/navigation/lists/application_configuration
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(25636692105753354466)
,p_name=>'Application Configuration'
,p_static_id=>'application-configuration'
,p_required_patch=>wwv_flow_imp.id(25633896944311353579)
,p_version_scn=>'72401278591'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636692477662354466)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Configuration Options'
,p_static_id=>'configuration-options'
,p_list_item_link_target=>'f?p=&APP_ID.:10010:&APP_SESSION.::&DEBUG.:10010::'
,p_list_item_icon=>'fa-sliders'
,p_list_text_01=>'Enable or disable application features'
,p_required_patch=>wwv_flow_imp.id(25633896944311353579)
,p_list_item_current_type=>'TARGET_PAGE'
);
end;
/
prompt --application/shared_components/navigation/lists/feedback
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(25636704857745354477)
,p_name=>'Feedback'
,p_static_id=>'feedback'
,p_required_patch=>wwv_flow_imp.id(25633896743458353579)
,p_version_scn=>'72401278654'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636705222794354477)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'User Feedback'
,p_static_id=>'user-feedback'
,p_list_item_link_target=>'f?p=&APP_ID.:10053:&APP_SESSION.::&DEBUG.:10053::'
,p_list_item_icon=>'fa-comment-o'
,p_list_text_01=>'Report of all feedback submitted by application users'
,p_list_item_current_type=>'TARGET_PAGE'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(25633842742882353554)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'72449682130'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636674868417354454)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'About'
,p_static_id=>'about'
,p_list_item_icon=>'fa-question-circle-o'
,p_list_text_02=>'icon-only'
,p_required_patch=>wwv_flow_imp.id(25633897404501353579)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636681783017354459)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'About Page'
,p_static_id=>'about-page'
,p_list_item_link_target=>'f?p=&APP_ID.:10060:&APP_SESSION.::&DEBUG.:10060::'
,p_list_item_icon=>'fa-info-circle-o'
,p_parent_list_item_id=>wwv_flow_imp.id(25636674868417354454)
,p_required_patch=>wwv_flow_imp.id(25633897404501353579)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25666880908514996787)
,p_list_item_display_sequence=>1
,p_list_item_link_text=>'&AI_DATA_COMPETENCIA.'
,p_static_id=>'ai-data-competencia'
,p_list_item_link_target=>'f?p=&APP_ID.:9:&SESSION.::&DEBUG.::::'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636682365309354459)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636674464479354454)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Feedback'
,p_static_id=>'feedback'
,p_list_item_link_target=>'f?p=&APP_ID.:10050:&APP_SESSION.::&DEBUG.:RP,10050:P10050_PAGE_ID:&APP_PAGE_ID.'
,p_list_item_icon=>'fa-comment-o'
,p_list_item_disp_cond_type=>'EXPRESSION'
,p_list_item_disp_condition=>'apex_util.feedback_enabled'
,p_list_item_disp_condition2=>'PLSQL'
,p_list_text_02=>'icon-only'
,p_required_patch=>wwv_flow_imp.id(25633896743458353579)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636673690240354454)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Install App'
,p_static_id=>'install-app'
,p_list_item_link_target=>'#action$a-pwa-install'
,p_list_item_icon=>'fa-cloud-download'
,p_list_text_02=>'a-pwaInstall'
,p_list_item_current_type=>'NEVER'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636676299752354455)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_parent_list_item_id=>wwv_flow_imp.id(25636674868417354454)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636683308489354459)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>'---'
,p_static_id=>'list_item-2'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(25636682365309354459)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636675519862354455)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Page Help'
,p_static_id=>'page-help'
,p_list_item_link_target=>'f?p=&APP_ID.:10061:&APP_SESSION.::&DEBUG.::P10061_PAGE_ID:&APP_PAGE_ID.'
,p_list_item_icon=>'fa-question-circle-o'
,p_parent_list_item_id=>wwv_flow_imp.id(25636674868417354454)
,p_list_text_02=>'icon-only'
,p_required_patch=>wwv_flow_imp.id(25633897404501353579)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636996852160354699)
,p_list_item_display_sequence=>1
,p_list_item_link_text=>'Settings'
,p_static_id=>'settings'
,p_list_item_link_target=>'f?p=&APP_ID.:20000:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-gear'
,p_parent_list_item_id=>wwv_flow_imp.id(25636682365309354459)
,p_required_patch=>wwv_flow_imp.id(25636984835885354695)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636683817118354460)
,p_list_item_display_sequence=>90
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(25636682365309354459)
,p_list_item_current_type=>'TARGET_PAGE'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(25633835346236353549)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'72411076622'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636688900874354464)
,p_list_item_display_sequence=>10020
,p_list_item_link_text=>'Administration'
,p_static_id=>'administration'
,p_list_item_link_target=>'f?p=&APP_ID.:10000:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-user-wrench'
,p_security_scheme=>wwv_flow_imp.id(25633902757050353581)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25649084422727436397)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Cadastros'
,p_static_id=>'cadastros'
,p_list_item_icon=>'fa-clipboard-plus'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25638225345659580912)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Categorias'
,p_static_id=>'categorias'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-flag-swallowtail-o'
,p_parent_list_item_id=>wwv_flow_imp.id(25649084422727436397)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'2,3'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25649225271223533471)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>unistr('Compet\00EAncia')
,p_static_id=>unistr('compet\00EAncia')
,p_list_item_link_target=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-calendar-month'
,p_parent_list_item_id=>wwv_flow_imp.id(25649084422727436397)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'6,7'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25633930857162353591)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25648840304393420174)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Tipos de Pagamento'
,p_static_id=>'tipos-de-pagamento'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-credit-card'
,p_parent_list_item_id=>wwv_flow_imp.id(25649084422727436397)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'4,5'
);
end;
/
prompt --application/shared_components/navigation/lists/user_interface
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(25636692721454354466)
,p_name=>'User Interface'
,p_static_id=>'user-interface'
,p_required_patch=>wwv_flow_imp.id(25633897486495353579)
,p_version_scn=>'72401278636'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636700766060354473)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Theme Style Selection'
,p_static_id=>'theme-style-selection'
,p_list_item_link_target=>'f?p=&APP_ID.:10020:&APP_SESSION.::&DEBUG.:10020::'
,p_list_item_icon=>'fa-paint-brush'
,p_list_text_01=>'Set the default application look and feel'
,p_required_patch=>wwv_flow_imp.id(25633897486495353579)
,p_list_item_current_type=>'TARGET_PAGE'
);
end;
/
prompt --application/shared_components/navigation/lists/user_settings
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(25636990741490354697)
,p_name=>'User Settings'
,p_static_id=>'user-settings'
,p_required_patch=>wwv_flow_imp.id(25636984835885354695)
,p_version_scn=>'72401280288'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(25636991365926354698)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Push Notifications'
,p_static_id=>'push-notifications'
,p_list_item_link_target=>'f?p=&APP_ID.:20010:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-bell-o'
,p_list_text_01=>'Configure whether you want to receive push notifications on this device.'
,p_list_text_02=>'<span class="a-pwaPush--state"></span>'
,p_required_patch=>wwv_flow_imp.id(25636984537142354695)
,p_list_item_current_type=>'TARGET_PAGE'
);
end;
/
prompt --application/shared_components/navigation/listentry
begin
null;
end;
/
prompt --application/shared_components/files/icons_app_icon_144_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B8000000017352474200AECE1CE9000013CE49444154785EED9D79705C457EC7BFFDE6D0313AADC33A6C236164C997241FB231B6B1461A194C81B531AC9764D95A364B0A';
wwv_flow_imp.g_varchar2_table(2) := '92DA5AA80A95ECA62A5936FC914DA84D20A15892DDAD8565976058C81A0336D631B22D01B66CCB1A494832085BA72DEB9CD135E7EBA49F2422846D69FABDD10C4CBF2AD75459EFD7FDEB6F7F5EBF3E7EDD8F405C4201150A1015B6C25428000190804095';
wwv_flow_imp.g_varchar2_table(3) := '02022055F20963019060409502022055F20963019060409502022055F20963019060409502022055F20963019060409502022055F20963019060409502022055F209E3900428F7F0E1585D5C9C4932CA26EA2231061D35792935492091E1506532A8534F';
wwv_flow_imp.g_varchar2_table(4) := 'C884C7472648041D97DDD284CFE198682F2F1F0BB5F20717204AC9C69AE3B904BAEDA0643B08DD06201F8021D4840A117F3C006C20380D8A3314BED34DC57BDB41080D967F4B0AD0A693EFA5F8BC913B20C9DB41C1602902101FACC27F4DF2B503A807E8';
wwv_flow_imp.g_varchar2_table(5) := '6910E9B4CFE9A96BB9FBEEE1A52ADBD201C45A1B6BE57E49227F4329EE58AA0286573EB48E80FCACB1B8F4DDA56A95020ED096B3670DEEF1918709C893A058135E151AB4D2B60378C6109BF0DB735BB7B2D75EC0AE80025450559549257A18C096809540';
wwv_flow_imp.g_varchar2_table(6) := '247C3305CEEA74EE7B1AEEBC67205032050CA04D9595EB7C3A1C07901928E745BA8B52A08350A9BCB1A4A4655177FB795340002AB056ECA220EF880EB29FB511B8DBED94CAE54D257B4F689D85E600292D8F1EF5A088D6DA59919E0A050826892C6DD3BA';
wwv_flow_imp.g_varchar2_table(7) := '25D214A02D478E44BB63A3EA09C53A154515A68153A0C5303EB5EDDC7DF74D6A9585A600E55B2B5F02F05DAD9C13E9044481976D66CBC35AA5AC19401BAD550F13D0DF68E5984827700A5090EF35994BD9C3AEFAD204A01D1F7C1035E19AEC0590A8DA23';
wwv_flow_imp.g_varchar2_table(8) := '9140E0152018368C4DADD4E255A6094005D6AAC728E82F025F729183560A1090BF6C3497BEA8363DF500514AF26BAA5A01E4AA7546D82FA902ADB6E2D2F56A973C5403946FADBC1BC0D1252DBAC84C2B05F6D9CC96636A12D30220E6C05D6A9C10B64153';
wwv_flow_imp.g_varchar2_table(9) := 'E07D9BD9C21A00EE4B154059566B641CF54D8040E2F64018064F010AD914191DF3E11D774CF13AA10AA0426B45B10C62E5CD5CD8055F0109D47CC15C56C3EB892A800AAC153FA220FFC49BB9B00BBE0204F4C78DE6B29FF17AA20AA07C6BE51F0194F366';
wwv_flow_imp.g_varchar2_table(10) := '2EEC424281C336B3E51BBC9EF003343D7C67712649BC990BBB9050A0DF66B6A4F17AC20DD03AAB354D0FDF15DE8C855DE828E0F621B9CD6219E2F1881BA082EAEAF594C8CD3C990A9BD052805069036F980737408535954532C599D0924278C3A38044B0';
wwv_flow_imp.g_varchar2_table(11) := 'ED42B1A59EC7961BA08DD5C7F71022710FFF789C153681518052B998375A911B20B1841198CA0C4AAA54B2D84A4AAA78F2E606A8A0BAE20025E44D9E4C854DC829C0BD26C60DD0466BE5B709F0BB90934238E4B70284D2FB1B4BCADEF2DB10E03F68FCEB';
wwv_flow_imp.g_varchar2_table(12) := '1681284F4E82FA7CA05EEFE7BFF0F9A635D5E940F47A90D95FBD1E5254148FDE21694381879ACC96DFF338C7DD0215582B1FA2C02B3C9986840DA5F04D4CC03736AEFC429E8165B1CE493AE8624CD0C5C440673201845BCAC5E618B0FB04407E482B4F4D';
wwv_flow_imp.g_varchar2_table(13) := 'C13B3202DFC4244065C532DE64C2AAA42424C5C422393A0ACB22A395DFE76B4F214AAFC7E103DFC4E589715C1E73E092DD8E8EA121D47777C33E35B3B981480A4CFA8484AF64CB24005A0440D4ED86FBDA00E4C909E5EECC65CBB0363D1D792929488B36';
wwv_flow_imp.g_varchar2_table(14) := '5D37857FA9B12A009D7AF0DB5FFABB4C291A464650D9DD89A3EDEDE81B1D997EDB994CD02727438A88588457A1718B00E826F5C0FA349E8141F8C61CCA5DBBF372B163C52AC4198D0BD6DE3F5BAD8832E8517B1D80E61BB73A1CF8AFA646BCDB323D39AF';
wwv_flow_imp.g_varchar2_table(15) := '8B8D83212559E93B85FA2500BA410DF9C6C6E0BE7A15A0141B56AEC45DB9B948342EBE65B8590B7423286CA3A3F8C7DA53B0F5F528FD22637ABAD24F0AE54B0034BF7628555A1DEFE80832129761FFC68D58C151893C00CDBA72FC4A1F9EA9AB43E7F020';
wwv_flow_imp.g_varchar2_table(16) := 'F4898930A4A4842C4302A03955C386E2EEBE3EB0CE72D1EAD528CFCDE3AE383500B14CDDB28CC74FD6A0EA623BA4E86818333240A4D08BFE1500CD20C23ACAAE9E5E50AF0725EBD6A3242B8B1B1E66A816209606EB6C3F75B61EAF359C03311811919901';
wwv_flow_imp.g_varchar2_table(17) := 'B288FE972AC7FD34160001CAE49FABB313F07AF18D2D5BB165F9723F65FCF2ED5A00349BEABFB734E3F9BA53207A03226E59A54C4A86CA250002E0EAEA86EC9CC2FE4D9BB12D3D5D93BA61A3B068C3F587F13C193CDB6CC30B1FD4297345112B57F22411';
wwv_flow_imp.g_varchar2_table(18) := '109BB007C87DE50AD8886B7376360EACD5EE64192D5B2056F3EC2CDEC7AC55B07E7211BAB83818D3B82349350529AC0162B3CA9E8101AC4C4EC15F141541D27049416B8058AD4FFA7C38F8CEDBB8D87F1586D45465F63AD857D802443D1E382F5F86C968';
wwv_flow_imp.g_varchar2_table(19) := 'C4E3C5C588D6693B69170880182C579D4EECFFC3218C4E4D21322B0BC410DC73D5C31620776FAFB210FA67DBB7635D52B2E60F72A000628EBED7DB8327DE3D025D6CAC32D918CC2B2C01929D4EB8BABA909698801FECD81910FD03091073F8C03B6FA3B9';
wwv_flow_imp.g_varchar2_table(20) := 'AF1711B7DC12D4B5B3B004C8D5D905D9E5C4C33B77E2B678EDFA112ED9876B131318989CC43B8D361824094F5BCAB0392919191AC700358C0CE35B6F1C0AFAA82CEC0052D6B8AE5C41566A2A1ED9CA3EB7A1FEEA1E73E0D4A54B68EDE951464BD7BB5262';
wwv_flow_imp.g_varchar2_table(21) := 'E3B07DD52A94E7ACC19E54F5F34C2C8F1F9CACC1F1B65665963A586B66610790ABBB5B59AA78ECCE3D5C6B5C73E118F778F086CD868EFEABCA7FB359625D74B4F2AB746E299D8E5274BBE163518B6EB772DF9FE417E01F8AB6C1A4B2E3DEEAB0A3FCB557';
wwv_flow_imp.g_varchar2_table(22) := '95A58E88152BD43F091C298415406CC6D9D9D181D48404FCF00E757D9F0EBB1DAFD5D763CAED522A902D782E14C723BB5CF05CBBA6009C16178F67CAF662BBCA0E7CC9EB87D0631F41E4EAD541592B0B2B807C0E8712A2B167ED3A946567733C6FD32697';
wwv_flow_imp.g_varchar2_table(23) := '1D76FCBAB616944830A4A6401FEFDF57A7BC763B3CD70640A88CDFDD7F104549FC4704FC6B930D2F7E58371DFA111BCB5D265EC3B00288ADB4FBC6C7F1E8EEDD58191BC7A5D994D78B7F3B7902934EA7AA11106B8DD8FA5B6A5C3C8E3D7010319CC163CD';
wwv_flow_imp.g_varchar2_table(24) := '763B0E1C7A356843FAB00268EA934F116D34E0EF4A2D5CF030A3DF5FB880D6BE5E4D9EF8D916B17C433E9E51F14A555E630E3BA26E5BCD5D2E5EC3B00168F68957B3E635303585E7ACD5CA88878D7CB4B8662734FFE3DEFDB82B83EFE3447FFD412D8E34';
wwv_flow_imp.g_varchar2_table(25) := '37A96A1179CB123600B157177B85DD575888ED9C15F55A53139ABBBB10999DADD912021B99B125950D199978EBDEFD5CF5F86C4B135EA8AB8571C50A6514B89457D800E41D651DD77EEEA50B2F95F1D3A3474102104EC1C249E072A2F99147A1E758D07D';
wwv_flow_imp.g_varchar2_table(26) := 'B3F3327EFCFE5118962FF7BB43AF16B6B001C8333808EFF0307707BAD331865FD69E84213919FA65CBD4EAFE057BCFD030BC438378E3E0832848F0FF8B0FA78706F19D37DF803E29090615233A9E42850D40EE2B5795ED394F9696212162E16D39F3C5AC';
wwv_flow_imp.g_varchar2_table(27) := 'EDEEC2B1A6264D3ACFF3D39E9D1DFFFBD2327C67F56D7ED763DFD4148A5F7929287142610390ABA7076C0FFBD3FBEE01E1784D1CEBF804B5ED17956840ADF7B633BF987F6AAF60CC48871D404FEDBB87AB9F5179E933D4B4B60A80E6511E3600CDBEC27E';
wwv_flow_imp.g_varchar2_table(28) := '54B617311C4158359D5DA86C09EC2B6C6B6E1EF23802FA27DD6EBCF5D187CA8E5663FAD286BA860D402C749585B03E6E2E410A4768C5C7838378F5CCE9807454673BF8F76C2DC2328E61F8C0F838DE3F7F2E289B10C306A0D9F867DE650C8F4CF1F4F163';
wwv_flow_imp.g_varchar2_table(29) := '80310211ABB4DD15C1E29388C7830777EEE23AE9A5737818A79A9B94055DB6937529AFB0016876A4F3C0D62214A6A67269FCD2F9F3F8F4EA95804C24A62725A374FD7A2EBF5AFAFAD0F0E9270119212EE450D800343BD2B93D2707F7E6AC594897EBFEBD';
wwv_flow_imp.g_varchar2_table(30) := '677C0C2F9E3C1990A50CCBA6CD48E35C4D3F73E9122E767705A483BF905061031095652516282321117FB563C742BADCF0EFAFDA6CF8B8A75B93A77DB655CC4ECFC0CE9C1C6E9FDEBB7001C3638EA0C404850D40AC7694BDEF9313F8C9BE7DD013BE830A';
wwv_flow_imp.g_varchar2_table(31) := 'C6BD1EBC585BA76CAB617DA18582C86E44C56C607F84D188FD45DB10C1B95D998597BCF9419D72389531936F31969BDCE90D8FE17346A2DAF5B059A1475C2EBC70EA1458E5B1030FFC9D58545EA77D5794B31553121261D9B0013ACE9337DAFAFB71B6BD';
wwv_flow_imp.g_varchar2_table(32) := '2D28EB604C8FB00288C5273B3FFB0C39E919F8EEA64D6A1E3CF48E8FE39533A731EE742A231FB64B74A14D7E6C33A3776454397B28D26054B6155DBE760D6949292859B7966B676C454B33FA8786A65F5F9CAD981A21C20A20E535D6D50DEA9CC2936565';
wwv_flow_imp.g_varchar2_table(33) := '8837F8BF2636576CD602FDA1B909ED7D7DCA7FB3968885B7CE3F9A4EF678C082C7582C34BB6E4B4BC3031BF311A9D7E195F30D4A507E66720AF6ACF50F2287D389B7CF9C0EEAD69EB00368B6E3BAEDB6D5D8BF86FF00A9B920B50E0FA1B1B717CDDDDD37';
wwv_flow_imp.g_varchar2_table(34) := '7D98D76664A270C50AAC4FFEFF9DB02C4C8417A25317DBD179F5AA261D7ADE5628EC00525AA1998D854F9494203952BB43BFD9C6C24BA3765C1B1F873C730CB04424A4C498901D1F8FC81B6CE3F1C8327EDB701E97FAFB17DD12D9A7A670A4FE0CA48848';
wwv_flow_imp.g_varchar2_table(35) := 'E5CCA0605D610910DBA3E5EEE9415E66261E2A280C96F65FC89741F4F2F9734A9F283369E67526DDF800F2936D6DE8BAD61F9428C4B98E872540D343FAE9F08EEFEFDA85EC38FFB6E5048A38B65CF2F2F9B30A442B972FC7EE35B9D7ED588FFCDF198EEF';
wwv_flow_imp.g_varchar2_table(36) := 'B2D627881B0A6735085B806683EC63A3A2F1C3DDBB9543C143E19ADB122910E5E4429AD312796519471B1A609F180F4A10FD7C8DC216202684676808DEA121DCBA3C0D7FBE654B28F0A3F8C020FACDD97A740D0E4EB74473203AD1DE86EEFEFE804405F0';
wwv_flow_imp.g_varchar2_table(37) := '0810D60031C166371B5AD66F40F12DB7F06818109BF910DDB9260F4D7D3DB07574046D13E1F50A1AF600B1031094B9219753B3135AB5228A9D15FDD24C4B9492B80C0323C3D3A32E164EC21196AB955FA2133D4F493643CD0E9C62BFF7156EC2768D360D';
wwv_flow_imp.g_varchar2_table(38) := '6A51616C6AE017751F6270CC3E7DCCEFAA9521F50D0DD102CDD432EB54BB7BFB9483C6F7E5176067908E4B990F9DB5F332AA5A5A1468D8112EE2A07100A1FAC1B9B99F3A28CCCAC67D797988E05CE454DBFAB021FDEBB646651FBE141905233BA53E086B';
wwv_flow_imp.g_varchar2_table(39) := '5D0B9543B4405F1A9752B8FBFB95B5ABF8E8683CB069B3328BBC94D7A7F651FCCF854665A8AE9C09CD02ED43A4CF2386F18B244109FD18B8A69C32B67EC54A587272B882F117999D72DB98C78D77DBDAA6D7D4088121859D05BDB4F0FAE32FBB57B44037';
wwv_flow_imp.g_varchar2_table(40) := '518C1D7CC0764CB08319D8B5292B1B7B6EBD15C99191FEEA7CD3FB47DD2ED4F7F4E2A38E0EB83C6E2564966DA10EB5FE8E18C67356BB7234DDC0E0E79FBC4C4B48C486CC4C6C484D4532C71621E6864B96D169B7E34C6727DAFA7A15CFA46893F2A542DE';
wwv_flow_imp.g_varchar2_table(41) := '2847CEE2A932132D901FF2B1B533EFE8E8173EBACB82C2F2D233901819859808234C0623628D46C41B8D70FABC70B8DC7078DC1873BA30EA74A2DF6147DFC80886675A35888FEEFA510333B786EA286CD125D1E2B3DF261374B1E2B3DF8BD67CEE8D5F79';
wwv_flow_imp.g_varchar2_table(42) := '80E6959AB54C6C0A4039D277E617BE996FC9EB744AA82BFBDA209BCB61FFFC8DA1E61279898C82F30AABAE384009797389CA28B209A00284D2FB1B4BCADEE2C9E2C6D14E0BA4966FADBC1BC0519E4C854DC829B0CF66B61CE3F18A1BA08DD5C7F71022D5';
wwv_flow_imp.g_varchar2_table(43) := 'F0642A6C424B014AE5E2A692BD2778BCE206A8B0A6B248A638C393A9B0092D0524826D178A2DF53C5E710354505DBD9E12B999275361135A0A102A6D682C2969E1F18A1BA08D9595B7121D3A78321536A1A500F5617593C5F2198F57DC00ADB35AD3F4F0';
wwv_flow_imp.g_varchar2_table(44) := '5DE1C954D88496025EE8D23F369BA73F57E4E7C50DD096B3670D9EB15107006D1795FC2C80B85DB5024E436C42DCB9AD5B3D3C297103C432CBB756D500740F4FC6C226541420276CE6D2625E6F540254F114407EC29BB9B00B0505E84F6DE6B2A7783D51';
wwv_flow_imp.g_varchar2_table(45) := '0550A1B5A25806B1F2662EEC82AF80046ABE602EE39ECF53055096D51A1907DF88E807051F044E0F9C0EE8122F9BCD4E4E7BA80268BA1F54F91A806FF13A20EC82AAC0219BD9F2A01A0F3400A8E276807CA8C609611B2C05E80E9BB9EC2335B9AB0668BA';
wwv_flow_imp.g_varchar2_table(46) := '15AAF80820DBD538226C975A017ADA662EBB5D6DAE1A0154C99AC1FF56EB8CB05F5205FED466B6B0EE87AA4B13808AAD56FD307C970004E7C3E7AA24084BE3DE65D065D598CD5EB5A5D70420E6C4C6EA8A7242C81FD53A24EC97400142F6DB8A4B8F6891';
wwv_flow_imp.g_varchar2_table(47) := '936600CD8CC89E05F0B8168E893402A6C07336B3E509AD52D71420B63EE61E1BAD234091560E8A74B453800235C6D884BDBCEB5ED7F3445380580685566B960C5F038004ED8A2E52D240817ED98782668BA55F83B43E4F42738058CA05272A365199B020';
wwv_flow_imp.g_varchar2_table(48) := 'ED2C2D9D1569712BD0E9A352794B494923770A37300C08402CAFBCCACA24A30E6C9868D1DA69919E1F0A1054BBBD38D866B10CF961B5E85B030610F3E09BAFBFAE6B4F497C1E208F2DDA2371A3960AFC3C7760F86FDF38787066839B96494FA715508066';
wwv_flow_imp.g_varchar2_table(49) := 'DD2DB0563D46097D0E14EABE4BA07DF9BFAE294E11E07B8D66CBA1401770490052FA4555559920F4FB94E01100DA7E6F32D02A7D75D2EF01C8AF888C5F3596964E9FF610E06BC9009A2D077BAD5D4C4DDA4F297D14C0DEA56A0503AC63309367AFA7F724';
wwv_flow_imp.g_varchar2_table(50) := '4AFF336770E458205F57D72BE4920334D7892D1515F16E492A201265DF6D62FF3603580B20344E0C0F2616D7CF9B2D3DB482A001943450EA6B701BA3CFB7EFDA35162C57830AD08D0A9D7BF870AC2E2ECE24196513759118838E9ABC949A2490B008E097';
wwv_flow_imp.g_varchar2_table(51) := '419D7A42263C3E324122E8B8EC96267C0EC7447B7979D040B9515D852440C17A9A44BEFE2B2000F25F33613147010190C0419502022055F20963019060409502022055F20963019060409502022055F20963019060409502022055F20963019060409502';
wwv_flow_imp.g_varchar2_table(52) := '022055F20963019060409502022055F209E3FF050B05AC09F6BB84590000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(25633858162951353562)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C07000000017352474200AECE1CE9000018BE49444154785EED5D696C5CD775FE669FE14E8AA4C49D1449C9926246922551BBE455B2B3D9590CC7299238CE52D84E83A601';
wwv_flow_imp.g_varchar2_table(2) := 'D2A629D0A641EB14698AA040E21F719AC548D22A8A12474EE24DF2A28DDA6C519B2D9112F75DDC399C8533539C37338F8F14A5C721E7BD99B9EF5C802028DD77EF3BDF39DFBBDB39E79AEA0EBF16021746C0A00898980006D53C8B2D21C0046043303402';
wwv_flow_imp.g_varchar2_table(3) := '4C0043AB9F856702B00D181A012680A1D5CFC23301D8060C8D0013C0D0EA67E199006C03864680096068F5B3F04C00B6014323C00430B4FA59782600DB80A1116002185AFD2C3C13806DC0D00830010CAD7E169E09C036606804980086563F0BCF04601B';
wwv_flow_imp.g_varchar2_table(4) := '3034024C0043AB9F856702B00D181A012680A1D5CFC23301D8060C8D0013C0D0EA67E199006C03864680096068F5B3F04C00B6014323C00430B4FA59782600DB80A1116002185AFD2C3C13806DC0D00830010CAD7E169E09C036606804980086563F0BCF';
wwv_flow_imp.g_varchar2_table(5) := '04601B3034024C0043AB9F856702B00D181A012680A1D5CFC23301D8060C8D0013C0D0EA67E199006C03864680096068F5B3F04C00B6014323C00430B4FA59782600DB80A1116002185AFD2C3C13806DC0D00830010CAD7E169E09A0A10D84FC7E04BD5E';
wwv_flow_imp.g_varchar2_table(6) := '847C3E047D3ED0DFA160100804815010A14040EADD64B10026336031C36436C364B3C16CB7C3E470847FDB6C1ABEA5B19B6602C449FF64CCC1C949043D9EF0CFA44732F2B81493196697136667E4C7E50A9386CBA21160022C06C2500881B1314C8D8C48';
wwv_flow_imp.g_varchar2_table(7) := 'C6AF6731BB5CB06667C3929909984C7A762D545F4C8005A893A63553C3C3088C8EDDF22BEFB4D991939E8EDCB434E4A4BB90ED0CFFE4381DC8763871BAAB0B872E5D947AFFEAF61DF8E4F21A744FBAD1E59E40D7D8383AC7C7D0353A86CE9161B40F0DC1';
wwv_flow_imp.g_varchar2_table(8) := '3BE59FFB4D4D6658B23261CDC981D9E1588034C67E84091083FE836E37FC834308BA27E67C2ACB9586F59515585B548C7CA7F3B62DBFD1DA82D72E8609F0B51D3BF1F4AA35B7ADDF383C8C97AE5FC3C1F72EA37F6C74CEBA96F47458F3F240A30397F921';
wwv_flow_imp.g_varchar2_table(9) := 'C00498074E81F1714C91E17B6E9EE6D8AD56DC595686752525A8CCCA9E476BE12AB11220DA703014C2D9A1411CBC7E0D7F79EF3206276E26A3343DCACB031182CBED116002DC061F9AEAF87BFB6E327C9A71D72C2BC2BAF232ACCA5B029BD91CB39D2D94';
wwv_flow_imp.g_varchar2_table(10) := '00B33B3A3ED08F179B9BB0FFDCBB37BD0311C1BE74294C767BCCEF679407980073693A1482BF7F005323C3402834A3C6AAE212EC59B912F98B9C66C48B00D197EBF678F05FEF9CC11FCE3762C61B9B4CB0E6E6C2B664092F96E7D03513601628F4D5F775';
wwv_flow_imp.g_varchar2_table(11) := '7621346BD15990958D87EBEA50919515978F63BC09107DA9A6F131FCCBF1A368B87E7DC67B9A6C76D88B8B78A13C4B7B4C000520538383F0DFB831E3AB9FE94AC303AB5763DDD2A57131FC68235A1120DAFE5B7DBD78F6D85134F5F54EBFB7C9045B4181';
wwv_flow_imp.g_varchar2_table(12) := 'B463C4258C001300904E647DDDDDA05D9E68B15AACD875C71DD85E560E9B39FEFBEC5A1380E4A005F381B656FCE0D811F48F8DC9B299D3D2A5D1804E9D8D5E0C4F007253F0767420343525DB426E7A06BEB079337235DC57D783005181C6A7A6F0F4E1D7';
wwv_flow_imp.g_varchar2_table(13) := '71FCFA35594693D506476989E117C88626007DF1BD9D5D330EB3AA962EC567D6AE83536357033D09101D0DBED57002BF6B54EC16992D70D0BA202DCDB00381610910181D85AFB777C67C7FDB8A15D85B5D03930EAE057A13206AE1CF5F7D1FFF71F8D0F4';
wwv_flow_imp.g_varchar2_table(14) := '4E91C904FBB26561970A03164312807C77FC64FC91623699F0C8FABBE2BED0BD9D3D258A00F44E6FF6F6E099832FC21BF146A57F934810A71DAE54E291E10810989880AFB353D691CBEEC0E736D7A33443DF2F60220940C25F1A1DC1975EFAE3F4E29846';
wwv_flow_imp.g_varchar2_table(15) := '829212580C361D321401C863D3DBDE2E1B7F7E66363E5FBF113976FD9DC8124D0002A16B72129F38F05BDC181F8FEC099AE1282B95DCAE8D520C43003AE0F2B67700C170108AD3EEC0333B762047C39D9E649D0229DFEBC2C8301EDBBF0FBEE82E98D902';
wwv_flow_imp.g_varchar2_table(16) := '6779996176870C41008AC2F2B6B4CAA7BBB4ABFF856DDB51953D7FE7B5787F1193610488CAF4725727BE7AF0C5E92D529B1DCECA0A43B84E18820074C845812BD1B2E7CE3AEC282B8BB74DC7D45E3211805EFC07E71BF1DCF1A3B20CB420A685B1E84578';
wwv_flow_imp.g_varchar2_table(17) := '0248DB9D3D3DB21E579796E1F1BABA84EB35D908400E745F3AF41ADE6ABA2A63632F2A127E7B546802908B83E77A8B3CEF2FC8CEC6D35BB7C24A01E8092EC9460082C31D08E0537FFC3DAEF6F585D1A1F54055A5D0F1C74213C0D7DD8340247A2AD18BDE';
wwv_flow_imp.g_varchar2_table(18) := 'D97C4B4602D03BF6783CF8C8BEFFC5C864D82F4AF4A990B00498BDE5F9B175EBB1B1A828C1DFFDE9EE939500F486073BDBF1F5970ECA2FEB282F17766B544C028442F0B4B64AF978A8E46566E26FB7EFD0C5C561BE0C4B6602900C1FFEC3015CE90DAF9D';
wwv_flow_imp.g_varchar2_table(19) := '283F91B3BC5CC85D21210930DBD5E1B14D9BF081FC82F9DAA62EF5929D00276F0CE0AFF6EF9B5E100BEA2A2124013C2D2DF2D77F596E0E9ED9B24D17A38EA593642700C9F295C3AFE3F0D52BE151C04E670395B1889812758523006570F07575C9E07F7E';
wwv_flow_imp.g_varchar2_table(20) := 'DB36D4642736028AB618FBDC93E81A1B41E7C8283A8686D03D348800A5498C948ABC7C94E5E6A03C3B1BAB9614E0A1B232645AAD0935A2A6F1713CF4AB5F4E8F02A5A5C2F90A0947006F5BBB9CC5A1B2B0105FDCB03161463431E5C7A9CE4E1C6F6AC284';
wwv_flow_imp.g_varchar2_table(21) := 'D71BF37BDCBFF20E7CEA8E55D8BD34710752DF3ED980FF7BF7ACF4EE1437E0282D8D598E647E402802504E4E6F5B9B8CF7533B77A138234377FCFBDC6E1C6B6DC53BAD2D33BEF20B7D914D1595F8B71D3B519EA67F9E9F419F0FBB5EF8859C99CE515121';
wwv_flow_imp.g_varchar2_table(22) := '5460BD5004A00097C0C8886467AB4B4BF178DD07176A730B7A8EA63AAF5FBF86372E5FBEF9794A61989921EDAB5362DBE80F55A403BBE84F706202E4B21DDDC15236F4B5ED3BF1F4EADB67905BD08BAB3CF48F274F60DFBBEF48B528A0DE5658A8453709';
wwv_flow_imp.g_varchar2_table(23) := '69531C028442986CBE269FFA7E79FB4E9467E9E7E3EF9E9AC26FCE9DC3B5C8D661549B948EC496BF04161A89628834A354EA534343520E5265D952558D1FDF732FD2340ED954F6F9767F1F9E3CB03FFC4F660B5C35D50931562D3A158600E4EC464E6F54';
wwv_flow_imp.g_varchar2_table(24) := 'D21C0E7CEBDEFBB4C06BCE363BC7C7F1C2A953188B9C9E5225FAC25B97E4C39A9D1593E1CFEE8046025F5FDF8C8C15B58585F8C9DE0FA14827BF7DCA2EB1E1173FC7B8379C1AD25E5C1C26B4004518025094174D1DA8DC5555854756ADD6453DBDEE49FC';
wwv_flow_imp.g_varchar2_table(25) := 'E8EDB710084C679590A60905058B32FCD92F3F353C02BF22C74F416626F63DFC09142F3243DD7C41FAE6896338D0784EAA4EF1C3E428274211830034FD696A9203DC1FAFDF8CD5940A50E34231B5FF7DE4088627A623AAEC45CB34FB3A4A592CBABAE569';
wwv_flow_imp.g_varchar2_table(26) := '5E4D4121F67FF461B874980EBDD1DB832FFFE140185193393C0D8A614AA7B12A16DCBC100408B8DDF0757484BF4E6633FE69CF1E5D3C3E7F76F62C9A7AC2D32EC9735287482A5A1B785ADB64126CAFAEC14FEEB90F14D8AF65F10783A8FFE52FE46990A3';
wwv_flow_imp.g_varchar2_table(27) := 'AC4C8834EC4210C03F30004A6B48A57659113EB77EBD96B620B57DB8B515AF5FBC10F9229AE02829D12DBF4E389F51A73CE27DFBDEFBF1D9EA1ACD65FEC6B1A378F142A3D40FAD6F6C4BF234EF53EB0E842080F2F0EBA3EBD6615351B1A6B88DF87DF8FE';
wwv_flow_imp.g_varchar2_table(28) := 'ABAFCAB9756C854B61CDD137BC927687FC11BFFD748713873EFD19E46A9C06FDB59E6E3CF5E2EFC3039E208762A94F009AFF5F9D8E62FAFBFBEF47864DDB7CF807AF5CC18948E454220D81523A46F3993EBA6E3DBEBBB15E53E20FF8BCD8FAB39FCAA39E';
wwv_flow_imp.g_varchar2_table(29) := 'ABA626E5D701294F00A5DFBF1E8E6FB4DFFFBDD75F432092542A9127A352A68BD65679ED73F4B34F204FE351A0EE7F9E87C71F763317214E20E509A08CF95D5F55858F6BBCFDF9EAF5EB78F3F2A5B0D12541E0B832EAED9BBBEFC1932B566A3A0A3C7860';
wwv_flow_imp.g_varchar2_table(30) := '3F9AFBC3219322C40CA73C01289FFF14E5F407B073E54A3CA0F162F0FB6FBE296F7B26C31750E9FF4407642F3DFC094D09A074911661219CF204507E01F7D67D10DB35F4561C9FF2E3D9575E910C8C4E7A9DD5C9E112E0696E966F9D3FF0D8E35813C365';
wwv_flow_imp.g_varchar2_table(31) := '7DB1B2E53B674EE38533A79266048CF5FD67D74F79022817829FDCB0116B3574D4BA3830805F9F6C082B3F3B5BBA802E190AA57DA1A920956FEEBE1B4FAEB843B3D7FAE9D5F7F1ECE143C2EC04A53E015ADB10F47A24857C6EEB56D4E6E46AA6FC3F5D6D';
wwv_flow_imp.g_varchar2_table(32) := 'C2B1ABEF4BEDDB962E956E6A4F86A274937874ED7A7C779376BB41CA2C7266A70B8EF2C426185B2CFE294F00CAFB138AEC4A3CB56B378A35BC1BF7B9860674DC18082F0093283A4A99F19A62075ED8F3E062EDE296CF5F1C1DC123BFF955781A28409864';
wwv_flow_imp.g_varchar2_table(33) := 'EA134031FFFDC6BDF723C7A1DD19C0BFBEFA2ABC11B2517C6CB2DCBFABDC0ECD72BAF0C446EDA2E0C67D3E3CDF70224C00AB15CEE5CB35239B1E0DA73C0126AF8483B6A97CE7C18734F58979F6D0EB18F784A75BAEDADAA439049232E03537EB612F33FB';
wwv_flow_imp.g_varchar2_table(34) := '20A7B85AED5D30B4144C2802FCF3830FC1AAA15398720B3499084097792B4FC3B53498D96DBB56ACD0B3BBB8F795F204506E016AED06F1C3A347D01F09B9745655C164B3C55D210B6950F2108D5C8C6DB358B19A529B6B54FC53015C6A6D094F8192682B';
wwv_flow_imp.g_varchar2_table(35) := '78A1E2A63E01AE5D97F3FE7FEDEE7B50A06180C88F8E1F47D750D8EB3499DC8195EE2005B9B9A0F4EF5A9541B71B7F3A1D3E07A0AB569DCBABB4EA4A9776539F008A24585FD9B1036599599A01B7EFE2059C8BF8DE24931B80321CB4A6A4149B353CA06B';
wwv_flow_imp.g_varchar2_table(36) := '1F1EC69B91C8302965628576A38D668A54349CF20450BA427F76CB56ACC8D5EE1CE09DDE1EEC3F734682CF9A97075B7EBE1E3A52EDC3DFDF2F05D053595F5B8BD51ABA83BFD7D383D357C267217C0EA0AA1AED2B501638CA0647E5D18D1B5157A05DCA0E';
wwv_flow_imp.g_varchar2_table(37) := '4A74F5EF515788241AFE3DD7AEC937DDEFBD6B03F2353C0B39DBDA2AAF0144880D4EF91140190DF691B56B515F5CA229EB940BE144BA424785543AC351368C8FD76FD654FEB7AF5E416B24FB46328D820B153AE509A0CC04BDA5B6161FAAD5765B4EE90E';
wwv_flow_imp.g_varchar2_table(38) := '916CEED07794576083C6096CFFD2D88881E1F0744B84CBB5539E00CA1D90E2DC3C3CB565CB423F06F37AEE86C7831FBE7118C14862DB449E082B4F802924FE239BEA91A571AEA0FD274E60D217CE739A0CEEE0F352DA6D2AA53C019487406404DFDEBB17';
wwv_flow_imp.g_varchar2_table(39) := '0EB365B1B8DCF6F98357AFE044240CD3929E2EDDB09E88E2EDE844D01DCE8554555C826D14A2A861090643F8D591B7C23D984CE090480DC18EA569E54ED013DBB6A15AE374E8B418FECF4387E4CBA513B125AA8C8433994CF858FD6664681C0ED9373A8A';
wwv_flow_imp.g_varchar2_table(40) := '57223942CD2E97741692EA25F5470000CA85F0BD6B3E80BB75D89B7EBBBD0D2F9F3F2F7F0D296D3819851E455AF8B6B7CB6951EAAAAB5157A27DDAF233ADADB81C39051661012C0D6475875FA3A4C6295D94EEC035CB8AF0791DF20211683F3B7316CDBD';
wwv_flow_imp.g_varchar2_table(41) := 'E1C458E416407362ADDD236627C62AC8CBC3036BEED42549DBEF1A1AE08EC45E24933BF8628C57080228D701169309DFDA43EB00EDEF02F6074378AEE1387A238750941DCE5152ACD948202DF83BBBE4AC70940DEE91CD5BE0D2C127E9C6E424FE7CEAA4';
wwv_flow_imp.g_varchar2_table(42) := '6C6B49E50CB8080688410000CAD0483D926345311FF7FBF1DCB1638AFCA026D80A0AE39E284B4A84D5DF2F4F7BA2FD6BEDFA10EDE75C4707CE5F0BBB5C9BD3D2E1284DCCC27F11B63EE7A3C21040B928D4633B5489E6A0C7831F1F39226F0F468DC45E58';
wwv_flow_imp.g_varchar2_table(43) := 'B0E8A019DAEA24C38F26C0A2B6E9C0CBADB872A9B6B40CF51A07A6FCF1EC598C8C8F49622762D11F6FC38FB6270C01A469505333100A5F3CF7CCEEDD58A6E39542C35E2F7E7BBE112D91748551802955BA353737E6B501CDF5FD8383F28D37D1F6E8B0EF';
wwv_flow_imp.g_varchar2_table(44) := '81EA5AD02D93D1FC44F47F5A9280EE373B108902132933B4308BE0A87128B3236C5BB1020FD6D46AF5E1B865BB0D5D9DF8F3F90B9852DC172001ED7048372C9AD3D3D5AF4872BB119A75A95E767A063EB5762D2A1581F8CA245DD4C7CAB2726CAC8ABF7B';
wwv_flow_imp.g_varchar2_table(45) := 'F2E99616BCD716C9409744D930E2A15C714600004ABF1897DD8E7FB8EF3E98A16DDAF0B99470ABD160A10ADB585D8DBDB5B5731EF0694D02B7CF87DF379C00DD12434584D35FA51E8422000946FBE3B45B4245CFC5F05CC6DD313E8EC6EE6E9C6B6FC344';
wwv_flow_imp.g_varchar2_table(46) := '249678BE24C870B9B0BEBC1CEB8A4B54837CFEDCD484A31117E5788F04C79B9BD1DC19BE7B21918980E78B5BACF5842380F2B28C74A7135FDFBD5B73D788F980DE3C328C2BFDFDE8181A466B24B7E6ECE74AF396A0242F0F2BF2F3B1322FB6DCFB2F3737';
wwv_flow_imp.g_varchar2_table(47) := 'E3EDF7DF939B8CC77468CCEBC58B0D27E434F0A2ECFD0B3D0290709ED656790EBD6BD56ADCAFC1BC783E46AF779D788F044AD767B3C3094745B9DE2269DE9F70230021A60C11B45AACF8BB7BEE46A6C6770668AEA97976102F120CBBDD381889FDA5AE45';
wwv_flow_imp.g_varchar2_table(48) := 'BA1952F811405A0B285226AEADA8C227D7E8736BE43CED54D36AF120C1A18B17D115C98227EAD79F9420E4084082297DE5E9EFA776EF46B18EE7029A5AF83C1A5FCC9AA0657010472E441CFD68E7A7A2026687631EBDA65E15610940AAF0F7F5632A12BD';
wwv_flow_imp.g_varchar2_table(49) := '949B9E8167766C4F8A05B15E66B2909160D4E3C14BA74F211009F8A1433CE9CE63418BD004080583F052DA94A9F025D66BCA4AF1E93B3F28A82AE7162B16124C058378E9EC598C45826CA4DC9FB481A061B6BD442B436802485321BA5234728730FDFDE1';
wwv_flow_imp.g_varchar2_table(50) := 'B5EBB0B958DB5B2413ADD4D9FDCF97046F5CBE840E72B88B1429C6212D2DD9C489EBFB084F00692AA4B846C96C36E3AF77ECD4348D7A5C3514A7C6669360557925EE52A450BCDCD38D338A44C3225C7F341FE80C4100024279429C9D9686BFD9B94B9798';
wwv_flow_imp.g_varchar2_table(51) := '81F92841AF3AB722C1C0C4045E3E7B06A188BB838827BEB7C2D83004A014E2143B1CBD4CA374493E9ED8B8C1508B623282D9245851568E8EBE5ED9BDDA64B34B075E261D028AF422FEEDFA310C010884D9E1841437F0854D9BE0B4689B45221914AD7C07';
wwv_flow_imp.g_varchar2_table(52) := 'E545DF33DECD6C81B3B242BAF8C228C55004986B514C976B3FB9B11E2E03299D70F8EDA54B78B7E5FA0C3B4FA68CD77A11D07004206095AE12F477614E0EBEB8A91E69062141D3C8307E7DF2947CDD1361205294572CE43124010820654A45FABB203B1B';
wwv_flow_imp.g_varchar2_table(53) := '4F6EAA47860E01E6B12828DE758FB4B7E3E5F38DB28727B59F4C375EC65B5EB5F60C4B0069249898006597A6704A2A99AE343CBA7E3DAA92E4FA5335E5C5F2FF815008FB2E9CC705CA27142D2653D8C94DC36CD2B1BC6322EA1A9A00D29A6056AA11FAB7';
wwv_flow_imp.g_varchar2_table(54) := '2DB52BB0A7A61A5693F6A955F450FAB8DF879F9F3E83EEC8ED36529F94C2A5B404668D7389EA21DF62FA303C01083CDA1DF27675CD88C3CDCFCCC66377ADD335B07E318A9CEB59DAD73FD5D38D572E5E822792D096EA517CB2A3A4C450BB3DB7C2960910';
wwv_flow_imp.g_varchar2_table(55) := '45261482AFAF6F4616063A355E575989BB972F478E3DB5BC21DBC746F1BBC646F952BFA89894A542726E13D8BF27960F091360165AD20E514FAF9C5E85FEDB62366353F572ECAA5A8E0C6B72DC0C792B258FFAFC78F9CAFB3817C9E2303DDF37C35EB40C';
wwv_flow_imp.g_varchar2_table(56) := '968C8C58EC43F8BA4C8039544CDEA37E1A0D22572F45AB582C566CADADC68EF2CAA4DB32ED9A18C789B6369C6B6B4760564A16BACA88BEFA463AE09A2F739900B7418A02ECFDBD7DB2FB44B4AADD6AC386AA2AD497956149821791E7FAFAD0D0D282B681';
wwv_flow_imp.g_varchar2_table(57) := '692F4E7993C766877D69A1F01E9DF335F6B9EA3101D4D00B85A49180B2B4CD4E56458F56161662536525D62CC90725E6D5A38CFA7C38D9D98953D7AFCD996E854218AD79B9E1E98E4EEFA487DC5AF4C1048801551A11A60687E45B59948F52F07D797E3E';
wwv_flow_imp.g_varchar2_table(58) := '2A96E4A13C3B1B6559D971F3311AF078D03E328C364AA9327803FDC3C3330EB2A2EF41496B25C317DC873F0695A9566502A8427473058A37A664BC81B171F996FAB99AA130CCC2EC2C2CCBCA42614626729C2EB8AC163828D28A7E9B2DF00543F006FC98';
wwv_flow_imp.g_varchar2_table(59) := 'F44FC1130860C4EBC1907B1243936E0C4D4CA0637068C616E6EC7EE8B6764B6606E8C23E51E37617A0A2793FC2049837547357A4748CB47314189FB869ADB0C8A66FF9B8C96E974E6F69716BF483ACC562CC04582C828AE7E9402D30E196A64801F7A47C';
wwv_flow_imp.g_varchar2_table(60) := '91C5A2BB305B6049734979F92D19E9BC9BB36840A71B6002C411CCD94D1121823E9FB478967EFBFDA0407D0482D2390305E950A1EB9528ED382C66291085AE5932DBEDD289ADF45B70073D0D55A0DA3413401522AE2032024C0091B5CBB2A922C0045085';
wwv_flow_imp.g_varchar2_table(61) := '882B888C00134064EDB26CAA0830015421E20A2223C0041059BB2C9B2A024C005588B882C808300144D62ECBA68A0013401522AE2032024C0091B5CBB2A922C0045085882B888C00134064EDB26CAA0830015421E20A2223C0041059BB2C9B2A024C0055';
wwv_flow_imp.g_varchar2_table(62) := '88B882C808300144D62ECBA68A0013401522AE2032024C0091B5CBB2A922C0045085882B888C00134064EDB26CAA0830015421E20A2223C0041059BB2C9B2A024C005588B882C808300144D62ECBA68A0013401522AE2032024C0091B5CBB2A922C00450';
wwv_flow_imp.g_varchar2_table(63) := '85882B888C00134064EDB26CAA0830015421E20A2223C0041059BB2C9B2A024C005588B882C808300144D62ECBA68A0013401522AE2032024C0091B5CBB2A922C0045085882B888C00134064EDB26CAA0830015421E20A2223C0041059BB2C9B2A024C00';
wwv_flow_imp.g_varchar2_table(64) := '5588B882C808300144D62ECBA68A0013401522AE2032024C0091B5CBB2A922C0045085882B888C00134064EDB26CAA0830015421E20A2223C0041059BB2C9B2A024C005588B882C808300144D62ECBA68AC0FF0307FECA572662A5B80000000049454E44';
wwv_flow_imp.g_varchar2_table(65) := 'AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(25633886082758353574)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A866000000017352474200AECE1CE90000200049444154785EED9D097414D795F7FF55BD494242126805210162318B1610066CCCD2205989C7D88E33B163CFC4B19DC9193B';
wwv_flow_imp.g_varchar2_table(2) := 'DF249359BE339E64E60B993827F17766BE4C4E66C6F16412C7491C3B8C338EED041BB434D81063838C3608603649804008D0BEF452EFF3AB6EB55AB204EA56D7ABAAEEFB7238E498AE77EFFDBDD7FFAE7AF5DEBD12A811012210B704A4B88D9C02270244';
wwv_flow_imp.g_varchar2_table(3) := '002400340988401C13200188E3C1A7D089000900CD012210C7044800E278F0297422400240738008C431011280381E7C0A9D089000D01C2002714C8004208E079F4227022400340788401C13200188E3C1A7D089000900CD012210C7044800E278F02974';
wwv_flow_imp.g_varchar2_table(4) := '22400240738008C431011280381E7C0A9D089000D01C2002714C8004208E079F4227022400340788401C13200188E3C1A7D089000900CD012210C7044800E278F0297422400240738008C431011280381E7C0A9D089000D01C2002714C800460DCE02FDA';
wwv_flow_imp.g_varchar2_table(5) := 'B5CB919C9898E806126459B6C98095FF913C1E9B87FF7F49B23249226E06FCD2488C318531AF0DF0329BCDA3005EF58FA278ECC050DFE0E0E0A9BBEE1A36A0EBBAB914971379654D4DA145524A14592A91184A001440421618E6E8361264581C010917C1';
wwv_flow_imp.g_varchar2_table(6) := 'D001A08549689015D6A028527D5379F919714E18C3525C0840A96B4F2993E4ED0C280743198019C6C04F5E188C403F201D6650AA156679E3E8D6AD0D06F32FEAEEC4A4002CDFB9D36EC9C82897C0EE86C4EE06302FEAE4A8C378207016C0EB60CA1BDECE';
wwv_flow_imp.g_varchar2_table(7) := 'AE778E3DF0803BD6828E290158E1722DB230DFE390F00880B9B13658148FAE042E40C20B3E6679FEA8D3794A574FA268DCF402B0DCE54AB631EF034C921E03704714D9505744603202EF30483FF1417EE598D3D967664CA6168092BD359F628C7D0BC00A';
wwv_flow_imp.g_varchar2_table(8) := '330F02F96E5A027512635F6FD85AB1DBAC119852004A5D555B1448DF01B0DEACE0C9EF9822705006FBFB7A67C55EB345652A01E0B7FB56F87E04E0B366034DFEC63E0106FCC207CB93667A2C308D00ACACA9B95DB6B09F836161EC4F258AD0C4044E3326';
wwv_flow_imp.g_varchar2_table(9) := '3FD8B4756B9D196230850014D7563D0259FA1118EC66804A3EC63901096E28EC8B8D5B2B7E667412C61600C6A4E27D354F83E16B460749FE1181F10424484F3738B7FDA391C9185600F8661E6BD6EC97C0D8FD460648BE11811B1290F0336FC7B52F1A75';
wwv_flow_imp.g_varchar2_table(10) := '13912105608BCB65BD06DFAB00F82E3E6A44C0DC0424F6FA2C66FDF45EA7D36BB4400C2900C5B555BF84243D643458E40F118894007F43D0E42CFF5CA4D76B759DE104A0C455FD5D06FC9D560153BF44402F0212F04C83B3FC29BDEC4F64D7500250ECAA';
wwv_flow_imp.g_varchar2_table(11) := 'F92AC0BE672440E40B11882E01E9AF1A9DDBFE35BA7D46DE9B6104A0B476CF0605F2DB9020471E0E5D49040C4FC027816D697056EC3782A786100075C53F73D63100854680423E10012D094860A73C57AEAF30C29B014308003DF76B39DDA86F231230CA';
wwv_flow_imp.g_varchar2_table(12) := '7A80EE0250ECDABD12B0D403B01871A0C82722A011011F93D9AAA6CD154D1AF53FA56E0D2000D5BF0170EF94BCA50F1181D822F05AA3B3FC3E3D43D25500D4033E323BA02700B24D04F42420816DD4734150570128D95B7D8031DCAEE700906D22A02F01';
wwv_flow_imp.g_varchar2_table(13) := '695FA373DB16BD7CD04D008A5CD5F74900DFEE4B8D08C43B814F363ACBDFD203826E0250ECAAD90BB0CD7A044D368980B108E87717A08B00ACAAA929F0C98CA75CD6C5BEB1069FBC210260907D858D9B2BF9774268D3E50B58ECAADA0148DF101A291923';
wwv_flow_imp.g_varchar2_table(14) := '028626C0BED9E8ACD821DA45F102C0937CECADE14A57203A58B247040C4CE06CE3966D85902426D247E10250ECAA5A0F48EF8A0C926C1101731060B7353A2B0E8AF455B800D0B65F91C34BB6CC4540FC63801E0250CFA056E4A5460488C01802ECBD4667';
wwv_flow_imp.g_varchar2_table(15) := '85D05A17420560D59E3D737C36F93CADFED3BC2702131260362F4BAFABA8E816C547A80014B96A1E95C09E17151CD921022624F050A3B3FC65517E0B1680EA1F4AC09F8B0A8EEC1001B31160C0734DCEF22744F92D54008A5D550701699DA8E0C80E1130';
wwv_flow_imp.g_varchar2_table(16) := '1F01B1EB00E20460C70EB978F31DBC9472A2F906853C26028208481868DCBB3F053B7628222C0A138052D79E5205F2111141910D226066020CBE654DCECAE3226210260025AE9A2718D8B32282221B44C0E404842D040A138022172D009A7C5292FB8208';
wwv_flow_imp.g_varchar2_table(17) := '88CC17284C008A5DD5FCBC73A52086648608989980B05461C204A0C4554D3B00CD3C25C977610424A0A1C1595E2AC2A030012876555F02902D2228B241044C4EE072A3B33C47440C6204C0FF0A701880554450648308989C80A771DFFE0411AF028508C0';
wwv_flow_imp.g_varchar2_table(18) := 'D2FDAFA5383C337A4C3E28E43E111046C0D63738A36EFBF601AD0D0A118052972B4D81EFBAD6C150FF44205608C8B0A4D73B9D5D5AC72344008A0FECCE82DB7259EB60A87F22103304ECBEECC60D951D5AC7234400CADE7E3BD7E3735FD43A18EA9F08C4';
wwv_flow_imp.g_varchar2_table(19) := '0A019BC53EA76ED3A676ADE31122002B77EF9E27DB2DAD5A0743FD13815821A0B87DF9CD95956D5AC72344004A5D6FCE5760139EF2586B78D43F11D08A800CCF827AE727CF69D5FF48BF420460654D4DA12CB3535A0743FD13815821A028D2A2E66DDB4E';
wwv_flow_imp.g_varchar2_table(20) := '6B1D8F1801D8B76F99AC788E691D0CF57F7302CCE70314054C51D4BFD526CB9064D9FFB785AAB4DF9CA2F69F90AC58DAB0B1FCA4D696040940D53259914800B41ECD40FFCCEB8532340465D80DE67183B93D50DC6E40F14DCD03D902D9618764B341B6DB';
wwv_flow_imp.g_varchar2_table(21) := '21D9ED9013122059691FD7D4004EFF538A972D6FAEA8F8C3F47BBA710F24005A1316D03FFF55570606E01B18803230A87EE9B56892CD0E39291196A424C8494974B7A005E4409F24001AC28D85AEF92DBCAFB717BE9E1E288383BA84C445C03A73262C29';
wwv_flow_imp.g_varchar2_table(22) := '298024E4B7449738F5304A02A0077513D8E4BFF2BEEE1EF87A6FBEB33A7D4632B25253919D928CB4A41998E97020D5E1408ADD8E9AD3A771E88C7F8DE9B3ABCAF0C4CA22B4F4F7A1B5B70FAD3DDD68E9BA8E735D5D68B97A15C35ECF4DC958B810F03F49';
wwv_flow_imp.g_varchar2_table(23) := '4937FD2C7DE0E60448006ECE28AE3EC17FE93DD7AF830DF3335513B785D93958929589F9E9B3909D94041B5FD89BA4BD76E2380E9DF60BC043ABCBF0CD356B27FDEC95E1619CEEEBC5BEB636EC3AF107B4774F9EB65E7238609B35CB7F57402D62022400';
wwv_flow_imp.g_varchar2_table(24) := '11A38BAD0BBD5D5DF05EBB06BEB037515BBD60019667E7A0302DED865FF8F1D7BE76E2040E9DF6BF997DB86C0D7694DD3A6570CDDD5DD8D3DA8A374F9C40CBB5CE09AF93AC365867CD82352D75CAFDD20747099000C4F96CE0CFF79E2B5726FCE2CF4A99';
wwv_flow_imp.g_varchar2_table(25) := '89750B1660756E0E122D91ADCC8F1180D565D871833B801B0DC5A9BE5EEC6E6BC35B1F9EC0894B3CE5C3D8C685C096934D8F0661CE6712803081C5CAC7F92FBDFBD2652803FD1F0B296F7606CA972EC1A2B4F469871BFA0810EE1DC064C69BBBBBF16F47';
wwv_flow_imp.g_varchar2_table(26) := 'EA507BF2C4C73E62993103B6EC6C7A9538C59123019822A858FA98B7AB5BFDD5071B9B123E3F2313E5B72CC5C299D1BB9D8ED61DC044FC8FF574E3DFEB3F40D5F17199AD2519F6EC2C75B190DA8D099000C4D10CE1AFF43CEDEDF0F58FFDD59F999884ED';
wwv_flow_imp.g_varchar2_table(27) := 'C5C558367B76D46968290023CED65FBF8EAFEFABC5871D634FB55A929361CBC9F1EF3EA436210112803899187C038FFBD2A531CFFAB22C63E39225D8327F216CB236EFD74508001F421F63F8C5E90FF1BD030730303C141C55BE3660CFCD819C4885A226';
wwv_flow_imp.g_varchar2_table(28) := '9AEA2400712000DE8F7E21D55BFE9056909989FB8B8A303B41DB2F8628011809EDD2D010FE57F51E345DBC30265EBE2E604D8DDEA34DAC4C1B12805819C949E2705FBE0C5FC8FB74FE3B5FB1B2089BF2F385442E5A0046EE06BEDFDC84E7DE3D001612A5';
wwv_flow_imp.g_varchar2_table(29) := '353D1DB6CC4C21719BC508098059462A5C3F19C3F0858B6356F9136C767C76EDAD58949A166E6F117F5E0F011871F6FDAB9DF8CA5BBB702D64CD83BF25B0CF99435B8A03904800229EDAC6BD90BFE21BBE7061CC6EBEACB4347C7ECDAD48B5DB853A3E9D';
wwv_flow_imp.g_varchar2_table(30) := '8D40D170F4F2F010BEF0E62E9CEC184D15293B1260CF9B4B878C00900044639619A80FBED23FDCD636E6CBCF9FF71F2D5B13D60EBE6885A4E71DC0480CFD3E2F9EA8ADC67B67479345F1ADC48E79F3E2FE0D010940B466BA11FAE1B7FD6DE7A10C8D9EDA';
wwv_flow_imp.g_varchar2_table(31) := '5B9893834756AD8255D2E755981104800F8D9731FCEFDFEFC7EF8E3607478ABF1970E4E5C5F5E300098011BEB851F2C17DE1C29877FC7A7FF979585AEC048C14175F10FCEB03EF8C11017E98C89E9B1B6997A6BF8E04C0F443E80F80BFE6E3AFFB465A76';
wwv_flow_imp.g_varchar2_table(32) := '7A3A9E58779B66EFF7A78ACD28770023FEF2FD025FA8A9C2EF034794F97FB7CE9E0D9B069BA0A6CA48CFCF9100E8493F4AB6F9CE3EFEEB3FD2662626E24B776C44B2CD16250B9177633401E0910CFA7CF8935DBF4373FB2833FE28C0138FC45B230130F9';
wwv_flow_imp.g_varchar2_table(33) := '88F315FFA1B3E782FBFAF9ABBE2737DEA1F9069FA96233A20070DFAFBADDB8E7D73B71A5B7570D852729751414C4DD21221280A9CE64237E8E310CB5B68E59F1FFC2863BB0C0403BDE8C2A007C388F5CBF86875ED90985F9B70BC9098970CC8BAF454112';
wwv_flow_imp.g_varchar2_table(34) := '00237EB1A7E893A7A3033C91C748DBB8F4165416164EF16A311F33B20070023F3E7902CFECAD0DC288B7DD82240062BE0751B7C21374F2F7FD236D4EFA2C3CB97E3D248325CD34BA00707E5FACADC1BE53A3A9F11DF9F96A7AF278682400661C657EEBDF';
wwv_flow_imp.g_varchar2_table(35) := 'D202C673F00370D8ECF8F2E64D48B33B0C178D1904A0CBE341F94B2FA227B07F82EF14741488392BA1F7809100E83D0211D857137A846C6DBD67D52AACCD9D13414FDA5F620601E014769E3B8B7FD8F35610883D27272E128A900068FF1D88AA05BED577';
wwv_flow_imp.g_varchar2_table(36) := 'E8CCD960F59DCCD4547CE5F60D86BBF51F09DA2C02C097011FD8F55B349CF73F56A96F05162C88F9ADC2240051FD7A6ADF99E7EA5578AF5E0D1AFAF38D1B312FC5B8A9AFCC22001CE8C9DE5E6C7FE917C123C4B68C0C35E3702C371200338D2E63183C7D';
wwv_flow_imp.g_varchar2_table(37) := '26F8EBBF625E3E1E2A2A326C04433E2F5E3D761447DBCEAB3EDE79CB327CFBB60D4835C006A5C9A0FDCDEFF7E38DE6A6E05D4082C1DEAA447BB04900A24D54C3FEC63FFB7FD5B91519064A7575E2DA75B4F776E36257172E7675A3ABBF6F421AB9A9A96A';
wwv_flow_imp.g_varchar2_table(38) := '8D81E5595928CFCBC7320325EF3CDEDB837B5E7A316ED602480034FCC246BB6BBEE36FA420E78ABC7978A8B838DA26C2EEEFFAF0100E9D3F8F4367CF61D03D7935A11B755C302B03772FBB05F72F2CC4BC44FDB7E33E5E5385FD816226FCD870424141D8';
wwv_flow_imp.g_varchar2_table(39) := '5CCC7201098049466AFC7EFF27376DC6DCE464DDBC3FD3DD8DFD67CFE0E4C58B93FAC017D2205B8289377875615E3A5CFD7B826691653CBE761DBEB4622566445888241A40DEEDBC82CFFFCF2BA377017979315B708404201A3346401F6E9ECE3BB06F9D';
wwv_flow_imp.g_varchar2_table(40) := 'D7E67BBCAC4C80D58F9B50C0B0FBD4291C3839BA7126F829D9024B4A32AC2929373D58A3161FEDE981AFAF3FB8A631D24F664A0ABEB6690BFE686E9E2E3172A3DB5ED989B66BFEC5564BCA4C35B3702C361200138CAAFAEAEF94BFBE1E6F9FBD751D5666';
wwv_flow_imp.g_varchar2_table(41) := '6608F7BCCFE3C18B478EA0AD736C8661C966872D6376C4853AD5F2649D57838F3723817DAAB8044FAF5DAF4B26A37F696AC073EFFEDEEF8A24237151614C260E210110FE350ADFA0B7BB1B9ECBFE9C7676AB0D5FAB28179EE1A7A5A707BF3CF43EFA43AA';
wwv_flow_imp.g_varchar2_table(42) := '06AB853967CF82952FE24D770B3263F0F6F4C07B9517281D2D135E34672E7E5851894C87D85D8EBC30E9FDBF7A69F43120373762810B7FC4C55D4102208E75C49686CF9F072FECC11BAFD27BFFB2E511F715C985EDFDFD78F6ED7DC15373EA6DB156D975';
wwv_flow_imp.g_varchar2_table(43) := '27C8669C993213AF7CEAD3C815BC3F7FCBAF5EC2C56EFF612B3969061C797323C167E86B48000C3D3CFC98FFD8DBFF47376C109AD67BD0EBC50FDE791B3D83A37906AD69E9B065699B5F7F7C3D83C55959F8EFEDF721892F2C0A6ACF341CC18FDF3B1878';
wwv_flow_imp.g_varchar2_table(44) := '0C9090B868D1F4EF7404F93E553324005325A5D3E77C7D7D700756DA2D1FAD8CEFA8AC843645BC260EF0C775877136F0F8C13F2172779CE7EA3578AF76061DDBBC68319E736E833CDDC78D298E657DD7753CB0F3E5D1C780187C1B400230C5C9A0D7C73C';
wwv_flow_imp.g_varchar2_table(45) := '1D57E0EDF2E7FA5B9C3B079F5FB54A982BB5E7CEA1F6D8D1A03D3D56C3793D43FEB660A4FDE3B60A7CAE70911006FC7CC0C6975F4447C07E2CE60A20011032952237A21EFB0D2CBC7DA2B81877E4CD8BBCB330AEBC3C38801FB85CC12B78BE3C3585B60E';
wwv_flow_imp.g_varchar2_table(46) := '8DE73DE0F90F789BE14880EBE13F419A4D4C81936F1FF9002F1C7A4FB51D8BC78449007498D0533539FEF95FE4E69F9DCDCD686C6DF1BB2A4948E027E3ACD6A9BA1ED5CF8DCF7BC85F0F3EB3FEF6A8DA98ACB3C3D7AEE2E1577606FF3971F1E2985A0720';
wwv_flow_imp.g_varchar2_table(47) := '0110328D2233C237CBB8CFFB0FD2D8AD56FC9F3B2B23EB28CCABBA3D6EFC735555F0549C11D2667B3A3BE1BD762D18C9AF3EF32056A56B7F528FA7115FFEA31F0659C45AF660128030BF1C223FCEF3FDF1BC7FBCCDCFCAC29FADB95588F9D0621E7C3B6F';
wwv_flow_imp.g_varchar2_table(48) := 'C2C285BAFFEAA925CFCE9E0D6E23DEB664299EDDB255088F0D2FBD882BBDFE75085B5636AC69B153669C0440C8148ACC4868D2CFB2050BF1A965CB22EB288CAB06BC1E3C535D0D9FA2F8277C7636AC06C9321C7A1AD226CB78FFB13FC30C01AF0579A290';
wwv_flow_imp.g_varchar2_table(49) := 'FA40A290585B08240108E3CB21FAA3A11B802A8B8AB1719EF60B8087DADBF1DA910F469FFD0B0B8D931587E743E05BA20369BCFFDF5D77E36E018BA25FDDFF367605DE86A81BA0E6C6CE86201200D1DFEA30ECF1D45F23DB621F5EBB0ECB33B4DFFFFFDA';
wwv_flow_imp.g_varchar2_table(50) := 'F1E33814289B65C4DD6FC3E72F4019E857293E50BA1A4FAF5D1706D1C83EFA7F1B8EE0BF021B82F8B9878405F323EBC880579100187050465C1A0C3971272AF5D7B3070FE242E0149C119F7743D7454AF3E661E75D776B3E823F3F7D0ADFAAA90ADC15C9';
wwv_flow_imp.g_varchar2_table(51) := '485C2C661F82E681012001104139121BFC76F7C30F83577E79CB5664272546D2D394AFE11572BEF1E6AED115EF8202C8820FE1DCCC59656808C3ADADEAC7126D76343CF6859B5D32ED7FAFB9D48E275FFF4DB09FC4254BA6DDA7513A200130CA488CF383';
wwv_flow_imp.g_varchar2_table(52) := '27CD183A7D3AF85FFFB6BC5CF3BCFF17FBFBF01FFBF6056DF27C786A520F0335754FC09933418F6A3FF779E4699C45E8584F37EE7BF997A35C162D32CEBAC834C78604609A00B5BA9C793C183A7B36D8FDD72B2B91A871969CE62B9D7839B0EB4D3D036F';
wwv_flow_imp.g_varchar2_table(53) := 'D05BDDD047A3FB8B4B312F55DBACC87D6EF7E8A120407D2DAAD7A6A868CF37128068138D527FCAF030865B023BF13EAA61FFF45D7F14A59E27EFE6C4F56BF8F9BBEFAA1F30F26257686E44CDA14C6080571136DAA351A41C48002225A7F175E30560C727';
wwv_flow_imp.g_varchar2_table(54) := 'EF8255E35370A7BBBBF0FC81037E01B0DB9130DF98ABDD43E7CE05CBA2693C0C13764F02103E7521275857EEAB5A262BD2B1F0DD33DE15E31F019EAAA840B2C607605A7B7AF19FFBDFF6C3902DFE3458066C831FF2BD00FE8D4A0B72E760A6C68BA31EAF';
wwv_flow_imp.g_varchar2_table(55) := '0FC75ACE8DAE01D02340D8B38204204C64E31701FFD2B915991AD700681FE8C7BFEFDD1BF4D488075FC61F90DABE761D5235CE14747570106F1E7A7F54000CB8381AE6F40A7E9C1E012225A7F575E35E038AD80770657010DF77D58E4E747E02D060557C';
wwv_flow_imp.g_varchar2_table(56) := '784564FE08A03EA648121EBE63A3E67511DBBAAE635F63A3A18531D2E9480210293901D785AE763F72DBED58929EAEA9557EF2ED5B7BF6C0EBF3AA76EC064C84C99383F02421BCA524CDC0BD6BD668CA84777EFCD2251C3E79625400681F40D8CCE91120';
wwv_flow_imp.g_varchar2_table(57) := '6C6450DF77F3F7DEBC7D66CDAD28C9CA8AA097F02E79B9A909CD6DFE8D3696941455048CD4787A349E268DB7C23973711BCFD3A771AB3BD7823FB406EE3AAC36242C5CA0B14571DDD31D8038D6615B0A3D0C7477E92AAC9F3327EC3EC2BDA0B1F30A76BE';
wwv_flow_imp.g_varchar2_table(58) := '1F78DE355A3EFC718781B61497202F2D2DDC10C3FEFCDB278EA3359017D188E723C20E28E4021280E9D0D3F8DAD0CCB8B72F5E82BB78361A8DDBB0E2C3B777EF0EA60037D471E090FA083C41EA83B7DD0E59D6FEE6F2CDFA065CEDF1A70717911159E321';
wwv_flow_imp.g_varchar2_table(59) := '1ED33D098048DA61DAF25EBF0ECF157F159EBCD9997862DDDA307B88ECE3BF6C6CC0B1402622BEE38DA7039B76E18FC85C19BD8A317567E4C823D19279F958CBFD12D05E39F82E86DC6ED5922D2B0B5601771D02C2524D900088221D819D3129C16519DF';
wwv_flow_imp.g_varchar2_table(60) := 'A8FC849094D81D0303F8C15E57F050902D33133C11869E8DA703E369C178936519F7AE5D871976ED13837A15052FEF7F27183ACF05C07302C44A230130F0488E3FF8F2C4A64DC84B4E11E271685A30BE29882F7C49B22CC4F67823EABBFF336783454417';
wwv_flow_imp.g_varchar2_table(61) := 'CDCDC3FA42319B94784AF03DF547822E25C4D04120BA03D0653A87673474DFFB5DC525B85D506AEE7EAF07FF525B0B77E02D849E9970DC172E809747E78D3FF1DFB7FE3621BFFEDCDE9196161C0DEC0234F2F6E8F066D5E8A7E90E20527282AE0B5D082C';
wwv_flow_imp.g_varchar2_table(62) := 'CACFC7832B8B045906F6B5B6A0AAB939684F8F7C78E34B84AD5CB010A50252A38D04FD9B4387D037E8AFCBC89FFDF91A402C351200838F262F9DED6E6F57BD4C9B918CBFDDBC5998C7BC32CE4FEB3EC0E9CB7EFBBCE9591A6C566A1A78711451A5C17A86';
wwv_flow_imp.g_varchar2_table(63) := '86F0FAFBFEA220BC197163D474270309C074096A7CFDF87580BFD8B2053949E216A13C0AC37FBDFF5E304D180FD7929A0A7B76B6A6918F2F09C66FFDEF59B71E290233141D6B6FC7071F9E0CC669C40429D31D041280E9121470FD706B1B94217F69AC0D';
wwv_flow_imp.g_varchar2_table(64) := '4B96E0938BB4DF0F101A16AF10FC9FEF1DC495EEEEE07F961313619F3327EA1983F82128374FFC393CF431B2F9D939D8B86489E67BFF470CEF696E4247A018098FD721F0D143C0B4524D900088223D0D3BA1F9F0136C763C55BE0D5649EC8A7C9FD783FF';
wwv_flow_imp.g_varchar2_table(65) := '78E79D3165C279BA305E3548AD1B30DD5C058C8127FCE4AFFBB8084CD64489C090CF87570EEC0FBA61A40D51D3984A1FBB9404209A3435EA6BFC11D807D7AE455146A646D626EFB6CFE3C1AB479B712250AE7CE4933C7B902D63362CC9C9E10B0163EADE';
wwv_flow_imp.g_varchar2_table(66) := '7E4FE755308F7FB3CD48CBCFC8C0BD4545F8757D032E5E1F2D0B969F938B8D8BF99D807608CE5CEDC4EF8F8E564636E2D1E868444F02100D8A02FA187308263B078F959509B03AB1097E5EE0F523F5181AF785E59FE655842D4949EADFFC28F1F8A4A2FC';
wwv_flow_imp.g_varchar2_table(67) := 'D79D273B510606C06B1FF2BFC7378B2CA3B2A808B7CFF55723E6DB937FFCDEFB4245E0AD86067476FBB7FF1AF15054B4069F04205A2435EE87BF07E7EFC379E33F7C7FB3AD02690EED77C24D16D66477031FFBBC2443B6DBC1F8FFDC9E60269FC9FA9D93';
wwv_flow_imp.g_varchar2_table(68) := '3E1B0FAE2AC1EC84B129D0B9083C7FE830CE5FF5EF06E44DAB3B81F35D5DD8DBD810B463CFCB53452D161B09808946353417DEAD8585B877E92DBA7B7F69A01FF5ED1751DFDA86BE41FF4265B8CD61B3A3387F1E4A7273317FE6E485373D8A821F1F3A34';
wwv_flow_imp.g_varchar2_table(69) := '5604B27370C7E225513D14F47ADD61F48C6C3C7238905050106E48A6F93C098069860A08DD13C0DDFECA1627B20CF4CBC4938AD65FB888B31D1DE80A94EF9A0CEFCCA424E4CD9A8D5573E760D9ECA9973CE377023F3D5C87B64EFF2129DEF2B2B2B169E9';
wwv_flow_imp.g_varchar2_table(70) := 'D2A8EC0F68B9760DEF34378DFEFA1B30294A34A72C094034690AE82BB45EE0A29C5C3CBA7AB500ABE19B18F27971A9AF1FBD1E37F8861A091252121C48B1DB9133630612A651E3808BC0CFEA3E40CB157FE974BF086461D3D25BA62502BCE6E86B7587D1';
wwv_flow_imp.g_varchar2_table(71) := '17102F29C6927F4C348A2400E1CF6D5DAF08AD8DC71DF9FCED1BB038868EA74E15EE448F03799999D8B47459C48F03A7AE5CC1C13F8C269536626DC4A9F299EAE74800A64ACA289FE3E7E2CFB5045F9965A6CEC45F6ED86814EF84FA114D11501486DF1C';
wwv_flow_imp.g_varchar2_table(72) := '3E8481C0862BB530CAFC82F05F6B0A25307D632400D36728BC07FEEA8CA70B1B69F7AD5E8D3539C6CADD270A0A17819FD61D464B20718AFA3810C19DC0F1CB9771F8C4F1A0DB8EBC3CF55566AC371200938E70E8BE802487035FDEB409291A170E312A2A';
wwv_flow_imp.g_varchar2_table(73) := '7E5EE1850F0EE35C47646B02BDC3C3F85D5D1DBC5E8F1A622CBFF71F3F862400469DD537F14B3D24C48B87F295AB8F4EEDCDCFCAC217CAD608DB276F346C5EA6E0F9C363EF04726767C0B96CF90DD70478C69F37EB8FA03B90699817454D58303F668A7F';
wwv_flow_imp.g_varchar2_table(74) := 'DE6C9C48006E46C8C0FF3E7E4190BF0ABBB350FB34D946451289088466FCE571C5C3C25FE8F891001875364FD1AFD06C39FC92787D2B30822B1C11387EA91D874F8E1EF7E56719F809C7786A2400261F6D7E50689857CB0DA4EEE2A705FF62F326A4D91D';
wwv_flow_imp.g_varchar2_table(75) := '268F2C72F7A722021D7D7DA83AF20158E0118ABFF377CC2FD02DEF61E4D14EEF4A1280E9F133C4D5CAE02086DBDA82BEE4A6CFC293EBD74F6B538C21029B86135C047E76E408CE04CA88F1AE46D604867D5EFCB6EE308603A9BEF9BF39F2F3216B5C6474';
wwv_flow_imp.g_varchar2_table(76) := '1AE168762909806668C5763C7E3DE096B973F170490964F5E8507C365EEBF085231F8C1181B99959EA177FE4A45F3C3EF7D31A408C7E1F3C1D1D6A528D91B638770EFEB4B414162D0FCE1B9CE5442210EAB21E894E8D848CEE008C341A51F06598A7D30A';
wwv_flow_imp.g_varchar2_table(77) := '3988B33027078FAC5A253C83501442895A179389809EA9CEA316DC343B2201982640C35DCEB70AB7B6820D0F075D2BC8CCC4A3656B60D3A9B087DE8C067C5EBC70E8F098C4A6B223018EFC7931BFD5F766EC49006E46C884FFCEDF080C5FB8304604F266';
wwv_flow_imp.g_varchar2_table(78) := '67E0B15BD7C0215B4C1851E42EB7F7F7E3E787DE474F48E621C9E100DFEA3B3E5B51E456CC7B25098079C7EE869EF3D7837C8F007F4330D266A5CCC4C365AB85A615D7136FF3954EFCF70787E10B49322A2724C29E3737EE5EF74D360E24007ACE50AD6D';
wwv_flow_imp.g_varchar2_table(79) := '3306F5CC4020BB0D37C70B6B6E5DB61C9BF3F36376DB307FB7FFD6E9D33870F2C418C2EA333FDFE813C78BA2E3A71C0980D65F4203F43FBEC80677893F123CB47A155263EC00517BFF007EDD508F4B5DD7C77EF905143331C05087ED020940D8C8CC7981';
wwv_flow_imp.g_varchar2_table(80) := '5A5B801F99654A3000BBCD8E7B4B8A5192A56D951F11C4867D3ED49C3983773F3C192C6BAEDA9564A8E5CDD326CF3528C23FA3DA200130EAC868E097323C0C7E3710FA86809BE127093FB16C19F266246B6055FB2E9B3BAFE08DC646F40F8DAD26A42EF6';
wwv_flow_imp.g_varchar2_table(81) := 'E5E68257F5A53631011280789B198CA97702A11B864610F08D43E54B1663AE4984E0FAF010FEA7A9494D423ABE59D3D261CBCCA0E7FD9BCC6F128078138040BCFCED80BBA3E3637703FC9F97CF9D8B6D4B96203BD1981971CE7477E3505B2B8E9E3F0F45';
wwv_flow_imp.g_varchar2_table(82) := '197DA451EFF81D0EB570693CEEEB8F642A930044422D86AEE16B03DEAB9D13D6E39B9F99853505F9589191A9FB26A2419F1747DA2FE1E0D9B3B8D6DBF3B111F0D729CCA067FD30E726094098C062F2E3238539AF5F0F1E2B0E8DD366B1A2287F1E56CF9D';
wwv_flow_imp.g_varchar2_table(83) := '7BC3C21D5AB069EBEDC17BADE751DF7276C2EE25AB15D659B3A253A0548B000CDE270980C10748A87BBC50676F2F254E56A500000878494441543C5C0842B6128F178385D95958949985C2F4F4A81626712B0A2EF6F5A2ADBB07E7BBAEE1DC95CE8F2DEC';
wwv_flow_imp.g_varchar2_table(84) := '8DF8C26FF56DE9E96AFE3E7AAF1FF92C2101889C5D4C5FC90B77FABABB5541B851E365BDB253672223250559C9C9C898918C64BB1D09560BECB2150E8B0C87C5029EBD9717F418F27A31E0F662C0EB46D7E010BA8706D1353880CEDE7EB48754009ECC26';
wwv_flow_imp.g_varchar2_table(85) := 'FFC25B525363B6569FE8494502209AB8D9ECF1C7839E1EF87A7AC66C2B1619865A71382505D69933E9D73ECAE04900A20C3496BBE3A5BD47CB7A0F068B93443B665E94434E4A1C2D336E89AF034CD1E679A3FE480044D28E315BFCD4217F9DC83C1E286E';
wwv_flow_imp.g_varchar2_table(86) := 'B75AFE9BFF0DC537B548658B5A3A5CB2DBA07EE91D76F5F51D5FD8A3268600098018CE716785DF2D4051C04F25F2BFD526CBFE5378FC6FFA5537C49C8829012879A77A09F362EC11304360262788803109288AB4A879DBB6D35A7B272433E5CA9A9A4259';
wwv_flow_imp.g_varchar2_table(87) := '66A7B40E86FA2702B14240866741BDF393E7B48E47880094BADE9CAFC036F18E11AD23A4FE89800909286E5F7E7365E5684E798D621022002B77EF9E27DB2DAD1AC540DD1281982360B3D8E7D46DDAD4AE75604204A0ECEDB7733D3EF745AD83A1FE8940';
wwv_flow_imp.g_varchar2_table(88) := 'CC10B0FBB21B37547EFC38659403142200A52E579A02DFD85430510E84BA2302B144408625BDDEE91C2D26A15170420460F9D1A3766B47FB683E6C8D82A16E8940AC10F066E53A8EAD58E1D63A1E2102C083287655F3B430F15B1953EB91A4FE6389C070';
wwv_flow_imp.g_varchar2_table(89) := 'A3B33C414440220580BFD228101114D920022627D0D2E82C9F2F2206810250751090D689088A6C1001731390F6353AB76D1111834001A8FE0D807B450445368880C909FCAAD159FE5911310813801257F57719F0772282221B44C0CC0424E0990667F953';
wwv_flow_imp.g_varchar2_table(90) := '2262102600C5AE6AAE682F89088A6C1001931378A8D159FEB28818840940916BF72D122C7F101114D920026626C0E05BD6E4AC3C2E22066102801D3BE4E24D77782041161118D92002A6242061A071EFFE14ECD83136AFBA46C1881300FF5E00AE6A4B35';
wwv_flow_imp.g_varchar2_table(91) := '8A85BA2502314080BDD7E8AC582F2A10D102C09F6B1E14151CD921026623C080E79A9CE54F88F25BA80094B86A9E6060CF8A0A8EEC1001B31190203DD9E0DCF643517E0B158062972B0FF0F163C142ED8A82497688C03409308B47C93B72E79DC24ECE0A';
wwv_flow_imp.g_varchar2_table(92) := 'FF2296B8AAEB1950324D5074391188390212D0D0E02C2F1519981E02401B82448E30D9320D01911B8046A00817805257D5160592CB34A3428E12016104D86D8DCE8A83C2CCE9F12C5E76F8B0CDD3DBF5219D0C1439CC64CBF00424B4CE6296C2BD4EA757';
wwv_flow_imp.g_varchar2_table(93) := 'A4AFC2EF007870C5AEAA1D80F40D9181922D22606C02EC9B8DCE8A1DA27DD4450056D5D414F864C6B304EB625F3464B247046E42C0EBF5B2C2631515C213E7EAF6052C7655BF05A092A60611200278ADD1597E9F1E1C7413005A0CD463B8C9A61109C860';
wwv_flow_imp.g_varchar2_table(94) := 'CE7A67C55E3D7CD34D00FC6B017417A0C7A0934D4311D8DDE82CFF845E1EE92A002B6A6B4B2C9252AF57F0649708E84D80C9ACB8697345935E7EE82A0081BB004A15A6D7E8935DBD09E8F6EC3F12B8EE02B0C2E55A6481EF088064BD4783EC13018104FA';
wwv_flow_imp.g_varchar2_table(95) := '15452A115101F84631E92E00FEBB809AAF02EC7B02E1932922A02B01D1A7FE260BD61002F0999D3B2D273267F155D03B741D15324E04841060071A9D158698EB861000CE9C1E0584CC3C32A23F0143DCFA1B660D20743C8A6BAB3E0D483B296FA0FEB394';
wwv_flow_imp.g_varchar2_table(96) := '3CD080008322C9D21F376CD9F6AA06BD47D4A561EE0046BC2F71553DC5207D27A268E82222606802D25F353AB7FDAB915C349C00703825B5553F6192F4989140912F44609A04BEDFE82CFFEA34FB88FAE58614007E64D8DBDBF53B0654443D62EA900808';
wwv_flow_imp.g_varchar2_table(97) := '26F05106AC579BF6EDFF6351A9BEC309CF9002C003287BE38D244F4AD2CFC1D8FDE104449F25020623F09AAD6FF0E1BAEDDB070CE697EA8E610540F58E31A9646FED3F31B07F30223CF28908DC9000C3771A9DDBBE0E49624625656C0108502BAEAD7A04';
wwv_flow_imp.g_varchar2_table(98) := '92F4130016A38224BF8840908004376378BCC959FEA2D1A998420038C4E2DADA75909417A8B290D1A754DCFBD7A44079BCD979E7613390308D007098F35DAE8499F03E05485F0360330360F2316E087818C377ED33D3BE55B7668DC72C519B4A0046A096';
wwv_flow_imp.g_varchar2_table(99) := '54572F6116FC3380ED66014D7EC62C01FE7CFF6B1F2C7F7FD4E93C65B6284D290023904B6BF76C5024E91940DA6036F0E4AFF9093060AF2CB3BF6ED85CC14FB39AB2995A00468817BBAAD683E14B90A40700384C3912E4B459080C4BC02B12539EADDF7A';
wwv_flow_imp.g_varchar2_table(100) := 'E701B3383D999F31210023C195B95C191E288F028C57572D34FBE090FF062220E10C53F09C5DB2FCA4CEE9EC349067D37225A604209444496D552593A57BC0D4758279D3A24417C72B813630E9B78ACC5E6DDE525E158B1062560042078BE71E9425DF76';
wwv_flow_imp.g_varchar2_table(101) := '49922AC0500660462C0E26C5346D02FD90502701D51253DEA877DE19F3F92AE34200C64F8BA2EAEA85B2CC4A15592A91985AA9B80012B2C03067DA53883A303E0109173F5A33EA00D0C22434C80A6BF031B941EFF45C7A808B4B01B811E845BB76399213';
wwv_flow_imp.g_varchar2_table(102) := '1313DD40822CCB3619B0F23F92C763F3F0FF2F49562649C44D8FD97A139B12634C61CC6B03BCCC66F3288057FDA3281E3B30D437383878EAAEBB860DE8BA6E2ED144D60D3D192602FA132001D07F0CC80322A01B011200DDD0936122A03F011200FDC780';
wwv_flow_imp.g_varchar2_table(103) := '3C2002BA112001D00D3D192602FA132001D07F0CC80322A01B011200DDD0936122A03F011200FDC7803C2002BA112001D00D3D192602FA132001D07F0CC80322A01B011200DDD0936122A03F011200FDC7803C2002BA112001D00D3D192602FA132001D0';
wwv_flow_imp.g_varchar2_table(104) := '7F0CC80322A01B011200DDD0936122A03F011200FDC7803C2002BA112001D00D3D192602FA132001D07F0CC80322A01B011200DDD0936122A03F011200FDC7803C2002BA112001D00D3D192602FA132001D07F0CC80322A01B011200DDD0936122A03F01';
wwv_flow_imp.g_varchar2_table(105) := '1200FDC7803C2002BA112001D00D3D192602FA13F8FF7F33A7F1CE3EA00E0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(25633889930423353576)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF4000000017352474200AECE1CE9000002B9494441545847ED95CB6B135118C5CF4CC824691A6712DBDA92C6DA472084BE7C805870518A20F800BBD1822E7423E24EB72E';
wwv_flow_imp.g_varchar2_table(2) := 'FD035C8850FC0B5A8B3B454AAB6EA456B19BA4D162312DD1645AA8269999D06432F7CA8436AF5667DA28226476F3B8E7FBDDF37DF70CD3FF6A86E21F5E4C1DA0EE40DD81FFCE01B2B90947368BD6860670A06877BAA01082F0F70DC81C07D66EDF53AA98';
wwv_flow_imp.g_varchar2_table(3) := 'CF014AC1245318EDEE46C0E32914594DA731DCDA86139E8385FBA9D515DC5FF8002AF000C3980231074029F8741A577BFB21D8B8A2703580FE62494AE3D6CB596C1C7099823005407F2471BBBF0F6E5BA5BDBB01E810E1541257666760F1B80D5D3004D0';
wwv_flow_imp.g_varchar2_table(4) := '7B3EE2F660C8EBAD1093D51CE662311C71F1B8D8D5853E5EA878FF30B288F1D82A589BEDB7108600DAFA3AEE9D1A025BD6D3CFA92426A251606BE04826833BC15EDCE8F1178B299A86934F9FC0D2DC5C1B4093A4E0E6D1C1A24846CBE3417811D4D95021';
wwv_flow_imp.g_varchar2_table(5) := '4C6519CF46CEC0E7283DBF34FD025F386B6D000300CE97EDEC5D228E694902C3B295009A866B4D2D18F6F98ACF1F8743784BB4DA008E5B2C38DBD955145910453C4F25C1582C3B00BA3502AF509A85C89A880D97AB36801E0A5CF6977A2BA9393C5A5A42';
wwv_flow_imp.g_varchar2_table(6) := 'BE2A70A8A2E0DCE10E38AC25CBA7979721353A6B03B0C932EE0E0C82291BC2A8246172250A95E3004AA10FA15BCDE3742000FB963384504C7DFA6878140D4F0155558C1E6A45702BFDB6B7A3A82ADEC7E3801EC73C8F3667232642211CEBEC84DD6A4544';
wwv_flow_imp.g_varchar2_table(7) := '1411517360CA1CD9CD0A43007D511321B8DEE307573578D5824A5EC56428045F730BE6D644B03C5F7B1015142885379BC55830081B5B397CD515E28A82F1F97970BEF63F17C5DB108E4C06173A3AE01776462CA1146FBEC6F03A2182750BA68AEBBAA65A';
wwv_flow_imp.g_varchar2_table(8) := '50BE4B3D9A05420A7F442BA5C8691ABE293212B202CDE9FC8BBF63C36EEEEF833D3BB0BF32BF5E5507A83B5077E027E7FA44301CF4FEB90000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(25633852136444353559)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA000000017352474200AECE1CE90000200049444154785EECBD07945E5779EFFD3FE7ADD37BD78C342A566FA32ED9964CC00683214030C68069699090E4CB2D1F5937F7';
wwv_flow_imp.g_varchar2_table(2) := '5B37F766252B8BDC1248D6971B92C0359818778C31B6912D1BD9D89634EABD8CA6F75EDF7EBE6F9FD10859CC296F3BEF79DFF3DF77E9CA41FBECF27BF6CCF99FBD9FFD3CD2A6430715B0900009900009900009388A804401E0287B73B224400224400224';
wwv_flow_imp.g_varchar2_table(3) := 'A012A000E04220011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712';
wwv_flow_imp.g_varchar2_table(4) := 'A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000';
wwv_flow_imp.g_varchar2_table(5) := 'E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0';
wwv_flow_imp.g_varchar2_table(6) := 'D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A2001';
wwv_flow_imp.g_varchar2_table(7) := '1220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512';
wwv_flow_imp.g_varchar2_table(8) := '200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A200112200112';
wwv_flow_imp.g_varchar2_table(9) := '20010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D139651220011220';
wwv_flow_imp.g_varchar2_table(10) := '0112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712';
wwv_flow_imp.g_varchar2_table(11) := 'A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000';
wwv_flow_imp.g_varchar2_table(12) := 'E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0';
wwv_flow_imp.g_varchar2_table(13) := 'D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A2001';
wwv_flow_imp.g_varchar2_table(14) := '1220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512';
wwv_flow_imp.g_varchar2_table(15) := '200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A200112200112';
wwv_flow_imp.g_varchar2_table(16) := '20010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D139651220011220';
wwv_flow_imp.g_varchar2_table(17) := '0112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712';
wwv_flow_imp.g_varchar2_table(18) := 'A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000';
wwv_flow_imp.g_varchar2_table(19) := 'E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0';
wwv_flow_imp.g_varchar2_table(20) := 'D1396512200112200112A000E01A20011220011220010712A00070A0D1396512200112200112A000E01A20011220011220010712A00070A0D13965125009280A204984410224E0500214000E353CA79D03041405B150088AF8130E438944A044638022FE';
wwv_flow_imp.g_varchar2_table(21) := '28EAFB1D5080680C8AFABFDD78E9ABFF71AB009000970C4992015986E4724172DDF86FF9D7FF967C3EB50E0B0990407613A000C86EFB71F4B94E407D912B402CA6FE515FF8E2651F0E23160A43894600F5C51F4D2F09695E18881D83058120793C80CB0D';
wwv_flow_imp.g_varchar2_table(22) := 'D9E306DCEEF9FFFD56C12046C41D86F4DA85AD9340120428009280C74749201D04C4977C2C10402C18446C2E30FF852F5EF4F39FF4F62E3705821B92D703211264BF5FFD23B9DDF61E3B4747020E234001E0308373BAF622A06EDB2F7CD107C40B7F4E7D';
wwv_flow_imp.g_varchar2_table(23) := 'D9DFDCCAB7D770131B8DBA7B20032E175C7979F362C0EB5505C1C2AE42620DF3291220816408500024438FCF92400204D42FFCB9B91B5FF8E2EF10104BF3167E02E34CEB23920CD9EF9BDF1D581005DC21482B72364E02B713A000E09A2081341350B7F2';
wwv_flow_imp.g_varchar2_table(24) := '6766109D9D83120ACE9FD767C3767E9AB9BCA7F91B4707B2CF07393F7FFE8FCF67E508D81709388E000580E34CCE095B4160E11C3F3A33839878F1874356749B337D481E2FE4FC3CB84B4AE68F0B8473210B0990404A095000A414271B733401458178E1';
wwv_flow_imp.g_varchar2_table(25) := '47A7A6109D9975DEB67EBA8C2FBBE02A2880ABA458F521E0CD82748166BB4E234001E0348B73BE292570F34B7F7A7ADE633F12B6767B5FBC1C5D2E783C6EF85C6E783D2EE47BBDF0B93CF07BDCF0BB3DC877BB51E2F5E2625F3F2E0D0DE8CEFF3BF77F04';
wwv_flow_imp.g_varchar2_table(26) := '23E1308602018C0783189E9BC5F0DC1C466EFC3D2A763384BF422C062526AE275AE8BB208E09DC1EB80A6E1C11F066414AD7321B731E010A00E7D99C334E0101F1E28F4C4CAA67FBB1C05C0A5AD46FC2E772A1C4E7436541216A8A8A50595080F2827C14';
wwv_flow_imp.g_varchar2_table(27) := 'FBF3E073BBE092E7EFE04BE225290192FAFFDE5B7AA7A7F14F47DE45241058B433E1957FE9CBBF633897915010238120FAE766716D72026DA3A3B83632822BC34398D068DBB0D1042AC83E3F5C4585701515A9D70D59488004E2234001101F2FD6763881';
wwv_flow_imp.g_varchar2_table(28) := 'E8EC2CA21313884E4FA7E54BDF2549C8F37850925F80F242F1922F4459413E4AFC7EF54F99D7074F82E7E193E130FEEECD37119C9B5DD48AE2857AF10B5F4ACAC263A110DAA6A7D03639816BA363B83A3C8C6B2343E89D9A5A883F9854FB5A0F0B1120FC';
wwv_flow_imp.g_varchar2_table(29) := '05C48D021E11A405311BCD410214003968544E29F50484277F64744C3DE34FC7B6B7F8925F5D558D3535D5682C2E46BEF8A2152FFA1446D2EB09CCE19FDF7E17E1B999C505405E1E2E7EFE8BA98707602A1CC6DBFD7D38DCD58937DADBD13F3D95F27E44';
wwv_flow_imp.g_varchar2_table(30) := '4C01717BC05D5A3A2F045848800474095000708190800E01E1D017191F57EFEDA7AA88ADF9327F1EEA8A8AD050518EA6B272D41617C1EF4A6FA4BC4C0A80DBD95D9F9EC25BBD3D38DCDE8E77BABB301789A40AAFDA8E1000EEF272D57990850448607102';
wwv_flow_imp.g_varchar2_table(31) := '14005C1924701B01714F5F9CED472627119B5D7CBB3C5E68E2A55F9C9787A6F2722C2FAFC0D2F23254E6E5434E703B3FDEFE457D3B09805BC71F8EC5706264046FF674E3706707CE0FF4CFE73F48B648921A68C85D56A60A0226304A16289FCF35021400';
wwv_flow_imp.g_varchar2_table(32) := 'B96651CE277102E21ADFF4342263E32973ECABCACFC3E6DA7AACA9AE4675713164B7C8A2979914BC761500B71BAC6F6E16CF5CB982A7CE9D43CFD444E2F6BCE549D92F7604CAE02A2C4C497B6C840472810005402E589173489A80D8EA0F8F8CA8897792';
wwv_flow_imp.g_varchar2_table(33) := '29E2D55EE4F361795535D6D6D6606969190ABDDE649A4CD9B3D9220016262CF6008E0E0FE3E9CB97F0D2E54B980B05936671530888A38114FA57243D30364002192040019001E8ECD23E04C475BEF0D0F00DAFFE58E2039324349496616B433DD65456A3';
wwv_flow_imp.g_varchar2_table(34) := '34CF6FBB174CB609805B8D311D89E0C5CE0E3C75F1024EF6F4004A32B692E1CACF83A7AA4A8D32C842024E254001E054CB3B7DDE8AA23AF785474613F6EA97C54BBFA8041B1A1AB0B6B61AA5FE3C88FFCDAE259B05C0AD4CAF4D4FE399B6AB78FAEC598C';
wwv_flow_imp.g_varchar2_table(35) := '26739B4092E1A9AE52AF0FB290801309500038D1EA0E9FB3B8CA1719194DFC9C5F92D05C59855D4B9BD05C568E822C0942932B026061F9461405CF7576E01F5A8FA2676424E1B80CC22F40BD3A989FEFF09F0C4EDF690428009C667127CF5751101E1D55';
wwv_flow_imp.g_varchar2_table(36) := 'EFF327BA85DC545989DF58B50A2BCACAB38E64AE098005034415053FE9EAC4B78F1E41D7C87042761137045CA565F09497D9EEE826A109F1211230418002C0042456C9720262BB7F72527DF1279295CF25CB68AEAEC1DD2B5760597109B2352F5DAE0A80';
wwv_flow_imp.g_varchar2_table(37) := '85D5195314BCD8D78B6F1F3B82EBFDFD092D5AE113E0A9A898BF2D60E3E39C8426C78748E0360214005C12394D4078F58706871013E16FE3BD5B2E49682AAFC09E15CBB1AEA212224C6F36975C1700B70A8157FA7AF1F7478FE2F2607F027697E12A2E82';
wwv_flow_imp.g_varchar2_table(38) := 'A7BC9C3906B279C173EC860428000C11B142B61210417C82BD7D713BF989D7FCCAEA1ADCB56A1596E79083985304C0C27A15D7085FEDEFC3B78E1DC3C5DEEEB897B1488EE4ADADA56F40DCE4F840B610A000C8164B719CE609882DFFB1B1790FFF38AF8B';
wwv_flow_imp.g_varchar2_table(39) := '359657E003AB56A1B1AC2CE1A43BE6076A6D4DA709805B85C0B39D1DF8ABB70E63722AFE1C04EE8A4AFA0658BB54D99B450428002C02CD6EAC2120EEF587FA07109B5D3CE18DD6285C2E177E63F51ADCB5B4099294ADA7FCFA8C9D2A0016A88C8642F8AB';
wwv_flow_imp.g_varchar2_table(40) := '93C7F1FCE9D371EF0A896C839EEA6A8613B6E6C798BD58448002C022D0EC26FD04A29393EA797FBCD9FAB63436E1C0CA95A8CCF10C724E17000B2BF0972323F8CF6FFD025D713A0A4A6E0F3C5595106280850472810005402E58D1E17350623184878620';
wwv_flow_imp.g_varchar2_table(41) := '04403C8E7E79FE3CDCB76E2DB654D7C06D61529E4C998B02E057E403D128BE7DE13CFEB5F528A2C138420CCB2EB8CB4AD504439203D64CA6D62AFBB586000580359CD94B9A08C4824184FAFAE28AE12F9CFC76AF588EF7AD58853C777A53F0A669DA0935';
wwv_flow_imp.g_varchar2_table(42) := '4B01F0EBD82E4D4FE1CF7EF916CEB65F8F8BA9081A241C0485A3200B09642B010A806CB51CC70D3581CFD010C4B9BFD972474D2D1E58BB0665F9CECB134F01B0F82A11F1037ED07E1DFFE3CDC39815D7454D16113C48F805F048C0243056B31D010A00DB';
wwv_flow_imp.g_varchar2_table(43) := '998403324320323E81F0E08099AAF37524193B962FC74756AD8208ECE3C44201A06FF59EB9397CFDD0AB38DBDD15D7F2709797C3535919D733AC4C027620400160072B700CE6098870BE43436A221FB3A5ACA8181FDEB8116B4A4BCD3E9293F528008CCD';
wwv_flow_imp.g_varchar2_table(44) := '1A8EC5F037674FE3D12347E27226E59180315BD6B01F010A00FBD98423D220A0A6EE1D1E9E77F633599A6B6A71FFFA75A8F3E7997C2277AB510098B7EDA1817EFCFB570F622A8E6C83727E01BCD54C316C9E326B669A000540A62DC0FE4D11109EFEA1DE';
wwv_flow_imp.g_varchar2_table(45) := '5E88E87E66CBAED5AB71FFF215591FC2D7EC7C8DEA510018117AEFBF0B5E5F7FE310CE7674987E50F278E15BD2C010C2A689B1622609500064923EFB3645205E4FFFC2BC7C3CB07103D65756996ADF29952800E2B7F4C291C0F78F1E81128D9A6A408800';
wwv_flow_imp.g_varchar2_table(46) := '4F4D355C4C2F6C8A172B658E000540E6D8B36713046273736A643FB359FC2A8A8AF1A9AD5BB0A490C15A6EC74B016062C16954393438807FF7F24B9836794B8079041267CD27AD234001601D6BF614270171CD4FBCFCCDC6F36F59BE02F7AF5A05BFCB15';
wwv_flow_imp.g_varchar2_table(47) := '674FCEA84E01909C9DD55B02AFBF86B35D9DE61A9224F59AA03B87124A999B386B650B010A806CB194C3C629BCFC85B7BF99C87E1E978CBBD7ADC7DD4B1A79DEAFB34E280092FF210AC562F8E3C36FE0D54B17CD352649709796C253C5E32873C058CB4A';
wwv_flow_imp.g_varchar2_table(48) := '02140056D2665FA608A899FCC4CBDF449124091F6D69C18E9A5A13B59D5D85022035F6178183FEFCE8BB78EAE409D30DAA19052BCA4DD7674512B0820005801594D9876902EA97FFE0A0A9FAF95E1F7E6BDB36DC515666AABED32B5100A476057CEBFC59';
wwv_flow_imp.g_varchar2_table(49) := 'FCFD5B6F9ADAA5123D8B60412268100B09D8850005805D2CC171A8A17D4322439BA218D228F6F9F140CB56AC2DE32F544358372A5000982565BEDE93D7DBF0E7075F816262CD8A6894DEBA5AB80A0BCD77C09A2490460214006984CBA6CD1388CECE22D4';
wwv_flow_imp.g_varchar2_table(50) := 'D363EAE59FE7F5E12B7BF7A0D681F1FCCD13FDF59A1400C9D0D37EF6605F2FFEE8C59F22123591934292E0ADAF87ABC079B928D2439FAD2643800220197A7C362504C4CB3FDCDF6F2AA94F5D49313EBE652BEA0BF815152F7C0A80788999AF7F646418BF';
wwv_flow_imp.g_varchar2_table(51) := 'FBC2F39835915A58C409F0D65443840F6621814C12A000C8247DF60D251C46B0B3D3549095DAD2127C726B0BEAF2F88B3391A54301900835F3CF5C989CC0575E781EC3D3D3860F496E0F7C4D8D4C276C488A15D2498002209D74D9B62E01251442B0B717';
wwv_flow_imp.g_varchar2_table(52) := 'E26FA3B2A4A2129F6B6941A1C7635495FFAE41800220FD4BA36376060FFFF8590C4D4D1976A62610AAA961D8604352AC902E021400E922CB76F55FFE91881AE427363B63486A5979253EB1750BCA7D3EC3BAACA04D8002C09AD571756A0A0F3EFB14A603';
wwv_flow_imp.g_varchar2_table(53) := '01C30E8543A0B7AE0E9024C3BAAC4002A9264001906AA26CCF9880A220D8D3632AB14F6971317E7BC72E94FABCC6EDB2862E010A00EB16C8F1B1517CFE99A71036913F406411F435D4530458671EF674830005009782B50414454DE92B82FD1895D2BC02';
wwv_flow_imp.g_varchar2_table(54) := '7C61F72E54E53195AF112B33FF4E01608652EAEA1CEAEFC3575FF8096231E32442EEB232354E00770252C79F2D1913A0003066C41A29246036CA5F9EC7838F6FDF8E75BCE79F32FA1400294369BAA1A7DBAFE3CF5E79C9547D356F4069A9A9BAAC4402A9';
wwv_flow_imp.g_varchar2_table(55) := '204001900A8A6CC314815820A0DEF5379356F5D33B766223E3A79BE26AB61205805952A9ADF78F172FE07FFCE275E3462519FEA54D90BC3CEE3286C51AA9204001900A8A6CC3908078E9073BBB0CD3FACA9284F7AFDF88BB9B1A0DDB6485F8085000C4C7';
wwv_flow_imp.g_varchar2_table(56) := '2B95B5FF5BEB517CBFF5986193725E9EEA1428D209B39040BA095000A49B30DB570984FAFA119D9A34A4B177F56ADCBF62A5613D56889F000540FCCC52F584086EFDA7BF7C133F3D7BC6B0495749897A3D908504D24D800220DD84D93ECCA6F6DDBE7C05';
wwv_flow_imp.g_varchar2_table(57) := '1E58BD9A297DD3B4662800D204D664B35145C1570EBE825F5E6FD37F42E40CA8AD81ABA8C864CBAC46028911A000488C1B9F32494044FA0BB477004A4CF789BAF20AFCEEAE5DF0F03EB449B2F157A300889F59AA9F988946F0C0534FA27B625CB769C9E5';
wwv_flow_imp.g_varchar2_table(58) := '826FD93288BF5948205D042800D24596EDAACE7EA1BE3EC3FBFE2545457864FB76D430C46F5A570D05405AF19A6EFCE2C4043EF9D413081B240F721515AB3B01BC1A681A2D2BC6498002204E60AC6E9E407868C8D47DFFCFECDE8DF5E515E61B66CD8408';
wwv_flow_imp.g_varchar2_table(59) := '500024842D2D0F3D76ED2AFEE2D59F1BB6ED2E2F9F8F0FC04202692040019006A86C12884E4D21D4DF6F98DE77CBAA95F8E4AAD56020D4F4AF1A0A80F4338EA787AFBF71082F5FBA68F888AFB111E276000B09A49A000540AA89B23D35B94FA0A3D3F0DC';
wwv_flow_imp.g_varchar2_table(60) := 'BFA6BC02BFCF737FCB560C058065A84D75341389E081679F46F7D8A86E7DC9E783AFBE9E49834C5165A578085000C4438B758D09A871FE7B0D93FCE4F9F2F0E08E6D58555C62DC266BA4840005404A30A6B4918B9313F8E4138F231CD3779275150B7F80';
wwv_flow_imp.g_varchar2_table(61) := 'DA94F6CDC6488002806B20A504A29393080D0CE86FFD4B123ED2D282DD35FC859652F8068D51005849DB7C5FDFBF7A05FFEDB583FA0F88AB810DF570E5E79B6F983549C0800005009748EA08280A021D1DEA11805E59BE6409BEBC6973EAFA654BA60850';
wwv_flow_imp.g_varchar2_table(62) := '0098C294914A5F7FE335BC7CE9926EDF2244B07FE952DE0AC8888572B3530A80DCB46B466615191D5533FDE995CAB2323CDCD2826A9F3F23637472A71400F6B5FE6C348AFB9FFC117A27277407E9AEA884A7A2DCBE13E1C8B28A0005405699CBBE838DCD';
wwv_flow_imp.g_varchar2_table(63) := 'CD21D4DBAB9FE84792F1995DBBB0BE9CBFC03261490A804C5037DFE76B7D7DF8FD9F3CA7BF0BE0F6A84701B2CF67BE61D624010D0214005C1A292120B2FC45676674DBDABD761D3EB46C1943FDA68478FC8D5000C4CFCCEA277EE7E02B78A3ED9A6EB76A';
wwv_flow_imp.g_varchar2_table(64) := '80A03AFACF586D9B5CEC8F022017AD6AF19CCCDCF92F282EC69FECDD8B3C99A14D2D36CFCDEE28003245DE7CBFFD7373B8F7F11F2210D6F1A39124F8962C616C00F35859933B005C03E920A0C46208B6B7438944B49B97643CB0AD05BBAA99E12C1D3630';
wwv_flow_imp.g_varchar2_table(65) := 'DB260580595299ADF79D0BE7F1CDC36FE80E42F6E7A94701CC1590595B657BEFDC01C8760B6678FC66C2FDAE5BBA149F5ABB0E1E59CEF0689DDD3D054076D83FA228F8C8334FA26D644477C07408CC0E7BDA7994140076B68ECDC766D6F1EF77EFDE8FA6';
wwv_flow_imp.g_varchar2_table(66) := '02DE5FCEB4392900326D01F3FD9F1C1DC5834F3FA11B4F43727BE06B5CC20881E6B1B2E66D042800B824122610ECEE36CCF4B771C50A7C7AF59A84FBE083A9234001903A9656B4F48D5FBE8567CE9ED6ED8A0E8156582277FBA000C85DDBA67566B1D959';
wwv_flow_imp.g_varchar2_table(67) := '0801A0574A4B4AF03B3B77A3C4E34EEB58D8B839021400E638D9A5D65828847B9FF8374CCCCEEA0EC9D7D404D9CFB81A76B15B368D8302209BAC6597B12A8A7AE7DFE8DADF07B76CC19DF50D7619B5E3C7D133378B7F7EFB5D84038BBF508463D9C547BE';
wwv_flow_imp.g_varchar2_table(68) := 'E8784E7602F0E4F536FCA79FBFACBF0B20F204D4D43042A09D0C972563A100C81243D96998D1E96984FAFA74CF271BAAAAF0F9966D2874F1DA9F5D6C37110AE1EFDE7A13A1B9B945872442CD5EFAE257EC325C8E038002E0BE277F8476BD8C81B20BBEFA';
wwv_flow_imp.g_varchar2_table(69) := '3AC8CC13C0351327010A803881B13AE6BFFEA7A7B551C82E3CB26737EE2829252E1B11E81A1DC5778E1C412C165D7C549284CBBFF3FB361A31872208BCD0D9813F7DE9455D18E2E52F6203B090403C042800E2A1C5BA880583087676018A76FAD2A6FA7A';
wwv_flow_imp.g_varchar2_table(70) := 'FCEE96ADA49529028A8270248291B9394C0603989C0B602E18C2C9DE6E0C18446BBC6759336A4B4A5053548C9AC24254E5E5A1B9B0108D79BCC59129738A7EEF7DFA49B48FE8E7D9F03737F34640268D94857D530064A1D13239E4505F3FA253939A4370';
wwv_flow_imp.g_varchar2_table(71) := '7B3CF8ADEDDBB1A18CF1FEADB093A2C430170A63261040CFD4143AC64731393B87D95004816818C1700433E110A28AD84C8EB348120009922CA1C8E7C7A6DA5A6CAEA9C1FACA2AECA9AA46819BCE9D71124DB8FA339DEDF8C64B3FD37DDE5D5E0E4F6565';
wwv_flow_imp.g_varchar2_table(72) := 'C27DF041E711A000709ECD139EB1120E23D0DEAE7BF6BF7249233EBF7123E3FD274CD9DC8322F2E2B5D151B48D8EE0EAF008FAA726114BE4256FAEBB5FABE5F17AB167E932DCBB7C05DE5757874A2F93D32488D2D46342C0BDFF897F43CF844EB640D905';
wwv_flow_imp.g_varchar2_table(73) := '7F5323842F070B0998214001608612EBA804C28383888C8FEBD2F8DCBE7D58C3B3FFB4AC98D950081DE363B8D2DF8F6B2323189D9B539DC4325E6417763635A9D11E3FD6D894F1E1E4EA009EB8DE863F37B811C05D805CB57E7AE64501901EAE39D7AA38';
wwv_flow_imp.g_varchar2_table(74) := 'FB1719FFF462FED75554E07776EC8497217F536AFF996000A7FBFB71B6B70F5DE363967EE9C7351149426551313EB769333EBD62252A98B2362E7C4695C3B118EE79E2710C4E6AEF02481E2F7C4B9B20F167D00827FF5D1CF06D3A74D0161F11B486BD09';
wwv_flow_imp.g_varchar2_table(75) := '84078710191FD31EA424E1B33B77626D05CF205365C9BED919BC79F51ACEF5F62012D376BA4C557FA96EE7C18D9BF0875B5B50EBCF4B75D38E6DEFB16B57F117AFFE5C77FEC20F40EC04B0908011010A002342FC77888C7F81B6EB80D6F53100F56515F8';
wwv_flow_imp.g_varchar2_table(76) := 'DA9EDDA495240171D63B38378BA3DDDD38D9DE8E905E96C524FBB2E271B72CE3C1CD5BF1B58D9B50CD6875492317BB00773DF16F189DD476C495DC6EF8962DE32E40D2B473BF010A80DCB771D2338C4E4DCD07FED1291FD9B419BB790F3929D6FDC120DE';
wwv_flow_imp.g_varchar2_table(77) := '6CBF8EF39D9D0885C349B5B5E8C3AA57BF28921A354EFC9FAADFE04DE7C15B360353EC50E8F578F1F096ADF8BDF51B504127B5A46CFBE8B5ABF84B835D006F43035C050549F5C387739F000540EEDB38B9198AB0BF7D7DBA817F1A4A4AF1F99D3B50E8A1';
wwv_flow_imp.g_varchar2_table(78) := 'F77122B0C7C361BCDCD18EF3D7DB110D871269E2BDCF4832649F0F92CF0BF13528B9C41FF9C67FBB00599ECF237F430128E2652F8E18623175B7478946555F0F2522FE0E430986100B2C1E3D30DEC116F8FCF8C65D77E3D3CB57C4FB28EBDF20108CC5B0';
wwv_flow_imp.g_varchar2_table(79) := 'EFB14731A911D151547389F0C0B5B5644602BA042800B8407409C4020104BB44E01F6D5791875A5AB0A1B68E241320707C7404BFB8760DC3C323BAC1958C9A162F74E1002617E4C3959FAF0684112FFFA48AA260411C882BA022FD737476164A28A4EB0C';
wwv_flow_imp.g_varchar2_table(80) := '6AA6CFDDCB9AF1D777DD8D0606183283EBD7EAFCC5D12378EC44ABE6B32255B0B7A15E15822C24A0458002806B439740786404919111CD3AF95E1FBEF1BEF741A6D7715C2B49C8A99F7675E2DD0B17D5AFEC848A24A959E05C454570151626FFC2373908';
wwv_flow_imp.g_varchar2_table(81) := 'B13B208E854438682110F5C4A15E93791E0FBEF9C1FB716F5DBDC99E596D81C099F1317CF2C9277445A3BBA2129E0A3A0372D56813A000E0EAD02510ECE8442C18D0ACD3B274293EB17E0329C641603010C04F2F5FC6B5EEAE389EBA515592E1125FF945';
wwv_flow_imp.g_varchar2_table(82) := '4590F3F22C7BE96B0D548801911A5A1504066186B5DAF86CCB76FC59CB365E1F8D7335DCFFDC33B83A38A0BB0BE05FDE1C67ABACEE240214004EB2769C73155BBEC1EE1ECDAF0C8F2CAB57FF569657C4D9B273ABB74F4EE1A933A730AE17D14D038F48D7';
wwv_flow_imp.g_varchar2_table(83) := 'EB2E2F53BFF66D571445DD11080F0D25743CB0A16929BE7DE01E34F0CAA069D37EF7F225FCF5EBAFE9D6F72D5DCA4E3DB6EA00002000494441546300D3449D579102C07936373DE3D0C000A23A2FAA9AE2127C75CF6EB85D499E359B1E5176577CABBB07';
wwv_flow_imp.g_varchar2_table(84) := 'AF9C3B836854231B9FDE8BBFB2423DDBB77D114260660691D1B1B81D074B4A4AF1CF1FFC10363392A429338F8542D8F3E87711D38911C1630053281D5B8902C0B1A6D79FB8F0040FB6B7AB1EE15AE5C09A35783FBDB90D57503016C5ABD7DBF1EE952B88';
wwv_flow_imp.g_varchar2_table(85) := 'EAC452B8BD21D9E787ABA404AEE2A2ACBBD32D6E13442727D5D0D1C269D06CF1E717E0EFEEBD0FF754D7987DC4D1F5BEF6FA6B3878F9922603B186843360D20EA18EA69CBB93A700C85DDB26353371AE1BECEED66CC325CBF8BD3BEF42BD1DB7A3939A79';
wwv_flow_imp.g_varchar2_table(86) := '6A1F0E44A378E1CA659C6C6B33DDB0F0E81791DCC4CB3FDB43BA0A2110191B476474D4F42D074976E1BFDE7B2F3EDDB4CC3433A7567CB5BF0F5F7DFE39DDE97B972CC98EDD23A71A3183F3A600C8207C3B776D14FAB7B9AC1C9FDBB5133ED965E7696474';
wwv_flow_imp.g_varchar2_table(87) := '6CE2E5FF686B2B3A87874C8F43BCF43DE5E53997D75D380B8A6452C24FC04C1122E80FF6DD893F5AB3CE4C7547D7D9F5D8F73136A3CDD555540C6F1D6302387A91684C9E0280ABE2D708883BDF4191F84767EBF6A31B36AA19E0581627205EFECF5FBA8C';
wwv_flow_imp.g_varchar2_table(88) := 'D3ED26BFFC2509EED2D2F97CEE3723F6E5185D45417868583FA7C4AD539664FCD96FBC1F5FE23193EE42F8EB13ADF8EED1239A75444C00DFB2A559BF9B94633F0DB6980E05802DCC60AF4144C627101E1AD4BEDF2DC9F80F07F6A384415C340DF7DCD5CB';
wwv_flow_imp.g_varchar2_table(89) := '3876F98A39C34A32BCB535EAD53E271435B4F4C0A06E6E89050E6227E0BF7FE8C3F8487D8313D02434C7EBD3D3B8EFDF7EA0F3F32AA951019DB2BE1282E8D08728001C6A78BD698BB4BF7A77BA1BCA2BF0D5DD4CFCA3C5F095F6761CBE70018A629CC14F';
wwv_flow_imp.g_varchar2_table(90) := 'F27AE1ADAE869C0D1EFE29FC5911EB2B3C3C0C2518346CD5EDF7E33B1FFE28F655F0BAA916AC7B9F7B06ED3A3101C4CBDF5BC7689D868BCD611528001C6670C3E92A0A026D6D9ADEFF229DCC07D6AFC7DD4BE9A0B518CB13838378FAD85143CCA282EAA1';
wwv_flow_imp.g_varchar2_table(91) := '5D5F9773E7FDA6262F7210854208F6F69ABA25905F5C8C673EFA9B589ECF04378BF1FDAF278EE30747DFD53E0670B9E06B6EE63180D9C5E9907A14000E31B4D9698A5FCA818E0ECDEDC422AF170FEDDA85A545C5669B744CBDB6A949FCF0C811044C7CD5';
wwv_flow_imp.g_varchar2_table(92) := 'AA5F6422594BAE9EF79BB4BAB825A03A07EAA4B75D68AAB961099EFDE0FDC817898C58DE43E0D5FE7E7CF5F96775A9F89A9AD4D0D12C24B0408002806BE13D04C42FE2507FBF2695E6AA2A7C69FB0EC80E7F71DD0E28A228F8CEB1A3E81932F6F81791FC';
wwv_flow_imp.g_varchar2_table(93) := 'D4ED58325431C623023EB06113FE61EF3EFED4DE46602E1AC5967FF92768A7EC023CD535709796901D09DC244001C0C5F02B02AA97F6901ABC45ABDCB97A353EB86225A9DD46E0C56BD7F0CB4B170DB9886D7F5F53235FFEB793521435EE84083F6D54FE';
wwv_flow_imp.g_varchar2_table(94) := 'F307EEC5E79B994EF8764E0FBDF8531CEFEED4C4E72E2D83A7BACA082FFFDD410428001C646CA3A98ABBDAEAF53FAD2D6C49C2C33B77631D338CBD07E5F9E111FCF0C83B4678211CFE7C0D0D8E3DF33702140B06D5DD2723C740B7CF8F177FEB412C2BA0';
wwv_flow_imp.g_varchar2_table(95) := '3FC0AD4CFFFEDC197CEBAD3735310B475371ECC4A880462BD139FF4E01E01C5B1BCE54E47A173700B4D2BB8A2B597F74E01E5431C7F84D9693E1107E70E4287A27B4774DD4CA92046F430323B219AC423502A5CE1A5C787CDBB266FCDBBD1F345CD34EAA';
wwv_flow_imp.g_varchar2_table(96) := '707C6C140F3DFD94E6F54AF1F32B8E9E9C76E3C4496B20DEB95200C44B2C87EBABF7FF75AE12959594E00FF6EC835F167701580481E72F5FC691ABC6F7FD3DD5D56AA01F166302E2084A3806EA96FF3F70D25FDEF7213CD8B4D4B84187D4882A0AB6FFF0';
wwv_flow_imp.g_varchar2_table(97) := '0798D1890AE8A9AA82BBACCC2144384D2302140046841CF4EF46D9FF5A96AFC0C7D7AC015FFFF38B623C14C2FF3C7408D168447795F00E76FC3F44220D756C7646F7C1C28222BCF2A90751E9F5C6DF418E3EF1B5C3AFE3E0850B9AB3E35ACC51C327382D';
wwv_flow_imp.g_varchar2_table(98) := '0A8004C1E5E263E2FA9FD6F9ABF0FAFFD4B6EDD8585D9D8B538F7B4EC2EBFFE9F3E771A6A35DFFE55F50004F5D1DEF5FC74958BD19D0D7A71B904A34F9E0F69DF8CB966D71B69EBBD57FD8760DFFE5E02B9A13146181FDCB9B731700671617010A80B870';
wwv_flow_imp.g_varchar2_table(99) := 'E56E6535284B5797660020BFDB8D3FDE7F00453CFF57178170FC7BFCD811DD5CECE2CCD5D7D8A83AFFB1C44F40754A15A2542725B5E4F3E167BFF5692CA743A00A580D0BFCC3EF6BC39664F89B97D11130FEE598934F5000E4A459E39F9451FCFFFACA4A';
wwv_flow_imp.g_varchar2_table(100) := '7C6DC74E5E5FBB81F65F5B8FA16D60401734EF5DC7BF0E6F7F223221FC5274F25200B87FE326FCAF3D8C0DB0C06ECBFFF957CCEA04A3F22D594247C0E497664EB440019013664C7E12E297ACDEFDFF1D2B57E16377DC917C4739D042EBE0209E3B765437';
wwv_flow_imp.g_varchar2_table(101) := 'E88A9C9707F18B96C17E9233B8380A10375374E30348127EF2D067B1DA21C9948C887EE6E59FA155E7688A8E8046049DF3EF1400CEB1B5F64C4D0461F9F0D616EC613211288A826FFDF22D0C4D4CE8AE1C35FB5A31C325A7E2C74BCD1ED8D7A7DBD4FE35';
wwv_flow_imp.g_varchar2_table(102) := '6BF19DBB0FA4A2BBAC6FE3BFB41EC30F5BB5F3518875296EA548B29CF573E50492234001901CBF9C785A9CB1063B3AA144C29AF37964DF9DB8A384614407A7A7F1AD5FBCA16B7739BF00BE867A7EFDA7EAA74308D4AE6EC402DA510245709B173EF51056';
wwv_flow_imp.g_varchar2_table(103) := '7117008FB7B7E1FFF9F92B9AF13CC4EE948807C08040A95AA0D9DB0E0540F6DA2E652317CE5681EBD7357F6194E7E5E1A13D7B50EFCF4B599FD9DAD04F2F5DC2DBD7AE6A0F5F92D4AD7FF14B96257504C41180B81A089D14CB5FD8B90BFF694B4BEA3ACD';
wwv_flow_imp.g_varchar2_table(104) := 'D296D480404F3DA9CD4A16CEA94B20D3A1374B2D9CBA615300A48E65D6B6A466006CD7BECEB6BCBC1C9FDCB61D251E4FD6CE3115031F9A9BC50F8E1EC5C8F4B46673AE820235E21F4BEA09847A7B11D5615F52548CB73EFD19781DBEB5AD2606FADEBFE8';
wwv_flow_imp.g_varchar2_table(105) := 'DE9EF02E59C2A894A95FA259D7220540D6992CF50316BF54C52F57ADB2B561093EB66913DC0ECF5E77B8B3132F9F3DA3C989A15653BF366F6DD1304CB0ECC2DF7CE87E7CBC61497A079205ADEF7FE271F48D8F698E541C0188A0402CCE264001E06CFBAB';
wwv_flow_imp.g_varchar2_table(106) := 'B38F8C8DA95900B5CAFB57AFC6016600C4DFBFF516FA7562FE33CA5A9A7F981405A1FE0144A726353BDAB7661DBE7BF7FE340FC4FECDFFEE6B07F1BA4E886ADE04B0BF0DAD1821058015946DDE477850A400D6FE5AF8D496ADD85C5F6FF359A477782373';
wwv_flow_imp.g_varchar2_table(107) := '017CFB8D4388C4629A1DF1DE7F7A6D205A37DAAD72FB7C38FAD94750E076A77F3036EEE16F4F9DC43FBDFBB6E608C54D00715385C5D90428009C6D7F75F6E28A95B86AB568915DF8BD3DBBD158E2EC443687BBBBF1F2E953BAABC5DFDCCC54BF69FE7912';
wwv_flow_imp.g_varchar2_table(108) := '7101026DD73533DE89EEFFF6C30FE0A30E3F06F8495727FEDDCF7EAA2D00E8AB92E6959A1DCD530064879DD2364A251C5673B06B055A91DD1EFCDFFBF7A3C0C11EC3E1580C8F9D3983AB3DDD9A765003FF3436A6CD4E6CF8570482DDDD10FE005AE5BE0D';
wwv_flow_imp.g_varchar2_table(109) := '1BF1EDBD773A1AD9E5C9497CE4F1C7B4D7AB3F0FBE26AE57472F1291A57CD3A1838AD3213879FEE2C52FB2008A9B008B157F7E01FE6CFFDD7049CE0D1A22B6FFFFE1EDB7100A0434970AD3FD5AF753141E1945646458B3C3FC82421CFDCC67E171F06D80';
wwv_flow_imp.g_varchar2_table(110) := '9948042D8F7E17E28AEF6245F278E15BDAC46040D62D5B5BF64401604BB358372835CA5AFF80E69DE1F2B272FC5F7BF6383A05F0D5B1517CEF6DEDF35435E9CFD2A50CAC62D1B255456B5F9FE6CB0DB20BDFFFF827B0ABA2D2A211D9B39B8D8F3D8AE0CC';
wwv_flow_imp.g_varchar2_table(111) := 'E2299545102011AF8289AAEC693BAB4645016015699BF663740360595D3D7E7BEB569B8EDE9A61BDD6761DAF5D3CCFED546B701BF7226E038898001A2F37D1C07FBCFB007E7BCD5AE3B672B8C681E79E46AF48A4B44851AFACD6D73360550EDBDFCCD428';
wwv_flow_imp.g_varchar2_table(112) := '00CC50CAE13AE191114446463467D8B262253EB17A750E13309EDAA3C78FE372BF762C7A7779393C95CEFEDA34A698DA1A46C2F5836BD6E25B0ECF0DF0F1975FC4B98E8EC5C1CB2E786BAA190B20B5CB32EB5AA300C83A93A576C0E1E161444647351BBD';
wwv_flow_imp.g_varchar2_table(113) := '7BDD7ADCBB6C596A3BCDA2D6A622117CEF9DB73130A97DF75C44FE13110059AC23100B0410ECECD4ECB0BEAC0CAF7FEA21EB0664C39EBEF2C6211CBE74515300782A2BE02E75F6ED1E1B9ACDD2215100588ADB7E9D19A501BE6FD366DC25D2DA3AB45C9D';
wwv_flow_imp.g_varchar2_table(114) := '9EC2D3478E624A23118DBA952A62FF3BF8964426968651FE0AE107F0CE235F44B9D79B89E1D9A2CFFFF0EEDBF8F1A9938B8F4592E12E2F83A7BC9C49AB6C61ADCC0C82022033DC6DD36BA8AF5F37B2DA47B7B660A783D3001F1B1AC48B274E22A4912991';
wwv_flow_imp.g_varchar2_table(115) := '99D532B3940D33584A127EF0C907B153BCE01C5AFEFAF4497CF71D6DE7557759D9FCD195C3437C3B7479A8D3A60070B2F54510209D042B12804F6CDB8EAD35358EA574B0B303AF9F3BA799295184FF5573ABBB5C8E65948989AB02A0BB1B4A30A8D9FD37';
wwv_flow_imp.g_varchar2_table(116) := '3FFC003EE6E08040FFFBF225FCF7D75FD3E423B6FF4548600A804CAC607BF44901600F3B646C147A41550A3D1E7C78EB566CACACCAD8F832DDF19317CEE3944895AC51DCA565F0543B974FC6ECA32808F6F42236BBF8353731AE3F39700FBE76C79A8C0D';
wwv_flow_imp.g_varchar2_table(117) := '31D31D3FD1711D7FFEF24B9AC370158970C035140099365406FBA700C8207C3B741DECEC424CE37CBBD8EBC3475A5AB0CEA1DBA88AA2E01F8F1E45CFB076A224B1852A6E01B0584C405C051C184054C739F3C1966DF8CBED3B2D1E987DBAFB795F2FFEE0';
wwv_flow_imp.g_varchar2_table(118) := '273FD61600221CB0C8F1C12300FB18CDE2915000580CDC6EDD053B3A110B2E1EE1AED4E7C36776ED4243A133D386C66231FCAFB7DEC4A8569E04004CAB9AB915AD46041C1DD13C9ED9BB7419BE77DF873237C00CF77C6C70000F3FF78CE628D4F0D5C2C1';
wwv_flow_imp.g_varchar2_table(119) := '970220C396CA5CF7140099636F8B9E03EDED9A61802BF3F2F0E53D7B51ECF7DB62AC560F22168DE26F0FFF02935A71E72509BE8606C8F9F9560F8DFD89CC8006512C6F42525F70E28F938AA2298C1628483E9F9ABF427270C86427AD88C5E64A01E0F015';
wwv_flow_imp.g_varchar2_table(120) := '10686BD30CA95A95978FDFDEB717055E9F23298523117CF38DD731ABE5682604405313AF00666875A821817B7B211C0259E22720B93DF02D5B4A01103FBA9C79820220674C99C0441405AA00D0F8055A5758882FEFDE833C87DEA50E4522F89B4387100C';
wwv_flow_imp.g_varchar2_table(121) := '2F9E2809920C7FF332E6004860E9A5E21191C04ABD09A091F026157DE4721B6A3E0091C382375872D9CCBA73A30070ACE9A16E11EA09802545C5F8F29E3DF0BADD8EA4140C87F157AFBD866874F18C6A22D88C7F7933BFA032B43AC48B3FD8D50D454BA0';
wwv_flow_imp.g_varchar2_table(122) := '65685CD9D22D9358658BA5D2374E0A80F4B1B57FCB0602A0BEA8105FDABD17791E8FFDE79286111A0A00B103B0623905401AD89B699202C00C259D3A42C08A2300870AFC24E9E5C4E314003961C6C42711B8764DF308A02A3F1F5FDAB307C53E673A018A';
wwv_flow_imp.g_varchar2_table(123) := 'E87F7FF5EA6B8868ED00F00820F1859782275501D0D90545234A630ABAC8E926B80390D3E63535390A00539872B7929E1360A9DF874F6EDF81E6E292DC05A033B368348ABF3E7408819046B43949825F9CA13AD44722D38B4224040AF5F4D009304143A8';
wwv_flow_imp.g_varchar2_table(124) := '4E804B9BE8039020BF5C788C022017AC98C41C026DD735BFA00ABD5EDCBFB5059B2A2A92E8217B1F157100BEF9C61B989A9B5D7C12E216804804949797BD93CCE29147A7A711EA1F00623AB7006417649F17C261D329D7DD1571033012D6BCDEBB6072C9';
wwv_flow_imp.g_varchar2_table(125) := 'E39D1700BC0698C53F05C90D9D0220397E59FF74E07ABBA61395DFE5C27D5BB662874373010801F0AD77DEC6F0F8B8A600500301151666FD3AC8C60944C6C7111E1AD2BCEFDE505989FD2B56425ED8A1718A0210FEBDD12806464771F0C2794DD3320E40';
wwv_flow_imp.g_varchar2_table(126) := '36AEFAD48E990220B53CB3AEB54047876E42950F6EDE823B1B1AB26E5EA918B00805FC4FADC7D03538A8D99C4804C49CEAA9A01D671B8AA2BEFC8508D02A6B9735635B63A36323DD758D8DE28D336734F9C8FE3CF81A190930CE959753D5290072CA9CF1';
wwv_flow_imp.g_varchar2_table(127) := '4F462F1780686DFFFAF5F8C0D265F1379C034F0801F083736770A9B34B73366A4A5591518DC55A02221780C86439A39D0C68D7DA7558E560DB5C1D19C13BE7CE6A0B80FC7C3592A563CE46AC5DA159D11B05405698297D83D4CB06287ADD79C76A7C74E5';
wwv_flow_imp.g_varchar2_table(128) := 'CAF40DC0E62D3F73F9328E5FBDA2394A9151CD5353CD73548BEDA8C4620875F76826B212C379FFD616D41639338F8598FFD9FE7E9CBC7C497BED321990C5ABD67EDD5100D8CF26968E487851EB7D456D58DE8C87D6AE378C2B6EE9A02DECEC704F375E3E';
wwv_flow_imp.g_varchar2_table(129) := '7D5A73FE727E819A529577A92D34CA8D336EF50AA0669446091FDFBD07050E8D6121AC71BCA71BE7AF5DD315AF4C076CEDBAB55B6F140076B388C5E309F5F5233A35A9D9EBF2258DF8D2A64D8E4BA5B200E4D2F8189E3A7A0C731A2F1A7105D0575FCFAB';
wwv_flow_imp.g_varchar2_table(130) := '8016AF5B110320D0DEA17903C0E572E3337BF73A7A7BFB971DED68EBE8D0B48CF05D518FAF1CE41C69F132B57D771400B637517A0718EAEFD7CDA95E5F5B8BDF6F6981EC5009301E0AE1D177DEC6E0F4B4A6214446355E054CEF3ABDBDF5583088A0CECB';
wwv_flow_imp.g_varchar2_table(131) := 'ADB4A8081FD9DA62EDA06CD6DBA12B57D1D3D7A32D002A2AE0292FA700B099DDAC1C0E058095B46DD857787050D793BAAAB20A7FB863075C0EFE4AF8FEF163B824EE9B6B14F115259C0159AC23109998407840DB264BAB6B70D79A35D60DC8863DBD74E1';
wwv_flow_imp.g_varchar2_table(132) := '3C86C535C9C58A24C353510EB710002C8E254001E058D3CF4F3C3C3C8CC8E8A82685D2B232FCC9EE3D703B5800FCECF265BCA5E30828BEFEC52E008B4504C40D80BE3E8840405A65C3B2666C696AB26840F6EB46C40178FEEC194C4D4C2C3E38D9054F65';
wwv_flow_imp.g_varchar2_table(133) := '05AFB0DACF74968E8802C052DCF6EB2C3236361F4C45A3E41515E13FEEBB131E07470B3B3B3080C75B8F6932625A556BD7B5D8FE0FF5F46AE7009064BC6FE346D497965A3B301BF5160B47F0E4A99308CF6A5C93945DF0D6D5C2555060A35173285613A0';
wwv_flow_imp.g_varchar2_table(134) := '00B09AB8CDFA8B4E4D411C03882F86C58AC79F8F6F1CB81B3ED965B3915B379CC1E9197CFBCDC350B442CE4A12D4804025CECC99609D25E67B123B5662E74AAB78FC7E7C6ADB76C80ECE731F0D85F0786BABE62D09215ABD0D0D907D3EABCDC7FE6C4480';
wwv_flow_imp.g_varchar2_table(135) := '02C046C6C8C450D4842AFDFD9A71C34518D56FEC3F807C075FA70A4622F8D7E3C7D0333CA26922711DD0B7C4991113AD5EB7C1AE2EC4E6E634BB6DAE6FC03E07C7AE1060C6A7A7F1C2F156ED5D2B717BA5897900AC5EBB76EB8F02C06E16B1783C6A4095';
wwv_flow_imp.g_varchar2_table(136) := 'DE5EC466174F7823BE14FEF4CEBB50969F6FF1C8ECD5DD9B5D5D78E9CC69ED413135B0250613EB3570AD0D50629AFDEDDFB8098D0E77CAEC1C19C12FF4A2008A30C04DF45BB164D1DAB8130A001B1BC7AAA1E95E0594647C6DDF5ED43B3425F0820DC683';
wwv_flow_imp.g_varchar2_table(137) := '41FCCF43AF211AD37EF1A889811C1C79CE8AF5AA6600ECEDD5ECCAE5F6E0533B77C2ED765B311CDBF671A6A71BA7F482001516C25B5F6FDBF17360D610A000B086B3AD7B098F8C2032A2BDBDFDD0D6ADD850C75F16FFEF2F7F899EF131ED978FF8A55A57';
wwv_flow_imp.g_varchar2_table(138) := 'C77BD5E95AED26E2FF37D5D4E2EE3BEE70BC0D0E5FBE848EFE7E4D4B308745BA166976B54B01905DF64ACB688DEE54DFB37C057EC3E177AA05F89FB7B5E18D8B17748E01245500303D705A96A91AB25A84AED62B77AEDF80651515E9194016B5FAC28913';
wwv_flow_imp.g_varchar2_table(139) := '18D789F0E9A9AE81BB944EAB5964D2B40C9502202D58B3AB51E10818ECECD41CF41DE5157870C70EF81DEC552DE0744D4FE107478E602610D064A5A658E5D96A5A7E008C32574AB20B0FEED9038FC3D7692CA6E0F177DE462C12D6B483B801C02B806959';
wwv_flow_imp.g_varchar2_table(140) := 'A659D528054056992B3D8355C26104AE5FD76CBCD4E7C367F7EE455D9EB31D01A38A82E72F5C406BBB362B01D1B7640964873B4DA67AA51A9DFD8BFE56D4D662CF1DAB53DD75D6B5371E08E08563C734F32488D8FF6AF86ABF3FEBE6C601A7960005406A';
wwv_flow_imp.g_varchar2_table(141) := '7966656B6A6295EBED9A9ED512804FEFDA850D15955939BF540EBA6D7202FFFAE69BBA4DAA57021BEA1D7F0E9D4AEE81F676CDABAAA21F4992F19BDBB7A3202F2F95DD66655B1D9313387C4A64B05CDC619509ACB2D2AC69193405405AB06657A3E26A95';
wwv_flow_imp.g_varchar2_table(142) := '3802504221CD81BF7FFD7A1C58BA2CBB269686D12A8A827F3C7A043D3A816844B73C634D1D7C11AC4A84FED52B2BEB1BB07BC50A8A2E00A77A7B71462774B5D8FAF7D4D64272F85149EA5668F6B6440190BDB64BDDC84DC4565FD7D08087376DE62F5800';
wwv_flow_imp.g_varchar2_table(143) := 'E7C746F1A377DE813812D02A92CF07BF8845EFE01C0AA958A0224265B0BB1B4A30A8CD1AC06FEEDA8D0246B50314056F5CBB8A2E9DAB92BC01908A95991B6D5000E4861D939E859A13407CD56ABCD4CA0B0BF1C77BF7C1E5F0FBD50BA0FFF7B163E81AD4';
wwv_flow_imp.g_varchar2_table(144) := 'CE4637BF0B50CD642B49AE4CA35C15A2F955F50DD8E5F0C87F0B98C56EDEB3C78F63562B0700307F5385F12A925C99B9F13805406ED831E959A8F9D5BBBA351D87FC6E377E6FEF3E54151626DD572E34707A78184F1C3DA22998D439CA2EF8972D8588A6';
wwv_flow_imp.g_varchar2_table(145) := 'C892000145519D53858F8A5691DD6E7C6CDB767EFDDF00343E3787178E1DD55E979204FFB265901C1CDA3B819598B38F5000E4AC69E39C98F865DBDEA1993C449624FCE6E6CD68A967BC7B4136A4C4F0D8C993B86670364D87C038D7E1CD4F59E394BFA2';
wwv_flow_imp.g_varchar2_table(146) := 'EA1D8D4DD8D9DC9C6027B9F7D8A5E1611C3D7F4E7362E2DCDFBF7C398FA672CFF409CD880220216CB9F99008B1AA97637D4BE3527C62E306C8B939FDB867D53E338D7FF9C561283A71E945A3EED252F53880C53C81D0C000A25AB9EC6F34238EA33EB67D';
wwv_flow_imp.g_varchar2_table(147) := '07F2BD5EF30DE778CD5FB4B5A1B3BB4B7BC78449AB727C05C4373D0A80F878E5746DA334AB650585F8DA5D7722CFC1A9816F5F004F5EBC88536DD70CD785A7A686E9820D29CD57888C4F206CE05F21EA6D5BBB0E6BABAA4CB6EA8C6A3F6A6D4578665A73';
wwv_flow_imp.g_varchar2_table(148) := 'B2EE8A4A782ACA9D0183B3342440016088C839150C43ADCA2EFCF18103A86200919B8B624AA40A3E7204433A3902D4CA920C6F6D0D9DAF0C7E9CCC04FC114DD4D7D6E27D0CFAF31E9A23737378E9E449CD633C750D36D4C3C52055CEF9A56E30530A002E';
wwv_flow_imp.g_varchar2_table(149) := '859B044444C0606FAFF6952B49C2433B76604325BFBA6E5D36174686F1D8BBEF1AAE24C9E385B7BE0E32AFAB2DCA2A363787505F3F149D10B6E2C1FCFC02DCBF650B84632ACBAF089C1F18C0F1CB97350300C97979EA0D003AA572D52C10A000E05AF815';
wwv_flow_imp.g_varchar2_table(150) := '01110F607050F7EC75FFEAB5F8C08AE5A4760B81A8023C79EE2CCE7676187251A3B035363208CB6DA484A7BF88F56FF4F2972409F7B56C43654181216BA75578F5D245F40D685F4DA52F8AD35684F17C29008C1939AA46747212219D34A26B6A6BF1E92D';
wwv_flow_imp.g_varchar2_table(151) := '5BE191E90A78EBC2988D46F0CDC387119E9D355C2FE20EB6A7AA8A5F62374889977F5838FDCDCC18B2DBDCBC1C1B1B1B0DEB39AD82084AF5E4917711D10998C4E8944E5B15C6F3A5003066E4A81A221CB088BBAE554AFC7E3CBC6B371AF805F66B88CE8D';
wwv_flow_imp.g_varchar2_table(152) := '8DE1A9D66308EB84545E78480DC75A53E3781110CFCBBFAAB40CF76DDCC82B6C8BFC700E0483F8F9917775E352A80980982BC151BFCF8D264B016044C869FF2EE201B4B5418460D52ABFB17E03EE59BAD469644CCDB7756808CF8A4C6C0657034563C227';
wwv_flow_imp.g_varchar2_table(153) := 'C0535DE5D8B4ACE28B5F7CF9EB05FA5980EE73B9F091966DC8E30B6CD175787A6810A72F5CD05EA3222855F3321E3D99FA29764E250A00E7D8DAF44C433D3DBADBB135E5E5F8FAEE3DA6DB735AC597AFB7E1F0C58BFA51026F40110E59EE8A0AC75D1114';
wwv_flow_imp.g_varchar2_table(154) := '57FD2223C3BA42F3D675B3B1A6169B56AEE40B4CE387E9A7172F624CE7EAA43876120E802C24702B010A00AE875F2360740FDBE572E30FEEBC13D53C06D05C3DCF5FBE842357AF9A5E5DEEF272782A9D916E393C3282C8C8886936A2A2EC72E3C0E64DA8';
wwv_flow_imp.g_varchar2_table(155) := '2F2C8AEB3927541E0D04F0B35327756FEF786B6B7905D5098B21CE395200C409CC09D5D5EB803D3DBAE9810FDC7107DEBF729513702434C7A812C3D3E72EE074A7B63FC5ED0DBB0A0BE7FD0272344DAB3856529DFDA6B503D5E8C176F9FDD8BF6E1D45C0';
wwv_flow_imp.g_varchar2_table(156) := '6D905A7B7B714127FDAFB879E2174776CC4C99D0CF722E3F440190CBD64D626EE1C121447482DB541614E2B7F7ED4321EF62EB52FEF1C5F338DA76DDB42564BFB8AB5D9B73C95A847369B0AF4F37ADAF19482EAF0F07366D421D83D9A8B8628A82674E9D';
wwv_flow_imp.g_varchar2_table(157) := '44607252139FABB81862078085046E274001C035B12801119425D8A51D535C3CF4E0AE5DD854E18C6DEB449789F805FDD2B5ABF8A508D062B6C82E889CEDEE92E2ACBF2520769322E3E3884C4C6A669A348B65A19ECBE7C3FEF5EBB91300A0676606AF9F';
wwv_flow_imp.g_varchar2_table(158) := '3CA1EB4BE1ADAF87D85D6221010A00AE015304445EF1607BBBAE87F69AC6467C6EE32653ED39BDD2B3972EA2B5ADCD9463E0022BB1752B82B7B84B4AB26FFB565110999840646C5C3B346D128B421C071C58BF01750EF74339DCD9810E9D6BBBB2CF0FEF';
wwv_flow_imp.g_varchar2_table(159) := '92869C3D564A6209F151711369D3A1830A4990C06204C2C3C3100982B44A515E3E7E7FEF5E9430B4ADA90574A8AB13AF9D3D0B4589EF474EBD29502E6E0A14DB5F088817BFF8E21F1D35EDE1BF00CFEBF562557925AE8C0C23140E193275793CD8BF5138';
wwv_flow_imp.g_varchar2_table(160) := '063AF3EB361C8DE1A9E3C7109D9BD36425B2500A11C942028B11A000E0BAD024100B06D5F0AC7A77DADFB7662DDE27F28BB39822F0F6C8087E76E63462262206FEDA769DC70B777999BA9D6B37474171975FCC293C329AD0177F757919DEB77A2D569714';
wwv_flow_imp.g_varchar2_table(161) := 'E3CCF8385E3C7D1A01138C9CEC187869741447CF9ED15E77923C7FF79F7E3AA67E369D588902C089568F63CEC18E4EC48201CD27AA8B8AF04777DD1D478BACDA170CE02767CFA253276EBB1E25E128E82A2C8070EECAF42F7771C61F9D9A42647252F7D6';
wwv_flow_imp.g_varchar2_table(162) := '88DE7C362C6BC66FAE5E0DFF2DB71F3AA6A6F0D8F156CC9A080FAC3A066EDCE8B8E380972E9CC7F0D090265AB1FDEF5BDAC41F3812D0244001C0C5A14B20323686B0CE2F1971B5E88FF7DF83AAFC3C928C83C064248C83ED1D3871F52A949876D445DD26';
wwv_flow_imp.g_varchar2_table(163) := '2509B2D70739CF0FB9A0400DF32AA5394783F00D890502884DCFA8C1A2D4E43D711E692CCCC9E3F561DF9A35B8A7A101AE45AEA89D9F9CC00B274F62D2C4B541C9EDC13DC23150F84B38A04C048378E1F871DDDD167745253C15E50EA0C129264A800220';
wwv_flow_imp.g_varchar2_table(164) := '51720E794E3D06E8EAD6F5E0DEBF7A0D3EB062854388A4769A6FF6F5E2B50B17100A68EFB298EA517641F6FB20FBFDF37F845FC68D2F6A91414F2D66EF81DF78A1DFF455102FFD6010E26688FA27184ADAA3BFB4A2029F58B70ECB8B8A75A7776562028F';
wwv_flow_imp.g_varchar2_table(165) := 'B51E43C4049FF9DB011B1CE113F06E5727AE5CD7BE5E2A0491B7A19EA9A74DFDF038B7120580736D6F6EE62245707FBFBACDB6D69B4700001FE549444154AB55C431C023BB76A3D4EB35D7266BBD87C06828849FB7B5E142473B223A3918E2C226C990BC';
wwv_flow_imp.g_varchar2_table(166) := '1E7547401C13482E3724B74B8D2F30FF7FBB801BBB056ADE87685475DA53FF442250C2112851F127AAFE3712DDA5B86DD07EB71BFBD6AFC7F69A5A14993C9B6E9B9AC493C75A31356722D3A2EA18B831A7AF08CE45A378AEF518A23AA2C85524EEFED798';
wwv_flow_imp.g_varchar2_table(167) := '177D712D2E56CE15021400B962C934CE43446E0BF5F6EAF6F0B19616ECA865ACF144CD108382AB939378E75A1B2EF7F725BCADAED9BFFAF52FA92F84F9FF94015912916400286A7FCAC27F8B4612DCD6D7EADFE7F562756D1DF6353763496161DC3721CE';
wwv_flow_imp.g_varchar2_table(168) := '8E8FE1F95327313B634204787DF311038BF5771712B555A69F3B3534843317CEEB0EC3B7640964064BCAB4A96CDF3F0580ED4D6483012A0AE6AE5ED3BD0DD05C5B8BAFB46CB3C160B37F08178687F0CA858B189AD28EEE964DB3DCBAB4090756AC44853F';
wwv_flow_imp.g_varchar2_table(169) := '393F912B13E3F8E1B15684759C5217B8E4EA154171F5EFD9532710D2F18B103B3CFEE6667EFD67D30F4986C64A019021F0D9D6AD514C00B7DB8DAFED6382A054D975361AC585E161B47676A1676408D1582C554D5BD24E6141019AAA6BB1ABA11E2B52F8';
wwv_flow_imp.g_varchar2_table(170) := '257E717212CF9F388E4933B7033CDEF9888129ECDF12783A9D9C1D1CC4C94BFA9926E9FC97692B654FFF1400D963AB8C8E544D10D4DDA3EB75BCB97E097E6BCB66B1D1CC922202E268E0F4F0088E7676A0737028F11B03291A8F6E33B20B05C545D8D2D0';
wwv_flow_imp.g_varchar2_table(171) := '80EDD535A8CA4BEE8B5FABAFF3636378EAE409847402E0DCDC0910C7011B72236C704451F0DCC91308E8F8E3483E1FFC4D4DFCFAB762BDE7401F1400396044ABA6609420488CE30B7BF6605519AF1EA5C32643C100DEEAEEC1B5BE5E8CE9247F4947DF7A';
wwv_flow_imp.g_varchar2_table(172) := '6D161616A1B9B6061B6B6BB1AAA8081EE15F90E6727572024F1C3B865913B703722595F095F171BC7BE6B4AE7F869AF63787763CD2BC8C1CDF3C0580E39780790022A35BA0A343F717D09AFA7A3CB4790BDC66AF9C99EF9E3501441505A3E13006E76631';
wwv_flow_imp.g_varchar2_table(173) := '303185F6A1418C4C4DAA2FC2484CEC17A4B94812DC1E2F0AF2F25056518155E565585D5C820A9FD79217FFADB33B373E86174E9FC694893801225850363B068AA4523F3E7B163363DAA1B9C5D9BFAFA929E3C1A1D2BC02D97C0A095000A410A6139A1241';
wwv_flow_imp.g_varchar2_table(174) := '81447020AD224B123EDEB20D5B6B6A9C80C316730C84C3E89A1847DBC808BA464731343D851971752F1545DC1A9065F87D7E941515A2A1AC0C2BCACAD15C54840293D7F852310CAD36AE4D4EE0FB478E22120A1A7693CD8E81ED939378F3D4495DF1CDB3';
wwv_flow_imp.g_varchar2_table(175) := '7FC325C00AB711A000E092888B80B8231EB8DEAE7B23C0EFF3E1DF1FB8E73DA15DE3EA84951326207608C2B1186642218CCDCD626C7616138120E6C22104434184C25184A25144240951595C0994E19225783C1E78DD2E785D6EF54F9ED7837C8F173585';
wwv_flow_imp.g_varchar2_table(176) := '0528F77AE195DDF0887A36DCD9B9383181E74E9CC0F4EC8C213757963A06BE70F60CC67512734176CDC7FDBF259CB2210C56703C010A00C72F81F80184FAFA74030389163FB87113EE6C6C8CBF713E917A02E24EFF2DF7FAC53181D8528E28318828812E';
wwv_flow_imp.g_varchar2_table(177) := 'D9B56828DED40F247D2D9E1919C5F3674E61CE4C0221711C206E071415A56F40296CF9FAD818DE3A7B5657748B737F71FECF4202F110A000888716EBAA04CC84072EC9CBC7EFDD79278A3D1E5223014B08744C4FE3D177DF4130687C1C20CB2E1CD8B4C9';
wwv_flow_imp.g_varchar2_table(178) := 'F6570485E7FF8F5B5B31A7B7BB21BBE013617FD374EBC212E3B1938C10A000C808F62CEF5484071E1C4474624277227B56AFC187992320CB8D9D5DC33F3F3E8E9F9E398D099DAB720B33528F0344C4401B27103AD9DF8FB3972FE91AC15552022F7D6EB2';
wwv_flow_imp.g_varchar2_table(179) := '6BA1DA64B41400363144B60D43DD05103702748AD7E3C11FDE7517CA938C00976D6C38DECC12B8343E8EC75B4D460C74BBB15FEC0414DAEF38603A14C24F4E1C47D460474378FE8B04502C24102F010A807889B1FE4D02667C01D63536E2E18D9B488D04';
wwv_flow_imp.g_varchar2_table(180) := '2C25208E037ED4DA8AC99969C37E5D4204882C8236DB0978EDD225F40EF4EB7FFD1715C15BC71C1C86466685450950007061244C40EC02847A7AE773C26B1549C2D7F71F400D139324CC990F2646E0C2D81884F7BCE9E3800D1B6CE318D833358543A74E';
wwv_flow_imp.g_varchar2_table(181) := 'E9666154EFFD3736AA191E594820110214008950E3333709844746111919D625B2AAA11E0F6FDC0CCF8DF4B3C447025611E89C99C6FF79E76D048321C32EEDE218286E6888CC87D306D11EDD1515F0545418CE8B154840F3FB6CD3A183690F1E46FCB94B';
wwv_flow_imp.g_varchar2_table(182) := '40E48B0F7674EAEE0288E0400F6C15E982794D297757827D67766D6A12CF9E3A857113E193D560416BD7A1BEB43463133ADBDF8F93068E7F22E6BFAFA18151FF3266A5DCE8983B00B961C78CCE223A3585507FBF6E94B2EA92327C6DEF1E8608CEA8A59C';
wwv_flow_imp.g_varchar2_table(183) := 'DBF9A5B1313C73EA14664C040B5273076CDC98912B8273E1307E7CFC382206298FBD0D0D70151438D7A09C794A085000A404231B09F5F4206A90A2F5839B36E3CE254B088B043242A0737A1A8F1D3B664A04A88E81EBD65BBE1360C6F14FCE2F806F4943';
wwv_flow_imp.g_varchar2_table(184) := '4618B2D3DC224001905BF6CCD86CC4CB3FD4DBA71BAD4C449D7B64EF3EACB299B775C6A0B163CB095C1A1FC34FCE9E357F1C20448045EBF5D2E8088E9E3BA7BB932642FD7AEB19F4C7F28593A31D5200E4A8612D9F9688412F12058D8FEB765D595282AF';
wwv_flow_imp.g_varchar2_table(185) := 'ECDC85227A2E5B6E2276384F40F804FCF0C8BB261D03651CD8B829ED22602218C48B274E206A90D4C85D5A064F75154D49022921400190128C6C4425A02808B4B5413806EA95550D0DF8FCE6CD9021111C09648440C7D4349E3879DCDC15C1341F078804';
wwv_flow_imp.g_varchar2_table(186) := '4E2F9E3E8D89097DF1AC26FC59B6948E7F195931B9D92905406EDA3563B38A8C8E223CAC7F2D500CEE819616ECAA6500938C198A1D43C409F8C9E9D3A68205A5D331F06877372EB55D33B488A7BA06EED212C37AAC4002660950009825C57AA60888AFFF';
wwv_flow_imp.g_varchar2_table(187) := '50770F62465ECC1E0F1ED9BD07CBB224239BA9C9B352D611E8127102DE3D824060CE70ECAA0810B903CACA0CEB9AADD0333E8E43A74F195697F3F3E1A303AD212756888F0005407CBC58DB0401D521B0A7C7B0664D7925BEBC633B0A98C3DC90152BA48F';
wwv_flow_imp.g_varchar2_table(188) := 'C095F1713C7FF634C626A70C3B49E5ED80B948042F9C3C81A0510A634986B7A11E2E46D334B40F2BC4478002203E5EAC6D9280D9A380E6DA5A7C616B0BE30398E4CA6AE9217079621C4FB5B662361030EC4096651CD8B031E92B8207CF9D45FFC888617F';
wwv_flow_imp.g_varchar2_table(189) := '9EAA2AB853B8EB60D8212B3886000580634C6DFD44CD240B12A3BA7BDD3ADCBBACD9FA01B24712B885808813F0C3E3AD989E369740E8EEB56BD150569E10C30B7D7D68BD72D9F0596EFD1B2262852408500024018F8FEA1350422104BB7BF493050170BB';
wwv_flow_imp.g_varchar2_table(190) := '3DF8784B0B3657561229096494C0C5F131BC70FA0CC6A78D8F03549F00914028CE38010313133878EA248C62B04B5E2F7CF5F5107FB390403A085000A4832ADBBC49C0AC3F40BE3F0F5FDDB70F653E1FE9914046095C9F9EC2F7DF3D82908123AB18A49A';
wwv_flow_imp.g_varchar2_table(191) := '4068FD7AD38E8113B3B378E9782BC2B198E11CBD4B96F0DCDF90122B2443800220197A7CD61481F0E0A0618020D150735D3D1EDEB40979740A34C59595D247E0FAE4049E3A752AA57102E68241FCECE409CC06838603779797C3C31D31434EAC901C010A';
wwv_flow_imp.g_varchar2_table(192) := '80E4F8F16933041405C1EE6EC4E68CAF5A1D58B71EEF5FB6CC4CABAC430269257071621C3F3E7E025373B386FD18390646A251BC74FA14C6A74C1C2D30D6BF216F56480D010A80D470642B060462C120829D5DBAB90244132E971B9FDCBE1D9B98E79C6B';
wwv_flow_imp.g_varchar2_table(193) := 'CA06043AA7A7F08363C7306B74554F1C07B8DCD82F1C03CBDFEB18188BC5F0FAF9F3E81D35F6F897DC1EF5CA9FCCA3301B583FF787400190FB36B6CD0CA3D3D310370344C860BDE2F67AF1953D7BD1C874A7B6B19D930772657C0CCF9F3A8531836C9782';
wwv_flow_imp.g_varchar2_table(194) := '91EA13B0E01828496A58ECE3DD5DB8D0D1610AA1B7AE0E2E06C732C58A9592274001903C43B6100781C8D8989A34C8A8141716E173DBB7A39EC14F8C50F1DF2D20707962024F1E3B8639538E8132EE5EBD064B2A2B71B9BB0747AE1B87F91553709796C2';
wwv_flow_imp.g_varchar2_table(195) := '535D6DC16CD80509CC13A000E04AB09680A2A8BB006237C0A8E4E717E08BBB77A3DEEF37AACA7F2781B413E8989AC4E3ADC731353B63DC9724617D6323CE75761AD715475F8585F0D4D642926553F559890452418002201514D9465C04944804C1AE6E28';
wwv_flow_imp.g_varchar2_table(196) := 'E190E173F90505F8C2CE5D68C8CB33ACCB0A24906E0217C6C6D5F0BD13261C03CD8E45F278E16B6A84C4DB2F6691B15E8A085000A408249B898F80700A0CF70F18260D12ADE61714E28B3B77A29E22203EC8AC9D1602ED535378F488B93801460390FD79';
wwv_flow_imp.g_varchar2_table(197) := 'F0D6D731C5AF1128FE7B5A085000A4052B1B3543201608A8498384A39451F1FBFDF8F29E3DA8CFCB37AACA7F2781B413B8363181674F9EC4F88CF15196D660C497BF78F9D3E33FEDE662071A042800B834324A401501BDBD10C70246A5A8B0109FDBBE03';
wwv_flow_imp.g_varchar2_table(198) := '0D740C3442C57FB780C0C5F171FCF884B93801B70F475CF7F32D6960985F0BECC42EB40950007075649C40746A0A225AA0999D005F5E1E1ED9B90B4B794530E376E30080DEA9497CEFC851CC9AB81DB0C04B7CF97B6AAA19E6970B28E3042800326E020E';
wwv_flow_imp.g_varchar2_table(199) := '4010506304F4F69A822144C0E777EEC4B2824253F5598904D24560341CC2F74E9FC6E8C080B92E24193E11E887BB58E678B1565A095000A4152F1B8F8740646202E1A1612066EC13E0C9F3E3F33B77613945403C8859379504140527FB7AF1E333671036';
wwv_flow_imp.g_varchar2_table(200) := 'E1C722BCFC3D22D00F5FFEA9B402DB4A8200054012F0F868EA0944C627101E34F735E5F57AF1D95DBBB0A2A838F503618B24A043201A8BE185CB9770B4ADCD1C274982A7AA1AEED21273F5598B042C20400160016476111F0175276070C8306F8068D5E3';
wwv_flow_imp.g_varchar2_table(201) := 'F3E3919D3BD1CCF0A9F14166ED8409CC84C3F8516B2BDA4CC4F6573B9164786B6B18E23761E27C305D042800D24596ED2645408880C8F0B029C74021021EDEB913AB28029262CE878D09F44FCFE0D1A3EF62D244664BF5DDEF76AB697D5DC5DCA532A6CB';
wwv_flow_imp.g_varchar2_table(202) := '1A5613A000B09A38FB334D203A3B8B506F9F299F009145F0C35BB6605B75355C9264BA0F562401B3042E0C0FE399E3C73117099B7B4476C127EEF9F3CCDF1C2FD6B29C000580E5C8D9613C04627373EA7140CCCC352B49C2B6E666DCB77225F2DD9E78BA';
wwv_flow_imp.g_varchar2_table(203) := '615D12D024105514FCA2B303AF9D3B07FD3C96BF6A42F6F9E1A9AD61901FAE2B5B13A000B0B579383841209EB0C1A27E4949293EBA613D569794122009244560261AC19367CFE26A4F8FE976F8F2378D8A15334C800220C30660F7E60828B118C2228BA0';
wwv_flow_imp.g_varchar2_table(204) := '899CECA245AFDB8D3DABEFC081A665F0F048C01C64D67A0F818EC929BC78F62C7AC6474D9311DBFDDEFA7A66F5334D8C15334980022093F4D9775C0444B8E0F0F030A29393A69F5B5E5F8F4FAC5B8F52AFD7F433AC4802174786F1F4C9D3980BCE9986E1';
wwv_flow_imp.g_varchar2_table(205) := '2A2A86A7BA8A59FD4C1363C54C13A000C8B405D87F7C041405A18181B8444091DF8F7B366EC2F6AA4AC8A083607CC09D555B9CF7BFD6DE81372E9C8B6BE2AEA22278EBEAE27A86954920D3042800326D01F61F3F0145C17CD440112BC09C5B962CBBB06B';
wwv_flow_imp.g_varchar2_table(206) := '4533EE5AD68C620F7703E2879EFB4FCC844278E9E2459CE8EE323F594986A7AA8A017ECC13634D1B11A000B091313894F808A8F903FA074C5D135C68B9ACB41C9FD8B401CD8545F175C6DA394B4051141CEDEBC3C10BE7311B0C9A9FA7EC9A0FF053C89C';
wwv_flow_imp.g_varchar2_table(207) := '14E6A1B1A69D085000D8C91A1C4BDC049470583D1288CDCE9A7ED625BBF0810D1BB1BBA11E6E3A089AE6966B15C5DED1B5D1511CBC784975F433B797344F41CE2F80579CF7D3B724D79685A3E64301E02873E7E664451A61112B203A3D65FA480092848D';
wwv_flow_imp.g_varchar2_table(208) := '4B97E2432B57A2D8EBCB4D309C952681A9500887DADA70F47A1BC40E80E92249709794C05D5EAE46F96321816C26400190CDD6E3D8DF43404D243434685E0400F07B7DD8DEDC8C7D4D4B51E4E12FF45C5F52A1580CAF77B6E3AD4B57108D46E29BAE7ADE';
wwv_flow_imp.g_varchar2_table(209) := '5F097729E34BC4078EB5ED4A8002C0AE96E1B81222106FD0A0854E2A0A0AB17BF9726CACA94121B77513626FE787C23105574647F1FAE54BE81D1F8B7BA86A709F9A6AC87E7FDCCFF20112B02B010A00BB5A86E34A9880F00B080F0E9A0E1A746B472585';
wwv_flow_imp.g_varchar2_table(210) := '85D8BF7215B6D7D541A67F40C236B0D383C381005EBE7A15173A3B121A967ADE5F5BC32DFF84E8F1213B13A000B0B37538B6A40884474610191D8DEB4860A1C3AAC242EC6C6EC6C6DA3A147A985720294364E8E1B170186F755CC791AB6D88C5A2F18F42';
wwv_flow_imp.g_varchar2_table(211) := '6CF95756C05D5616FFB37C8204B280000540161889434C9C40746A0AE1A161286633B8DDD2950819D4505A8EBB56ADC0DACA4AC8929CF840F8A4650402D1284E8D0CE3ED2B57313C319E50BFC2BBDF53510111E08785047295000540AE5A96F3BA4940DC';
wwv_flow_imp.g_varchar2_table(212) := '128888DD8089898476034443D5C5C5B87BE52A6CA9AD25599B1208C662383B26AEF55DC494B075224578F99796CE7BF9BB5C89B4C06748206B085000648DA938D0640928A1D07C2E019150289EAB5F373A163E018D651538B06A25969696C2CB1744B226';
wwv_flow_imp.g_varchar2_table(213) := '49FAF988A260706E0EA7070771A1B717A3E36371DDE7BF39004982ABA0009ECA4ADEED4FDA2A6C205B085000648BA538CED41050C3084FAABE01891C0B2C0C6255750DEE5ABE02CBCB793E9C1AC3C4D74A0C0ADA26A770ACAF07977A7A110E04E26BE096';
wwv_flow_imp.g_varchar2_table(214) := 'DA92C70B777919DCC5C510F1215848C0290428009C6269CEF3BD041405E1D1514446C7002596309D9AC222ACABAFC79AEA6AD41615C2453F8184591A3D28C2F5F4CCCEE1D4C000CE77776162CA7C56C845DB965D709795C2535ECE17BF117CFE7B4E12A0';
wwv_flow_imp.g_varchar2_table(215) := '00C849B372526609C4E6E6101E19456C6E36A16381857E8A7C7E34949562757535565755A1D0EBE33542B34630A82732F45D9B9AC2C9BE5EB4F5F7617A762E295B89AF7C577EBEEADD2FE7E7A768946C8604B28F000540F6D98C234E0381E8E4A49A5D50';
wwv_flow_imp.g_varchar2_table(216) := '380C265B5CB28C55D5D5D8B6A411CBCBCBE163C8D884900662319C1A1EC63BD7DB3094E075CEDB3B16E17BC539BF4B6CF7B39080C3095000387C0170FAB71058F00F981887124F56380D88E23439DFEB455359393634D4A3B1A414E5797944AE41602612';
wwv_flow_imp.g_varchar2_table(217) := '511DFA7A2626D0393686CE91114CCFCEA4849788E4E72A2956E3F8F39C3F2548D9480E10A000C80123720AA925A0442210A98623E3E310370752518418A82E2AC2EADA3AAC15FE028585F0F0160166A311744F4DA3EBC64BBF6F7414B381B9542057DB90';
wwv_flow_imp.g_varchar2_table(218) := '7C3EB84B4AE12A2C6024BF94516543B942800220572CC979A4858048332C84801004A92C853E1FD6565563634D359696944276BBE7EF9DE7B817FA74248A8E89715C1D1946C7F008462627114D244A9F81315C45C5AA831F63F7A772D5B2AD5C23400190';
wwv_flow_imp.g_varchar2_table(219) := '6B16E57C524F4051209C05C5F5C1D8EC4C4AFC041606E977BB515350A08A00117EB8A2201F857E3FF23D5EF83C1E48B29CB5A220A2C430138E623C14C0F5F171748F8D616C6A06E3B3D308A66867E556638BF37DB9A000EEA222C8E2A825C7C554EA173A';
wwv_flow_imp.g_varchar2_table(220) := '5B741A010A00A7599CF34D8A80483414191B4764721248C397AB382A28F1F9505B5088BAC242D41515A2BAB804257979F0889C042E118ED8BE77D5C5FDFCD160109D1393681B19C1B5C1014C89C04BE92CE23A9F38DF2F2BE3367F3A39B3ED9C23400190';
wwv_flow_imp.g_varchar2_table(221) := '7326E584AC2020FC04C4AE80381A107F8BFF3B1D45BCEA6559865B9250E4F3A146DD2528407561312A0B0A505F5400591C1DC8D684AD9D088731130A632612C2442084A9501013C1394CCE0530313B8BC9D959048321C4446C8504A22D9A65A87EEDFBFD';
wwv_flow_imp.g_varchar2_table(222) := '709596C2C5AF7DB3D8588F04DE438002800B82049221208E07020135BCB0B84A982E2170FB107D2E178ABC5E94FAF3505E548812BF1F053E1F8AD4E3031FFC1E173C2EB72A1EF477C2252850108D2908456308472308C6A20844A20845A3108975E62261';
wwv_flow_imp.g_varchar2_table(223) := 'CC85C2980D85301308602614C4F8CC2CE652E8AC67DA04E26BBFB818AEA2C2F9F37D6EF39B46C78A24703B010A00AE0912482181583088E8F40C62626720987878DA540CC92DCB104241EFB641381A453816432416432C8D5FECC9CC47BDC227A22C1616';
wwv_flow_imp.g_varchar2_table(224) := '324E7F3220F92C09DC468002804B8204D240403D220885D45D81D8EC1C946824AD5BE2699842E69A9424481E8FEAC8275EFAE24B9F99F932670EF69CBB04280072D7B69C994D0828E2EBFAC61141540D639B78EE019B4C293DC39064B8F2F3D4287DE2C5';
wwv_flow_imp.g_varchar2_table(225) := 'CFEDFDF46066AB24B0408002806B81042C2420420D0B9F01E138180B04D54043C96425B470E829EF4A727B20FB7DEAB6BEECF3A971F9F9A59F72CC6C90043409500070719040A608DC702054054120A8FA0C886B86E9F49ECFD454D57EC5D6BE78E9E7F9';
wwv_flow_imp.g_varchar2_table(226) := '21FBF36EBEFCD558072C2440029613A000B01C393B24016D02B7EE10887C04B150787E87C0A60E7ADA9F161224710BC1E785245EF6E2A5EFF5F29E3E173F09D8880005808D8CC1A190C04D028A02E13B806854FD5B0803E158B8F047FDDF6FFC1BA2E2CE';
wwv_flow_imp.g_varchar2_table(227) := '7D6C5E23CCFF7FE9110CD27C5442F5E69DF86F97AC462A14DBF6E25EBEF88385FF167F8BF804E26F7EE1736193802D095000D8D22C1C140998242084821002E1B07AEB00422CC48400B8118847FDF7981AB55011E240FC89899BFF37FE5B7DA18B17FBFC';
wwv_flow_imp.g_varchar2_table(228) := '4B5D7DB92F841F5EF837599AFF37597CD5DF78D98B30C5E285CF7BF8260DC56A24603F021400F6B309474402C913B8EDC8407DF92F94DB8F136E7B894B5A2F75BEEC93B70B5B20011B11A000B09131381412200112200112B08A00058055A4D90F099000';
wwv_flow_imp.g_varchar2_table(229) := '09900009D8880005808D8CC1A1900009900009908055042800AC22CD7E48800448800448C0460428006C640C0E8504488004488004AC224001601569F64302244002244002362240016023637028244002244002246015010A00AB48B31F122001122001';
wwv_flow_imp.g_varchar2_table(230) := '12B011010A001B1983432101122001122001AB08500058459AFD90000990000990808D085000D8C8181C0A0990000990000958458002C02AD2EC87044880044880046C448002C046C6E05048800448800448C02A0214005691663F244002244002246023';
wwv_flow_imp.g_varchar2_table(231) := '0214003632068742022440022440025611A000B08A34FB21011220011220011B11A000B09131381412200112200112B08A00058055A4D90F09900009900009D8880005808D8CC1A1900009900009908055042800AC22CD7E48800448800448C046042800';
wwv_flow_imp.g_varchar2_table(232) := '6C640C0E8504488004488004AC224001601569F64302244002244002362240016023637028244002244002246015010A00AB48B31F12200112200112B011010A001B1983432101122001122001AB08500058459AFD90000990000990808D085000D8C818';
wwv_flow_imp.g_varchar2_table(233) := '1C0A0990000990000958458002C02AD2EC87044880044880046C448002C046C6E05048800448800448C02A0214005691663F2440022440022460230214003632068742022440022440025611A000B08A34FB21011220011220011B11A000B09131381412';
wwv_flow_imp.g_varchar2_table(234) := '200112200112B08A00058055A4D90F09900009900009D8880005808D8CC1A1900009900009908055042800AC22CD7E48800448800448C0460428006C640C0E8504488004488004AC224001601569F6430224400224400236224001602363702824400224';
wwv_flow_imp.g_varchar2_table(235) := '4002246015010A00AB48B31F12200112200112B011010A001B1983432101122001122001AB08500058459AFD90000990000990808D085000D8C8181C0A0990000990000958458002C02AD2EC87044880044880046C448002C046C6E05048800448800448';
wwv_flow_imp.g_varchar2_table(236) := 'C02A0214005691663F2440022440022460230214003632068742022440022440025611A000B08A34FB21011220011220011B11A000B09131381412200112200112B08A00058055A4D90F09900009900009D8880005808D8CC1A190000990000990805504';
wwv_flow_imp.g_varchar2_table(237) := '2800AC22CD7E48800448800448C0460428006C640C0E8504488004488004AC224001601569F64302244002244002362240016023637028244002244002246015010A00AB48B31F12200112200112B011010A001B1983432101122001122001AB08500058';
wwv_flow_imp.g_varchar2_table(238) := '459AFD90000990000990808D085000D8C8181C0A0990000990000958458002C02AD2EC87044880044880046C448002C046C6E05048800448800448C02A0214005691663F2440022440022460230214003632068742022440022440025611A000B08A34FB';
wwv_flow_imp.g_varchar2_table(239) := '21011220011220011B11A000B09131381412200112200112B08A00058055A4D90F09900009900009D8880005808D8CF1FFB55BC73400000008C3FCBBC6C5C2510590F2A00A0102040810A8041C804A5A0E0102040810381270008EC65085000102040854';
wwv_flow_imp.g_varchar2_table(240) := '020E40252D8700010204081C0938004763A84280000102042A0107A092964380000102048E041C80A331542140800001029580035049CB21408000010247020EC0D118AA1020408000814AC001A8A4E5102040800081230107E0680C5508102040804025';
wwv_flow_imp.g_varchar2_table(241) := 'E00054D2720810204080C09180037034862A0408102040A01270002A69390408102040E048C001381A431502040810205009380095B41C02040810207024E0001C8DA10A0102040810A8041C804A5A0E0102040810381270008EC6508500010204085402';
wwv_flow_imp.g_varchar2_table(242) := '0E40252D8700010204081C0938004763A84280000102042A0107A092964380000102048E041C80A331542140800001029580035049CB21408000010247020EC0D118AA1020408000814AC001A8A4E5102040800081230107E0680C5508102040804025E0';
wwv_flow_imp.g_varchar2_table(243) := '0054D2720810204080C09180037034862A0408102040A01270002A69390408102040E048C001381A431502040810205009380095B41C02040810207024E0001C8DA10A0102040810A8041C804A5A0E0102040810381270008EC65085000102040854020E';
wwv_flow_imp.g_varchar2_table(244) := '40252D8700010204081C0938004763A84280000102042A0107A092964380000102048E041C80A331542140800001029580035049CB21408000010247020EC0D118AA1020408000814AC001A8A4E5102040800081230107E0680C5508102040804025E000';
wwv_flow_imp.g_varchar2_table(245) := '54D2720810204080C09180037034862A0408102040A01270002A69390408102040E048C001381A431502040810205009380095B41C02040810207024E0001C8DA10A0102040810A8041C804A5A0E0102040810381270008EC65085000102040854020E40';
wwv_flow_imp.g_varchar2_table(246) := '252D8700010204081C0938004763A84280000102042A0107A092964380000102048E041C80A331542140800001029580035049CB21408000010247020EC0D118AA1020408000814AC001A8A4E5102040800081230107E0680C5508102040804025E00054';
wwv_flow_imp.g_varchar2_table(247) := 'D2720810204080C09180037034862A0408102040A012188930A3F0AC5D9A450000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(25633894462283353578)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(25633902757050353581)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_IS_IN_GROUP'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'name', 'Administrator',
  'type', 'A')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'72401266602'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
);
end;
/
prompt --application/shared_components/security/authorizations/contribution_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(25633902969402353581)
,p_name=>'Contribution Rights'
,p_static_id=>'contribution-rights'
,p_scheme_type=>'NATIVE_IS_IN_GROUP'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'name', 'Administrator,Contributor',
  'type', 'A')).to_clob
,p_error_message=>'Insufficient privileges, user is not a Contributor'
,p_version_scn=>'72401266607'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
);
end;
/
prompt --application/shared_components/security/authorizations/reader_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(25633902891432353581)
,p_name=>'Reader Rights'
,p_static_id=>'reader-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if nvl(apex_app_setting.get_value(',
    '   p_name => ''ACCESS_CONTROL_SCOPE''),''x'') = ''ALL_USERS'' then',
    '    -- allow user not in the ACL to access the application',
    '    return true;',
    'else',
    '    -- require user to have at least one role',
    '    return apex_acl.has_user_any_roles (',
    '        p_application_id => :APP_ID, ',
    '        p_user_name      => :APP_USER);',
    'end if;')))).to_clob
,p_error_message=>'You are not authorized to view this application, either because you have not been granted access, or your account has been locked. Please contact the application administrator.'
,p_version_scn=>'72401266604'
,p_caching=>'BY_USER_BY_SESSION'
);
end;
/
prompt --application/shared_components/security/app_access_control/administrator
begin
wwv_flow_imp_shared.create_acl_role(
 p_id=>wwv_flow_imp.id(25633901506782353580)
,p_static_id=>'ADMINISTRATOR'
,p_name=>'Administrator'
,p_description=>'Role assigned to application administrators.'
,p_version_scn=>'72401266592'
);
end;
/
prompt --application/shared_components/security/app_access_control/contributor
begin
wwv_flow_imp_shared.create_acl_role(
 p_id=>wwv_flow_imp.id(25633901693567353581)
,p_static_id=>'CONTRIBUTOR'
,p_name=>'Contributor'
,p_description=>'Role assigned to application contributors.'
,p_version_scn=>'72401266595'
);
end;
/
prompt --application/shared_components/security/app_access_control/reader
begin
wwv_flow_imp_shared.create_acl_role(
 p_id=>wwv_flow_imp.id(25633902089359353581)
,p_static_id=>'READER'
,p_name=>'Reader'
,p_description=>'Role assigned to application readers.'
,p_version_scn=>'72401266595'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_items/ai_competencia
begin
wwv_flow_imp_shared.create_flow_item(
 p_id=>wwv_flow_imp.id(25666994065469102191)
,p_name=>'AI_COMPETENCIA'
,p_protection_level=>'I'
,p_version_scn=>'72428487076'
);
end;
/
prompt --application/shared_components/logic/application_items/ai_data_competencia
begin
wwv_flow_imp_shared.create_flow_item(
 p_id=>wwv_flow_imp.id(25690438218755275211)
,p_name=>'AI_DATA_COMPETENCIA'
,p_protection_level=>'I'
,p_version_scn=>'72449661333'
);
end;
/
prompt --application/shared_components/logic/application_computations/ai_data_competencia
begin
wwv_flow_imp_shared.create_flow_computation(
 p_id=>wwv_flow_imp.id(25690488394860444669)
,p_computation_sequence=>10
,p_computation_item=>'AI_DATA_COMPETENCIA'
,p_static_id=>'ai-data-competencia'
,p_computation_point=>'ON_NEW_INSTANCE'
,p_computation_type=>'STATIC_ASSIGNMENT'
,p_computation_processed=>'REPLACE_EXISTING'
,p_computation=>unistr('Selecione a Compet\00EAncia')
,p_version_scn=>'72449678647'
);
end;
/
prompt --application/shared_components/logic/application_settings
begin
wwv_flow_imp_shared.create_app_setting(
 p_id=>wwv_flow_imp.id(25633906048738353582)
,p_name=>'ACCESS_CONTROL_SCOPE'
,p_value=>'ACL_ONLY'
,p_is_required=>'N'
,p_valid_values=>'ACL_ONLY, ALL_USERS'
,p_on_upgrade_keep_value=>true
,p_required_patch=>wwv_flow_imp.id(25633896565646353579)
,p_comments=>'The default access level given to authenticated users who are not in the access control list'
,p_version_scn=>'72401266622'
);
wwv_flow_imp_shared.create_app_setting(
 p_id=>wwv_flow_imp.id(25633905378535353582)
,p_name=>'FEEDBACK_ATTACHMENTS_YN'
,p_value=>'Y'
,p_is_required=>'N'
,p_valid_values=>'Y, N'
,p_on_upgrade_keep_value=>true
,p_required_patch=>wwv_flow_imp.id(25633896743458353579)
,p_version_scn=>'72401266614'
);
end;
/
prompt --application/shared_components/navigation/tabs/standard
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/parent
begin
null;
end;
/
prompt --application/shared_components/user_interface/lovs/access_roles
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(25636227490712354146)
,p_lov_name=>'ACCESS_ROLES'
,p_static_id=>'access-roles'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select role_name d, role_id r',
'from APEX_APPL_ACL_ROLES where application_id = :APP_ID ',
'order by 1'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>'72401276833'
);
end;
/
prompt --application/shared_components/user_interface/lovs/ativo_inativo
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(25648613790895972685)
,p_lov_name=>'ATIVO-INATIVO'
,p_static_id=>'ativo-inativo'
,p_lov_query=>'.'||wwv_flow_imp.id(25648613790895972685)||'.'
,p_location=>'STATIC'
,p_version_scn=>'72410937536'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(25648614050192972686)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'ATIVO'
,p_lov_return_value=>'A'
,p_static_id=>'ativo'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(25648614466440972686)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'INATIVO'
,p_lov_return_value=>'I'
,p_static_id=>'inativo'
);
end;
/
prompt --application/shared_components/user_interface/lovs/categoria_diogo_nome
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(25661111645948405885)
,p_lov_name=>'CATEGORIA_DIOGO.NOME'
,p_static_id=>'categoria-diogo-nome'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'CATEGORIA_DIOGO'
,p_return_column_name=>'ID_CATEGORIA'
,p_display_column_name=>'NOME'
,p_default_sort_column_name=>'NOME'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'72423052875'
);
end;
/
prompt --application/shared_components/user_interface/lovs/competencia_diogo_competencia
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(25661112812464405886)
,p_lov_name=>'COMPETENCIA_DIOGO.COMPETENCIA'
,p_static_id=>'competencia-diogo-competencia'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID_COMPETENCIA AS RETURN',
',   TO_CHAR(COMPETENCIA, ''DD/MM/YYYY'') AS DISPLAY',
'from COMPETENCIA_DIOGO'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'RETURN'
,p_display_column_name=>'DISPLAY'
,p_version_scn=>'72428375930'
);
end;
/
prompt --application/shared_components/user_interface/lovs/competencia_diogo_nome
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(25666615255269023944)
,p_lov_name=>'COMPETENCIA_DIOGO.NOME'
,p_static_id=>'competencia-diogo-nome'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'COMPETENCIA_DIOGO'
,p_return_column_name=>'ID_COMPETENCIA'
,p_display_column_name=>'COMPETENCIA'
,p_default_sort_column_name=>'COMPETENCIA'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'72428357832'
);
end;
/
prompt --application/shared_components/user_interface/lovs/desktop_theme_styles
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(25634069040046353624)
,p_lov_name=>'DESKTOP THEME STYLES'
,p_static_id=>'desktop-theme-styles'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select s.name d,',
'       s.theme_style_id r',
'  from apex_application_theme_styles s,',
'       apex_application_themes t',
' where s.application_id = :app_id',
'   and t.application_id = s.application_id',
'   and t.theme_number   = s.theme_number',
'   and t.is_current     = ''Yes''',
' order by 1'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>'72401267488'
);
end;
/
prompt --application/shared_components/user_interface/lovs/email_username_format
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(25636359468537354170)
,p_lov_name=>'EMAIL_USERNAME_FORMAT'
,p_static_id=>'email-username-format'
,p_lov_query=>'.'||wwv_flow_imp.id(25636359468537354170)||'.'
,p_location=>'STATIC'
,p_version_scn=>'72401277207'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(25636371535538354172)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Email Addresses'
,p_lov_return_value=>'EMAIL'
,p_static_id=>'email-addresses'
);
end;
/
prompt --application/shared_components/user_interface/lovs/feedback_rating
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(25636619471067354354)
,p_lov_name=>'FEEDBACK_RATING'
,p_static_id=>'feedback-rating'
,p_lov_query=>'.'||wwv_flow_imp.id(25636619471067354354)||'.'
,p_location=>'STATIC'
,p_version_scn=>'72401278260'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(25636620561931354355)
,p_lov_disp_sequence=>3
,p_lov_disp_value=>'Negative'
,p_lov_return_value=>'1'
,p_static_id=>'negative'
,p_lov_template=>'<span title="#DISPLAY_VALUE#" aria-label="#DISPLAY_VALUE#"><span class="fa fa-frown-o fa-2x feedback-negative" aria-hidden="true" ></span></span>'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(25636620203851354355)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'Neutral'
,p_lov_return_value=>'2'
,p_static_id=>'neutral'
,p_lov_template=>'<span title="#DISPLAY_VALUE#" aria-label="#DISPLAY_VALUE#"><span class="fa fa-emoji-neutral fa-2x feedback-neutral" aria-hidden="true" ></span></span>'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(25636619799724354355)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Positive'
,p_lov_return_value=>'3'
,p_static_id=>'positive'
,p_lov_template=>'<span title="#DISPLAY_VALUE#" aria-label="#DISPLAY_VALUE#"><span class="fa fa-smile-o fa-2x feedback-positive" aria-hidden="true" ></span></span>'
);
end;
/
prompt --application/shared_components/user_interface/lovs/feedback_status
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(25636634726447354385)
,p_lov_name=>'FEEDBACK_STATUS'
,p_static_id=>'feedback-status'
,p_lov_query=>'.'||wwv_flow_imp.id(25636634726447354385)||'.'
,p_location=>'STATIC'
,p_version_scn=>'72401278320'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(25636635452163354385)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'Acknowledged'
,p_lov_return_value=>'1'
,p_static_id=>'acknowledged'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(25636637758329354387)
,p_lov_disp_sequence=>4
,p_lov_disp_value=>'Closed'
,p_lov_return_value=>'4'
,p_static_id=>'closed'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(25636635098208354385)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'No Action'
,p_lov_return_value=>'0'
,p_static_id=>'no-action'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(25636635860044354386)
,p_lov_disp_sequence=>3
,p_lov_disp_value=>'Open'
,p_lov_return_value=>'3'
,p_static_id=>'open'
);
end;
/
prompt --application/shared_components/user_interface/lovs/timeframe_4_weeks
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(25635159191866353936)
,p_lov_name=>'TIMEFRAME (4 WEEKS)'
,p_static_id=>'timeframe-4-weeks'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select disp,',
'       val as seconds',
'  from table( apex_util.get_timeframe_lov_data )',
' order by insert_order'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'SECONDS'
,p_display_column_name=>'DISP'
,p_version_scn=>'72401272130'
);
end;
/
prompt --application/shared_components/user_interface/lovs/tipo_pagamento_diogo_nome
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(25661113961763405886)
,p_lov_name=>'TIPO_PAGAMENTO_DIOGO.NOME'
,p_static_id=>'tipo-pagamento-diogo-nome'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'TIPO_PAGAMENTO_DIOGO'
,p_return_column_name=>'ID_TIPO_PAGAMENTO'
,p_display_column_name=>'NOME'
,p_default_sort_column_name=>'NOME'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'72423052892'
);
end;
/
prompt --application/shared_components/user_interface/lovs/user_theme_preference
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(25634072738479353625)
,p_lov_name=>'USER_THEME_PREFERENCE'
,p_static_id=>'user-theme-preference'
,p_lov_query=>'.'||wwv_flow_imp.id(25634072738479353625)||'.'
,p_location=>'STATIC'
,p_version_scn=>'72401267514'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(25634073311259353625)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Allow End Users to choose Theme Style'
,p_lov_return_value=>'Yes'
,p_static_id=>'allow-end-users-to-choose-theme-style'
);
end;
/
prompt --application/shared_components/user_interface/lovs/view_as_report_chart
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(25635974131446354099)
,p_lov_name=>'VIEW_AS_REPORT_CHART'
,p_static_id=>'view-as-report-chart'
,p_lov_query=>'.'||wwv_flow_imp.id(25635974131446354099)||'.'
,p_location=>'STATIC'
,p_version_scn=>'72401276102'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(25635976648797354099)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'Add Chart Page'
,p_lov_return_value=>'CHART'
,p_static_id=>'add-chart-page'
,p_lov_template=>'<span class="fa fa-pie-chart" aria-hidden="true"></span><span class="u-VisuallyHidden">#DISPLAY_VALUE#</span>'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(25635975283774354099)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Add Report Page'
,p_lov_return_value=>'REPORT'
,p_static_id=>'add-report-page'
,p_lov_template=>'<span class="fa fa-table" aria-hidden="true"></span><span class="u-VisuallyHidden">#DISPLAY_VALUE#</span>'
);
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(25633907665733353582)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(25636984247289354695)
,p_group_name=>'User Settings'
,p_static_id=>'user-settings'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(25633834073932353548)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(25636691600098354466)
,p_short_name=>'Administration'
,p_static_id=>'administration'
,p_link=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>10000
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(25638237446772580918)
,p_short_name=>'Categorias'
,p_static_id=>'categorias'
,p_link=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>2
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(25649229673173533473)
,p_short_name=>unistr('Compet\00EAncia')
,p_static_id=>unistr('compet\00EAncia')
,p_link=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.:::'
,p_page_id=>6
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(25633834648034353549)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(25648852724264420186)
,p_short_name=>'Tipos de Pagamento'
,p_static_id=>'tipos-de-pagamento'
,p_link=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>4
);
end;
/
prompt --application/shared_components/navigation/breadcrumbentry
begin
null;
end;
/
prompt --application/shared_components/user_interface/themes
begin
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(25633836185102353549)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'24.2'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>2597873239612181258
,p_default_page_template=>4072355960268175073
,p_default_dialog_template=>2100407606326202693
,p_error_template=>2101157952850466385
,p_printer_friendly_template=>4072355960268175073
,p_login_template=>2101157952850466385
,p_default_button_template=>4072362960822175091
,p_default_region_template=>4072358936313175081
,p_default_chart_template=>4072358936313175081
,p_default_form_template=>4072358936313175081
,p_default_reportr_template=>4072358936313175081
,p_default_wizard_template=>4072358936313175081
,p_default_menur_template=>2531463326621247859
,p_default_listr_template=>4072358936313175081
,p_default_irr_template=>2100526641005906379
,p_default_report_template=>2538654340625403440
,p_default_label_template=>1609121967514267634
,p_default_menu_template=>4072363345357175094
,p_default_list_template=>4072361143931175087
,p_default_top_nav_list_temp=>2526754704087354841
,p_default_side_nav_list_temp=>2467739217141810545
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>2126429139436695430
,p_default_dialogr_template=>4501440665235496320
,p_default_option_label=>1609121967514267634
,p_default_required_label=>1609122147107268652
,p_default_navbar_list_template=>2847543055748234966
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#APEX_FILES#themes/theme_42/24.2/')
,p_files_version=>64
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_FILES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_FILES#css/Core#MIN#.css?v=#APEX_VERSION#'
,p_reference_id=>wwv_imp_util.get_subscription_id(4072363937200175119,2000,'universal-theme',8842.242)
,p_version_scn=>'SH256:xITK2rrIEOyo9Vc1CEOieZsjGjfIObj2s12emwKyl-M'
,p_version_scn_master=>'KOY+ZuWWBAiMPOEb84kykGCYvLY='
,p_updated_on=>wwv_flow_imp.dz('20260806205904Z')
,p_updated_by=>'DANYELPINHEIRO@GMAIL.COM'
);
end;
/
prompt --application/shared_components/user_interface/theme_style
begin
null;
end;
/
prompt --application/shared_components/user_interface/theme_files
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_opt_groups
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_options
begin
null;
end;
/
prompt --application/shared_components/globalization/language
begin
null;
end;
/
prompt --application/shared_components/globalization/translations
begin
null;
end;
/
prompt --application/shared_components/logic/build_options
begin
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(25633832565882353548)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'72401266134'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(25633897404501353579)
,p_build_option_name=>'Feature: About Page'
,p_static_id=>'feature-about-page'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'72401266577'
,p_feature_identifier=>'APPLICATION_ABOUT_PAGE'
,p_build_option_comment=>'About this application page.'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(25633896565646353579)
,p_build_option_name=>'Feature: Access Control'
,p_static_id=>'feature-access-control'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'72401266567'
,p_feature_identifier=>'APPLICATION_ACCESS_CONTROL'
,p_build_option_comment=>'Incorporate role based user authentication within your application and manage username mappings to application roles.'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(25633896672845353579)
,p_build_option_name=>'Feature: Activity Reporting'
,p_static_id=>'feature-activity-reporting'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'72401266569'
,p_feature_identifier=>'APPLICATION_ACTIVITY_REPORTING'
,p_build_option_comment=>'Include numerous reports and charts on end user activity.'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(25633896944311353579)
,p_build_option_name=>'Feature: Configuration Options'
,p_static_id=>'feature-configuration-options'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'72401266566'
,p_feature_identifier=>'APPLICATION_CONFIGURATION'
,p_build_option_comment=>'Allow application administrators to enable or disable specific functionality, associated with an Oracle APEX build option, from within the application.'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(25633896743458353579)
,p_build_option_name=>'Feature: Feedback'
,p_static_id=>'feature-feedback'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'72401266569'
,p_feature_identifier=>'APPLICATION_FEEDBACK'
,p_build_option_comment=>'Provide a mechanism for end users to post general comments back to the application administrators and developers.'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(25636984537142354695)
,p_build_option_name=>'Feature: Push Notifications'
,p_static_id=>'feature-push-notifications'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'72401280278'
,p_feature_identifier=>'APPLICATION_PUSH_NOTIFICATIONS'
,p_build_option_comment=>'Allow users to subscribe to push notifications on their devices.'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(25633897486495353579)
,p_build_option_name=>'Feature: Theme Style Selection'
,p_static_id=>'feature-theme-style-selection'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'72401266584'
,p_feature_identifier=>'APPLICATION_THEME_STYLE_SELECTION'
,p_build_option_comment=>'Allow administrators to select a default color scheme (theme style) for the application. Administrators can also choose to allow end users to choose their own theme style. '
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(25636984835885354695)
,p_build_option_name=>'Feature: User Settings'
,p_static_id=>'feature-user-settings'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'72401280279'
,p_feature_identifier=>'APPLICATION_USER_SETTINGS'
,p_build_option_comment=>'The user settings page is a drawer that links to all user settings pages.'
);
end;
/
prompt --application/shared_components/globalization/messages
begin
null;
end;
/
prompt --application/shared_components/globalization/dyntranslations
begin
null;
end;
/
prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(25633833081397353548)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'72401266136'
,p_created_on=>wwv_flow_imp.dz('20260806205516Z')
,p_updated_on=>wwv_flow_imp.dz('20260806205516Z')
,p_created_by=>'DANYELPINHEIRO@GMAIL.COM'
,p_updated_by=>'DANYELPINHEIRO@GMAIL.COM'
);
end;
/
prompt --application/user_interfaces/combined_files
begin
null;
end;
/
prompt --application/pages/page_00000
begin
wwv_flow_imp_page.create_page(
 p_id=>0
,p_name=>'Global Page'
,p_reload_on_submit=>null
,p_warn_on_unsaved_changes=>null
,p_autocomplete_on_off=>'OFF'
,p_protection_level=>'D'
,p_page_component_map=>'14'
);
end;
/
prompt --application/pages/page_00001
begin
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'Controle Financeiro - Diogo'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4072355960268175073
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25690457182594334703)
,p_plug_name=>'BOAS VINDAS'
,p_static_id=>'boas-vindas'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--scrollBody'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>'Bem vindo &APP_USER.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25660697496630361000)
,p_plug_name=>'CONTROLE FINANCEIRO'
,p_static_id=>'controle-financeiro'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_plug_display_when_condition=>'AI_COMPETENCIA'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25660697560251361001)
,p_plug_name=>'Itens de Pagamento'
,p_static_id=>'itens-de-pagamento'
,p_parent_plug_id=>wwv_flow_imp.id(25660697496630361000)
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2100526641005906379
,p_plug_display_sequence=>10
,p_plug_display_point=>'SUB_REGIONS'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID_ITEM_PAGAMENTO,',
'       COD_CATEGORIA,',
'       COD_COMPETENCIA,',
'       COD_TIPO_PAGAMENTO,',
'       DESCRICAO,',
'       VALOR,',
'       DATA_VENCIMENTO,',
'       DATA_PAGAMENTO,',
'       VALOR_PAGAMENTO,',
'       USUARIO,',
'       '''' AS PAGAMENTO,',
'       FNC_STATUS_PAGAMENTO_DIOGO(P_ID_ITEM => ID_ITEM_PAGAMENTO) AS STATUS',
'  from ITEM_PAGAMENTO_DIOGO',
'  WHERE COD_COMPETENCIA = :AI_COMPETENCIA'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'MILLIMETERS'
,p_prn_paper_size=>'A4'
,p_prn_width=>297
,p_prn_height=>210
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(25660697810255361003)
,p_max_row_count=>'1000000'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>182960092097022607
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25660697939493361005)
,p_db_column_name=>'COD_CATEGORIA'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Categoria'
,p_column_type=>'NUMBER'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_column_alignment=>'CENTER'
,p_rpt_named_lov=>wwv_flow_imp.id(25661111645948405885)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25660698074362361006)
,p_db_column_name=>'COD_COMPETENCIA'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>unistr('Compet\00EAncia')
,p_column_type=>'NUMBER'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_column_alignment=>'CENTER'
,p_rpt_named_lov=>wwv_flow_imp.id(25661112812464405886)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25660698152505361007)
,p_db_column_name=>'COD_TIPO_PAGAMENTO'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Tipo de Pagamento'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25660698585340361011)
,p_db_column_name=>'DATA_PAGAMENTO'
,p_display_order=>80
,p_column_identifier=>'H'
,p_column_label=>'Data de Pagamento'
,p_column_type=>'DATE'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25660698431743361010)
,p_db_column_name=>'DATA_VENCIMENTO'
,p_display_order=>70
,p_column_identifier=>'G'
,p_column_label=>'Vencimento'
,p_column_type=>'DATE'
,p_column_alignment=>'CENTER'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25660698268301361008)
,p_db_column_name=>'DESCRICAO'
,p_display_order=>50
,p_column_identifier=>'E'
,p_column_label=>unistr('Descri\00E7\00E3o')
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25660697908970361004)
,p_db_column_name=>'ID_ITEM_PAGAMENTO'
,p_display_order=>10
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Editar'
,p_column_link=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.:8:P8_ID_ITEM_PAGAMENTO:#ID_ITEM_PAGAMENTO#'
,p_column_linktext=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_column_type=>'NUMBER'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25666780312377817897)
,p_db_column_name=>'PAGAMENTO'
,p_display_order=>110
,p_column_identifier=>'K'
,p_column_label=>'Pagamento'
,p_column_link=>'f?p=&APP_ID.:10:&SESSION.::&DEBUG.:10,10:P10_ID_ITEM_PAGAMENTO:#ID_ITEM_PAGAMENTO#'
,p_column_linktext=>'<span class="fa fa-money-bag"></span>'
,p_column_type=>'STRING'
,p_column_alignment=>'CENTER'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25690456726065334699)
,p_db_column_name=>'STATUS'
,p_display_order=>120
,p_column_identifier=>'L'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25660698776416361013)
,p_db_column_name=>'USUARIO'
,p_display_order=>100
,p_column_identifier=>'J'
,p_column_label=>'Usuario'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25660698325273361009)
,p_db_column_name=>'VALOR'
,p_display_order=>60
,p_column_identifier=>'F'
,p_column_label=>'Valor'
,p_column_type=>'NUMBER'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'FML999G999G990D00'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25660698681258361012)
,p_db_column_name=>'VALOR_PAGAMENTO'
,p_display_order=>90
,p_column_identifier=>'I'
,p_column_label=>'Valor de Pagamento'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(25660849327328790252)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1831117'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_ITEM_PAGAMENTO:COD_CATEGORIA:COD_COMPETENCIA:DESCRICAO:VALOR:DATA_VENCIMENTO:PAGAMENTO'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(25690578777755058549)
,p_report_id=>wwv_flow_imp.id(25660849327328790252)
,p_static_id=>'ir-condition'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'STATUS'
,p_operator=>'='
,p_expr=>'DATA DE PAGAMENTO'
,p_condition_sql=>' (case when ("STATUS" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''DATA DE PAGAMENTO''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_row_bg_color=>'#fff5ce'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(25690579168926058550)
,p_report_id=>wwv_flow_imp.id(25660849327328790252)
,p_static_id=>'ir-condition-2'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'STATUS'
,p_operator=>'='
,p_expr=>unistr('N\00C3O PAGO')
,p_condition_sql=>' (case when ("STATUS" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>unistr('#APXWS_COL_NAME# = ''N\00C3O PAGO''  ')
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_row_bg_color=>'#cce5ff'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(25690579574998058550)
,p_report_id=>wwv_flow_imp.id(25660849327328790252)
,p_static_id=>'ir-condition-3'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'STATUS'
,p_operator=>'='
,p_expr=>'PAGO'
,p_condition_sql=>' (case when ("STATUS" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''PAGO''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_row_bg_color=>'#fff5ce'
);
wwv_flow_imp_page.create_worksheet_condition(
 p_id=>wwv_flow_imp.id(25690580017366058550)
,p_report_id=>wwv_flow_imp.id(25660849327328790252)
,p_static_id=>'ir-condition-4'
,p_condition_type=>'HIGHLIGHT'
,p_allow_delete=>'Y'
,p_column_name=>'STATUS'
,p_operator=>'='
,p_expr=>'VENCIDO'
,p_condition_sql=>' (case when ("STATUS" = #APXWS_EXPR#) then #APXWS_HL_ID# end) '
,p_condition_display=>'#APXWS_COL_NAME# = ''VENCIDO''  '
,p_enabled=>'Y'
,p_highlight_sequence=>10
,p_row_bg_color=>'#ffd6d2'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25690457101964334702)
,p_plug_name=>unistr('Selecione a Compet\00EAncia ')
,p_static_id=>unistr('selecione-a-compet\00EAncia')
,p_region_template_options=>'#DEFAULT#:t-Alert--colorBG:t-Alert--horizontal:t-Alert--defaultIcons:t-Alert--info'
,p_plug_template=>2040683448887306517
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'ITEM_IS_NULL'
,p_plug_display_when_condition=>'AI_COMPETENCIA'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25660698823138361014)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25660697560251361001)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>2349107722467437027
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Adicionar'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.:8::'
,p_icon_css_classes=>'fa-plus'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25666780538284817900)
,p_name=>'Recarrega Pagina'
,p_static_id=>'recarrega-pagina'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(25660697560251361001)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25666780708776817901)
,p_event_id=>wwv_flow_imp.id(25666780538284817900)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(25660697560251361001)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_00002
begin
wwv_flow_imp_page.create_page(
 p_id=>2
,p_name=>'Categorias'
,p_alias=>'CATEGORIAS1'
,p_step_title=>'Categorias'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4072355960268175073
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25638237597305580918)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2531463326621247859
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_menu_id=>wwv_flow_imp.id(25633834073932353548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4072363345357175094
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25638226490064580913)
,p_plug_name=>'Categorias'
,p_static_id=>'categorias'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2100526641005906379
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID_CATEGORIA,',
'       NOME,',
'       STATUS,',
'       USUARIO',
'  from CATEGORIA_DIOGO',
'  where USUARIO = :APP_USER'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_page_header=>'Categorias'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(25638226548297580913)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:RP:P3_ID_CATEGORIA:\#ID_CATEGORIA#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>160488830139242517
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25638228474605580913)
,p_db_column_name=>'ID_CATEGORIA'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Id Categoria'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25638231830840580915)
,p_db_column_name=>'NOME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Nome'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25638232452593580915)
,p_db_column_name=>'STATUS'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_column_alignment=>'CENTER'
,p_rpt_named_lov=>wwv_flow_imp.id(25648613790895972685)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25638232901717580916)
,p_db_column_name=>'USUARIO'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Usuario'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(25638341366869582025)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1606037'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_CATEGORIA:NOME:STATUS:USUARIO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25638233456023580916)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25638226490064580913)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>2349107722467437027
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Adicionar'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:3::'
,p_icon_css_classes=>'fa-plus'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25638233851400580916)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(25638226490064580913)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25638236331229580918)
,p_event_id=>wwv_flow_imp.id(25638233851400580916)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(25638226490064580913)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_00003
begin
wwv_flow_imp_page.create_page(
 p_id=>3
,p_name=>'Categorias'
,p_alias=>'CATEGORIAS'
,p_page_mode=>'MODAL'
,p_step_title=>'Categorias'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1661186590416509825
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25638209125290580905)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25638197521065580881)
,p_plug_name=>'Categorias'
,p_static_id=>'categorias'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'CATEGORIA_DIOGO'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25638211626795580907)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25638209125290580905)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Cancelar'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25638218102962580909)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(25638209125290580905)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Adicionar'
,p_button_position=>'NEXT'
,p_button_condition=>'P3_ID_CATEGORIA'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25638216550108580909)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25638209125290580905)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Excluir'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P3_ID_CATEGORIA'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25638217331166580909)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(25638209125290580905)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Salvar'
,p_button_position=>'NEXT'
,p_button_condition=>'P3_ID_CATEGORIA'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25638198979138580898)
,p_name=>'P3_ID_CATEGORIA'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25638197521065580881)
,p_item_source_plug_id=>wwv_flow_imp.id(25638197521065580881)
,p_source=>'ID_CATEGORIA'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25638202857079580902)
,p_name=>'P3_NOME'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(25638197521065580881)
,p_item_source_plug_id=>wwv_flow_imp.id(25638197521065580881)
,p_prompt=>'Nome:'
,p_source=>'NOME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_field_template=>1609122147107268652
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'text_case', 'UPPER',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25638203255861580902)
,p_name=>'P3_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(25638197521065580881)
,p_item_source_plug_id=>wwv_flow_imp.id(25638197521065580881)
,p_item_default=>'A'
,p_prompt=>'Status:'
,p_source=>'STATUS'
,p_display_as=>'NATIVE_YES_NO'
,p_field_template=>1609122147107268652
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--large:margin-top-none:t-Form-fieldContainer--slimPadding'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'off_value', 'I',
  'on_value', 'A',
  'use_defaults', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25638203849138580902)
,p_name=>'P3_USUARIO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(25638197521065580881)
,p_item_source_plug_id=>wwv_flow_imp.id(25638197521065580881)
,p_item_default=>':APP_USER'
,p_item_default_type=>'EXPRESSION'
,p_item_default_language=>'PLSQL'
,p_source=>'USUARIO'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(25638460130832733698)
,p_validation_name=>'NOME DUPLICADO'
,p_static_id=>'nome-duplicado'
,p_validation_sequence=>20
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE ',
'    ',
'    l_contador NUMBER;',
'',
'BEGIN',
'',
'    IF :P3_ID_CATEGORIA IS NULL THEN',
'',
'        SELECT COUNT(1)',
'        INTO l_contador',
'        FROM CATEGORIA_DIOGO',
'        WHERE UPPER(NOME) = UPPER(:P3_NOME);',
'',
'    ELSE',
'',
'        SELECT COUNT(1)',
'        INTO l_contador',
'        FROM CATEGORIA_DIOGO',
'        WHERE UPPER(NOME) = UPPER(:P3_NOME)',
'        AND ID_CATEGORIA <> :P3_ID_CATEGORIA;',
'    ',
'    END IF;',
'',
'    IF l_contador > 0 THEN',
'',
unistr('        RETURN ''Categoria j\00E1 cadastrada!'';'),
'',
'    END IF;',
'',
'    RETURN NULL;',
'',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_ERR_TEXT'
,p_associated_item=>wwv_flow_imp.id(25638202857079580902)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(25638460042612733697)
,p_validation_name=>'NOME OBRIGATORIO'
,p_static_id=>'nome-obrigatorio'
,p_validation_sequence=>10
,p_validation=>'P3_NOME'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Nome deve ser informado!'
,p_associated_item=>wwv_flow_imp.id(25638202857079580902)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25638211743992580907)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(25638211626795580907)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25638215589260580909)
,p_event_id=>wwv_flow_imp.id(25638211743992580907)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25638222667265580911)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>160484949107242515
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25638218688523580910)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(25638197521065580881)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Categorias'
,p_static_id=>'initialize-form-categorias'
,p_internal_uid=>160480970365242514
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25638221802523580911)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(25638197521065580881)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Categorias'
,p_static_id=>'process-form-categorias'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>160484084365242515
);
end;
/
prompt --application/pages/page_00004
begin
wwv_flow_imp_page.create_page(
 p_id=>4
,p_name=>'Tipos de Pagamento'
,p_alias=>'TIPOS-DE-PAGAMENTO1'
,p_step_title=>'Tipos de Pagamento'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4072355960268175073
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25648852843335420186)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2531463326621247859
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_menu_id=>wwv_flow_imp.id(25633834073932353548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4072363345357175094
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25648842798239420178)
,p_plug_name=>'Tipos de Pagamento'
,p_static_id=>'tipos-de-pagamento'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2100526641005906379
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'TIPO_PAGAMENTO_DIOGO'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_page_header=>'Tipos de Pagamento'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(25648842909481420178)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'Nenhum tipo de pagamento encontrado.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:5:&APP_SESSION.::&DEBUG.:RP:P5_ID_TIPO_PAGAMENTO:\#ID_TIPO_PAGAMENTO#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>171105191323081782
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25648843932621420179)
,p_db_column_name=>'ID_TIPO_PAGAMENTO'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Id Tipo Pagamento'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25648844455076420179)
,p_db_column_name=>'NOME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Nome'
,p_column_type=>'STRING'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25648844990264420179)
,p_db_column_name=>'STATUS'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_column_alignment=>'CENTER'
,p_rpt_named_lov=>wwv_flow_imp.id(25648613790895972685)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25648845377561420179)
,p_db_column_name=>'USUARIO'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Usuario'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(25649041184703421908)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1713035'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_TIPO_PAGAMENTO:NOME:STATUS:USUARIO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25648850443851420184)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25648842798239420178)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>2349107722467437027
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Adicionar'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:5:&APP_SESSION.::&DEBUG.:5::'
,p_icon_css_classes=>'fa-plus'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25648851065111420184)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(25648842798239420178)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25648852114345420186)
,p_event_id=>wwv_flow_imp.id(25648851065111420184)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(25648842798239420178)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_00005
begin
wwv_flow_imp_page.create_page(
 p_id=>5
,p_name=>'Tipos de Pagamento'
,p_alias=>'TIPOS-DE-PAGAMENTO'
,p_page_mode=>'MODAL'
,p_step_title=>'Tipos de Pagamento'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1661186590416509825
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25648833203688420169)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25648825435753420159)
,p_plug_name=>'Tipos de Pagamento'
,p_static_id=>'tipos-de-pagamento'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'TIPO_PAGAMENTO_DIOGO'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25648833810031420170)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25648833203688420169)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Cancelar'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25648837575824420171)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(25648833203688420169)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Adicionar'
,p_button_position=>'NEXT'
,p_button_condition=>'P5_ID_TIPO_PAGAMENTO'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25648836487928420170)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25648833203688420169)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Excluir'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P5_ID_TIPO_PAGAMENTO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25648836834357420171)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(25648833203688420169)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Salvar'
,p_button_position=>'NEXT'
,p_button_condition=>'P5_ID_TIPO_PAGAMENTO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25648825916182420159)
,p_name=>'P5_ID_TIPO_PAGAMENTO'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25648825435753420159)
,p_item_source_plug_id=>wwv_flow_imp.id(25648825435753420159)
,p_source=>'ID_TIPO_PAGAMENTO'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25648826244014420160)
,p_name=>'P5_NOME'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(25648825435753420159)
,p_item_source_plug_id=>wwv_flow_imp.id(25648825435753420159)
,p_prompt=>'Nome:'
,p_source=>'NOME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_field_template=>1609122147107268652
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'text_case', 'UPPER',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25648826943020420161)
,p_name=>'P5_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(25648825435753420159)
,p_item_source_plug_id=>wwv_flow_imp.id(25648825435753420159)
,p_item_default=>'A'
,p_prompt=>'Status:'
,p_source=>'STATUS'
,p_display_as=>'NATIVE_YES_NO'
,p_field_template=>1609122147107268652
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'off_value', 'I',
  'on_value', 'A',
  'use_defaults', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25648827337547420162)
,p_name=>'P5_USUARIO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(25648825435753420159)
,p_item_source_plug_id=>wwv_flow_imp.id(25648825435753420159)
,p_item_default=>':APP_USER'
,p_item_default_type=>'EXPRESSION'
,p_item_default_language=>'PLSQL'
,p_source=>'USUARIO'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(25649524210615995298)
,p_validation_name=>'NOME DUPLICADO'
,p_static_id=>'nome-duplicado'
,p_validation_sequence=>20
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE ',
'    ',
'    l_contador NUMBER;',
'',
'BEGIN',
'',
'    IF :P5_ID_TIPO_PAGAMENTO IS NULL THEN',
'',
'        SELECT COUNT(1)',
'        INTO l_contador',
'        FROM TIPO_PAGAMENTO_DIOGO',
'        WHERE UPPER(NOME) = UPPER(:P5_NOME);',
'',
'    ELSE',
'',
'        SELECT COUNT(1)',
'        INTO l_contador',
'        FROM TIPO_PAGAMENTO_DIOGO',
'        WHERE UPPER(NOME) = UPPER(:P5_NOME)',
'        AND ID_TIPO_PAGAMENTO <> :P5_ID_TIPO_PAGAMENTO;',
'    ',
'    END IF;',
'',
'    IF l_contador > 0 THEN',
'',
unistr('        RETURN ''Tipo de pagamento j\00E1 cadastrado!'';'),
'',
'    END IF;',
'',
'    RETURN NULL;',
'',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_ERR_TEXT'
,p_associated_item=>wwv_flow_imp.id(25648826244014420160)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(25649524020284995297)
,p_validation_name=>'NOME OBRIGATORIO'
,p_static_id=>'nome-obrigatorio'
,p_validation_sequence=>10
,p_validation=>'P5_NOME'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>'Nome deve ser informado!'
,p_associated_item=>wwv_flow_imp.id(25648826244014420160)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25648833925122420170)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(25648833810031420170)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25648835422550420170)
,p_event_id=>wwv_flow_imp.id(25648833925122420170)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25648838833697420173)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>171101115539081777
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25648838056107420171)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(25648825435753420159)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Tipos de Pagamento'
,p_static_id=>'initialize-form-tipos-de-pagamento'
,p_internal_uid=>171100337949081775
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25648838423743420171)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(25648825435753420159)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Tipos de Pagamento'
,p_static_id=>'process-form-tipos-de-pagamento'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>171100705585081775
);
end;
/
prompt --application/pages/page_00006
begin
wwv_flow_imp_page.create_page(
 p_id=>6
,p_name=>'Competencia'
,p_alias=>'COMPETENCIA1'
,p_step_title=>unistr('Compet\00EAncia')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4072355960268175073
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25649229734628533473)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2531463326621247859
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_menu_id=>wwv_flow_imp.id(25633834073932353548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4072363345357175094
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25649225635343533471)
,p_plug_name=>'Competencia'
,p_static_id=>'competencia'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2100526641005906379
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'COMPETENCIA_DIOGO'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_page_header=>'Competencia'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(25649225733703533471)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>unistr('Nenhuma compet\00EAncia encontrada.')
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:RP:P7_ID_COMPETENCIA:\#ID_COMPETENCIA#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>171488015545195075
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25649226915299533472)
,p_db_column_name=>'COMPETENCIA'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Competencia'
,p_column_type=>'DATE'
,p_column_alignment=>'CENTER'
,p_format_mask=>'mm/yyyy'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25649226459075533471)
,p_db_column_name=>'ID_COMPETENCIA'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Id Competencia'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25649227264496533472)
,p_db_column_name=>'STATUS'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_column_alignment=>'CENTER'
,p_rpt_named_lov=>wwv_flow_imp.id(25648613790895972685)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25649227711869533472)
,p_db_column_name=>'USUARIO'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Usuario'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(25649343332335533922)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1716057'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_COMPETENCIA:COMPETENCIA:STATUS:USUARIO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25649228176832533472)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25649225635343533471)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>2349107722467437027
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Adicionar'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:7::'
,p_icon_css_classes=>'fa-plus'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25649228436187533472)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(25649225635343533471)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25649228962747533473)
,p_event_id=>wwv_flow_imp.id(25649228436187533472)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(25649225635343533471)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_00007
begin
wwv_flow_imp_page.create_page(
 p_id=>7
,p_name=>unistr('Compet\00EAncia')
,p_alias=>'COMPETENCIA'
,p_page_mode=>'MODAL'
,p_step_title=>unistr('Compet\00EAncia')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1661186590416509825
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25649220910997533469)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25649217643620533467)
,p_plug_name=>'Competencia'
,p_static_id=>'competencia'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'COMPETENCIA_DIOGO'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25649221270793533469)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25649220910997533469)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Cancelar'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25649223469180533470)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(25649220910997533469)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Adicionar'
,p_button_position=>'NEXT'
,p_button_condition=>'P7_ID_COMPETENCIA'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25649222663612533469)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25649220910997533469)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Excluir'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P7_ID_COMPETENCIA'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25649223078905533470)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(25649220910997533469)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Salvar'
,p_button_position=>'NEXT'
,p_button_condition=>'P7_ID_COMPETENCIA'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25649218436199533467)
,p_name=>'P7_COMPETENCIA'
,p_source_data_type=>'DATE'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(25649217643620533467)
,p_item_source_plug_id=>wwv_flow_imp.id(25649217643620533467)
,p_prompt=>'Competencia:'
,p_format_mask=>'DD/MM/YYYY'
,p_source=>'COMPETENCIA'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_field_template=>1609122147107268652
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25649218038582533467)
,p_name=>'P7_ID_COMPETENCIA'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25649217643620533467)
,p_item_source_plug_id=>wwv_flow_imp.id(25649217643620533467)
,p_source=>'ID_COMPETENCIA'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25649218897788533468)
,p_name=>'P7_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(25649217643620533467)
,p_item_source_plug_id=>wwv_flow_imp.id(25649217643620533467)
,p_item_default=>'A'
,p_prompt=>'Status:'
,p_source=>'STATUS'
,p_display_as=>'NATIVE_YES_NO'
,p_field_template=>1609122147107268652
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'off_value', 'I',
  'on_value', 'A',
  'use_defaults', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25649219277677533468)
,p_name=>'P7_USUARIO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(25649217643620533467)
,p_item_source_plug_id=>wwv_flow_imp.id(25649217643620533467)
,p_item_default=>':APP_USER'
,p_item_default_type=>'EXPRESSION'
,p_item_default_language=>'PLSQL'
,p_source=>'USUARIO'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(25649524686799995303)
,p_validation_name=>'COMPETENCIA DUPLICADA'
,p_static_id=>'competencia-duplicada'
,p_validation_sequence=>20
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE ',
'    ',
'    l_contador NUMBER;',
'',
'BEGIN',
'',
'    IF :P7_ID_COMPETENCIA IS NULL THEN',
'',
'        SELECT COUNT(1)',
'        INTO l_contador',
'        FROM COMPETENCIA_DIOGO',
'        WHERE TRUNC(COMPETENCIA, ''MM'') = TRUNC(TO_DATE(:P7_COMPETENCIA, ''DD/MM/YYYY''), ''MM'');',
'',
'    ELSE',
'',
'        SELECT COUNT(1)',
'        INTO l_contador',
'        FROM COMPETENCIA_DIOGO',
'        WHERE TRUNC(COMPETENCIA, ''MM'') = TRUNC(TO_DATE(:P7_COMPETENCIA, ''DD/MM/YYYY''), ''MM'')',
'        AND ID_COMPETENCIA <> :P7_ID_COMPETENCIA;',
'    ',
'    END IF;',
'',
'    IF l_contador > 0 THEN',
'',
unistr('        RETURN ''Compet\00EAncia j\00E1 cadastrada!'';'),
'',
'    END IF;',
'',
'    RETURN NULL;',
'',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_ERR_TEXT'
,p_associated_item=>wwv_flow_imp.id(25649218436199533467)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(25649524605388995302)
,p_validation_name=>'COMPETENCIA OBRIGATORIA'
,p_static_id=>'competencia-obrigatoria'
,p_validation_sequence=>10
,p_validation=>'P7_COMPETENCIA'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Data da compet\00EAncia deve ser informada!')
,p_associated_item=>wwv_flow_imp.id(25649218436199533467)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25649221347125533469)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(25649221270793533469)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25649222124337533469)
,p_event_id=>wwv_flow_imp.id(25649221347125533469)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25649224705062533470)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>171486986904195074
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25649223876190533470)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(25649217643620533467)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Competencia'
,p_static_id=>'initialize-form-competencia'
,p_internal_uid=>171486158032195074
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25660697410631360999)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(25649217643620533467)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Competencia - DELETE'
,p_static_id=>'process-form-competencia-delete'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(25649222663612533469)
,p_process_success_message=>unistr('Compet\00EAncia exclu\00EDda com sucesso!')
,p_internal_uid=>182959692473022603
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25649224228391533470)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(25649217643620533467)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Competencia - INSERT'
,p_static_id=>'process-form-competencia-insert'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(25649223469180533470)
,p_process_success_message=>unistr('Compet\00EAncia adicionada com sucesso!')
,p_internal_uid=>171486510233195074
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25660697286510360998)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(25649217643620533467)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Competencia - SAVE'
,p_static_id=>'process-form-competencia-save'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(25649223078905533470)
,p_process_success_message=>unistr('Compet\00EAncia atualizada com sucesso!')
,p_internal_uid=>182959568352022602
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25660697174915360997)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'SET COMPETENCIA'
,p_static_id=>'set-competencia'
,p_process_sql_clob=>':P7_COMPETENCIA := TRUNC(TO_DATE(:P7_COMPETENCIA), ''MM'');'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'DELETE'
,p_process_when_type=>'REQUEST_NOT_IN_CONDITION'
,p_internal_uid=>182959456757022601
);
end;
/
prompt --application/pages/page_00008
begin
wwv_flow_imp_page.create_page(
 p_id=>8
,p_name=>'Itens de Pagamento'
,p_alias=>'ITENS-DE-PAGAMENTO'
,p_page_mode=>'MODAL'
,p_step_title=>'Itens de Pagamento'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25661124713548405890)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25661110246591405885)
,p_plug_name=>'Itens de Pagamento'
,p_static_id=>'itens-de-pagamento'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ITEM_PAGAMENTO_DIOGO'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25661125490095405890)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25661124713548405890)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Cancelar'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25661129176905405891)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(25661124713548405890)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Adicionar'
,p_button_position=>'NEXT'
,p_button_condition=>'P8_ID_ITEM_PAGAMENTO'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25661127899278405891)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25661124713548405890)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Excluir'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P8_ID_ITEM_PAGAMENTO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25661128604771405891)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(25661124713548405890)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Salvar'
,p_button_position=>'NEXT'
,p_button_condition=>'P8_ID_ITEM_PAGAMENTO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25661111533114405885)
,p_name=>'P8_COD_CATEGORIA'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_item_source_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_prompt=>'Categoria:'
,p_source=>'COD_CATEGORIA'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_named_lov=>'CATEGORIA_DIOGO.NOME'
,p_lov_display_null=>'YES'
,p_cSize=>30
,p_field_template=>1609122147107268652
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25661112575649405886)
,p_name=>'P8_COD_COMPETENCIA'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_item_source_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_item_default=>'AI_COMPETENCIA'
,p_item_default_type=>'ITEM'
,p_source=>'COD_COMPETENCIA'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25661113913285405886)
,p_name=>'P8_COD_TIPO_PAGAMENTO'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_item_source_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_source=>'COD_TIPO_PAGAMENTO'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25661117357508405888)
,p_name=>'P8_DATA_PAGAMENTO'
,p_source_data_type=>'DATE'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_item_source_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_source=>'DATA_PAGAMENTO'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25661116572806405887)
,p_name=>'P8_DATA_VENCIMENTO'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_item_source_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_prompt=>'Data de Vencimento:'
,p_source=>'DATA_VENCIMENTO'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_begin_on_new_line=>'N'
,p_field_template=>1609122147107268652
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25661115281689405887)
,p_name=>'P8_DESCRICAO'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_item_source_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_prompt=>unistr('Descri\00E7\00E3o:')
,p_source=>'DESCRICAO'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>150
,p_field_template=>1609122147107268652
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25661110889646405885)
,p_name=>'P8_ID_ITEM_PAGAMENTO'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_item_source_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_source=>'ID_ITEM_PAGAMENTO'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25661118617752405888)
,p_name=>'P8_USUARIO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_item_source_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_item_default=>':APP_USER'
,p_item_default_type=>'EXPRESSION'
,p_item_default_language=>'PLSQL'
,p_source=>'USUARIO'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25661115886824405887)
,p_name=>'P8_VALOR'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_item_source_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_prompt=>'Valor:'
,p_source=>'VALOR'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_field_template=>1609122147107268652
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25661117897471405888)
,p_name=>'P8_VALOR_PAGAMENTO'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_item_source_plug_id=>wwv_flow_imp.id(25661110246591405885)
,p_source=>'VALOR_PAGAMENTO'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25661125541679405890)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(25661125490095405890)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25661127108411405891)
,p_event_id=>wwv_flow_imp.id(25661125541679405890)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25661130893119405892)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>183393174961067496
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25661129868917405892)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(25661110246591405885)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Itens de Pagamento'
,p_static_id=>'initialize-form-itens-de-pagamento'
,p_internal_uid=>183392150759067496
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25661130508926405892)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(25661110246591405885)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Itens de Pagamento'
,p_static_id=>'process-form-itens-de-pagamento'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>183392790768067496
);
end;
/
prompt --application/pages/page_00009
begin
wwv_flow_imp_page.create_page(
 p_id=>9
,p_name=>'Selecao de Competencia'
,p_alias=>'SELECAO-DE-COMPETENCIA'
,p_page_mode=>'MODAL'
,p_step_title=>'Selecao de Competencia'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#'
,p_dialog_height=>'600'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25666781089107817905)
,p_plug_name=>'BOTOES'
,p_static_id=>'botoes'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25666780774378817902)
,p_plug_name=>'Selecao de competencia'
,p_static_id=>'selecao-de-competencia'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25666781003389817904)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25666781089107817905)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Cancelar'
,p_button_position=>'DELETE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25666781154849817906)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25666781089107817905)
,p_button_name=>'SELECT'
,p_static_id=>'select'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Selecionar'
,p_button_position=>'CREATE'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(25690456657198334698)
,p_branch_name=>'REDIRECT HOME'
,p_branch_action=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:1::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25666780902909817903)
,p_name=>'P9_COMPETENCIA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25666780774378817902)
,p_prompt=>unistr('Compet\00EAncia')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_named_lov=>'COMPETENCIA_DIOGO.COMPETENCIA'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'Selecione...'
,p_cSize=>30
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(25666781497100817909)
,p_validation_name=>unistr('COMPETENCIA OBRIGAT\00D3RIA')
,p_static_id=>unistr('competencia-obrigat\00F3ria')
,p_validation_sequence=>10
,p_validation=>'P9_COMPETENCIA'
,p_validation_type=>'ITEM_NOT_NULL'
,p_error_message=>unistr('Selecione uma compet\00EAncia!')
,p_associated_item=>wwv_flow_imp.id(25666780902909817903)
,p_error_display_location=>'INLINE_WITH_FIELD'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25666781294457817907)
,p_name=>'CANCEL DIALOG'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(25666781003389817904)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25666781349857817908)
,p_event_id=>wwv_flow_imp.id(25666781294457817907)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25666781538617817910)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'SET COMPETENCIA'
,p_static_id=>'set-competencia'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':AI_COMPETENCIA := :P9_COMPETENCIA;',
'',
'SELECT TO_CHAR(COMPETENCIA, ''DD/MM/YYYY'')',
'INTO :AI_DATA_COMPETENCIA',
'FROM COMPETENCIA_DIOGO',
'WHERE ID_COMPETENCIA = :AI_COMPETENCIA;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(25666781154849817906)
,p_process_success_message=>unistr('Compet\00EAncia Selecionada com Sucesso!')
,p_internal_uid=>189043820459479514
);
end;
/
prompt --application/pages/page_00010
begin
wwv_flow_imp_page.create_page(
 p_id=>10
,p_name=>'Pagamento'
,p_alias=>'PAGAMENTO'
,p_page_mode=>'MODAL'
,p_step_title=>'Pagamento'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25690637019873084680)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25690625241368084675)
,p_plug_name=>'Pagamento'
,p_static_id=>'pagamento'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ITEM_PAGAMENTO_DIOGO'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25690637866364084680)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25690637019873084680)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Cancelar'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25690641633361084681)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(25690637019873084680)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Pagar'
,p_button_position=>'NEXT'
,p_button_condition=>'P10_ID_ITEM_PAGAMENTO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25690626096252084676)
,p_name=>'P10_COD_CATEGORIA'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_item_source_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_prompt=>'Categoria:'
,p_source=>'COD_CATEGORIA'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'CATEGORIA_DIOGO.NOME'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_read_only_when_type=>'ALWAYS'
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25690626418527084676)
,p_name=>'P10_COD_COMPETENCIA'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_item_source_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_source=>'COD_COMPETENCIA'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25690626864381084676)
,p_name=>'P10_COD_TIPO_PAGAMENTO'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_item_source_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_prompt=>'Tipo de Pagamento:'
,p_source=>'COD_TIPO_PAGAMENTO'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIPO_PAGAMENTO_DIOGO.NOME'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'Selecione...'
,p_cHeight=>1
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25690628499756084677)
,p_name=>'P10_DATA_PAGAMENTO'
,p_source_data_type=>'DATE'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_item_source_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_prompt=>'Data de Pagamento:'
,p_source=>'DATA_PAGAMENTO'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25690628074541084677)
,p_name=>'P10_DATA_VENCIMENTO'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_item_source_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_prompt=>'Data de Vencimento:'
,p_source=>'DATA_VENCIMENTO'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_begin_on_new_line=>'N'
,p_read_only_when_type=>'ALWAYS'
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25690627231117084676)
,p_name=>'P10_DESCRICAO'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_item_source_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_prompt=>unistr('Descri\00E7\00E3o:')
,p_source=>'DESCRICAO'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>150
,p_read_only_when_type=>'ALWAYS'
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25690625702773084675)
,p_name=>'P10_ID_ITEM_PAGAMENTO'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_item_source_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_source=>'ID_ITEM_PAGAMENTO'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25690630092975084678)
,p_name=>'P10_USUARIO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_item_source_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_source=>'USUARIO'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25690627638538084677)
,p_name=>'P10_VALOR'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_item_source_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_prompt=>'Valor:'
,p_source=>'VALOR'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_read_only_when_type=>'ALWAYS'
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25690629281378084677)
,p_name=>'P10_VALOR_PAGAMENTO'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_item_source_plug_id=>wwv_flow_imp.id(25690625241368084675)
,p_prompt=>'Valor de Pagamento:'
,p_format_mask=>'FML999G999G999G999G990D00'
,p_source=>'VALOR_PAGAMENTO'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_begin_on_new_line=>'N'
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25690638017600084680)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(25690637866364084680)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25690639828523084680)
,p_event_id=>wwv_flow_imp.id(25690638017600084680)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25690644628365084681)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>212906910206746285
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25690643287011084681)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(25690625241368084675)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Pagamento'
,p_static_id=>'initialize-form-pagamento'
,p_internal_uid=>212905568852746285
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25690644035954084681)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(25690625241368084675)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Pagamento'
,p_static_id=>'process-form-pagamento'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>212906317795746285
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25690456860017334700)
,p_process_sequence=>20
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'SET DATA PAGAMENTO'
,p_static_id=>'set-data-pagamento'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P10_DATA_PAGAMENTO := SYSDATE;',
''))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>212719141858996304
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25690456960950334701)
,p_process_sequence=>30
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'SET VALOR PAGAMENTO'
,p_static_id=>'set-valor-pagamento'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT VALOR',
'INTO :P10_VALOR_PAGAMENTO ',
'FROM ITEM_PAGAMENTO_DIOGO',
'WHERE ID_ITEM_PAGAMENTO = :P10_ID_ITEM_PAGAMENTO;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>212719242791996305
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'Controle Financeiro - Diogo - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2101157952850466385
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25633912161022353583)
,p_plug_name=>'Controle Financeiro - Diogo'
,p_static_id=>'controle-financeiro-diogo'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2674157997338192145
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25633921291004353588)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(25633912161022353583)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sign In'
,p_button_position=>'NEXT'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25633917794691353586)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(25633912161022353583)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2040785906935475274
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25633919630712353587)
,p_name=>'P9999_PERSISTENT_AUTH'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(25633912161022353583)
,p_prompt=>'Remember me'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_auth_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2040785906935475274
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25633918575231353587)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(25633912161022353583)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled and not apex_authentication.persistent_auth_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2040785906935475274
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25633916562295353586)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25633912161022353583)
,p_prompt=>'Username'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2040785906935475274
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25633929554351353591)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>156191836193015195
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25633928791207353591)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>156191073049015195
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25633921970006353588)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>156184251848015192
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(25633924434348353589)
,p_page_process_id=>wwv_flow_imp.id(25633921970006353588)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(25633925129703353590)
,p_page_process_id=>wwv_flow_imp.id(25633921970006353588)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'ITEM'
,p_value=>'P9999_PERSISTENT_AUTH'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(25633923326532353589)
,p_page_process_id=>wwv_flow_imp.id(25633921970006353588)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25633925946748353590)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>156188228590015194
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(25633927772910353590)
,p_page_process_id=>wwv_flow_imp.id(25633925946748353590)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(25633927027693353590)
,p_page_process_id=>wwv_flow_imp.id(25633925946748353590)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
);
end;
/
prompt --application/pages/page_10000
begin
wwv_flow_imp_page.create_page(
 p_id=>10000
,p_name=>'Administration'
,p_alias=>'ADMINISTRATION'
,p_step_title=>'Administration'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_step_template=>4072355960268175073
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(25633902757050353581)
,p_protection_level=>'C'
,p_deep_linking=>'N'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>The administration page allows application owners (Administrators) to configure the application and maintain common data used across the application.',
'By selecting one of the available settings, administrators can potentially change how the application is displayed and/or features available to the end users.</p>',
'<p>Access to this page should be limited to Administrators only.</p>'))
,p_page_component_map=>'25'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636710128044354480)
,p_plug_name=>'Access Control'
,p_static_id=>'access-control'
,p_parent_plug_id=>wwv_flow_imp.id(25636709403297354479)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>70
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_required_patch=>wwv_flow_imp.id(25633896565646353579)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636925779563354626)
,p_plug_name=>'Access Control Actions'
,p_static_id=>'access-control-actions'
,p_parent_plug_id=>wwv_flow_imp.id(25636710128044354480)
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:u-colors'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_list_id=>wwv_flow_imp.id(25636703752809354476)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2067994871570597190
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636711833677354481)
,p_plug_name=>'ACL Information'
,p_static_id=>'acl-information'
,p_parent_plug_id=>wwv_flow_imp.id(25636710128044354480)
,p_region_css_classes=>'margin-sm'
,p_region_template_options=>'#DEFAULT#:t-Alert--colorBG:t-Alert--horizontal:t-Alert--noIcon:t-Alert--warning:t-Alert--accessibleHeading'
,p_plug_template=>2040683448887306517
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_acl_scope varchar2(45);',
'begin',
'    l_acl_scope := apex_app_setting.get_value( p_name => ''ACCESS_CONTROL_SCOPE'' );',
'',
'    if l_acl_scope = ''ALL_USERS'' then',
'        return apex_lang.message(''APEX.FEATURE.ACL.INFO.ALL_USERS'');',
'    elsif l_acl_scope = ''ACL_ONLY'' then',
'        return apex_lang.message(''APEX.FEATURE.ACL.INFO.ACL_ONLY'');',
'    else',
'        return apex_lang.message(''APEX.FEATURE.ACL.INFO.ACL_VALUE_INVALID'', l_acl_scope);',
'    end if;',
'end;'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636708589645354479)
,p_plug_name=>'Activity Reports'
,p_static_id=>'activity-reports'
,p_parent_plug_id=>wwv_flow_imp.id(25636705600442354477)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:u-colors'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>60
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_list_id=>wwv_flow_imp.id(25636701061149354474)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2067994871570597190
,p_required_patch=>wwv_flow_imp.id(25633896672845353579)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636689770412354465)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2531463326621247859
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_menu_id=>wwv_flow_imp.id(25633834073932353548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4072363345357175094
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636705600442354477)
,p_plug_name=>'Column 1'
,p_static_id=>'column'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>3371237801798025892
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636709403297354479)
,p_plug_name=>'Column 2'
,p_static_id=>'column-2'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>3371237801798025892
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636706133883354477)
,p_plug_name=>'Configuration'
,p_static_id=>'configuration'
,p_parent_plug_id=>wwv_flow_imp.id(25636705600442354477)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:u-colors'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_list_id=>wwv_flow_imp.id(25636692105753354466)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2067994871570597190
,p_required_patch=>wwv_flow_imp.id(25633896944311353579)
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636926120061354626)
,p_plug_name=>'Feedback'
,p_static_id=>'feedback'
,p_parent_plug_id=>wwv_flow_imp.id(25636709403297354479)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>80
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_required_patch=>wwv_flow_imp.id(25633896743458353579)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636983593428354695)
,p_plug_name=>'Feedback'
,p_static_id=>'feedback-2'
,p_parent_plug_id=>wwv_flow_imp.id(25636926120061354626)
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:u-colors'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_list_id=>wwv_flow_imp.id(25636704857745354477)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2067994871570597190
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(25636926595977354627)
,p_name=>'Report'
,p_static_id=>'report'
,p_parent_plug_id=>wwv_flow_imp.id(25636926120061354626)
,p_template=>4072358936313175081
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--stacked:t-Region--scrollBody:t-Region--noPadding'
,p_component_template_options=>'#DEFAULT#:t-AVPList--rightAligned'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select l.display_value feedback_status, ',
'(select count(*) from apex_team_feedback f where f.application_id = :APP_ID and f.feedback_status = l.return_value) feedback_count ',
'from apex_application_lov_entries l',
'where l.application_id = :APP_ID',
'and l.list_of_values_name = ''FEEDBACK_STATUS''',
'order by 2 desc, 1'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2100515124465797522
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'no data found'
,p_query_num_rows_type=>'SHOW_ALL'
,p_query_row_count_max=>500
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25636927654214354628)
,p_query_column_id=>2
,p_column_alias=>'FEEDBACK_COUNT'
,p_column_display_sequence=>2
,p_column_heading=>'Feedback Count'
,p_column_format=>'999G999G999G999G999G999G990'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25636927241009354627)
,p_query_column_id=>1
,p_column_alias=>'FEEDBACK_STATUS'
,p_column_display_sequence=>1
,p_column_heading=>'Feedback Status'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(25636712265036354481)
,p_name=>'User Counts Report'
,p_static_id=>'user-counts-report'
,p_parent_plug_id=>wwv_flow_imp.id(25636710128044354480)
,p_template=>4072358936313175081
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--stacked:t-Region--scrollBody:t-Region--noPadding'
,p_component_template_options=>'#DEFAULT#:t-AVPList--rightAligned'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select r.role_name, (select count(*) from apex_appl_acl_user_roles ur where r.role_id = ur.role_id) user_count, r.role_id',
'from apex_appl_acl_roles r',
'where r.application_id = :APP_ID',
'group by r.role_name, r.role_id',
'order by 2 desc, 1'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2100515124465797522
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'no data found'
,p_query_num_rows_type=>'SHOW_ALL'
,p_query_row_count_max=>500
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25636736362174354489)
,p_query_column_id=>3
,p_column_alias=>'ROLE_ID'
,p_column_display_sequence=>3
,p_column_heading=>'Role Id'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25636732608114354488)
,p_query_column_id=>1
,p_column_alias=>'ROLE_NAME'
,p_column_display_sequence=>1
,p_column_heading=>'Role Name'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25636735168749354488)
,p_query_column_id=>2
,p_column_alias=>'USER_COUNT'
,p_column_display_sequence=>2
,p_column_heading=>'User Count'
,p_column_format=>'999G999G999G999G999G999G990'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636706747778354478)
,p_plug_name=>'User Interface'
,p_static_id=>'user-interface'
,p_parent_plug_id=>wwv_flow_imp.id(25636705600442354477)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:u-colors'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_list_id=>wwv_flow_imp.id(25636692721454354466)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2067994871570597190
,p_required_patch=>wwv_flow_imp.id(25633897486495353579)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636711329136354481)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25636710128044354480)
,p_button_name=>'ADD_USER'
,p_static_id=>'add-user'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI:t-Button--iconLeft'
,p_button_template_id=>2082829544945815391
,p_button_image_alt=>'Add User'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10042:&APP_SESSION.::&DEBUG.:RP,10042::'
,p_icon_css_classes=>'fa-user-plus'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25636924883098354625)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(25636711329136354481)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25636925397042354626)
,p_event_id=>wwv_flow_imp.id(25636924883098354625)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(25636712265036354481)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_10010
begin
wwv_flow_imp_page.create_page(
 p_id=>10010
,p_name=>'Configuration Options'
,p_alias=>'CONFIGURATION-OPTIONS'
,p_page_mode=>'MODAL'
,p_step_title=>'Configuration Options'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(25633902757050353581)
,p_required_patch=>wwv_flow_imp.id(25633896944311353579)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Configuration settings allow you to make specific functionality either available (enabled) or unavailable (disabled) to end users.</p>',
'<p>If a specific function is not 100% ready, or needs to be temporarily removed, click <strong>Disabled</strong>. ',
'Once it should be made available, simply click <strong>Enabled</strong>.</p>',
'<p><em><strong>Note:</strong> Changes made here will not be reflected for individual end users currently running the application. Once the end user signs out and then signs back in the revised feature settings will be invoked.</em></p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25633936734373353594)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'output_as', 'TEXT',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25633937097198353594)
,p_plug_name=>'Configuration Options'
,p_static_id=>'configuration-options'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2100526641005906379
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ',
'    build_option_id     ID, ',
'    build_option_name   application_option,',
'    apex_item.hidden(1, build_option_id) ||',
'    apex_item.hidden(2, build_option_status) ||',
'    apex_item.switch ( ',
'         p_idx        => 3,',
'         p_value      => build_option_status,',
'         p_on_value   => ''Include'',',
'         p_on_label   => m.enabled,',
'         p_off_value  => ''Exclude'',',
'         p_off_label  => m.disabled,',
'         p_item_id    => ''BO_OPT_'' || rownum,',
'         p_item_label => ( case when build_option_status = ''Include'' then',
'                               apex_lang.message( ''APEX.FEATURE.CONFIG.IS_ENABLED'', apex_escape.html(build_option_name) )',
'                           when build_option_status = ''Exclude'' then',
'                               apex_lang.message( ''APEX.FEATURE.CONFIG.IS_DISABLED'', apex_escape.html(build_option_name) )',
'                           end )) "STATUS",',
'    component_comment   description,',
'    last_updated_on        updated,',
'    lower(last_updated_by) updated_by,',
'    build_option_status current_status',
'  from apex_application_build_options,',
'  (select apex_lang.message(''APEX.FEATURE.CONFIG.ENABLED'') enabled, apex_lang.message(''APEX.FEATURE.CONFIG.DISABLED'') disabled from dual) m',
' where application_id = :APP_ID ',
' and (feature_identifier not in ( ''APPLICATION_ACCESS_CONTROL'',''APPLICATION_CONFIGURATION'') or feature_identifier is null)'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_page_header=>'Configuration Options'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(25633937977961353594)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>156200259803015198
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25633944039745353596)
,p_db_column_name=>'APPLICATION_OPTION'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Feature'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25633952960502353599)
,p_db_column_name=>'CURRENT_STATUS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Current Status'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25633946630887353597)
,p_db_column_name=>'DESCRIPTION'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Description'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25633941825524353596)
,p_db_column_name=>'ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25633945178033353597)
,p_db_column_name=>'STATUS'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Status'
,p_allow_filtering=>'N'
,p_column_type=>'STRING'
,p_display_text_as=>'WITHOUT_MODIFICATION'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25633949115985353598)
,p_db_column_name=>'UPDATED'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Updated'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25633951015501353598)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(25633990075290353607)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1562527'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'APPLICATION_OPTION:STATUS:DESCRIPTION:UPDATED:UPDATED_BY'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25634035230018353618)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25633936734373353594)
,p_button_name=>'APPLY_CHANGES'
,p_static_id=>'apply-changes'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25634020937093353615)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25633937097198353594)
,p_button_name=>'RESET_REPORT'
,p_static_id=>'reset-report'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'t-Button--iconLeft'
,p_button_template_id=>2082829544945815391
,p_button_image_alt=>'Reset'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:&APP_PAGE_ID.:&APP_SESSION.::&DEBUG.:&APP_PAGE_ID.,RR::'
,p_icon_css_classes=>'fa-undo-alt'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(25634038740468353618)
,p_branch_name=>'Branch to Admin Page'
,p_branch_action=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25634036910148353618)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update'
,p_static_id=>'update'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'for i in 1..apex_application.g_f01.count loop',
'    for c1 in ( select application_id, build_option_name, build_option_status',
'                from apex_application_build_options',
'                where apex_application.g_f01(i) = build_option_id',
'                   and application_Id = :APP_ID) loop',
'        if c1.build_option_status != apex_application.g_f03(i) then',
'            apex_util.set_build_option_status(  p_application_id => :APP_ID,',
'                                                p_id => apex_application.g_f01(i),',
'                                                p_build_status => upper(apex_application.g_f03(i)) );',
'        end if;',
'    end loop;',
'end loop;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Configuration Options updated. '
,p_internal_uid=>156299191990015222
);
end;
/
prompt --application/pages/page_10020
begin
wwv_flow_imp_page.create_page(
 p_id=>10020
,p_name=>'Application Appearance'
,p_alias=>'APPLICATION-APPEARANCE'
,p_page_mode=>'MODAL'
,p_step_title=>'Application Appearance'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(25633902757050353581)
,p_required_patch=>wwv_flow_imp.id(25633897486495353579)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Select the default color scheme used to display the application.</p>',
'<p>If <strong>Allow End Users to choose Theme Style</strong> is checked, then each end user can select from the available theme styles by clicking the <em>Customize</em> link in the bottom left corner of the Home page.</p>'))
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25634039986019353618)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25634040090475353618)
,p_plug_name=>'Configure Appearance'
,p_static_id=>'configure-appearance'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'BELOW'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25634052742652353622)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25634039986019353618)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25634064744272353623)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25634039986019353618)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(25634067738802353624)
,p_branch_name=>'Branch to Admin Page'
,p_branch_action=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:RP::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25634068862528353624)
,p_name=>'P10020_DESKTOP_THEME_STYLE_ID'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25634040090475353618)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Desktop Theme Style'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select s.theme_style_id',
'from apex_application_theme_styles s,',
'    apex_application_themes t',
'where s.application_id = t.application_id',
'    and s.theme_number = t.theme_number',
'    and s.application_id = :app_id',
'    and s.is_current = ''Yes'''))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'DESKTOP THEME STYLES'
,p_cHeight=>1
,p_grid_label_column_span=>3
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select null',
'  from apex_application_theme_styles s,',
'       apex_application_themes t',
' where s.application_id = t.application_id',
'   and s.theme_number   = t.theme_number',
'   and s.application_id = :app_id'))
,p_display_when_type=>'EXISTS'
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_restricted_characters=>'WEB_SAFE'
,p_inline_help_text=>'The default Theme Style applies to all users.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25634072697823353625)
,p_name=>'P10020_END_USER_STYLE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(25634040090475353618)
,p_use_cache_before_default=>'NO'
,p_prompt=>'End User Theme Preference'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select a.theme_style_by_user_pref',
'  from apex_applications a',
' where a.application_id  = :app_id'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'USER_THEME_PREFERENCE'
,p_grid_label_column_span=>0
,p_field_template=>2040785906935475274
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_inline_help_text=>'If checked, end users may choose their own Theme Style using the Customize link.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25634058391039353622)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(25634052742652353622)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25634062162124353623)
,p_event_id=>wwv_flow_imp.id(25634058391039353622)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25634077589145353626)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Save End User Style Preference'
,p_static_id=>'save-end-user-style-preference'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_enabled boolean := case when :P10020_END_USER_STYLE = ''Yes'' then true else false end;',
'begin',
'    for l_theme in ( select theme_number',
'                       from apex_applications',
'                      where application_id  = :APP_ID )',
'    loop',
'        if l_enabled then',
'            apex_theme.enable_user_style (',
'                p_application_id => :APP_ID,',
'                p_theme_number   => l_theme.theme_number );',
'        else',
'            apex_theme.disable_user_style (',
'                p_application_id => :APP_ID,',
'                p_theme_number   => l_theme.theme_number );',
'            apex_theme.clear_all_users_style(:APP_ID);',
'        end if;',
'    end loop;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Application Appearance Settings Saved.'
,p_internal_uid=>156339870987015230
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25634076676313353626)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Save Theme Style'
,p_static_id=>'save-theme-style'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if :P10020_DESKTOP_THEME_STYLE_ID is not null then',
'    for l_theme in (select theme_number',
'                      from apex_application_themes',
'                     where application_id = :app_id',
'                       and is_current     = ''Yes'')',
'    loop',
'        apex_util.set_current_theme_style (',
'            p_theme_number   => l_theme.theme_number,',
'            p_theme_style_id => :P10020_DESKTOP_THEME_STYLE_ID',
'            );',
'    end loop;',
'end if;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Application Appearance Settings Saved.'
,p_internal_uid=>156338958155015230
);
end;
/
prompt --application/pages/page_10030
begin
wwv_flow_imp_page.create_page(
 p_id=>10030
,p_name=>'Activity Dashboard'
,p_alias=>'ACTIVITY-DASHBOARD'
,p_page_mode=>'MODAL'
,p_step_title=>'Activity Dashboard'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch'
,p_required_role=>wwv_flow_imp.id(25633902757050353581)
,p_required_patch=>wwv_flow_imp.id(25633896672845353579)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25634085236079353628)
,p_plug_name=>'Filters'
,p_static_id=>'filters'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25634084378450353628)
,p_plug_name=>'Hourly Page Events'
,p_static_id=>'hourly-page-events'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h320:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(25634084511550353628)
,p_region_id=>wwv_flow_imp.id(25634084378450353628)
,p_chart_type=>'bar'
,p_lazy_loading=>true
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>false
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_legend_position=>'auto'
,p_overview_rendered=>'off'
,p_time_axis_type=>'enabled'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(25634092507780353629)
,p_chart_id=>wwv_flow_imp.id(25634084511550353628)
,p_static_id=>'series'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'with nw as (',
'    -- APEX_ACTIVITY_LOG uses dates; convert system time to local time zone.',
'    select from_tz( cast( sysdate as timestamp ), to_char( systimestamp, ''TZR'' ) ) at local as tm from dual',
'),',
'window as (',
'    select',
'         trunc(nw.tm - ((level-1)/24),''HH'') start_tm,',
'         trunc(nw.tm - ((level-2)/24),''HH'') end_tm,',
'         trunc(sysdate-((level-1)/24),''HH'') log_start_tm,',
'         trunc(sysdate-((level-2)/24),''HH'') log_end_tm',
'    from nw',
'    connect by level <= round( 24 * ( 1/24/60/60 * nvl(:P10030_TIMEFRAME,1) ) )',
')',
'select w.start_tm log_time,',
'       ( select count(*)',
'           from apex_activity_log l',
'          where l.flow_id = :app_id',
'            and l.time_stamp between w.log_start_tm and w.log_end_tm ) as value',
'from window w',
'order by 1'))
,p_max_row_count=>350
,p_ajax_items_to_submit=>'P10030_TIMEFRAME'
,p_series_type=>'bar'
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LOG_TIME'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_items_label_display_as=>'PERCENT'
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(25634099287675353631)
,p_chart_id=>wwv_flow_imp.id(25634084511550353628)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_type=>'datetime-short'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'on'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(25634096650141353630)
,p_chart_id=>wwv_flow_imp.id(25634084511550353628)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(25634085179144353628)
,p_name=>'Latest Activity'
,p_static_id=>'latest-activity'
,p_template=>4072358936313175081
,p_display_sequence=>50
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h240:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight:t-Report--inline'
,p_new_grid_row=>false
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select userid_lc       as username,',
'       max(time_stamp) as last_activity',
'  from apex_activity_log',
' where flow_id     = :app_id',
'   and time_stamp >= sysdate - ( 1/24/60/60 * :P10030_TIMEFRAME )',
'   and userid_lc  is not null',
' group by userid_lc',
' order by 2 desc'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P10030_TIMEFRAME'
,p_lazy_loading=>false
,p_query_row_template=>2538654340625403440
,p_query_num_rows=>20
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No activities found'
,p_query_num_rows_type=>'SHOW_ALL'
,p_query_row_count_max=>500
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25634797772222353812)
,p_query_column_id=>2
,p_column_alias=>'LAST_ACTIVITY'
,p_column_display_sequence=>2
,p_column_heading=>'Last Activity'
,p_column_format=>'SINCE'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25634781920048353803)
,p_query_column_id=>1
,p_column_alias=>'USERNAME'
,p_column_display_sequence=>1
,p_column_heading=>'Username'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25634084554173353628)
,p_plug_name=>'Most Active Pages'
,p_static_id=>'most-active-pages'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h320:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(25634084647409353628)
,p_region_id=>wwv_flow_imp.id(25634084554173353628)
,p_chart_type=>'bar'
,p_lazy_loading=>true
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'horizontal'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>false
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_legend_position=>'auto'
,p_overview_rendered=>'off'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(25634136257480353639)
,p_chart_id=>wwv_flow_imp.id(25634084647409353628)
,p_static_id=>'series'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select x.step_id||''. ''||(select page_name from apex_application_pages p where p.application_id = :app_id and page_id = x.step_id) label, ',
'        value',
'from ( select step_id,',
'              count(*) as value',
'         from apex_activity_log',
'        where flow_id = :app_id',
'          and time_stamp >= sysdate - ( 1/24/60/60 * :P10030_TIMEFRAME )',
'          and step_id is not null',
'        group by step_id',
'        order by 2 desc',
'     ) x'))
,p_max_row_count=>10
,p_ajax_items_to_submit=>'P10030_TIMEFRAME'
,p_series_type=>'bar'
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LABEL'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_items_label_display_as=>'PERCENT'
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(25634141752785353640)
,p_chart_id=>wwv_flow_imp.id(25634084647409353628)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(25634143799548353641)
,p_chart_id=>wwv_flow_imp.id(25634084647409353628)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(25634085094039353628)
,p_name=>'Recent Errors'
,p_static_id=>'recent-errors'
,p_template=>4072358936313175081
,p_display_sequence=>40
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h240:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight:t-Report--inline'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select sqlerrm    label,',
'       time_stamp value',
'  from apex_activity_log',
' where flow_id    = :app_id',
'   and time_stamp >= sysdate - ( 1/24/60/60 * :P10030_TIMEFRAME )',
'   and sqlerrm    is not null',
' order by 2 desc, 1'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P10030_TIMEFRAME'
,p_lazy_loading=>false
,p_query_row_template=>2538654340625403440
,p_query_num_rows=>20
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'SHOW_ALL'
,p_query_row_count_max=>500
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25634153280979353643)
,p_query_column_id=>1
,p_column_alias=>'LABEL'
,p_column_display_sequence=>1
,p_column_heading=>'Label'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25634158622852353645)
,p_query_column_id=>2
,p_column_alias=>'VALUE'
,p_column_display_sequence=>2
,p_column_heading=>'Value'
,p_column_format=>'SINCE'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25634084743063353628)
,p_plug_name=>'Top Users'
,p_static_id=>'top-users'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h320:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(25634084923184353628)
,p_region_id=>wwv_flow_imp.id(25634084743063353628)
,p_chart_type=>'bar'
,p_lazy_loading=>true
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'horizontal'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>false
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_legend_position=>'auto'
,p_overview_rendered=>'off'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(25634111433751353634)
,p_chart_id=>wwv_flow_imp.id(25634084923184353628)
,p_static_id=>'series'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select nvl( userid_lc, apex_lang.message(''APEX.FEATURE.TOP_USERS.USERNAME.NOT_IDENTIFIED'') ) as label,',
'       count(*) as value',
'from apex_activity_log',
'where flow_id = :app_id',
'and time_stamp >= sysdate - ( 1/24/60/60 * :P10030_TIMEFRAME )',
'group by nvl( userid_lc, apex_lang.message(''APEX.FEATURE.TOP_USERS.USERNAME.NOT_IDENTIFIED'') )',
'order by 2 desc'))
,p_max_row_count=>10
,p_ajax_items_to_submit=>'P10030_TIMEFRAME'
,p_series_type=>'bar'
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LABEL'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_items_label_display_as=>'PERCENT'
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(25634113774722353634)
,p_chart_id=>wwv_flow_imp.id(25634084923184353628)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(25634115595123353635)
,p_chart_id=>wwv_flow_imp.id(25634084923184353628)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25635119330426353928)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25634084378450353628)
,p_button_name=>'VIEW_ACTIVITY_BY_USER'
,p_static_id=>'view-activity-by-user'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2349107722467437027
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10031:&APP_SESSION.::&DEBUG.:RP,10031::'
,p_icon_css_classes=>'fa-angle-right'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25635155471845353935)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25634084743063353628)
,p_button_name=>'VIEW_ACTIVITY_BY_USER'
,p_static_id=>'view-activity-by-user-2'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2349107722467437027
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10031:&APP_SESSION.::&DEBUG.:RP,10031::'
,p_icon_css_classes=>'fa-angle-right'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25635121308543353928)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25634084554173353628)
,p_button_name=>'VIEW_ACTIVITY_DETAILS'
,p_static_id=>'view-activity-details'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2349107722467437027
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10034:&APP_SESSION.::&DEBUG.:RP,10034::'
,p_icon_css_classes=>'fa-angle-right'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25635156939284353935)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25634085094039353628)
,p_button_name=>'VIEW_RECENT_ERRORS'
,p_static_id=>'view-recent-errors'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2349107722467437027
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10032:&APP_SESSION.::&DEBUG.:RP,10032::'
,p_icon_css_classes=>'fa-angle-right'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25634085331259353628)
,p_name=>'P10030_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25634085236079353628)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25634085575655353628)
,p_name=>'Change Filters'
,p_static_id=>'change-filters'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10030_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25635188546768353942)
,p_event_id=>wwv_flow_imp.id(25634085575655353628)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(25634084378450353628)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25635196388606353943)
,p_event_id=>wwv_flow_imp.id(25634085575655353628)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-2'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(25634084743063353628)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25635197916894353943)
,p_event_id=>wwv_flow_imp.id(25634085575655353628)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-3'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(25634084554173353628)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25635199564988353944)
,p_event_id=>wwv_flow_imp.id(25634085575655353628)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-4'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(25634085094039353628)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25635215230822353946)
,p_event_id=>wwv_flow_imp.id(25634085575655353628)
,p_event_result=>'TRUE'
,p_action_sequence=>50
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-5'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(25634085179144353628)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_10031
begin
wwv_flow_imp_page.create_page(
 p_id=>10031
,p_name=>'Top Users'
,p_alias=>'TOP-USERS'
,p_page_mode=>'MODAL'
,p_step_title=>'Top Users'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.hour-graph { display: table; width: 100%; }',
'span.hour { display: table-cell; padding: 0; font-size: 11px; text-align: center; min-width: 32px; }',
'span.hour-label { opacity: 0.5; }',
'span.hour-value { display: block; }',
'span.hour { background-color: var(--ut-palette-success); color:  var(--ut-palette-success-contrast); }',
'span.hour.is-null { background-color: var(--ut-component-highlight-background-color); color: var(--ut-component-text-default-color); }',
'span.hour.is-over1k { background-color: var(--ut-palette-primary); color:  var(--ut-palette-primary-contrast); }'))
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(25633902757050353581)
,p_required_patch=>wwv_flow_imp.id(25633896672845353579)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Use this report and chart to see the users with the most page views for the specified timeframe.</p>',
'<p>Select the reporting timeframe (Default = 1 day) and choose between the report and chart icons at the top of the page.</p>',
'<p>For the interactive report, use the search field, or select the <strong>User</strong> column heading, to select a specific user. You can perform numerous functions by clicking the <strong>Actions</strong> button, such as columns displayed / hidden'
||', rows per page, filter, and so forth. Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25635624788834354020)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25635624704502354020)
,p_plug_name=>'Top Users'
,p_static_id=>'top-users'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2100526641005906379
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select the_user,',
'    ''<div class="hour-graph">''||',
'        ''<span class="hour''|| case when h00 = 0 then '' is-null'' when h00 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 0</span> <span class="hour-value">''|| ',
'        case when h00 > 999 then to_char((h00/1000),''99999999D0'') ||''k'' else to_char(h00) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h01 = 0 then '' is-null'' when h01 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 1</span> <span class="hour-value">''|| ',
'        case when h01 > 999 then to_char((h01/1000),''99999999D0'') ||''k'' else to_char(h01) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h02 = 0 then '' is-null'' when h02 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 2</span> <span class="hour-value">''|| ',
'        case when h02 > 999 then to_char((h02/1000),''99999999D0'') ||''k'' else to_char(h02) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h03 = 0 then '' is-null'' when h03 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 3</span> <span class="hour-value">''|| ',
'        case when h03 > 999 then to_char((h03/1000),''99999999D0'') ||''k'' else to_char(h03) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h04 = 0 then '' is-null'' when h04 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 4</span> <span class="hour-value">''|| ',
'        case when h04 > 999 then to_char((h04/1000),''99999999D0'') ||''k'' else to_char(h04) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h05 = 0 then '' is-null'' when h05 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 5</span> <span class="hour-value">''|| ',
'        case when h05 > 999 then to_char((h05/1000),''99999999D0'') ||''k'' else to_char(h05) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h06 = 0 then '' is-null'' when h06 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 6</span> <span class="hour-value">''|| ',
'        case when h06 > 999 then to_char((h06/1000),''99999999D0'') ||''k'' else to_char(h06) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h07 = 0 then '' is-null'' when h07 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 7</span> <span class="hour-value">''|| ',
'        case when h07 > 999 then to_char((h07/1000),''99999999D0'') ||''k'' else to_char(h07) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h08 = 0 then '' is-null'' when h08 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 8</span> <span class="hour-value">''|| ',
'        case when h08 > 999 then to_char((h08/1000),''99999999D0'') ||''k'' else to_char(h08) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h09 = 0 then '' is-null'' when h09 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 9</span> <span class="hour-value">''|| ',
'        case when h09 > 999 then to_char((h09/1000),''99999999D0'') ||''k'' else to_char(h09) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h10 = 0 then '' is-null'' when h10 > 999 then '' is-over1k'' end ||''"><span class="hour-label">10</span> <span class="hour-value">''|| ',
'        case when h10 > 999 then to_char((h10/1000),''99999999D0'') ||''k'' else to_char(h10) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h11 = 0 then '' is-null'' when h11 > 999 then '' is-over1k'' end ||''"><span class="hour-label">11</span> <span class="hour-value">''|| ',
'        case when h11 > 999 then to_char((h11/1000),''99999999D0'') ||''k'' else to_char(h11) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h12 = 0 then '' is-null'' when h12 > 999 then '' is-over1k'' end ||''"><span class="hour-label">12</span> <span class="hour-value">''|| ',
'        case when h12 > 999 then to_char((h12/1000),''99999999D0'') ||''k'' else to_char(h12) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h13 = 0 then '' is-null'' when h13 > 999 then '' is-over1k'' end ||''"><span class="hour-label">13</span> <span class="hour-value">''|| ',
'        case when h13 > 999 then to_char((h13/1000),''99999999D0'') ||''k'' else to_char(h13) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h14 = 0 then '' is-null'' when h14 > 999 then '' is-over1k'' end ||''"><span class="hour-label">14</span> <span class="hour-value">''|| ',
'        case when h14 > 999 then to_char((h14/1000),''99999999D0'') ||''k'' else to_char(h14) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h15 = 0 then '' is-null'' when h15 > 999 then '' is-over1k'' end ||''"><span class="hour-label">15</span> <span class="hour-value">''|| ',
'        case when h15 > 999 then to_char((h15/1000),''99999999D0'') ||''k'' else to_char(h15) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h16 = 0 then '' is-null'' when h16 > 999 then '' is-over1k'' end ||''"><span class="hour-label">16</span> <span class="hour-value">''|| ',
'        case when h16 > 999 then to_char((h16/1000),''99999999D0'') ||''k'' else to_char(h16) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h17 = 0 then '' is-null'' when h17 > 999 then '' is-over1k'' end ||''"><span class="hour-label">17</span> <span class="hour-value">''|| ',
'        case when h17 > 999 then to_char((h17/1000),''99999999D0'') ||''k'' else to_char(h17) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h18 = 0 then '' is-null'' when h18 > 999 then '' is-over1k'' end ||''"><span class="hour-label">18</span> <span class="hour-value">''|| ',
'        case when h18 > 999 then to_char((h18/1000),''99999999D0'') ||''k'' else to_char(h18) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h19 = 0 then '' is-null'' when h19 > 999 then '' is-over1k'' end ||''"><span class="hour-label">19</span> <span class="hour-value">''|| ',
'        case when h19 > 999 then to_char((h19/1000),''99999999D0'') ||''k'' else to_char(h19) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h20 = 0 then '' is-null'' when h20 > 999 then '' is-over1k'' end ||''"><span class="hour-label">20</span> <span class="hour-value">''|| ',
'        case when h20 > 999 then to_char((h20/1000),''99999999D0'') ||''k'' else to_char(h20) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h21 = 0 then '' is-null'' when h21 > 999 then '' is-over1k'' end ||''"><span class="hour-label">21</span> <span class="hour-value">''|| ',
'        case when h21 > 999 then to_char((h21/1000),''99999999D0'') ||''k'' else to_char(h21) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h22 = 0 then '' is-null'' when h22 > 999 then '' is-over1k'' end ||''"><span class="hour-label">22</span> <span class="hour-value">''|| ',
'        case when h22 > 999 then to_char((h22/1000),''99999999D0'') ||''k'' else to_char(h22) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h23 = 0 then '' is-null'' when h23 > 999 then '' is-over1k'' end ||''"><span class="hour-label">23</span> <span class="hour-value">''|| ',
'        case when h23 > 999 then to_char((h23/1000),''99999999D0'') ||''k'' else to_char(h23) end ||''</span></span>''||',
'        ''</div>'' hours,',
'        page_events,',
'    median_elapsed,',
'    rows_fetched,',
'    ir_searches,',
'    errors,',
'    most_recent',
'    from (  ',
'    select userid_lc                    as the_user,',
'        count(*)                        as page_events,',
'        median(elap)                    as median_elapsed,',
'        sum(num_rows)                   as rows_fetched,',
'        sum(decode(ir_search,null,0,1)) as ir_searches,',
'        sum(decode(sqlerrm,null,0,1))   as errors,',
'        max(time_stamp)                 as most_recent,',
'        sum(decode(to_char(time_stamp,''HH24''),0,1,0)) h00,',
'        sum(decode(to_char(time_stamp,''HH24''),1,1,0)) h01,',
'        sum(decode(to_char(time_stamp,''HH24''),2,1,0)) h02,',
'        sum(decode(to_char(time_stamp,''HH24''),3,1,0)) h03,',
'        sum(decode(to_char(time_stamp,''HH24''),4,1,0)) h04,',
'        sum(decode(to_char(time_stamp,''HH24''),5,1,0)) h05,',
'        sum(decode(to_char(time_stamp,''HH24''),6,1,0)) h06,',
'        sum(decode(to_char(time_stamp,''HH24''),7,1,0)) h07,',
'        sum(decode(to_char(time_stamp,''HH24''),8,1,0)) h08,',
'        sum(decode(to_char(time_stamp,''HH24''),9,1,0)) h09,',
'        sum(decode(to_char(time_stamp,''HH24''),10,1,0)) h10,',
'        sum(decode(to_char(time_stamp,''HH24''),11,1,0)) h11,',
'        sum(decode(to_char(time_stamp,''HH24''),12,1,0)) h12,',
'        sum(decode(to_char(time_stamp,''HH24''),13,1,0)) h13,',
'        sum(decode(to_char(time_stamp,''HH24''),14,1,0)) h14,',
'        sum(decode(to_char(time_stamp,''HH24''),15,1,0)) h15,',
'        sum(decode(to_char(time_stamp,''HH24''),16,1,0)) h16,',
'        sum(decode(to_char(time_stamp,''HH24''),17,1,0)) h17,',
'        sum(decode(to_char(time_stamp,''HH24''),18,1,0)) h18,',
'        sum(decode(to_char(time_stamp,''HH24''),19,1,0)) h19,',
'        sum(decode(to_char(time_stamp,''HH24''),20,1,0)) h20,',
'        sum(decode(to_char(time_stamp,''HH24''),21,1,0)) h21,',
'        sum(decode(to_char(time_stamp,''HH24''),22,1,0)) h22,',
'        sum(decode(to_char(time_stamp,''HH24''),23,1,0)) h23',
'    from apex_activity_log l',
'    where flow_id = :APP_ID',
'        and time_stamp >= sysdate - ( 1/24/60/60 * :P10031_TIMEFRAME )',
'        and userid is not null',
'    group by userid_lc) x'))
,p_plug_source_type=>'NATIVE_IR'
,p_ajax_items_to_submit=>'P10031_TIMEFRAME'
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P10031_VIEW_AS'
,p_plug_display_when_cond2=>'REPORT'
,p_prn_page_header=>'Top Users'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(25635626736481354021)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>157889018323015625
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635726125298354038)
,p_db_column_name=>'ERRORS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Errors'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635675121936354029)
,p_db_column_name=>'HOURS'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Activity by Hour'
,p_column_type=>'STRING'
,p_display_text_as=>'WITHOUT_MODIFICATION'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635714342479354036)
,p_db_column_name=>'IR_SEARCHES'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'IR Search'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635693248026354032)
,p_db_column_name=>'MEDIAN_ELAPSED'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Median Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D0000'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635730909996354039)
,p_db_column_name=>'MOST_RECENT'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Most_Recent'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635679501189354029)
,p_db_column_name=>'PAGE_EVENTS'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Page Events'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635701291560354034)
,p_db_column_name=>'ROWS_FETCHED'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Rows Fetched'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635669957758354028)
,p_db_column_name=>'THE_USER'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'User'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(25635877325969354073)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1581397'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'THE_USER:HOURS:PAGE_EVENTS'
,p_sort_column_1=>'PAGE_EVENTS'
,p_sort_direction_1=>'DESC'
,p_sort_column_2=>'MOST_RECENT'
,p_sort_direction_2=>'DESC'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25635625015604354020)
,p_plug_name=>'Top Users Chart'
,p_static_id=>'top-users-chart'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P10031_VIEW_AS'
,p_plug_display_when_cond2=>'CHART'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(25635625092049354020)
,p_region_id=>wwv_flow_imp.id(25635625015604354020)
,p_chart_type=>'donut'
,p_height=>'600'
,p_lazy_loading=>true
,p_animation_on_display=>'none'
,p_animation_on_data_change=>'auto'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_value_format_type=>'decimal'
,p_value_decimal_places=>0
,p_value_format_scaling=>'auto'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_legend_position=>'auto'
,p_overview_rendered=>'off'
,p_pie_other_threshold=>.02
,p_pie_selection_effect=>'highlight'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function( options ){ ',
'',
'    this.pieSliceLabel = function(dataContext) {',
'        var series_name,',
'            percent = Math.round(dataContext.value/dataContext.totalValue*100);',
'        ',
'        if ( dataContext.seriesData ) {',
'            series_name = dataContext.seriesData.name;',
'        } else {',
'            series_name = ''Other'';',
'        }',
'        return series_name + " " + percent + "% ( " + dataContext.value + " )";',
'    }',
'    ',
'    // Set chart initialization options ',
'    options.dataLabel = pieSliceLabel; ',
'    return options; ',
'}'))
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(25635927436830354086)
,p_chart_id=>wwv_flow_imp.id(25635625092049354020)
,p_static_id=>'series'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select userid_lc as userid,',
'       count(*) as page_views',
'  from apex_activity_log',
' where flow_id     = :app_id',
'   and time_stamp >= sysdate - ( 1/24/60/60 * :P10031_TIMEFRAME )',
'   and userid     is not null',
' group by userid_lc',
' order by 2'))
,p_ajax_items_to_submit=>'P10031_TIMEFRAME'
,p_series_type=>'donut'
,p_items_value_column_name=>'PAGE_VIEWS'
,p_items_label_column_name=>'USERID'
,p_items_label_rendered=>true
,p_items_label_position=>'outsideSlice'
,p_items_label_display_as=>'LABEL'
,p_threshold_display=>'onIndicator'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25635897076464354079)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25635624704502354020)
,p_button_name=>'RESET_REPORT'
,p_static_id=>'reset-report'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'t-Button--iconLeft'
,p_button_template_id=>2082829544945815391
,p_button_image_alt=>'Reset'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:&APP_PAGE_ID.:&APP_SESSION.::&DEBUG.:&APP_PAGE_ID.,RR::'
,p_icon_css_classes=>'fa-undo-alt'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25635625613238354020)
,p_name=>'P10031_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25635624788834354020)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>2318601014859922299
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25635625180792354020)
,p_name=>'P10031_VIEW_AS'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(25635624788834354020)
,p_prompt=>'View As'
,p_source=>'REPORT'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_named_lov=>'VIEW_AS_REPORT_CHART'
,p_field_template=>2040785906935475274
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--radioButtonGroup'
,p_lov_display_extra=>'NO'
,p_escape_on_http_output=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'execute_validations', 'Y',
  'number_of_columns', '2',
  'page_action_on_selection', 'SUBMIT')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25635624887548354020)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10031_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25635904259667354081)
,p_event_id=>wwv_flow_imp.id(25635624887548354020)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(25635624704502354020)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25635980201313354100)
,p_event_id=>wwv_flow_imp.id(25635624887548354020)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-2'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(25635624704502354020)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_10032
begin
wwv_flow_imp_page.create_page(
 p_id=>10032
,p_name=>'Application Error Log'
,p_alias=>'APPLICATION-ERROR-LOG'
,p_page_mode=>'MODAL'
,p_step_title=>'Application Error Log'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(25633902757050353581)
,p_required_patch=>wwv_flow_imp.id(25633896672845353579)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of all unexpected errors logged by this application.</p>',
'<p>Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features. Click the <strong>Reset</strong> button to reset the interactive report back t'
||'o the default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25635589166829354014)
,p_plug_name=>'Application Error Log'
,p_static_id=>'application-error-log'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2100526641005906379
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select step_id,',
'       userid,',
'       time_stamp err_time,',
'       sqlerrm,',
'       sqlerrm_component_type,',
'       sqlerrm_component_name',
'  from apex_activity_log',
' where flow_id = :app_id',
'   and sqlerrm is not null'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_page_header=>'Application Error Log'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(25635591778226354015)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>157854060068015619
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635601388256354016)
,p_db_column_name=>'ERR_TIME'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Err Time'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635602842968354016)
,p_db_column_name=>'SQLERRM'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Error'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635606882077354017)
,p_db_column_name=>'SQLERRM_COMPONENT_NAME'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Component Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635605068689354017)
,p_db_column_name=>'SQLERRM_COMPONENT_TYPE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Context'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635597868060354016)
,p_db_column_name=>'STEP_ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Page'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635599414252354016)
,p_db_column_name=>'USERID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'User'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(25635620722894354020)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1578832'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'STEP_ID:USERID:ERR_TIME:SQLERRM:SQLERRM_COMPONENT_TYPE:SQLERRM_COMPONENT_NAME'
,p_sort_column_1=>'ERROR_TIME'
,p_sort_direction_1=>'DESC'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25635623970628354020)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25635589166829354014)
,p_button_name=>'RESET_REPORT'
,p_static_id=>'reset-report'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'t-Button--iconLeft'
,p_button_template_id=>2082829544945815391
,p_button_image_alt=>'Reset'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:&APP_PAGE_ID.:&APP_SESSION.::&DEBUG.:&APP_PAGE_ID.,RR::'
,p_icon_css_classes=>'fa-undo-alt'
);
end;
/
prompt --application/pages/page_10033
begin
wwv_flow_imp_page.create_page(
 p_id=>10033
,p_name=>'Page Performance'
,p_alias=>'PAGE-PERFORMANCE'
,p_page_mode=>'MODAL'
,p_step_title=>'Page Performance'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(25633902757050353581)
,p_required_patch=>wwv_flow_imp.id(25633896672845353579)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of the page performance and popularity. The report is ordered by <strong>Weighted Performance</strong> which is calculated by multiplying the Median Elapsed time and number of Page Views.</p>',
'<p>Select the reporting timeframe (Default = 1 day) at the top of the page as necessary.<br>',
'Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features. Click the <strong>Reset</strong> button to reset the interactive report back to t'
||'he default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25635428950074353989)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25635428825423353989)
,p_plug_name=>'Page Performance'
,p_static_id=>'page-performance'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2100526641005906379
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select step_id page,',
'    (   select page_name',
'        from apex_application_pages p',
'        where p.page_id = l.step_id',
'            and p.application_id = :app_id ) page_name,',
'    median(elap)                   median_elapsed,',
'    count(*) * median(elap)        weighted_performance,',
'    sum(decode(sqlerrm,null,0,1))  errors,',
'    count(distinct userid)         distinct_users,',
'    count(distinct session_id)     application_sessions,',
'    count(*)                       page_views,',
'    max(elap)                      max_elapsed,',
'    sum(nvl(num_rows,0))           total_rows,',
'    sum(decode(page_mode,''P'',1,0)) partial_page_views,',
'    sum(decode(page_mode,''D'',1,0)) full_page_views,',
'    min(elap)                      min_elapsed,',
'    avg(elap)                      avg_elapsed',
'from apex_activity_log l',
'where flow_id = :app_id',
'    and time_stamp >= sysdate - ( 1/24/60/60 * :P10033_TIMEFRAME )',
'    and userid is not null',
'group by step_id'))
,p_plug_source_type=>'NATIVE_IR'
,p_ajax_items_to_submit=>'P10033_TIMEFRAME'
,p_prn_page_header=>'Page Performance'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(25635445974995353991)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>157708256837015595
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635492786802353999)
,p_db_column_name=>'APPLICATION_SESSIONS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Application Sessions'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635533672928354005)
,p_db_column_name=>'AVG_ELAPSED'
,p_display_order=>14
,p_column_identifier=>'N'
,p_column_label=>'Avg Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635473494635353996)
,p_db_column_name=>'DISTINCT_USERS'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Distinct Users'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635470476460353995)
,p_db_column_name=>'ERRORS'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Errors'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635520459592354003)
,p_db_column_name=>'FULL_PAGE_VIEWS'
,p_display_order=>12
,p_column_identifier=>'L'
,p_column_label=>'Full Page Views'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635499827053354000)
,p_db_column_name=>'MAX_ELAPSED'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Max Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635466479839353995)
,p_db_column_name=>'MEDIAN_ELAPSED'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Median Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635530172667354005)
,p_db_column_name=>'MIN_ELAPSED'
,p_display_order=>13
,p_column_identifier=>'M'
,p_column_label=>'Min Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635460576990353993)
,p_db_column_name=>'PAGE'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Page'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635462750835353994)
,p_db_column_name=>'PAGE_NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Page Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635497499068354000)
,p_db_column_name=>'PAGE_VIEWS'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Page Views'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635518791419354003)
,p_db_column_name=>'PARTIAL_PAGE_VIEWS'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Partial Page Views'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635501714599354000)
,p_db_column_name=>'TOTAL_ROWS'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Total Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635468138270353995)
,p_db_column_name=>'WEIGHTED_PERFORMANCE'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Weighted Performance'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D99'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(25635573806250354012)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1578362'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PAGE:PAGE_NAME:MEDIAN_ELAPSED:WEIGHTED_PERFORMANCE:ERRORS:DISTINCT_USERS:APPLICATION_SESSIONS:PAGE_VIEWS'
,p_sort_column_1=>'WEIGHTED_PERFORMANCE'
,p_sort_direction_1=>'DESC'
,p_sort_column_2=>'PAGE_VIEWS'
,p_sort_direction_2=>'DESC'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25635577730738354013)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25635428825423353989)
,p_button_name=>'RESET_REPORT'
,p_static_id=>'reset-report'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'t-Button--iconLeft'
,p_button_template_id=>2082829544945815391
,p_button_image_alt=>'Reset'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:&APP_PAGE_ID.:&APP_SESSION.::&DEBUG.:&APP_PAGE_ID.,RR::'
,p_icon_css_classes=>'fa-undo-alt'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25635428785000353989)
,p_name=>'P10033_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25635428950074353989)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>2318601014859922299
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25635429142233353989)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10033_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25635587174726354014)
,p_event_id=>wwv_flow_imp.id(25635429142233353989)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(25635428825423353989)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_10034
begin
wwv_flow_imp_page.create_page(
 p_id=>10034
,p_name=>'Page Views'
,p_alias=>'PAGE-VIEWS'
,p_page_mode=>'MODAL'
,p_step_title=>'Page Views'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(25633902757050353581)
,p_required_patch=>wwv_flow_imp.id(25633896672845353579)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of the most recent page views.</p>',
'<p>Select the reporting timeframe (Default = 1 day) at the top of the page as necessary.<br>',
'Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features. Click the <strong>Reset</strong> button to reset the interactive report back to t'
||'he default settings.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25635217429463353947)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25635217415615353947)
,p_plug_name=>'Page Views'
,p_static_id=>'page-views'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2100526641005906379
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ',
'    step_id||''. ''||(select page_name',
'                    from apex_application_pages p',
'                    where p.page_id = l.step_id',
'                        and p.application_id = :APP_ID) page_name,',
'    userid_lc     user_id,',
'    time_stamp    timestamp,',
'    elap          elapsed,',
'    step_id       page,',
'    decode(page_mode,''P'',''Partial'',''D'',''Full'',page_mode) page_mode,',
'    component_name,',
'    num_rows,',
'    ir_search,',
'    sqlerrm  error',
'from apex_activity_log l',
'where flow_id = :app_id',
'    and time_stamp >= sysdate - ( 1/24/60/60 * :P10034_TIMEFRAME )',
'    and userid is not null',
'    and step_id is not null',
'order by time_stamp desc'))
,p_plug_source_type=>'NATIVE_IR'
,p_ajax_items_to_submit=>'P10034_TIMEFRAME'
,p_prn_page_header=>'Page Views'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(25635219987602353947)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>157482269444015551
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635260163658353956)
,p_db_column_name=>'COMPONENT_NAME'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Component Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635253577424353954)
,p_db_column_name=>'ELAPSED'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D0000'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635289245497353962)
,p_db_column_name=>'ERROR'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Error'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635263096966353957)
,p_db_column_name=>'IR_SEARCH'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'IR Search'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635261740184353956)
,p_db_column_name=>'NUM_ROWS'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Num Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635256028891353955)
,p_db_column_name=>'PAGE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Page'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635258150363353956)
,p_db_column_name=>'PAGE_MODE'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Mode'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635243120391353953)
,p_db_column_name=>'PAGE_NAME'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Page Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635249432893353954)
,p_db_column_name=>'TIMESTAMP'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Timestamp'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635245099738353953)
,p_db_column_name=>'USER_ID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'User'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(25635390423635353982)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1576529'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PAGE_NAME:USER_ID:TIMESTAMP:ELAPSED:PAGE_MODE'
,p_sort_column_1=>'TIMESTAMP'
,p_sort_direction_1=>'DESC'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25635413980255353986)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25635217415615353947)
,p_button_name=>'RESET_REPORT'
,p_static_id=>'reset-report'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'t-Button--iconLeft'
,p_button_template_id=>2082829544945815391
,p_button_image_alt=>'Reset'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:&APP_PAGE_ID.:&APP_SESSION.::&DEBUG.:&APP_PAGE_ID.,RR::'
,p_icon_css_classes=>'fa-undo-alt'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25635217303739353947)
,p_name=>'P10034_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25635217429463353947)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>2318601014859922299
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25635217602135353947)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10034_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25635426877953353989)
,p_event_id=>wwv_flow_imp.id(25635217602135353947)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(25635217415615353947)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_10035
begin
wwv_flow_imp_page.create_page(
 p_id=>10035
,p_name=>'Automations Log'
,p_alias=>'AUTOMATIONS-LOG'
,p_page_mode=>'MODAL'
,p_step_title=>'Automations Log'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(25633902757050353581)
,p_required_patch=>wwv_flow_imp.id(25633896672845353579)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of the automations log.</p>',
'<p>Review logged information about previous automation executions. The log contains start and end timestamps as well as details about processed rows (successful and with errors). Drill down into Messages to see individual messages for processed rows.'
||'</p>',
''))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25635981240261354101)
,p_plug_name=>'Automations Log'
,p_static_id=>'automations-log'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2100526641005906379
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select l.id,',
'       l.start_timestamp,',
'       a.name automation_name,',
'       l.status,',
'       l.successful_row_count,',
'       l.error_row_count,',
'       (select count(1) from apex_automation_msg_log m where m.automation_log_id = l.id) msg_count,',
'       l.is_job,',
'       l.end_timestamp',
'  from apex_appl_automations a, apex_automation_log l',
' where a.automation_id = l.automation_id',
' and l.application_id = :APP_ID'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_page_header=>'Automations Log'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(25635982441185354101)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>158244723027015705
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635988824869354103)
,p_db_column_name=>'AUTOMATION_NAME'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Automation'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635997729649354105)
,p_db_column_name=>'END_TIMESTAMP'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Ended'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635993674733354104)
,p_db_column_name=>'ERROR_ROW_COUNT'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Error Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635986015095354102)
,p_db_column_name=>'ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635996199553354105)
,p_db_column_name=>'IS_JOB'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Scheduled'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635994756679354104)
,p_db_column_name=>'MSG_COUNT'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Message'
,p_column_link=>'f?p=&APP_ID.:10036:&APP_SESSION.::&DEBUG.:RP,10036:P10036_LOG_ID:#ID#'
,p_column_linktext=>'#MSG_COUNT#'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635987234065354102)
,p_db_column_name=>'START_TIMESTAMP'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Started'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635990100361354103)
,p_db_column_name=>'STATUS'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25635992468494354104)
,p_db_column_name=>'SUCCESSFUL_ROW_COUNT'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Successful Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(25636024436051354109)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1582869'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'START_TIMESTAMP:AUTOMATION_NAME:STATUS:SUCCESSFUL_ROW_COUNT:ERROR_ROW_COUNT:MSG_COUNT'
,p_sort_column_1=>'START_TIMESTAMP'
,p_sort_direction_1=>'DESC'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636031118050354110)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25635981240261354101)
,p_button_name=>'RESET_REPORT'
,p_static_id=>'reset-report'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'t-Button--iconLeft'
,p_button_template_id=>2082829544945815391
,p_button_image_alt=>'Reset'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:&APP_PAGE_ID.:&APP_SESSION.::&DEBUG.:&APP_PAGE_ID.,RR::'
,p_icon_css_classes=>'fa-undo-alt'
);
end;
/
prompt --application/pages/page_10036
begin
wwv_flow_imp_page.create_page(
 p_id=>10036
,p_name=>'Log Messages'
,p_alias=>'LOG-MESSAGES'
,p_page_mode=>'MODAL'
,p_step_title=>'Log Messages'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(25633902757050353581)
,p_required_patch=>wwv_flow_imp.id(25633896672845353579)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636047653233354112)
,p_plug_name=>'Automation Execution'
,p_static_id=>'automation-execution'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(25636066805500354115)
,p_name=>'Messages'
,p_static_id=>'messages'
,p_template=>2100526641005906379
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight:t-Report--inline'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select message_timestamp,',
'       message,',
'       message_type,',
'       pk_value',
'  from apex_automation_msg_log',
' where automation_log_id = :P10036_LOG_ID'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2538654340625403440
,p_query_num_rows=>50
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'no data found'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_query_row_count_max=>50
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25636089471163354120)
,p_query_column_id=>2
,p_column_alias=>'MESSAGE'
,p_column_display_sequence=>2
,p_column_heading=>'Message'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25636072406989354116)
,p_query_column_id=>1
,p_column_alias=>'MESSAGE_TIMESTAMP'
,p_column_display_sequence=>1
,p_column_heading=>'Timestamp'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_default_sort_dir=>'desc'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25636091784390354121)
,p_query_column_id=>3
,p_column_alias=>'MESSAGE_TYPE'
,p_column_display_sequence=>3
,p_column_heading=>'Message Type'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25636093764169354121)
,p_query_column_id=>4
,p_column_alias=>'PK_VALUE'
,p_column_display_sequence=>4
,p_column_heading=>'Primary Key Value'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636052953129354113)
,p_name=>'P10036_AUTOMATION_NAME'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(25636047653233354112)
,p_prompt=>'Automation'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1609121967514267634
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636050879249354113)
,p_name=>'P10036_LOG_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25636047653233354112)
,p_use_cache_before_default=>'NO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636054768485354114)
,p_name=>'P10036_START_TIMESTAMP'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(25636047653233354112)
,p_prompt=>'Started'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1609121967514267634
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636057114252354114)
,p_name=>'P10036_STATUS'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(25636047653233354112)
,p_prompt=>'Status'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1609121967514267634
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25636060699659354114)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Log Detail'
,p_static_id=>'get-log-detail'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select automation_name,',
'       start_timestamp,',
'       status',
'  into :P10036_AUTOMATION_NAME,',
'       :P10036_START_TIMESTAMP,',
'       :P10036_STATUS',
'  from apex_automation_log',
' where id = :P10036_LOG_ID;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>158322981501015718
);
end;
/
prompt --application/pages/page_10040
begin
wwv_flow_imp_page.create_page(
 p_id=>10040
,p_name=>'Configure Access Control'
,p_alias=>'CONFIGURE-ACCESS-CONTROL'
,p_page_mode=>'MODAL'
,p_step_title=>'Configure Access Control'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(25633902757050353581)
,p_required_patch=>wwv_flow_imp.id(25633896565646353579)
,p_dialog_resizable=>'Y'
,p_protection_level=>'U'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Select the appropriate choice for any authenticated users.<br> ',
'Selecting <strong>No</strong> makes the application more secure as only specified users can access the application. ',
'However, if your application has a large user community then maintaining users may be onerous, and you may prefer to choose <strong>Yes</strong> and only enter application Administrators, and possibly Contributors.<br>',
'If you select <strong>Yes</strong> then you must also select how users not included in the users list are treated.</p>',
'<p>Select between requiring email addresses and any alphanumeric value for Usernames.<br>',
'Generally, you should set this setting to <strong>E-mail Address</strong> if your application uses (or will be configured to use) a centralized authentication scheme such as Oracle Access Manager, or SSO.</p>',
'<p><em><strong>Note:</strong> This application supports the following 3 access levels: Reader, Contributor, and Administrator.',
'<ul>',
'  <li><strong>Readers</strong> have read-only access to all information and can also view reports.</li>',
'  <li><strong>Contributors</strong> can create, edit and delete information and view reports.</li>',
'  <li><strong>Administrators</strong>, in addition to Contributors capability, can also perform configuration of the application by accessing the Administration section of the application.</li>',
'</ul>',
'</em></p>'))
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636103678956354123)
,p_plug_name=>'Access Control Configuration'
,p_static_id=>'access-control-configuration'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636103808427354123)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636111611890354125)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25636103808427354123)
,p_button_name=>'APPLY_CHANGES'
,p_static_id=>'apply-changes'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CREATE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636112226754354126)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25636103808427354123)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(25636119247043354128)
,p_branch_name=>'Branch to Admin Page'
,p_branch_action=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636119936793354128)
,p_name=>'P10040_ALLOW_OTHER_USERS'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(25636103678956354123)
,p_prompt=>'Any authenticated user may access this application'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if apex_app_setting.get_value( p_name => ''ACCESS_CONTROL_SCOPE'' ) = ''ACL_ONLY'' then',
'    return ''N'';',
'else',
'    return ''Y'';',
'end if;'))
,p_source_type=>'FUNCTION_BODY'
,p_source_language=>'PLSQL'
,p_display_as=>'NATIVE_YES_NO'
,p_grid_label_column_span=>3
,p_field_template=>2318601014859922299
,p_item_template_options=>'#DEFAULT#'
,p_inline_help_text=>'Choose <strong>No</strong> if all users are defined in the access control list. Choose <strong>Yes</strong> if authenticated users not in the access control list may also use this application.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25636112397134354126)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(25636112226754354126)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25636116760333354127)
,p_event_id=>wwv_flow_imp.id(25636112397134354126)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25636121307025354128)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Access Control'
,p_static_id=>'set-access-control'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    if :P10040_ALLOW_OTHER_USERS = ''Y'' then',
'        apex_app_setting.set_value (',
'            p_name  => ''ACCESS_CONTROL_SCOPE'',',
'            p_value => ''ALL_USERS'');',
'    else',
'        apex_app_setting.set_value (',
'            p_name  => ''ACCESS_CONTROL_SCOPE'',',
'            p_value => ''ACL_ONLY'');',
'    end if;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Access Control settings saved.'
,p_internal_uid=>158383588867015732
);
end;
/
prompt --application/pages/page_10041
begin
wwv_flow_imp_page.create_page(
 p_id=>10041
,p_name=>'Manage User Access'
,p_alias=>'MANAGE-USER-ACCESS'
,p_page_mode=>'MODAL'
,p_step_title=>'Manage User Access'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(25633902757050353581)
,p_required_patch=>wwv_flow_imp.id(25633896565646353579)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page shows a report of the application users and the access level granted.</p>',
'<p>Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features.<br>',
'Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>',
'<p>Click the edit icon (yellow pencil) to edit the user details and access level, or to delete the user.</p>',
'<p>Click <strong>Add User</strong>, at the top of the report, to add a new user and their access level.</p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636123637341354129)
,p_plug_name=>'Manage User Access'
,p_static_id=>'manage-user-access'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2100526641005906379
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select id,',
'   user_name_lc USERNAME,',
'   role_names ACCESS_ROLE',
'from APEX_APPL_ACL_USERS',
'where APPLICATION_ID = :APP_ID'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_page_header=>'Manage User Access'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(25636125189471354130)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:10042:&APP_SESSION.::&DEBUG.:RP:P10042_ID:\#ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>158387471313015734
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25636133618479354131)
,p_db_column_name=>'ACCESS_ROLE'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Roles'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25636128704894354131)
,p_db_column_name=>'ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25636130235475354131)
,p_db_column_name=>'USERNAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Username'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(25636157893519354136)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1584204'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'USERNAME:ACCESS_ROLE'
,p_sort_column_2=>'USERNAME'
,p_sort_direction_2=>'ASC'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636161876050354137)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(25636123637341354129)
,p_button_name=>'ADD_MULTIPLE_USERS'
,p_static_id=>'add-multiple-users'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Add Multiple Users'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:10043:&APP_SESSION.::&DEBUG.:10043::'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636163268525354137)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(25636123637341354129)
,p_button_name=>'ADD_USER'
,p_static_id=>'add-user'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Add User'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:10042:&APP_SESSION.::&DEBUG.:10042::'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636160873964354136)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25636123637341354129)
,p_button_name=>'RESET_REPORT'
,p_static_id=>'reset-report'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'t-Button--iconLeft:t-Button--gapRight'
,p_button_template_id=>2082829544945815391
,p_button_image_alt=>'Reset'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:&APP_PAGE_ID.:&APP_SESSION.::&DEBUG.:&APP_PAGE_ID.,RR::'
,p_icon_css_classes=>'fa-undo-alt'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25636123885565354129)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(25636123637341354129)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25636165371311354137)
,p_event_id=>wwv_flow_imp.id(25636123885565354129)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(25636123637341354129)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_10042
begin
wwv_flow_imp_page.create_page(
 p_id=>10042
,p_name=>'Manage User Access'
,p_alias=>'MANAGE-USER-ACCESS1'
,p_page_mode=>'MODAL'
,p_step_title=>'Manage User Access'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(25633902757050353581)
,p_required_patch=>wwv_flow_imp.id(25633896565646353579)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Use this form to enter users, their email address and set their access level. ',
'The settings defined under <em>Configure Access Control</em> will determine whether the username must be their email address or can be any alphanumeric entry.</p>',
'<p>This application supports the following 3 access levels: Reader, Contributor, and Administrator.</p>',
'<ul>',
'  <li><strong>Readers</strong> have read-only access to all information and can also view reports.</li>',
'  <li><strong>Contributors</strong> can create, edit and delete information and view reports.</li>',
'  <li><strong>Administrators</strong>, in addition to Contributors capability, can also perform configuration of the application by accessing the Administration section of the application.</li>',
'</ul>',
'<p>When editing an existing user you can lock their account which will prevent them from accessing the application.</p>',
'<p><em><strong>Note:</strong>   If using Oracle APEX accounts then users entered here must also be defined as end users by a Workspace Administrator, who can also set their password.</em></p>'))
,p_page_component_map=>'02'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636168782382354138)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636168621904354138)
,p_plug_name=>'Form on Manage User Access'
,p_static_id=>'form-on-manage-user-access'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'APEX_APPL_ACL_USERS'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636173680051354139)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25636168782382354138)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636183231142354140)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(25636168782382354138)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_button_action=>'SUBMIT'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Add User'
,p_button_position=>'NEXT'
,p_button_condition=>'P10042_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636178698121354139)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25636168782382354138)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Delete'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P10042_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636180728275354140)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(25636168782382354138)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P10042_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636225579660354145)
,p_name=>'P10042_APPLICATION_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(25636168621904354138)
,p_item_source_plug_id=>wwv_flow_imp.id(25636168621904354138)
,p_item_default=>'&APP_ID.'
,p_source=>'APPLICATION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636222952604354145)
,p_name=>'P10042_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25636168621904354138)
,p_item_source_plug_id=>wwv_flow_imp.id(25636168621904354138)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636227199770354146)
,p_name=>'P10042_ROLE_IDS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(25636168621904354138)
,p_item_source_plug_id=>wwv_flow_imp.id(25636168621904354138)
,p_prompt=>'Roles'
,p_source=>'ROLE_IDS'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'ACCESS_ROLES'
,p_field_template=>1609122147107268652
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>When Access Control is enabled, Administrators have the ability to restrict access to certain application features for authenticated users. This application supports the following 3 roles: Reader, Contributor, and Administrator.<p>',
'<ul>',
'  <li><strong>Readers</strong> have read-only access to all information and can also view reports.</li>',
'  <li><strong>Contributors</strong> can create,edit and delete information and view reports.</li>',
'  <li><strong>Administrators</strong>,in addition to Contributors capability,can also perform configuration of the application.</li>',
'</ul>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636226347219354146)
,p_name=>'P10042_USER_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(25636168621904354138)
,p_item_source_plug_id=>wwv_flow_imp.id(25636168621904354138)
,p_prompt=>'Username'
,p_source=>'USER_NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>255
,p_read_only_when=>'P10042_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1609122147107268652
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(25636293869287354156)
,p_validation_name=>'Cannot remove yourself from administrator'
,p_static_id=>'cannot-remove-yourself-from-administrator'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if :P10042_USER_NAME = :APP_USER and',
'    apex_acl.is_role_removed_from_user (',
'        p_application_id => :APP_ID,',
'        p_user_name      => :APP_USER,',
'        p_role_static_id => ''ADMINISTRATOR'',',
'        p_role_ids       => apex_string.split_numbers(',
'                                p_str => case when :REQUEST = ''DELETE'' then',
'                                             null',
'                                         else',
'                                             :P10042_ROLE_IDS',
'                                         end,',
'                                p_sep => '':'') ) then',
'    return false;',
'else',
'    return true;',
'end if;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'You cannot remove administrator role from yourself.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25636173731307354139)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(25636173680051354139)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25636176406836354139)
,p_event_id=>wwv_flow_imp.id(25636173731307354139)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25636315685495354161)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>158577967337015765
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25636295363310354156)
,p_process_sequence=>10
,p_process_point=>'AFTER_HEADER'
,p_region_id=>wwv_flow_imp.id(25636168621904354138)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Manage User Access'
,p_static_id=>'initialize-form-manage-user-access'
,p_internal_uid=>158557645152015760
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25636314108907354161)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(25636168621904354138)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Manage User Access'
,p_static_id=>'process-form-manage-user-access'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'N',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'N',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>158576390749015765
);
end;
/
prompt --application/pages/page_10043
begin
wwv_flow_imp_page.create_page(
 p_id=>10043
,p_name=>'Add Multiple Users - Step 1'
,p_alias=>'ADD-MULTIPLE-USERS-STEP-1'
,p_page_mode=>'MODAL'
,p_step_title=>'Add Multiple Users'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(25633902757050353581)
,p_required_patch=>wwv_flow_imp.id(25633896565646353579)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_deep_linking=>'N'
,p_page_component_map=>'16'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636316886200354161)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636316989380354161)
,p_plug_name=>'Wizard Container'
,p_static_id=>'wizard-container'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636338054584354166)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25636316886200354161)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636317085987354161)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25636316886200354161)
,p_button_name=>'NEXT'
,p_static_id=>'next'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconRight'
,p_button_template_id=>2082829544945815391
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Next'
,p_button_position=>'NEXT'
,p_icon_css_classes=>'fa-chevron-right'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(25636340844686354166)
,p_branch_action=>'f?p=&APP_ID.:10044:&APP_SESSION.::&DEBUG.:RP,10044::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(25636317085987354161)
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636343203419354167)
,p_name=>'P10043_PRELIM_USERS'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(25636316989380354161)
,p_prompt=>'Usernames'
,p_placeholder=>'Enter usernames here'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>80
,p_cMaxlength=>4000
,p_cHeight=>5
,p_field_template=>1609122147107268652
,p_item_template_options=>'#DEFAULT#'
,p_protection_level=>'I'
,p_inline_help_text=>'Enter usernames separated by commas, semicolons, or whitespace. Existing or duplicate usernames will automatically be ignored.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636341852628354167)
,p_name=>'P10043_ROLE'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(25636316989380354161)
,p_prompt=>'Roles'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'ACCESS_ROLES'
,p_field_template=>1609122147107268652
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '3')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636359293556354170)
,p_name=>'P10043_USERNAME_FORMAT'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(25636316989380354161)
,p_prompt=>'Username Format'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'EMAIL_USERNAME_FORMAT'
,p_field_template=>1609122147107268652
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25636338189188354166)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(25636338054584354166)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25636339722687354166)
,p_event_id=>wwv_flow_imp.id(25636338189188354166)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25636385833673354175)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Create Collections'
,p_static_id=>'create-collections'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_line      varchar2(32767);',
'    l_emails    apex_t_varchar2;',
'    l_username  varchar2(4000);',
'    l_at        number;',
'    l_dot       number;',
'    l_valid     boolean := true;',
'    l_domain    varchar2(4000);',
'begin',
'    -- create collections',
'    apex_collection.create_or_truncate_collection(''ACL_BULK_USER_INVALID'');',
'    apex_collection.create_or_truncate_collection(''ACL_BULK_USER_VALID'');',
'',
'    -- replace delimiting characters with commas',
'    l_line := :P10043_PRELIM_USERS;',
'    l_line := replace(l_line, chr(10), '' '');',
'    l_line := replace(l_line, chr(13), '' '');',
'    l_line := replace(l_line, chr(9),  '' '');',
'    l_line := replace(l_line, ''<'', '' '');',
'    l_line := replace(l_line, ''>'', '' '');',
'    l_line := replace(l_line, '';'', '' '');',
'    l_line := replace(l_line, '':'', '' '');',
'    l_line := replace(l_line, ''('', '' '');',
'    l_line := replace(l_line, '')'', '' '');',
'    l_line := replace(l_line, '' '', '','');',
'',
'    -- get one comma separated line of emails',
'    for j in 1 .. 1000 loop',
'        if instr(l_line, '',,'') > 0 then',
'            l_line := replace(l_line, '',,'', '','');',
'        else',
'            exit;',
'        end if;',
'    end loop;',
'',
'    -- get an array of emails',
'    l_emails := apex_string.split(l_line, '','');',
'',
'    -- add emails to a collection',
'    l_username := null;',
'    l_domain   := null;',
'    l_at       := 0;',
'    l_dot      := 0;',
'    for j in 1..l_emails.count loop',
'        l_valid    := true;',
'        l_username := upper(trim(l_emails(j)));',
'        l_username := trim(both ''.'' from l_username);',
'        l_username := replace(l_username, '' '', null);',
'        l_username := replace(l_username, chr(10), null);',
'        l_username := replace(l_username, chr(9), null);',
'        l_username := replace(l_username, chr(13), null);',
'        l_username := replace(l_username, chr(49824), null);',
'',
'        if l_username is not null then',
'            if nvl(:P10043_USERNAME_FORMAT,''x'') = ''EMAIL'' then',
'              -- Validate',
'              l_at     := instr(nvl(l_username, ''x''), ''@'');',
'              l_domain := substr(l_username, l_at+1);',
'              l_dot    := instr(l_domain, ''.'');',
'              if l_at < 2 then',
'                  -- invalid email',
'                  apex_collection.add_member(',
'                      p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                      p_c001            => l_username,',
'                      p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.MISSING_AT_SIGN''));',
'                  commit;',
'                  l_valid := false;',
'              end if;',
'',
'              if l_dot = 0 and l_valid then',
'                  apex_collection.add_member(',
'                      p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                      p_c001            => l_username,',
'                      p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.MISSING_DOT''));',
'                  commit;',
'                  l_valid := false;',
'              end if;',
'            end if;',
'',
'            if l_valid and length(l_username) > 255 then',
'                apex_collection.add_member(',
'                    p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                    p_c001            => l_username,',
'                    p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.USERNAME_TOO_LONG''));',
'                commit;',
'                l_valid := false;',
'            end if;',
'',
'            if l_valid then',
'                for c1 in (select user_name username',
'                             from APEX_APPL_ACL_USERS',
'                            where user_name = l_username and application_id = :APP_ID)',
'                loop',
'                    apex_collection.add_member(',
'                        p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                        p_c001            => l_username,',
'                        p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.ALREADY_IN_ACL''));',
'                    commit;',
'                    l_valid := false;',
'                    exit;',
'                end loop;',
'            end if;',
'',
'            if l_valid then',
'                for c1 in (select c001',
'                             from apex_collections',
'                            where collection_name = ''ACL_BULK_USER_VALID''',
'                              and c001            = l_username)',
'                loop',
'                    apex_collection.add_member(',
'                        p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                        p_c001            => l_username,',
'                        p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.DUPLICATE_USER''));',
'                        commit;',
'                    l_valid := false;',
'                    exit;',
'                end loop;',
'            end if;',
'',
'            if l_valid then',
'                apex_collection.add_member(',
'                    p_collection_name => ''ACL_BULK_USER_VALID'',',
'                    p_c001            => l_username,',
'                    p_c002            => null,',
'                    p_c003            => :P10043_ROLE);',
'                    commit;',
'            end if;',
'',
'        end if;',
'        l_username := null;',
'    end loop;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(25636317085987354161)
,p_internal_uid=>158648115515015779
);
end;
/
prompt --application/pages/page_10044
begin
wwv_flow_imp_page.create_page(
 p_id=>10044
,p_name=>'Add Multiple Users - Step 2'
,p_alias=>'ADD-MULTIPLE-USERS-STEP-2'
,p_page_mode=>'MODAL'
,p_step_title=>'Add Multiple Users'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.a-ListView-item .fa {',
'  color: var(--ut-component-text-muted-color);',
'}',
'',
'.a-ListView-item .u-success-text {',
'  color: var(--ut-palette-success) !important;',
'}'))
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(25633902757050353581)
,p_required_patch=>wwv_flow_imp.id(25633896565646353579)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_deep_linking=>'N'
,p_page_component_map=>'25'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636317167692354161)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(25636317717761354161)
,p_name=>'Exceptions'
,p_static_id=>'exceptions'
,p_parent_plug_id=>wwv_flow_imp.id(25636317284170354161)
,p_template=>2664334895415463485
,p_display_sequence=>60
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:is-collapsed:t-Region--noUI:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--staticRowColors:t-Report--rowHighlightOff'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select c001 username, c002 reason',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_INVALID''',
'order by 1'))
,p_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_INVALID'''))
,p_display_condition_type=>'EXISTS'
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2538654340625403440
,p_query_num_rows=>10000
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'no data found'
,p_query_num_rows_type=>'SHOW_ALL'
,p_query_row_count_max=>500
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25636423218657354187)
,p_query_column_id=>2
,p_column_alias=>'REASON'
,p_column_display_sequence=>2
,p_column_heading=>'Reason'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(25636422851227354187)
,p_query_column_id=>1
,p_column_alias=>'USERNAME'
,p_column_display_sequence=>1
,p_column_heading=>'Username'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636317962615354161)
,p_plug_name=>'Hidden Items'
,p_static_id=>'hidden-items'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636576521076354333)
,p_plug_name=>'No Valid Users Exist - Page Info'
,p_static_id=>'no-valid-users-exist-page-info'
,p_region_template_options=>'#DEFAULT#:margin-bottom-sm'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>'<p>No valid new users found</p>'
,p_plug_display_condition_type=>'NOT_EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636317911164354161)
,p_plug_name=>'&P10044_VALID_COUNT. Users to Add'
,p_static_id=>'p10044-valid-count-users-to-add'
,p_parent_plug_id=>wwv_flow_imp.id(25636317284170354161)
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select distinct c001 username',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID''',
'order by 1'))
,p_plug_source_type=>'NATIVE_JQM_LIST_VIEW'
,p_plug_query_num_rows=>10000
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'list_view_features', 'ADVANCED_FORMATTING',
  'text_formatting', '&USERNAME!HTML.')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636573135328354332)
,p_plug_name=>'Valid Users Exist - Page Info'
,p_static_id=>'valid-users-exist-page-info'
,p_region_template_options=>'#DEFAULT#:margin-bottom-sm'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'return ''<p>'' ||',
'       apex_lang.message (',
'           ''APEX.FEATURE.ACL.BULK_USER.CREATE_CONFIRM'',',
'           apex_escape.html(:P10044_VALID_COUNT),',
'           apex_escape.html(:P10044_ROLE)',
'       ) ||',
'       ''</p>'';'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636317284170354161)
,p_plug_name=>'Wizard Container'
,p_static_id=>'wizard-container'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636600762506354343)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25636317167692354161)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636600139516354343)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25636317167692354161)
,p_button_name=>'PREVIOUS'
,p_static_id=>'previous'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>2349107722467437027
,p_button_image_alt=>'Previous'
,p_button_position=>'PREVIOUS'
,p_button_redirect_url=>'javascript:history.back();'
,p_icon_css_classes=>'fa-chevron-left'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636318113977354161)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25636317167692354161)
,p_button_name=>'SUBMIT'
,p_static_id=>'submit'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Add Users'
,p_button_position=>'NEXT'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_button_condition_type=>'EXISTS'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636605870690354346)
,p_name=>'P10044_INVALID_COUNT'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(25636317962615354161)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select count(*)',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636602681578354344)
,p_name=>'P10044_ROLE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25636317962615354161)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select LISTAGG( role_name, '', '')',
'         WITHIN GROUP (ORDER BY role_name) role_name',
'from APEX_APPL_ACL_ROLES',
'where application_id = :APP_ID',
'and instr(:P10043_ROLE, role_id, 1) > 0'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636605006652354346)
,p_name=>'P10044_VALID_COUNT'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(25636317962615354161)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select count(*)',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25636600819640354343)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(25636600762506354343)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25636601836854354344)
,p_event_id=>wwv_flow_imp.id(25636600819640354343)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25636606483403354346)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Add Users to Access Control List'
,p_static_id=>'add-users-to-access-control-list'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_user_role_ids apex_application_global.vc_arr2;',
'begin',
'    for c in (  select distinct c001 as username, c003 as user_roles',
'                from   apex_collections',
'                where  collection_name = ''ACL_BULK_USER_VALID'' )',
'    loop',
'         l_user_role_ids := apex_util.string_to_table(c.user_roles);',
'         for i in 1..l_user_role_ids.count loop',
'             apex_acl.add_user_role(p_application_id => :APP_ID, p_user_name => c.username, p_role_id => l_user_role_ids(i));',
'         end loop;',
'    end loop;',
'',
'    apex_collection.delete_collection(''ACL_BULK_USER_INVALID'');',
'    apex_collection.delete_collection(''ACL_BULK_USER_VALID'');',
'    :P10043_PRELIM_USERS := null;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(25636318113977354161)
,p_process_success_message=>'User(s) added.'
,p_internal_uid=>158868765245015950
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25636607505500354348)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>158869787342015952
);
end;
/
prompt --application/pages/page_10050
begin
wwv_flow_imp_page.create_page(
 p_id=>10050
,p_name=>'Feedback'
,p_alias=>'FEEDBACK'
,p_page_mode=>'MODAL'
,p_step_title=>'Feedback'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.feedback-positive, .feedback-negative, .feedback-neutral { padding: 8px; border-radius: 100%; background-color: white; margin: 4px; }',
'.feedback-positive { color: var(--ut-feedback-positive-text-color, var(--ut-palette-success)); }',
'.feedback-neutral { color: var(--ut-feedback-neutral-text-color, var(--ut-palette-warning)); }',
'.feedback-negative { color: var(--ut-feedback-negative-text-color, var(--ut-palette-danger)); }'))
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#'
,p_required_patch=>wwv_flow_imp.id(25633896743458353579)
,p_dialog_width=>'480'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636607964856354348)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636607894181354348)
,p_plug_name=>'Form on Feedback'
,p_static_id=>'form-on-feedback'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636612058265354349)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25636607964856354348)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Cancel'
,p_button_position=>'EDIT'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636608078712354348)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25636607964856354348)
,p_button_name=>'SUBMIT'
,p_static_id=>'submit'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--gapLeft'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Submit Feedback'
,p_button_position=>'CREATE'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(25636624519049354362)
,p_branch_action=>'f?p=&APP_ID.:10051:&APP_SESSION.::&DEBUG.:RP::'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636617584681354353)
,p_name=>'P10050_APPLICATION_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25636607894181354348)
,p_use_cache_before_default=>'NO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636621236385354356)
,p_name=>'P10050_FEEDBACK'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(25636607894181354348)
,p_prompt=>'Feedback'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>64
,p_cMaxlength=>4000
,p_cHeight=>4
,p_field_template=>1609121967514267634
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636618068522354353)
,p_name=>'P10050_PAGE_ID'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(25636607894181354348)
,p_use_cache_before_default=>'NO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636619360386354354)
,p_name=>'P10050_RATING'
,p_item_sequence=>35
,p_item_plug_id=>wwv_flow_imp.id(25636607894181354348)
,p_prompt=>'Experience'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_named_lov=>'FEEDBACK_RATING'
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--radioButtonGroup'
,p_lov_display_extra=>'NO'
,p_escape_on_http_output=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '3',
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636618893670354353)
,p_name=>'P10050_USER_AGENT'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(25636607894181354348)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select sys.owa_util.get_cgi_env(''user-agent'') x',
'from dual'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(25636624150916354362)
,p_validation_name=>'At least One Feedback Required'
,p_static_id=>'at-least-one-feedback-required'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if :P10050_FEEDBACK is null and :P10050_RATING is null then',
'    return false;',
'else',
'    return true;',
'end if;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'Please provide feedback or your experience.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25636612287277354349)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(25636612058265354349)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25636617027193354353)
,p_event_id=>wwv_flow_imp.id(25636612287277354349)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25636621659105354356)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Submit Feedback'
,p_static_id=>'submit-feedback'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_UTIL',
  'package_method', 'SUBMIT_FEEDBACK',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(25636608078712354348)
,p_process_success_message=>'Feedback Submitted'
,p_internal_uid=>158883940947015960
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(25636622638721354359)
,p_page_process_id=>wwv_flow_imp.id(25636621659105354356)
,p_page_id=>10050
,p_name=>'p_application_id'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>true
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'APP_ID'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(25636622138342354356)
,p_page_process_id=>wwv_flow_imp.id(25636621659105354356)
,p_page_id=>10050
,p_name=>'p_comment'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>true
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P10050_FEEDBACK'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(25636623170409354359)
,p_page_process_id=>wwv_flow_imp.id(25636621659105354356)
,p_page_id=>10050
,p_name=>'p_page_id'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'ITEM'
,p_value=>'P10050_PAGE_ID'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(25636623650703354360)
,p_page_process_id=>wwv_flow_imp.id(25636621659105354356)
,p_page_id=>10050
,p_name=>'p_rating'
,p_direction=>'IN'
,p_data_type=>'NUMBER'
,p_has_default=>true
,p_display_sequence=>4
,p_value_type=>'ITEM'
,p_value=>'P10050_RATING'
);
end;
/
prompt --application/pages/page_10051
begin
wwv_flow_imp_page.create_page(
 p_id=>10051
,p_name=>'Feedback Submitted'
,p_alias=>'FEEDBACK-SUBMITTED'
,p_page_mode=>'MODAL'
,p_step_title=>'Feedback Submitted'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#'
,p_required_patch=>wwv_flow_imp.id(25633896743458353579)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636608474977354348)
,p_plug_name=>'Feedback Submitted'
,p_static_id=>'feedback-submitted'
,p_icon_css_classes=>'fa-check-circle'
,p_region_template_options=>'#DEFAULT#:t-Alert--wizard:t-Alert--customIcons:t-Alert--success'
,p_plug_template=>2040683448887306517
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636608413627354348)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25636608474977354348)
,p_button_name=>'CLOSE'
,p_static_id=>'close'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Close'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_button_css_classes=>'w40p'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25636608567791354348)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(25636608413627354348)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25636626147688354365)
,p_event_id=>wwv_flow_imp.id(25636608567791354348)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
end;
/
prompt --application/pages/page_10053
begin
wwv_flow_imp_page.create_page(
 p_id=>10053
,p_name=>'Manage Feedback'
,p_alias=>'MANAGE-FEEDBACK'
,p_page_mode=>'MODAL'
,p_step_title=>'Manage Feedback'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* Color feedback rating icons */',
'.feedback-positive { color: var(--ut-feedback-positive-text-color, var(--ut-palette-success)); }',
'.feedback-neutral { color: var(--ut-feedback-neutral-text-color, var(--ut-palette-warning)); }',
'.feedback-negative { color: var(--ut-feedback-negative-text-color, var(--ut-palette-danger)); }'))
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(25633902757050353581)
,p_required_patch=>wwv_flow_imp.id(25633896743458353579)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Feedback can be entered by end users from any normal page within the application.</p>',
'<p>This report shows the feedback entered, any response enter by administrators, and the status of the feedback.</p>',
'<p>Click the edit icon (yellow pencil) to enter a response or update the feedback status.</p>',
'<p><em><strong>Note:</strong> If feedback recipients have been defined then feedback submissions will also be emailed to the email addresses in the feedback recipients list.</em></p>'))
,p_page_component_map=>'18'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636609800481354348)
,p_plug_name=>'Manage Feedback'
,p_static_id=>'manage-feedback'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2100526641005906379
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select feedback_id id,',
'    page_id||''. ''||page_name page_name,',
'    created_on created,',
'    lower(created_by) created_by,',
'    feedback,',
'    feedback_rating rating,',
'    case feedback_rating',
'      when 1 then ''fa-frown-o feedback-negative'' ',
'      when 2 then ''fa-emoji-neutral feedback-neutral''  ',
'      when 3 then ''fa-smile-o feedback-positive''',
'    end rating_icon,',
'    feedback_status status,',
'    public_response response,',
'    http_user_agent user_agent,',
'    updated_on updated,',
'    lower(updated_by) updated_by,',
'    page_id',
'from apex_team_feedback f',
'where application_id = :APP_ID'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_page_header=>'Manage Feedback'
,p_ai_enabled=>false
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(25636648241424354393)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:10054:&APP_SESSION.::&DEBUG.:RP:P10054_ID:\#ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>158910523266015997
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25636652920996354415)
,p_db_column_name=>'CREATED'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Filed'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25636653322976354416)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Filed By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25636653787511354416)
,p_db_column_name=>'FEEDBACK'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Feedback'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25636649598638354403)
,p_db_column_name=>'ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25636656953742354421)
,p_db_column_name=>'PAGE_ID'
,p_display_order=>13
,p_column_identifier=>'M'
,p_column_label=>'Page'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25636652561925354414)
,p_db_column_name=>'PAGE_NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Page'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25636654153592354417)
,p_db_column_name=>'RATING'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Rating'
,p_column_html_expression=>'<span class="fa #RATING_ICON#" aria-hidden="true" title="#RATING#"></span>'
,p_column_type=>'NUMBER'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_column_alignment=>'CENTER'
,p_rpt_named_lov=>wwv_flow_imp.id(25636619471067354354)
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25636654569974354417)
,p_db_column_name=>'RATING_ICON'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'RATING ICON'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25636655341666354418)
,p_db_column_name=>'RESPONSE'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Response'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25636654963210354418)
,p_db_column_name=>'STATUS'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Status'
,p_column_type=>'NUMBER'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(25636634726447354385)
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25636656172879354419)
,p_db_column_name=>'UPDATED'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Updated'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25636656549006354420)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>12
,p_column_identifier=>'L'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(25636655741060354419)
,p_db_column_name=>'USER_AGENT'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'User Agent'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(25636666234213354443)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1589286'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PAGE_NAME:CREATED:CREATED_BY:FEEDBACK:RATING:STATUS:RESPONSE:UPDATED:UPDATED_BY'
,p_sort_column_1=>'UPDATED'
,p_sort_direction_1=>'DESC'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636667989719354445)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25636609800481354348)
,p_button_name=>'RESET_REPORT'
,p_static_id=>'reset-report'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'t-Button--iconLeft'
,p_button_template_id=>2082829544945815391
,p_button_image_alt=>'Reset'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:&APP_PAGE_ID.:&APP_SESSION.::&DEBUG.:&APP_PAGE_ID.,RR::'
,p_icon_css_classes=>'fa-undo-alt'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25636609661400354348)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(25636609800481354348)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25636668644557354446)
,p_event_id=>wwv_flow_imp.id(25636609661400354348)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(25636609800481354348)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
);
end;
/
prompt --application/pages/page_10054
begin
wwv_flow_imp_page.create_page(
 p_id=>10054
,p_name=>'Feedback'
,p_alias=>'FEEDBACK1'
,p_page_mode=>'MODAL'
,p_step_title=>'Feedback'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* Color feedback rating icons */',
'.feedback-positive { color: var(--ut-feedback-positive-text-color, var(--ut-palette-success)); }',
'.feedback-neutral { color: var(--ut-feedback-neutral-text-color, var(--ut-palette-warning)); }',
'.feedback-negative { color: var(--ut-feedback-negative-text-color, var(--ut-palette-danger)); }'))
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(25633902757050353581)
,p_required_patch=>wwv_flow_imp.id(25633896743458353579)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636609139685354348)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636609062235354348)
,p_plug_name=>'Form Items Region'
,p_static_id=>'form-items-region'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636627740858354373)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25636609139685354348)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Cancel'
,p_button_position=>'EDIT'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636609441768354348)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(25636609139685354348)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Delete'
,p_button_position=>'EDIT'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P10054_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636609294564354348)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(25636609139685354348)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--gapLeft'
,p_button_template_id=>4072362960822175091
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CREATE'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636633883910354384)
,p_name=>'P10054_FEEDBACK'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(25636609062235354348)
,p_prompt=>'Feedback'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1609121967514267634
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636634673831354385)
,p_name=>'P10054_FEEDBACK_STATUS'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(25636609062235354348)
,p_prompt=>'Status'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'FEEDBACK_STATUS'
,p_field_template=>1609121967514267634
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636633018641354384)
,p_name=>'P10054_FILED'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(25636609062235354348)
,p_prompt=>'Filed'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1609121967514267634
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636629363531354374)
,p_name=>'P10054_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25636609062235354348)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636632665150354383)
,p_name=>'P10054_PAGE_ID'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(25636609062235354348)
,p_prompt=>'Page'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1609121967514267634
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636633517756354384)
,p_name=>'P10054_RATING_ICON'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(25636609062235354348)
,p_prompt=>'Rating'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1609121967514267634
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'format', 'HTML',
  'send_on_page_submit', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636634293335354385)
,p_name=>'P10054_RESPONSE'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(25636609062235354348)
,p_prompt=>'Response'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>64
,p_cMaxlength=>4000
,p_cHeight=>4
,p_field_template=>1609121967514267634
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636638819690354389)
,p_name=>'P10054_USER_AGENT'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(25636609062235354348)
,p_prompt=>'User Agent'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1609121967514267634
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25636627869057354373)
,p_name=>'Cancel Dialog'
,p_static_id=>'cancel-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(25636627740858354373)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25636628567913354374)
,p_event_id=>wwv_flow_imp.id(25636627869057354373)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25636646318609354392)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(25636609441768354348)
,p_internal_uid=>158908600451015996
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25636646985418354393)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'show_success_messages', 'Y')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>158909267260015997
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25636644891561354392)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Delete Feedback'
,p_static_id=>'delete-feedback'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_UTIL',
  'package_method', 'DELETE_FEEDBACK',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(25636609441768354348)
,p_process_success_message=>'Feedback Deleted'
,p_internal_uid=>158907173403015996
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(25636645409021354392)
,p_page_process_id=>wwv_flow_imp.id(25636644891561354392)
,p_page_id=>10054
,p_name=>'p_feedback_id'
,p_direction=>'IN'
,p_data_type=>'NUMBER'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P10054_ID'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25636639929638354389)
,p_process_sequence=>10
,p_process_point=>'AFTER_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Load Data'
,p_static_id=>'load-data'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'for l_feedback in (',
'   select page_id,',
'          page_name,',
'          case feedback_rating',
'                when 1 then ''<span class="fa fa-frown-o feedback-negative" aria-hidden="true" title="Negative"></span>'' ',
'                when 2 then ''<span class="fa fa-emoji-neutral feedback-neutral" aria-hidden="true" title="Neutral"></span>''  ',
'                when 3 then ''<span class="fa fa-smile-o feedback-positive" aria-hidden="true" title="Positive"></span>'' ',
'                end rating_icon,',
'          lower(created_by) || '' - '' || apex_util.get_since(created_on) filed,',
'          feedback,',
'          public_response,',
'          feedback_status,',
'          http_user_agent',
'     from apex_team_feedback',
'    where feedback_id = :P10054_ID )',
'loop',
'   :P10054_PAGE_ID         := l_feedback.page_id||''. ''||l_feedback.page_name;',
'   :P10054_FILED           := l_feedback.filed;',
'   :P10054_RATING_ICON     := l_feedback.rating_icon;',
'   :P10054_FEEDBACK        := l_feedback.feedback;',
'   :P10054_RESPONSE        := l_feedback.public_response;',
'   :P10054_FEEDBACK_STATUS := l_feedback.feedback_status;',
'   :P10054_USER_AGENT      := l_feedback.http_user_agent;',
'end loop;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>158902211480015993
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(25636640800334354390)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Reply to Feedback'
,p_static_id=>'reply-to-feedback'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_UTIL',
  'package_method', 'REPLY_TO_FEEDBACK',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(25636609294564354348)
,p_process_success_message=>'Action Processed.'
,p_internal_uid=>158903082176015994
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(25636643187023354391)
,p_page_process_id=>wwv_flow_imp.id(25636640800334354390)
,p_page_id=>10054
,p_name=>'p_feedback_id'
,p_direction=>'IN'
,p_data_type=>'NUMBER'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P10054_ID'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(25636644434818354392)
,p_page_process_id=>wwv_flow_imp.id(25636640800334354390)
,p_page_id=>10054
,p_name=>'p_public_response'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'ITEM'
,p_value=>'P10054_RESPONSE'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(25636643937090354391)
,p_page_process_id=>wwv_flow_imp.id(25636640800334354390)
,p_page_id=>10054
,p_name=>'p_status'
,p_direction=>'IN'
,p_data_type=>'NUMBER'
,p_has_default=>true
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P10054_FEEDBACK_STATUS'
);
end;
/
prompt --application/pages/page_10060
begin
wwv_flow_imp_page.create_page(
 p_id=>10060
,p_name=>'About'
,p_alias=>'ABOUT'
,p_step_title=>'About'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25633907665733353582)
,p_step_template=>4072355960268175073
,p_page_template_options=>'#DEFAULT#'
,p_required_patch=>wwv_flow_imp.id(25633897404501353579)
,p_protection_level=>'C'
,p_help_text=>'All application help text can be accessed from this page. The links in the "Documentation" region give a much more in-depth explanation of the application''s features and functionality.'
,p_page_component_map=>'11'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636669875752354447)
,p_plug_name=>'About Page'
,p_static_id=>'about-page'
,p_region_template_options=>'#DEFAULT#:t-ContentBlock--padded:t-ContentBlock--h1:t-ContentBlock--lightBG'
,p_plug_template=>2322115667525957943
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>'Text about this application can be placed here.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
end;
/
prompt --application/pages/page_10061
begin
wwv_flow_imp_page.create_page(
 p_id=>10061
,p_name=>'Help'
,p_alias=>'HELP'
,p_page_mode=>'MODAL'
,p_step_title=>'Help'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#'
,p_required_patch=>wwv_flow_imp.id(25633897404501353579)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'25'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636670557648354447)
,p_plug_name=>'Search Dialog'
,p_static_id=>'search-dialog'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'for l_page in ( select page_title,',
'                       help_text',
'                  from apex_application_pages',
'                 where application_id = :APP_ID',
'                   and page_id = :P10061_PAGE_ID )',
'loop',
'    if l_page.help_text is null then',
'        return ''No help is available for this page.'';',
'    else',
'        return case when substr(l_page.help_text, 1, 3) != ''<p>'' then ''<p>'' end ||',
'               apex_application.do_substitutions(l_page.help_text) ||',
'               case when substr(trim(l_page.help_text), -4) != ''</p>'' then ''</p>'' end;',
'    end if;',
'end loop;'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636671014755354447)
,p_name=>'P10061_PAGE_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25636670557648354447)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
end;
/
prompt --application/pages/page_20000
begin
wwv_flow_imp_page.create_page(
 p_id=>20000
,p_name=>'Settings'
,p_alias=>'SETTINGS'
,p_page_mode=>'MODAL'
,p_step_title=>'Settings'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25636984247289354695)
,p_step_template=>1661186590416509825
,p_page_template_options=>'#DEFAULT#:t-Dialog--noPadding:js-dialog-class-t-Drawer--pullOutEnd:js-dialog-class-t-Drawer--md'
,p_required_patch=>wwv_flow_imp.id(25636984835885354695)
,p_protection_level=>'C'
,p_help_text=>'This page contains a list of settings applicable to the current application user.'
,p_page_component_map=>'23'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636992827956354698)
,p_plug_name=>'&APP_USER.'
,p_static_id=>'app-user'
,p_region_template_options=>'#DEFAULT#:t-HeroRegion--hideIcon'
,p_plug_template=>2674017834225413037
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_display_condition_type=>'NOT_EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_application_auth ',
' where application_id            = :APP_ID ',
'   and is_current_authentication = ''Y'' ',
'   and scheme_type_code          = ''NATIVE_APEX_ACCOUNTS'''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636993855415354698)
,p_plug_name=>'&APP_USER.'
,p_static_id=>'app-user-2'
,p_region_template_options=>'#DEFAULT#:t-CardsRegion--styleB'
,p_plug_template=>2072724515482255512
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'APEX_WORKSPACE_APEX_USERS'
,p_query_where=>'user_name = :APP_USER'
,p_include_rowid_column=>false
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1 ',
'  from apex_application_auth ',
' where application_id            = :APP_ID ',
'   and is_current_authentication = ''Y'' ',
'   and scheme_type_code          = ''NATIVE_APEX_ACCOUNTS'''))
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(25636995067470354699)
,p_region_id=>wwv_flow_imp.id(25636993855415354698)
,p_layout_type=>'ROW'
,p_card_css_classes=>'a-CardView--noUI'
,p_title_adv_formatting=>false
,p_title_column_name=>'USER_NAME'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'EMAIL'
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'INITIALS'
,p_icon_class_column_name=>'EMAIL'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636996390357354699)
,p_plug_name=>'Settings'
,p_static_id=>'settings'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:t-MediaList--showBadges:u-colors'
,p_plug_template=>4501440665235496320
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_list_id=>wwv_flow_imp.id(25636990741490354697)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2067994871570597190
);
end;
/
prompt --application/pages/page_20010
begin
wwv_flow_imp_page.create_page(
 p_id=>20010
,p_name=>'Push Notifications'
,p_alias=>'PUSH-NOTIFICATIONS'
,p_page_mode=>'MODAL'
,p_step_title=>'Settings - Push Notifications'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(25636984247289354695)
,p_javascript_code_onload=>'apex.pwa.initPushSubscriptionPage();'
,p_step_template=>1661186590416509825
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_patch=>wwv_flow_imp.id(25636984537142354695)
,p_protection_level=>'C'
,p_help_text=>'This page contains the settings for controlling push notification subscription for the current user.'
,p_page_component_map=>'17'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636987002140354696)
,p_plug_name=>'Push Notifications'
,p_static_id=>'push-notifications'
,p_region_css_classes=>'a-pwaPush--subscriptionRegion'
,p_icon_css_classes=>'fa-bell-o'
,p_region_template_options=>'#DEFAULT#:t-Alert--colorBG:t-Alert--wizard:t-Alert--customIcons:t-Alert--info:t-Alert--removeHeading js-removeLandmark:t-Form--xlarge'
,p_plug_template=>2040683448887306517
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'BELOW'
,p_location=>null
,p_plug_source=>'Push notifications have to be enabled for each device you want to receive the notifications on. The first time you enable push notifications, you will have to grant permission to your browser. This setting can be changed at any time.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(25636986225338354696)
,p_plug_name=>'Push Notifications Not Supported'
,p_static_id=>'push-notifications-not-supported'
,p_region_css_classes=>'a-pwaPush--subscriptionRegion--not-supported'
,p_icon_css_classes=>'fa-bell-slash-o'
,p_region_template_options=>'#DEFAULT#:t-Alert--colorBG:t-Alert--wizard:t-Alert--customIcons:t-Alert--warning:t-Alert--removeHeading js-removeLandmark:t-Form--xlarge'
,p_region_attributes=>'#APEX_CSP_DISPLAY_NONE#'
,p_plug_template=>2040683448887306517
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'BELOW'
,p_location=>null
,p_plug_source=>'Push notifications are not currently supported in your browser.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(25636985878425354696)
,p_button_sequence=>10
,p_button_name=>'BACK'
,p_static_id=>'back'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--link:t-Button--iconLeft'
,p_button_template_id=>2082829544945815391
,p_button_image_alt=>'Settings'
,p_button_redirect_url=>'f?p=&APP_ID.:20000:&APP_SESSION.::&DEBUG.:::'
,p_button_css_classes=>'t-Button--inlineLink'
,p_icon_css_classes=>'fa-chevron-left'
,p_grid_new_row=>'Y'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(25636988131915354697)
,p_name=>'P20010_ENABLE_PUSH'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(25636987002140354696)
,p_prompt=>'Enable push notifications on this device'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#:margin-top-sm'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(25636988713848354697)
,p_name=>'Change P20010_ENABLE_PUSH'
,p_static_id=>'change-p20010-enable-push'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P20010_ENABLE_PUSH'
,p_condition_element=>'P20010_ENABLE_PUSH'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Y'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25636989413071354697)
,p_event_id=>wwv_flow_imp.id(25636988713848354697)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Subscribe to push notifications'
,p_static_id=>'subscribe-to-push-notifications'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.pwa.subscribePushNotifications();')).to_clob
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(25636990059168354697)
,p_event_id=>wwv_flow_imp.id(25636988713848354697)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unsubscribe from push notifications'
,p_static_id=>'unsubscribe-from-push-notifications'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.pwa.unsubscribePushNotifications();')).to_clob
);
end;
/
prompt --application/deployment/definition
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp_shared.create_install(
 p_id=>wwv_flow_imp.id(25691019118203294726)
,p_deinstall_script_clob=>wwv_flow_imp.varchar2_to_clob(wwv_flow_imp.g_varchar2_table)
,p_last_updated_on=>wwv_flow_imp.dz('20260806205519Z')
);
end;
/
prompt --application/deployment/install/install_install
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '  CREATE TABLE "CATEGORIA_DIOGO" '||wwv_flow.LF||
'   (	"ID_CATEGORIA" NUMBER GENERATED BY DEFAULT ON NULL AS IDENTIT';
wwv_flow_imp.g_varchar2_table(2) := 'Y MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 1 CACHE 20 NOORDER  NOC';
wwv_flow_imp.g_varchar2_table(3) := 'YCLE  NOKEEP  NOSCALE  NOT NULL ENABLE, '||wwv_flow.LF||
'	"NOME" VARCHAR2(100 CHAR) NOT NULL ENABLE, '||wwv_flow.LF||
'	"STATUS" VARC';
wwv_flow_imp.g_varchar2_table(4) := 'HAR2(1 CHAR) NOT NULL ENABLE, '||wwv_flow.LF||
'	"USUARIO" VARCHAR2(150 CHAR) NOT NULL ENABLE, '||wwv_flow.LF||
'	 CONSTRAINT "CATEGOR';
wwv_flow_imp.g_varchar2_table(5) := 'IA_DIOGO_PK" PRIMARY KEY ("ID_CATEGORIA")'||wwv_flow.LF||
'  USING INDEX  ENABLE'||wwv_flow.LF||
'   ) ;'||wwv_flow.LF||
''||wwv_flow.LF||
'  CREATE TABLE "COMPETENCIA_';
wwv_flow_imp.g_varchar2_table(6) := 'DIOGO" '||wwv_flow.LF||
'   (	"ID_COMPETENCIA" NUMBER GENERATED BY DEFAULT ON NULL AS IDENTITY MINVALUE 1 MAXVALUE 99';
wwv_flow_imp.g_varchar2_table(7) := '99999999999999999999999999 INCREMENT BY 1 START WITH 1 CACHE 20 NOORDER  NOCYCLE  NOKEEP  NOSCALE  N';
wwv_flow_imp.g_varchar2_table(8) := 'OT NULL ENABLE, '||wwv_flow.LF||
'	"COMPETENCIA" DATE NOT NULL ENABLE, '||wwv_flow.LF||
'	"STATUS" VARCHAR2(1 CHAR) NOT NULL ENABLE, '||wwv_flow.LF||
'';
wwv_flow_imp.g_varchar2_table(9) := '	"USUARIO" VARCHAR2(150 CHAR) NOT NULL ENABLE, '||wwv_flow.LF||
'	 CONSTRAINT "COMPETENCIA_DIOGO_PK" PRIMARY KEY ("ID';
wwv_flow_imp.g_varchar2_table(10) := '_COMPETENCIA")'||wwv_flow.LF||
'  USING INDEX  ENABLE'||wwv_flow.LF||
'   ) ;'||wwv_flow.LF||
''||wwv_flow.LF||
'  CREATE TABLE "ITEM_PAGAMENTO_DIOGO" '||wwv_flow.LF||
'   (	"ID_ITEM_PA';
wwv_flow_imp.g_varchar2_table(11) := 'GAMENTO" NUMBER GENERATED BY DEFAULT ON NULL AS IDENTITY MINVALUE 1 MAXVALUE 99999999999999999999999';
wwv_flow_imp.g_varchar2_table(12) := '99999 INCREMENT BY 1 START WITH 1 CACHE 20 NOORDER  NOCYCLE  NOKEEP  NOSCALE  NOT NULL ENABLE, '||wwv_flow.LF||
'	"CO';
wwv_flow_imp.g_varchar2_table(13) := 'D_CATEGORIA" NUMBER NOT NULL ENABLE, '||wwv_flow.LF||
'	"COD_COMPETENCIA" NUMBER NOT NULL ENABLE, '||wwv_flow.LF||
'	"COD_TIPO_PAGAMEN';
wwv_flow_imp.g_varchar2_table(14) := 'TO" NUMBER, '||wwv_flow.LF||
'	"DESCRICAO" VARCHAR2(150 CHAR) NOT NULL ENABLE, '||wwv_flow.LF||
'	"VALOR" NUMBER NOT NULL ENABLE, '||wwv_flow.LF||
'	"D';
wwv_flow_imp.g_varchar2_table(15) := 'ATA_VENCIMENTO" DATE NOT NULL ENABLE, '||wwv_flow.LF||
'	"DATA_PAGAMENTO" DATE, '||wwv_flow.LF||
'	"VALOR_PAGAMENTO" NUMBER, '||wwv_flow.LF||
'	"USUARI';
wwv_flow_imp.g_varchar2_table(16) := 'O" VARCHAR2(150 CHAR) NOT NULL ENABLE, '||wwv_flow.LF||
'	 CONSTRAINT "ITEM_PAGAMENTO_DIOGO_PK" PRIMARY KEY ("ID_ITEM';
wwv_flow_imp.g_varchar2_table(17) := '_PAGAMENTO")'||wwv_flow.LF||
'  USING INDEX  ENABLE'||wwv_flow.LF||
'   ) ;'||wwv_flow.LF||
''||wwv_flow.LF||
'  CREATE TABLE "TIPO_PAGAMENTO_DIOGO" '||wwv_flow.LF||
'   (	"ID_TIPO_PAGA';
wwv_flow_imp.g_varchar2_table(18) := 'MENTO" NUMBER GENERATED BY DEFAULT ON NULL AS IDENTITY MINVALUE 1 MAXVALUE 9999999999999999999999999';
wwv_flow_imp.g_varchar2_table(19) := '999 INCREMENT BY 1 START WITH 1 CACHE 20 NOORDER  NOCYCLE  NOKEEP  NOSCALE  NOT NULL ENABLE, '||wwv_flow.LF||
'	"NOME';
wwv_flow_imp.g_varchar2_table(20) := '" VARCHAR2(100 CHAR) NOT NULL ENABLE, '||wwv_flow.LF||
'	"STATUS" VARCHAR2(1 CHAR) NOT NULL ENABLE, '||wwv_flow.LF||
'	"USUARIO" VARCH';
wwv_flow_imp.g_varchar2_table(21) := 'AR2(150 CHAR) NOT NULL ENABLE, '||wwv_flow.LF||
'	 CONSTRAINT "TIPO_PAGAMENTO_DIOGO_PK" PRIMARY KEY ("ID_TIPO_PAGAMEN';
wwv_flow_imp.g_varchar2_table(22) := 'TO")'||wwv_flow.LF||
'  USING INDEX  ENABLE'||wwv_flow.LF||
'   ) ;'||wwv_flow.LF||
''||wwv_flow.LF||
'  ALTER TABLE "ITEM_PAGAMENTO_DIOGO" ADD CONSTRAINT "ITEM_PAGAMEN';
wwv_flow_imp.g_varchar2_table(23) := 'TO_DIOGO_CON1" FOREIGN KEY ("COD_CATEGORIA")'||wwv_flow.LF||
'	  REFERENCES "CATEGORIA_DIOGO" ("ID_CATEGORIA") ENABLE';
wwv_flow_imp.g_varchar2_table(24) := ';'||wwv_flow.LF||
'  ALTER TABLE "ITEM_PAGAMENTO_DIOGO" ADD CONSTRAINT "ITEM_PAGAMENTO_DIOGO_CON3" FOREIGN KEY ("COD_';
wwv_flow_imp.g_varchar2_table(25) := 'TIPO_PAGAMENTO")'||wwv_flow.LF||
'	  REFERENCES "TIPO_PAGAMENTO_DIOGO" ("ID_TIPO_PAGAMENTO") ENABLE;'||wwv_flow.LF||
'  ALTER TABLE "I';
wwv_flow_imp.g_varchar2_table(26) := 'TEM_PAGAMENTO_DIOGO" ADD CONSTRAINT "ITEM_PAGAMENTO_DIOGO_CON2" FOREIGN KEY ("COD_COMPETENCIA")'||wwv_flow.LF||
'	  R';
wwv_flow_imp.g_varchar2_table(27) := 'EFERENCES "COMPETENCIA_DIOGO" ("ID_COMPETENCIA") ENABLE;'||wwv_flow.LF||
'create or replace FUNCTION FNC_CALC_IMC_DIO';
wwv_flow_imp.g_varchar2_table(28) := 'GO_SOA('||wwv_flow.LF||
'    P_ALTURA IN NUMBER, P_PESO IN NUMBER'||wwv_flow.LF||
') RETURN VARCHAR2 IS '||wwv_flow.LF||
''||wwv_flow.LF||
'-- DECLARAR VARIAVEL'||wwv_flow.LF||
''||wwv_flow.LF||
'BEGIN ';
wwv_flow_imp.g_varchar2_table(29) := ''||wwv_flow.LF||
''||wwv_flow.LF||
'    RETURN ROUND((P_PESO / (P_ALTURA*P_ALTURA)), 2);'||wwv_flow.LF||
''||wwv_flow.LF||
'END;'||wwv_flow.LF||
'/'||wwv_flow.LF||
'create or replace FUNCTION FNC_STATUS';
wwv_flow_imp.g_varchar2_table(30) := '_PAGAMENTO_DIOGO('||wwv_flow.LF||
'    P_ID_ITEM IN NUMBER'||wwv_flow.LF||
') RETURN VARCHAR2 IS '||wwv_flow.LF||
''||wwv_flow.LF||
'    l_resultado         VARCHAR2(20';
wwv_flow_imp.g_varchar2_table(31) := ');'||wwv_flow.LF||
'    l_data_vencimento        DATE;'||wwv_flow.LF||
'    l_data_pagamento    DATE;'||wwv_flow.LF||
''||wwv_flow.LF||
'BEGIN'||wwv_flow.LF||
''||wwv_flow.LF||
'    SELECT  DATA_VENCIME';
wwv_flow_imp.g_varchar2_table(32) := 'NTO, DATA_PAGAMENTO'||wwv_flow.LF||
'    INTO    l_data_vencimento, l_data_pagamento'||wwv_flow.LF||
'    FROM    ITEM_PAGAMENTO_DIOGO';
wwv_flow_imp.g_varchar2_table(33) := ''||wwv_flow.LF||
'    WHERE   ID_ITEM_PAGAMENTO = P_ID_ITEM;'||wwv_flow.LF||
''||wwv_flow.LF||
'    IF l_data_pagamento IS NOT NULL THEN'||wwv_flow.LF||
'        RETURN';
wwv_flow_imp.g_varchar2_table(34) := ' ''PAGO'';'||wwv_flow.LF||
'    END IF;'||wwv_flow.LF||
''||wwv_flow.LF||
'    IF l_data_vencimento < TRUNC(SYSDATE) THEN'||wwv_flow.LF||
'        RETURN ''VENCIDO'';'||wwv_flow.LF||
'    E';
wwv_flow_imp.g_varchar2_table(35) := 'LSIF l_data_vencimento = TRUNC(SYSDATE) THEN'||wwv_flow.LF||
'        RETURN ''DATA DE PAGAMENTO'';'||wwv_flow.LF||
'    ELSE'||wwv_flow.LF||
'        RE';
wwv_flow_imp.g_varchar2_table(36) := unistr('TURN ''N\00C3O PAGO'';'||wwv_flow.LF||
'    END IF;'||wwv_flow.LF||
''||wwv_flow.LF||
'    EXCEPTION'||wwv_flow.LF||
'        WHEN NO_DATA_FOUND THEN '||wwv_flow.LF||
'            RETURN ''ITE');
wwv_flow_imp.g_varchar2_table(37) := unistr('M INEXISTENTE'';'||wwv_flow.LF||
'        WHEN OTHERS THEN '||wwv_flow.LF||
'            RETURN ''N\00C3O FOI POSSIVEL ENCONTRAR O ITEM'';'||wwv_flow.LF||
''||wwv_flow.LF||
'E');
wwv_flow_imp.g_varchar2_table(38) := 'ND;'||wwv_flow.LF||
'/'||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
'  CREATE UNIQUE INDEX "CATEGORIA_DIOGO_PK" ON "CATEGORIA_DIOGO" ("ID_CATEGORIA") '||wwv_flow.LF||
'  ;';
wwv_flow_imp.g_varchar2_table(39) := ''||wwv_flow.LF||
''||wwv_flow.LF||
'  CREATE UNIQUE INDEX "COMPETENCIA_DIOGO_PK" ON "COMPETENCIA_DIOGO" ("ID_COMPETENCIA") '||wwv_flow.LF||
'  ;'||wwv_flow.LF||
''||wwv_flow.LF||
'  CRE';
wwv_flow_imp.g_varchar2_table(40) := 'ATE UNIQUE INDEX "ITEM_PAGAMENTO_DIOGO_PK" ON "ITEM_PAGAMENTO_DIOGO" ("ID_ITEM_PAGAMENTO") '||wwv_flow.LF||
'  ;'||wwv_flow.LF||
''||wwv_flow.LF||
'  C';
wwv_flow_imp.g_varchar2_table(41) := 'REATE UNIQUE INDEX "TIPO_PAGAMENTO_DIOGO_PK" ON "TIPO_PAGAMENTO_DIOGO" ("ID_TIPO_PAGAMENTO") '||wwv_flow.LF||
'  ;'||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
'';
wwv_flow_imp.g_varchar2_table(42) := ''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
''||wwv_flow.LF||
' ';
wwv_flow_imp_shared.create_install_script(
 p_id=>wwv_flow_imp.id(25691040720628307256)
,p_install_id=>wwv_flow_imp.id(25691019118203294726)
,p_name=>'INSTALL'
,p_sequence=>10
,p_script_type=>'INSTALL'
,p_script_clob=>wwv_flow_imp.varchar2_to_clob(wwv_flow_imp.g_varchar2_table)
);
wwv_flow_imp_shared.create_install_object(
 p_id=>wwv_flow_imp.id(25691040867564307256)
,p_script_id=>wwv_flow_imp.id(25691040720628307256)
,p_object_owner=>'#OWNER#'
,p_object_type=>'FUNCTION'
,p_object_name=>'FNC_CALC_IMC_DIOGO_SOA'
);
wwv_flow_imp_shared.create_install_object(
 p_id=>wwv_flow_imp.id(25691041108529307256)
,p_script_id=>wwv_flow_imp.id(25691040720628307256)
,p_object_owner=>'#OWNER#'
,p_object_type=>'FUNCTION'
,p_object_name=>'FNC_STATUS_PAGAMENTO_DIOGO'
);
wwv_flow_imp_shared.create_install_object(
 p_id=>wwv_flow_imp.id(25691041273394307256)
,p_script_id=>wwv_flow_imp.id(25691040720628307256)
,p_object_owner=>'#OWNER#'
,p_object_type=>'INDEX'
,p_object_name=>'CATEGORIA_DIOGO_PK'
);
wwv_flow_imp_shared.create_install_object(
 p_id=>wwv_flow_imp.id(25691041454295307256)
,p_script_id=>wwv_flow_imp.id(25691040720628307256)
,p_object_owner=>'#OWNER#'
,p_object_type=>'INDEX'
,p_object_name=>'COMPETENCIA_DIOGO_PK'
);
wwv_flow_imp_shared.create_install_object(
 p_id=>wwv_flow_imp.id(25691041692946307256)
,p_script_id=>wwv_flow_imp.id(25691040720628307256)
,p_object_owner=>'#OWNER#'
,p_object_type=>'INDEX'
,p_object_name=>'ITEM_PAGAMENTO_DIOGO_PK'
);
wwv_flow_imp_shared.create_install_object(
 p_id=>wwv_flow_imp.id(25691041847890307256)
,p_script_id=>wwv_flow_imp.id(25691040720628307256)
,p_object_owner=>'#OWNER#'
,p_object_type=>'INDEX'
,p_object_name=>'TIPO_PAGAMENTO_DIOGO_PK'
);
wwv_flow_imp_shared.create_install_object(
 p_id=>wwv_flow_imp.id(25691042019080307256)
,p_script_id=>wwv_flow_imp.id(25691040720628307256)
,p_object_owner=>'#OWNER#'
,p_object_type=>'TABLE'
,p_object_name=>'CATEGORIA_DIOGO'
);
wwv_flow_imp_shared.create_install_object(
 p_id=>wwv_flow_imp.id(25691042247147307256)
,p_script_id=>wwv_flow_imp.id(25691040720628307256)
,p_object_owner=>'#OWNER#'
,p_object_type=>'TABLE'
,p_object_name=>'COMPETENCIA_DIOGO'
);
wwv_flow_imp_shared.create_install_object(
 p_id=>wwv_flow_imp.id(25691042439384307256)
,p_script_id=>wwv_flow_imp.id(25691040720628307256)
,p_object_owner=>'#OWNER#'
,p_object_type=>'TABLE'
,p_object_name=>'ITEM_PAGAMENTO_DIOGO'
);
wwv_flow_imp_shared.create_install_object(
 p_id=>wwv_flow_imp.id(25691042708057307256)
,p_script_id=>wwv_flow_imp.id(25691040720628307256)
,p_object_owner=>'#OWNER#'
,p_object_type=>'TABLE'
,p_object_name=>'TIPO_PAGAMENTO_DIOGO'
);
end;
/
prompt --application/deployment/checks
begin
null;
end;
/
prompt --application/deployment/buildoptions
begin
null;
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
