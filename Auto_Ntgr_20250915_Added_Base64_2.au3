   #Region ;**** Directives created by AutoIt3Wrapper_GUI ****
#AutoIt3Wrapper_Icon=Icon\SQA.ico
#AutoIt3Wrapper_Outfile=20250204_Auto_Netgear.exe
#AutoIt3Wrapper_Compression=1
#EndRegion ;**** Directives created by AutoIt3Wrapper_GUI ****
;~ V2.4.1
;~ Global add $base64_auth_token, $auth_token_temp
;~ 修改項目 post, post2, post3, BlankState, getfw_noauth, support(), Case $modelname
;~ 新增項目 post1_blankstate, post2_blankstate, post3_blankstate
;~ INI 需增加 [Support] base64_auth_token=Yes
;~ V2.4.3 修正 IGMPv2/v3 Script issue

#include <ButtonConstants.au3>
#include <Constants.au3>
#include <Date.au3>
#include <Timers.au3>
#include <EditConstants.au3>
#include <GUIConstantsEx.au3>
#include <File.au3>
#include <GuiButton.au3>
#include <Process.au3>
#include <String.au3>
#include <WindowsConstants.au3>
#include <WinHTTP.au3>
#include <plink_wrapper.au3>
#include <ProgressConstants.au3>
#include <StringConstants.au3>
#include <GuiIPAddress.au3>
#include <GuiComboBox.au3>
#include <CommMG.au3>
#include <WinAPIFiles.au3>
_WinAPI_Wow64EnableWow64FsRedirection(FALSE)

;TopGUI
Global $Form1, $en_debug, $ds_debug, $sp_dut, $help, $hhelp, $about, $Label_time, $Form1, $cdrIP, $dutlist, $reload, $modelname, $dutIPnow, $checkip, $Radio_Router, _
		$Radio_VDSL, $Radio_ADSL, $region_list, $Telnetbox1, $dutip, $DF_IP, $Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer, $rrouter, $rvdsl, $radsl, $fw_ver, _
		$cdrchk, $confdut, $resetdf, $bsc, $runall, $selectall, $deselectall, $factorydf, $blankstate, $exit, $testtime, $clearlog, $stop, $chk_reboot, $reboot_dut, _
		$idTab, $mem_leak_log, $mem_leak, $Telnet_debug, $Telnet_cmd, $Telnet_ttl, $LAN_MAC, $day_after_login, $http_on, $console_lable, $console_port, $def_comport, $2base64, _
		$rsupportrm, $rsupportripauth, $inicheck, $console_port_list, $httpauth, $rsupportoption6061, $plinkcall_loop, $FDBSbox, $ssologin, $edithttpauth, $blpw_temp, _
		$debug_btn, $testbtn, $base64_auth_token, $auth_token_temp,$lantype_list,$securitychkbox,$nonechkbox,$wpachkbox,$wpa2chkbox,$wpaEnterprisechkbox,$wpa2Enterprisechkbox

;GUI1
Global $static_box, $dhcp_box, $pppoe_box, $pptp_box, $l2tp_box, $scale_box, $v6sa_box, $v6sd_box, $v6aa_box, $v6ad_box, $v6da_box, $v6dd_box, $v6pa_box, $v6pd_box, _
		$v66a_box, $v66d_box, $v6ra_box, $v6rd_box, $debug, $debug_func, $debug_funclist, $debug_to, $debug_list, $texttmp, $debug_clear, $func_menu, _
		$select_gui1, $rungui1, $cdrconf, $debugcdr1, $debugcdr2, $cdrconf, $cdredit, $cdrdebug, $pkgname, $v6sa, $v6sd, $v6aa, $v6ad, $v6da, $v6dd, $v6pa, $v6pd, _
		$v66a, $v66d, $v6ra, $v6rd, $static, $dhcp, $pppoe, $pptp, $l2tp, $scale, $stepstime, $nat_tcptimout, $select_ipv4, $select_ipv6, $memory,$mem_label, $support_rm, _
		$support_rip_auth, $support_option6061
;GUI2
Global $select_gui2, $pppoe01, $pppoe02, $pppoe03, $pppoe04, $pppoe05, $pptp01, $pptp02, $pptp03, $pptp04, $pptp05, $l2tp01, $l2tp02, $l2tp03, $l2tp04, $l2tp05, _
		$select_igmp, $igmpv2, $igmpv3, $mac_su, $mac_du, $mac_poeu, $mac_ptpu, $mac_l2u, $mac_spc, $mac_dpc, $mac_poepc, $mac_ptppc, $mac_l2pc, _
		$fqdn_pptp1, $fqdn_pptp2, $fqdn_pptp3, $fqdn_l2tp1, $fqdn_l2tp2, $fqdn_l2tp3, $ds_dhcp, $classa, $classb, $imb1, $imb2, $opt33, $opt121, $opt249, $ds_pt, _
		$dvsc, $dptc, $blservice, $blsite, $vlantag, $vlan100, $wlpb, $wigd, $ipv46pppoe, $wlanipv6, $rungui2, $imb_label, $imb_radio1, $imb_radio2, $select_ppp, _
		$select_macclone, $select_fqdn, $select_dhcp, $select_other, $nmap, $opt60, $opt61, $opt60vlan, $opt61vlan, $igmpv2bt, $igmpv3bt
;Other 2
Global $select_other2, $run_outher2, $select_pt, $pt_01, $pt_02, $select_rip, $ripv1chk, $ripv2bchk, $ripv2mchk, $ripv2bchk, $ripv2bsimplechk, $ripv2bmd5chk, $ripv2mchk, _
		$ripv2msimplechk, $ripv2mmd5chk, $select_rip_dhcp, $ripv1chk_dhcp, $ripv2bchk_dhcp, $ripv2mchk_dhcp, $ripv2bchk_dhcp, $ripv2bsimplechk_dhcp, $ripv2bmd5chk_dhcp, _
		$ripv2mchk_dhcp, $ripv2msimplechk_dhcp, $ripv2mmd5chk_dhcp, $select_rip_pppoe, $ripv1chk_pppoe, $ripv2bchk_pppoe, $ripv2mchk_pppoe, $ripv2bchk_pppoe, _
		$ripv2bsimplechk_pppoe, $ripv2bmd5chk_pppoe, $ripv2mchk_pppoe, $ripv2msimplechk_pppoe, $ripv2mmd5chk_pppoe, $select_ripng, $static_ripng, $dhcp_ripng, _
		$pppoe_ripng, $autoconf_ripng, $6to4_ripng, $6rd_ripng, $select_st, $CTC_T64803, $CTC_T38550
;GUI3
Global $rungui3, $select_gui3, $select_autodetect, $passthrough, $dhcp_detect, $autoconfig, $6to4_dectect, $6rd_dectect, $passthrough_result, $dhcp_detect_result, _
		$autoconfig_result, $6to4_dectect_result, $6rd_dectect_result, $mem_leak_box
;Edit
Global $editlist, $editmodelname, $addmodel, $delmodel, $add_result, $defip, $editsp1, $editsp2, $editsp3, $editacc, $editpw, $editauth, $save, $save_r, $menulist, _
		$ssid, $dataa1, $datab1, $dataa2, $datab2, $dataa3, $datab3, $dataa4, $datab4, $dataa5, $datab5, $dataa6, $datab6, $dataa7, $datab7, $dataa8, $datab8, $dataa9, _
		$datab9, $dataa10, $datab10, $dataa11, $datab11, $dataa12, $datab12, $dataa13, $datab13, $savedata, $save_result, $model, $support, $dataa14, $datab14, _
		$dataa15, $datab15, $temp_rule, $next_button, $Prev_button, $load_temp, $old_pw, $new_pw, $checkpw, $Ans1, $Ans2, $tmp_a = 0
;Console
Global $CmBoBaud = 115200, $sportSetError = '', $CmboDataBits = 8, $CmBoParity = "none", $CmBoStop = 1, $setflow = 2

;Browser
Global $User_Agent = "Mozilla/5.0 (Windows NT 6.1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/98.0.4758.102 Safari/537.36", $cookie=""

Local Const $sFont = "Comic Sans Ms"
$Font = "Arial Black"
$tool_ver = "2.4.3"

_check_expired()

Func _check_expired()
	$expired_day = int(StringReplace(_NowCalcDate(),"/",""))
	ConsoleWrite("expired_day = " & $expired_day & @CRLF)
	If $expired_day > 20270101 Then
		MsgBox(0,"Expired", "The tools has expired")
		Exit
	EndIf
EndFunc

Call("TopGUI")
Call("GUI1")
Call("GUI2")
call("GUI_other2")
call("GUI3")
Call("editgui")

GUISetState(@SW_SHOW)
main()

Func TopGUI()
	$Form1 = GUICreate("Auto Setup Netgear Tools (" & $tool_ver & ")", 1360, 690, -1, -1)

	Opt("TrayIconHide", 1)
	Opt("TrayMenuMode", 1)
	Opt("TrayOnEventMode", 1)
	TraySetOnEvent($TRAY_EVENT_PRIMARYUP, "tray")
	$Label_time = GUICtrlCreateLabel("", 1100, 6, 60, 20)
	AdlibRegister('_time', 1000)

	$help = GUICtrlCreateMenu("Help")
	$sp_dut = GUICtrlCreateMenuItem("Suppout List", $help)
	$hhelp = GUICtrlCreateMenuItem("Release", $help)
	$about = GUICtrlCreateMenuItem("About", $help)
	$ddbug = GUICtrlCreateMenu("Debug Mode")
	$en_debug = GUICtrlCreateMenuItem("Debug button Enable", $ddbug)
	$ds_debug = GUICtrlCreateMenuItem("Debug button Disable", $ddbug)
	$iiicheck = GUICtrlCreateMenu("INI File")
	$inicheck = GUICtrlCreateMenuItem("Check INI", $iiicheck)

	GUICtrlCreateLabel("CDRouter IP :", 980, 35, 70, 20)
	$cdrIP = _GUICtrlIpAddress_Create($Form1, 1050, 33, 95, 20)
	_GUICtrlIpAddress_Set ( $cdrIP, "192.168.1.254")
	;~ ST CDRouter
;~ 	_GUICtrlIpAddress_Set ( $cdrIP, "192.37.73.204")
	ConsoleWrite(_GUICtrlIpAddress_Get($cdrIP)&@CRLF)

	$dutlist = loaddutlist("Support DUT", 1)
	GUICtrlCreateLabel("Model Name :", 810, 35, 70, 20)
	$modelname = GUICtrlCreateCombo("", 880, 33, 90, 20, BitOR($CBS_DROPDOWN, $CBS_AUTOHSCROLL, $CBS_SORT, $WS_VSCROLL))
	GUICtrlSetData(-1, $dutlist); default
	GUICtrlCreateLabel("F/W Version :", 810, 60, 70, 20)
	$fw_ver = GUICtrlCreateInput("", 880, 58, 90, 20)
	GUICtrlCreateLabel("DUT Now IP :", 980, 60, 70, 20)
	$dutIPnow = _GUICtrlIpAddress_Create($Form1, 1050, 58, 95, 20)

	$reload = GUICtrlCreateButton("Reload", 880, 80, 80, 20)
	$checkip = GUICtrlCreateButton("Check IP", 1050, 80, 80, 20)

	GUIStartGroup()
	$Radio_Router = GUICtrlCreateRadio("Router", 980, 110, 60, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($Radio_Router), "wstr", 0, "wstr", 0)
	$Radio_VDSL = GUICtrlCreateRadio("VDSL", 980, 130, 60, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($Radio_VDSL), "wstr", 0, "wstr", 0)
	$Radio_ADSL = GUICtrlCreateRadio("ADSL", 980, 150, 60, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($Radio_ADSL), "wstr", 0, "wstr", 0)
	GUICtrlSetState($Radio_Router, $GUI_CHECKED)

	$resetdf = GUICtrlCreateCheckbox("Reset Default", 810, 110, 80, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($resetdf), "wstr", 0, "wstr", 0)
	$confdut = GUICtrlCreateCheckbox("Config DUT", 810, 130, 80, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($confdut), "wstr", 0, "wstr", 0)
	$cdrchk = GUICtrlCreateCheckbox("Run CDRouter", 810, 150, 80, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($cdrchk), "wstr", 0, "wstr", 0)
	$resetdf_value = loaddutlist("Default Config", 1)
	$confdut_value = loaddutlist("Default Config", 2)
	$cdrchk_value = loaddutlist("Default Config", 3)
	If $resetdf_value = 1 Then
		GUICtrlSetState($resetdf, $GUI_CHECKED)
	EndIf
	If $confdut_value = 1 Then
		GUICtrlSetState($confdut, $GUI_CHECKED)
	EndIf
	If $cdrchk_value = 1 Then
		GUICtrlSetState($cdrchk, $GUI_CHECKED)
	EndIf

	$mem_leak = GUICtrlCreateCheckbox("Mem Leak", 900, 110, 80, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($mem_leak), "wstr", 0, "wstr", 0)
	$http_on = GUICtrlCreateCheckbox("HTTP on", 900, 130, 80, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($http_on), "wstr", 0, "wstr", 0)
;~ 	new add wireless_list
	GUICtrlCreateLabel("LAN Type:", 1150, 38, 70, 20)
	$lantype_list = GUICtrlCreateCombo("",1210, 35, 80, 20)
	GUICtrlSetData(-1, "ethernet|smart_connect|2.4G|5G", "ethernet")
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($lantype_list), "wstr", 0, "wstr", 0)

;~ 	GUICtrlCreateLabel("2.4G channel:", 800, 170, 70, 20)

	$securitychkbox = GUICtrlCreateCheckbox("Main GUI WLAN Security Test", 1150, 60, 180, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($securitychkbox), "wstr", 0, "wstr", 0)
	
	$nonechkbox = GUICtrlCreateCheckbox("NONE", 1170, 80, 180, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($nonechkbox), "wstr", 0, "wstr", 0)

	$wpachkbox = GUICtrlCreateCheckbox("WPA", 1170, 100, 180, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($wpachkbox), "wstr", 0, "wstr", 0)

	$wpa2chkbox = GUICtrlCreateCheckbox("WPA2", 1170, 120, 180, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($wpa2chkbox), "wstr", 0, "wstr", 0)

	$wpaEnterprisechkbox = GUICtrlCreateCheckbox("WPA-Enterprise", 1170, 140, 180, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($wpaEnterprisechkbox), "wstr", 0, "wstr", 0)

	$wpa2Enterprisechkbox = GUICtrlCreateCheckbox("WPA2-Enterprise", 1170, 160, 180, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($wpa2Enterprisechkbox), "wstr", 0, "wstr", 0)




;~
	$Telnetbox1 = GUICtrlCreateCheckbox("Telnet", 1040, 110, 55, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($Telnetbox1), "wstr", 0, "wstr", 0)
	GUIStartGroup()
	$Telnet_debug = GUICtrlCreateRadio("Debug", 1095, 110, 50, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($Telnet_debug), "wstr", 0, "wstr", 0)
	$Telnet_cmd = GUICtrlCreateRadio("CMD", 1095, 130, 50, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($Telnet_cmd), "wstr", 0, "wstr", 0)
	$Telnet_ttl = GUICtrlCreateRadio("Console", 1095, 150, 55, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($Telnet_ttl), "wstr", 0, "wstr", 0)
	GUICtrlSetState($Telnet_debug, $GUI_CHECKED)

	$console_lable = GUICtrlCreateLabel("Serial Port",1040, 175, 50, 20)
	$console_port = GUICtrlCreateCombo("", 1090, 173, 65, 20, $CBS_DROPDOWNLIST)
	$console_port_list = _CommListPorts()
;~ 	$console_port_list = _ComListPorts()
;~ 	GUICtrlSetData($console_port, $console_port_list, $def_comport)
;~ 	GUICtrlSetData($console_port, $console_port_list, _CommPortConnection())
;~ 	_CommClosePort()
	GUICtrlSetState($console_lable, $GUI_HIDE)
	GUICtrlSetState($console_port, $GUI_HIDE)

	$region_list = GUICtrlCreateCombo("",1040, 130, 50, 20)
	GUICtrlSetData(-1, "||NA|WW|GR|PR|RU|BZ|IN|KO|JP|AU|CA|US|MX")
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($region_list), "wstr", 0, "wstr", 0)
	$chk_reboot = GUICtrlCreateCheckbox("Reboot", 1040, 150, 55, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($chk_reboot), "wstr", 0, "wstr", 0)

	$selectall = GUICtrlCreateButton("Select All", 810, 180, 110, 30)
	$deselectall = GUICtrlCreateButton("Deselect All", 810, 215, 110, 30)
	$runall = GUICtrlCreateButton("Run", 930, 200, 100, 45)
	GUICtrlSetFont(-1, 12, 400, 2, $Font)
	$stop = GUICtrlCreateCheckbox("Stop", 1040, 200, 100, 45, $BS_pushlike)
	GUICtrlSetFont(-1, 12, 400, 2, $Font)

	GUICtrlCreateGroup("", 805, 250, 200, 65)
	$factorydf = GUICtrlCreateButton("Factory Default", 810, 270, 90, 40)
	$blankstate = GUICtrlCreateButton("Blank State", 910, 270, 90, 40)
	$FDBSbox = GUICtrlCreateCheckbox("FD + BS", 810, 250, 60, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($FDBSbox), "wstr", 0, "wstr", 0)
	$reboot_dut = GUICtrlCreateButton("Reboot", 1010, 270, 90, 40)
	$testbtn = GUICtrlCreateButton("Test", 1110, 270, 30, 40)
	GUICtrlSetState($testbtn, $GUI_HIDE)
	$exit = GUICtrlCreateButton("Exit", 1030, 600, 100, 40)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)

	$testtime = GUICtrlCreateEdit("", 810, 320, 320, 270, BitOR($GUI_SS_DEFAULT_EDIT, $ES_READONLY), -1)
	GUICtrlSetLimit(-1, 0x7FFFFFFF)
	$clearlog = GUICtrlCreateButton("Clear Log", 810, 600, 100, 40)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)

	$debug_btn = GUICtrlCreateButton("Debug", 920, 600, 100, 40)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
;~ 	GUICtrlSetState(-1, $GUI_HIDE)

;~ 	$plinkcall_loop = GUICtrlCreateLabel("", 940, 620, 60, 20)
	$idTab = GUICtrlCreateTab(8, 8, 795, 580)

EndFunc   ;==>TopGUI

Func GUI1()
	GUICtrlCreateTabItem("Main")

	$select_gui1 = GUICtrlCreateCheckbox("This page selects all", 20, 40, 200, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_gui1), "wstr", 0, "wstr", 0)
    GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
	$rungui1 = GUICtrlCreateButton("Run Select", 250, 40, 110, 30)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$support_rm = GUICtrlCreateCheckbox("Support Remote Management", 600, 40, 170, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($support_rm), "wstr", 0, "wstr", 0)

	$select_ipv4 = GUICtrlCreateCheckbox("Auto Config DUT IPv4", 20, 90, 180, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_ipv4), "wstr", 0, "wstr", 0)
    GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
	$static_box = GUICtrlCreateCheckbox("", 20, 115, 20, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($static_box), "wstr", 0, "wstr", 0)
	$dhcp_box = GUICtrlCreateCheckbox("", 130, 115, 20, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($dhcp_box), "wstr", 0, "wstr", 0)
	$pppoe_box = GUICtrlCreateCheckbox("", 240, 115, 20, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($pppoe_box), "wstr", 0, "wstr", 0)
	$pptp_box = GUICtrlCreateCheckbox("", 350, 115, 20, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($pptp_box), "wstr", 0, "wstr", 0)
	$l2tp_box = GUICtrlCreateCheckbox("", 460, 115, 20, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($l2tp_box), "wstr", 0, "wstr", 0)
	$scale_box = GUICtrlCreateCheckbox("", 570, 115, 20, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($scale_box), "wstr", 0, "wstr", 0)
	$static = GUICtrlCreateButton("Static Mode", 40, 110, 80, 30)
	$dhcp = GUICtrlCreateButton("DHCP Mode", 150, 110, 80, 30)
	$pppoe = GUICtrlCreateButton("PPPoE Mode", 260, 110, 80, 30)
	$pptp = GUICtrlCreateButton("PPTP Mode", 370, 110, 80, 30)
	$l2tp = GUICtrlCreateButton("L2TP Mode", 480, 110, 80, 30)
	$scale = GUICtrlCreateButton("DMZ Scale", 590, 110, 80, 30)
	$nat_tcptimout=GUICtrlCreateCheckbox("Verify NAT TCP session timeout (nat_timeout_10)", 20, 150, 260, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($nat_tcptimout), "wstr", 0, "wstr", 0)

	$select_ipv6 = GUICtrlCreateCheckbox("Auto Config DUT IPv6", 20, 180, 180, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_ipv6), "wstr", 0, "wstr", 0)
    GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
	$v6sa_box = GUICtrlCreateCheckbox("", 20, 205, 20, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($v6sa_box), "wstr", 0, "wstr", 0)
	$v6sd_box = GUICtrlCreateCheckbox("", 20, 245, 20, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($v6sd_box), "wstr", 0, "wstr", 0)
	$v6aa_box = GUICtrlCreateCheckbox("", 130, 205, 20, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($v6aa_box), "wstr", 0, "wstr", 0)
	$v6ad_box = GUICtrlCreateCheckbox("", 130, 245, 20, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($v6ad_box), "wstr", 0, "wstr", 0)
	$v6da_box = GUICtrlCreateCheckbox("", 240, 205, 20, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($v6da_box), "wstr", 0, "wstr", 0)
	$v6dd_box = GUICtrlCreateCheckbox("", 240, 245, 20, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($v6dd_box), "wstr", 0, "wstr", 0)
	$v6pa_box = GUICtrlCreateCheckbox("", 350, 205, 20, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($v6pa_box), "wstr", 0, "wstr", 0)
	$v6pd_box = GUICtrlCreateCheckbox("", 350, 245, 20, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($v6pd_box), "wstr", 0, "wstr", 0)
	$v66a_box = GUICtrlCreateCheckbox("", 460, 205, 20, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($v66a_box), "wstr", 0, "wstr", 0)
	$v66d_box = GUICtrlCreateCheckbox("", 460, 245, 20, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($v66d_box), "wstr", 0, "wstr", 0)
	$v6ra_box = GUICtrlCreateCheckbox("", 570, 205, 20, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($v6ra_box), "wstr", 0, "wstr", 0)
	$v6rd_box = GUICtrlCreateCheckbox("", 570, 245, 20, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($v6rd_box), "wstr", 0, "wstr", 0)

	$v6sa = GUICtrlCreateButton("Fixed Auto", 40, 200, 80, 30)
	$v6sd = GUICtrlCreateButton("Fixed DHCP", 40, 240, 80, 30)
	$v6aa = GUICtrlCreateButton("Auto Auto", 150, 200, 80, 30)
	$v6ad = GUICtrlCreateButton("Auto DHCP", 150, 240, 80, 30)
	$v6da = GUICtrlCreateButton("DHCPv6 Auto", 260, 200, 80, 30)
	$v6dd = GUICtrlCreateButton("DHCPv6 DHCP", 260, 240, 80, 30)
	$v6pa = GUICtrlCreateButton("PPPoE Auto", 370, 200, 80, 30)
	$v6pd = GUICtrlCreateButton("PPPoE DHCP", 370, 240, 80, 30)
	$v66a = GUICtrlCreateButton("6to4 Auto", 480, 200, 80, 30)
	$v66d = GUICtrlCreateButton("6to4 DHCP", 480, 240, 80, 30)
	$v6ra = GUICtrlCreateButton("6rd Auto", 590, 200, 80, 30)
	$v6rd = GUICtrlCreateButton("6rd DHCP", 590, 240, 80, 30)
;~ Debug mode
	$debug_func = "Blank State|LAN Setup RIPv1|LAN Setup RIPv2B|LAN Setup RIPv2M|LAN Setup|WAN Setup IGMP|WAN Setup DMZ|WAN Static|WAN Static MAC|WAN DHCP|WAN PPPoE|WAN PPTP|WAN L2TP|Port Forwarding|Port Trigger|Port Trigger Time|Port Trigger Disable|Address Reservation|DynDNS|Static Route|IPv6Fixed Auto|IPv6Fixed DHCP|IPv6Autoconfig Auto|IPv6Autoconfig DHCP|IPv6DHCP Auto|IPv6DHCP DHCP|IPv6PPPoE Auto|IPv6PPPoE DHCP|IPv66to4 Auto|IPv66to4 DHCP|IPv66rd Auto|IPv66rd DHCP|Region WW|VLAN|VLAN 100|VLAN bridge|Reboot|Add VLAN|Wireless|Wireless Enable|Wireless Disable|Disable PMF|Disable MU-MIMO|Disable Beamforming|Port Forwarding CoExist|Port Trigger CoExist|Block Site|Block Services|Access Control|"
	$debug_funclist = GUICtrlCreateCombo("Reset Default", 350, 320, 140, 20, BitOR($CBS_DROPDOWN, $CBS_AUTOHSCROLL, $CBS_SORT, $WS_VSCROLL))
	GUICtrlSetData(-1, $debug_func)
	$debug_to = GUICtrlCreateButton("==>", 495, 320, 40, 25)
	$debug_list = GUICtrlCreateEdit("", 540, 320, 140, 240)
	$debug_clear = GUICtrlCreateButton("Clear", 495, 360, 40, 25)
	$debug = GUICtrlCreateButton("Debug Test", 700, 510, 90, 50)

	GUICtrlCreateLabel("Packetage Name :", 20, 320, 90, 20)
	$pkgname = GUICtrlCreateCombo("", 110, 318, 200, 20)
	GUICtrlCreateLabel("CDRouter config", 20, 340, 90, 20)
	GUIStartGroup()
	$debugcdr1 = GUICtrlCreateRadio("Default", 30, 360, 70, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($debugcdr1), "wstr", 0, "wstr", 0)
	$debugcdr2 = GUICtrlCreateRadio("Self-determined", 30, 380, 70, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($debugcdr2), "wstr", 0, "wstr", 0)
	GUICtrlSetState($debugcdr1, $GUI_CHECKED)
	$cdrconf = GUICtrlCreateCombo("", 100, 360, 150, 20)
	$cdredit = GUICtrlCreateEdit("", 40, 400, 210, 160)
	$cdrdebug = GUICtrlCreateButton("CDrouter Test", 260, 510, 90, 50)

EndFunc   ;==>GUI1

Func GUI2()
	GUICtrlCreateTabItem("Other")
	$select_gui2 = GUICtrlCreateCheckbox("This page selects all", 20, 40, 200, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_gui2), "wstr", 0, "wstr", 0)
    GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)

	$rungui2 = GUICtrlCreateButton("Run Select", 250, 40, 110, 30)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)

	$support_option6061 = GUICtrlCreateCheckbox("Support Option 60/61", 600, 40, 170, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($support_option6061), "wstr", 0, "wstr", 0)

	$select_ppp = GUICtrlCreateCheckbox("PPP Authentication Test", 20, 70, 200, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_ppp), "wstr", 0, "wstr", 0)
    GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
	$pppoe01 = GUICtrlCreateCheckbox("PPPoE PAP", 20, 90, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($pppoe01), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$pppoe02 = GUICtrlCreateCheckbox("PPPoE CHAP", 170, 90, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($pppoe02), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$pppoe03 = GUICtrlCreateCheckbox("PPPoE MSCHAP", 320, 90, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($pppoe03), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$pppoe04 = GUICtrlCreateCheckbox("PPPoE MSCHAPv2", 470, 90, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($pppoe04), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$pppoe05 = GUICtrlCreateCheckbox("PPPoE None", 620, 90, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($pppoe05), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$pptp01 = GUICtrlCreateCheckbox("PPTP PAP", 20, 110, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($pptp01), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$pptp02 = GUICtrlCreateCheckbox("PPTP CHAP", 170, 110, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($pptp02), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$pptp03 = GUICtrlCreateCheckbox("PPTP MSCHAP", 320, 110, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($pptp03), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$pptp04 = GUICtrlCreateCheckbox("PPTP MSCHAPv2", 470, 110, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($pptp04), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$pptp05 = GUICtrlCreateCheckbox("PPTP None", 620, 110, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($pptp05), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$l2tp01 = GUICtrlCreateCheckbox("L2TP PAP", 20, 130, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($l2tp01), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$l2tp02 = GUICtrlCreateCheckbox("L2TP CHAP", 170, 130, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($l2tp02), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$l2tp03 = GUICtrlCreateCheckbox("L2TP MSCHAP", 320, 130, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($l2tp03), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$l2tp04 = GUICtrlCreateCheckbox("L2TP MSCHAPv2", 470, 130, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($l2tp04), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$l2tp05 = GUICtrlCreateCheckbox("L2TP None", 620, 130, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($l2tp05), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)

;~ 	$select_rip = GUICtrlCreateCheckbox("RIP / IGMP Test", 20, 160, 200, 20)
	$select_igmp = GUICtrlCreateCheckbox("IGMP Test", 20, 160, 200, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_igmp), "wstr", 0, "wstr", 0)
    GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
;~ 	$ripv1chk = GUICtrlCreateCheckbox("RIPv1_both", 20, 180, 150, 20)
;~ 	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv1chk), "wstr", 0, "wstr", 0)
;~ 	GUICtrlSetFont(-1, 10, 400, 0, $Font)
;~ 	$ripv2bchk = GUICtrlCreateCheckbox("RIPv2B_both", 170, 180, 150, 20)
;~ 	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2bchk), "wstr", 0, "wstr", 0)
;~ 	GUICtrlSetFont(-1, 10, 400, 0, $Font)
;~ 	$ripv2bsimplechk = GUICtrlCreateCheckbox("RIPv2B_Simple", 320, 180, 150, 20)
;~ 	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2bsimplechk), "wstr", 0, "wstr", 0)
;~ 	GUICtrlSetFont(-1, 10, 400, 0, $Font)
;~ 	$ripv2bmd5chk = GUICtrlCreateCheckbox("RIPv2B_MD5", 470, 180, 150, 20)
;~ 	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2bmd5chk), "wstr", 0, "wstr", 0)
;~ 	GUICtrlSetFont(-1, 10, 400, 0, $Font)

;~ 	$ripv2mchk = GUICtrlCreateCheckbox("RIPv2M_both", 620, 180, 150, 20)
;~ 	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2mchk), "wstr", 0, "wstr", 0)
;~ 	GUICtrlSetFont(-1, 10, 400, 0, $Font)
;~ 	$ripv2msimplechk = GUICtrlCreateCheckbox("RIPv2M_Simple", 20, 200, 150, 20)
;~ 	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2msimplechk), "wstr", 0, "wstr", 0)
;~ 	GUICtrlSetFont(-1, 10, 400, 0, $Font)
;~ 	$ripv2mmd5chk = GUICtrlCreateCheckbox("RIPv2M_MD5", 170, 200, 150, 20)
;~ 	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2mmd5chk), "wstr", 0, "wstr", 0)
;~ 	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$igmpv2 = GUICtrlCreateCheckbox("IGMPv2", 20, 180, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($igmpv2), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$igmpv3 = GUICtrlCreateCheckbox("IGMPv3", 170, 180, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($igmpv3), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)

	$igmpv2bt = GUICtrlCreateCheckbox("IGMPv2(BT)", 320, 180, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($igmpv2bt), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$igmpv3bt = GUICtrlCreateCheckbox("IGMPv3(BT)", 470, 180, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($igmpv3bt), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)

	$select_macclone = GUICtrlCreateCheckbox("MAC Clone Test", 20, 230, 200, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_macclone), "wstr", 0, "wstr", 0)
    GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
	$mac_su = GUICtrlCreateCheckbox("Static/User", 20, 250, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($mac_su), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$mac_du = GUICtrlCreateCheckbox("DHCP/User", 170, 250, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($mac_du), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$mac_poeu = GUICtrlCreateCheckbox("PPPoE/User", 320, 250, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($mac_poeu), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$mac_ptpu = GUICtrlCreateCheckbox("PPTP/User", 470, 250, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($mac_ptpu), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$mac_l2u = GUICtrlCreateCheckbox("L2TP/User", 620, 250, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($mac_l2u), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$mac_spc = GUICtrlCreateCheckbox("Static/PC", 20, 270, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($mac_spc), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$mac_dpc = GUICtrlCreateCheckbox("DHCP/PC", 170, 270, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($mac_dpc), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$mac_poepc = GUICtrlCreateCheckbox("PPPoE/PC", 320, 270, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($mac_poepc), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$mac_ptppc = GUICtrlCreateCheckbox("PPTP/PC", 470, 270, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($mac_ptppc), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$mac_l2pc = GUICtrlCreateCheckbox("L2TP/PC", 620, 270, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($mac_l2pc), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)

	$select_fqdn = GUICtrlCreateCheckbox("FQDN Test", 20, 300, 200, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_fqdn), "wstr", 0, "wstr", 0)
    GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
	$fqdn_pptp1 = GUICtrlCreateCheckbox("PPTP DHCP FQDN", 20, 320, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($fqdn_pptp1), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$fqdn_pptp2 = GUICtrlCreateCheckbox("PPTP DHCP FQDN/Manual DNS", 170, 320, 250, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($fqdn_pptp2), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$fqdn_pptp3 = GUICtrlCreateCheckbox("PPTP Staitc FQDN/Manual DNS", 470, 320, 250, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($fqdn_pptp3), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$fqdn_l2tp1 = GUICtrlCreateCheckbox("L2TP DHCP FQDN", 20, 340, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($fqdn_l2tp1), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$fqdn_l2tp2 = GUICtrlCreateCheckbox("L2TP DHCP FQDN/Manual DNS", 170, 340, 250, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($fqdn_l2tp2), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$fqdn_l2tp3 = GUICtrlCreateCheckbox("L2TP Staitc FQDN/Manual DNS", 470, 340, 250, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($fqdn_l2tp3), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)

	$select_dhcp = GUICtrlCreateCheckbox("DHCP Test", 20, 370, 200, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_dhcp), "wstr", 0, "wstr", 0)
    GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
	$ds_dhcp = GUICtrlCreateCheckbox("Disable LAN DHCP", 20, 390, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ds_dhcp), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$classa = GUICtrlCreateCheckbox("LAN Class A", 170, 390, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($classa), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$classb = GUICtrlCreateCheckbox("LAN Class B", 320, 390, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($classb), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$imb1 = GUICtrlCreateCheckbox("IP MAC Binding 1", 470, 390, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($imb1), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$imb2 = GUICtrlCreateCheckbox("IP MAC Binding 2", 620, 390, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($imb2), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$opt33 = GUICtrlCreateCheckbox("DHCP Option33", 20, 410, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($opt33), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$opt121 = GUICtrlCreateCheckbox("DHCP Option121", 170, 410, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($opt121), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$opt249 = GUICtrlCreateCheckbox("DHCP Option249", 320, 410, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($opt249), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$opt60 = GUICtrlCreateCheckbox("DHCP Option60", 20, 430, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($opt60), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$opt61 = GUICtrlCreateCheckbox("DHCP Option61", 170, 430, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($opt61), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$opt60vlan = GUICtrlCreateCheckbox("Opt60 Vlan10", 320, 430, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($opt60vlan), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$opt61vlan = GUICtrlCreateCheckbox("Opt61 Vlan10", 470, 430, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($opt61vlan), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)

	$imb_label = GUICtrlCreateLabel("IP MAC Test :", 510, 410, 100, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($imb_label), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
	GUICtrlSetColor(-1, $COLOR_RED)
	GUIStartGroup()
	$imb_radio1 = GUICtrlCreateRadio("Board Data", 620, 410, 120, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($imb_radio1), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
	$imb_radio2 = GUICtrlCreateRadio("Language", 620, 430, 120, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($imb_radio2), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
	GUICtrlSetState($imb_radio1, $GUI_CHECKED)

	$select_other = GUICtrlCreateCheckbox("Other Test", 20, 470, 200, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_other), "wstr", 0, "wstr", 0)
    GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
	$ds_pt = GUICtrlCreateCheckbox("Disable PTrigger", 20, 490, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ds_pt), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$dptc = GUICtrlCreateCheckbox("DMZ PTrigger CoExist", 170, 490, 300, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($dptc), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$dvsc = GUICtrlCreateCheckbox("DMZ VService CoExist", 470, 490, 300, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($dvsc), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$blservice = GUICtrlCreateCheckbox("Block_Service", 20, 510, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($blservice), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$blsite = GUICtrlCreateCheckbox("Block_Sites_Always", 170, 510, 300, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($blsite), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$wigd = GUICtrlCreateCheckbox("WAN IP Gateway DiffSubnet", 470, 510, 300, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($wigd), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ipv46pppoe = GUICtrlCreateCheckbox("IPv4v6_PPPoE", 20, 530, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ipv46pppoe), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$wlanipv6 = GUICtrlCreateCheckbox("WLAN_IPv6_HTTP_FTP", 170, 530, 300, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($wlanipv6), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$vlantag = GUICtrlCreateCheckbox("VLAN_Tag_Default_Group", 470, 530, 300, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($vlantag), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$vlan100 = GUICtrlCreateCheckbox("VLAN 100 Group", 20, 550, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($vlan100), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$wlpb = GUICtrlCreateCheckbox("WAN/LAN Port1 Bridge", 170, 550, 300, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($wlpb), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$nmap = GUICtrlCreateCheckbox("Firewall / Nmap", 470, 550, 300, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($nmap), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)

EndFunc   ;==>GUI2

Func GUI_other2()
	GUICtrlCreateTabItem("Other 2")
	$select_other2 = GUICtrlCreateCheckbox("This page selects all", 20, 40, 200, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_other2), "wstr", 0, "wstr", 0)
    GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)

	$support_rip_auth = GUICtrlCreateCheckbox("Support RIP authentication", 600, 40, 170, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($support_rip_auth), "wstr", 0, "wstr", 0)

	$select_pt = GUICtrlCreateCheckbox("Pass-Through Test (PR/RU Region)", 20, 70, 300, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_pt), "wstr", 0, "wstr", 0)
    GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
	$pt_01 = GUICtrlCreateCheckbox("Disable Pass-Through", 20, 90, 250, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($pt_01), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$pt_02 = GUICtrlCreateCheckbox("Enable Pass-Through", 270, 90, 250, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($pt_02), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)

	$select_rip = GUICtrlCreateCheckbox("WAN Static / RIP Test", 20, 120, 200, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_rip), "wstr", 0, "wstr", 0)
    GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
	$ripv1chk = GUICtrlCreateCheckbox("RIPv1_both", 20, 140, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv1chk), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ripv2bchk = GUICtrlCreateCheckbox("RIPv2B_both", 170, 140, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2bchk), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ripv2bsimplechk = GUICtrlCreateCheckbox("RIPv2B_Simple", 320, 140, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2bsimplechk), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ripv2bmd5chk = GUICtrlCreateCheckbox("RIPv2B_MD5", 470, 140, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2bmd5chk), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ripv2mchk = GUICtrlCreateCheckbox("RIPv2M_both", 620, 140, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2mchk), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ripv2msimplechk = GUICtrlCreateCheckbox("RIPv2M_Simple", 20, 160, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2msimplechk), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ripv2mmd5chk = GUICtrlCreateCheckbox("RIPv2M_MD5", 170, 160, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2mmd5chk), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)

	$select_rip_dhcp = GUICtrlCreateCheckbox("WAN DHCP / RIP Test", 20, 180, 200, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_rip_dhcp), "wstr", 0, "wstr", 0)
    GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
	$ripv1chk_dhcp = GUICtrlCreateCheckbox("RIPv1_both", 20, 200, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv1chk_dhcp), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ripv2bchk_dhcp = GUICtrlCreateCheckbox("RIPv2B_both", 170, 200, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2bchk_dhcp), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ripv2bsimplechk_dhcp = GUICtrlCreateCheckbox("RIPv2B_Simple", 320, 200, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2bsimplechk_dhcp), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ripv2bmd5chk_dhcp = GUICtrlCreateCheckbox("RIPv2B_MD5", 470, 200, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2bmd5chk_dhcp), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ripv2mchk_dhcp = GUICtrlCreateCheckbox("RIPv2M_both", 620, 200, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2mchk_dhcp), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ripv2msimplechk_dhcp = GUICtrlCreateCheckbox("RIPv2M_Simple", 20, 220, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2msimplechk_dhcp), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ripv2mmd5chk_dhcp = GUICtrlCreateCheckbox("RIPv2M_MD5", 170, 220, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2mmd5chk_dhcp), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)

	$select_rip_pppoe = GUICtrlCreateCheckbox("WAN PPPoE / RIP Test", 20, 240, 200, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_rip_pppoe), "wstr", 0, "wstr", 0)
    GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
	$ripv1chk_pppoe = GUICtrlCreateCheckbox("RIPv1_both", 20, 260, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv1chk_pppoe), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ripv2bchk_pppoe = GUICtrlCreateCheckbox("RIPv2B_both", 170, 260, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2bchk_pppoe), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ripv2bsimplechk_pppoe = GUICtrlCreateCheckbox("RIPv2B_Simple", 320, 260, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2bsimplechk_pppoe), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ripv2bmd5chk_pppoe = GUICtrlCreateCheckbox("RIPv2B_MD5", 470, 260, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2bmd5chk_pppoe), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ripv2mchk_pppoe = GUICtrlCreateCheckbox("RIPv2M_both", 620, 260, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2mchk_pppoe), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ripv2msimplechk_pppoe = GUICtrlCreateCheckbox("RIPv2M_Simple", 20, 280, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2msimplechk_pppoe), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$ripv2mmd5chk_pppoe = GUICtrlCreateCheckbox("RIPv2M_MD5", 170, 280, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($ripv2mmd5chk_pppoe), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)

	$select_ripng = GUICtrlCreateCheckbox("IPv6 RIPng Test", 20, 310, 200, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_ripng), "wstr", 0, "wstr", 0)
	GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)

	$static_ripng = GUICtrlCreateCheckbox("Static RIPng", 20, 330, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($static_ripng), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$autoconf_ripng = GUICtrlCreateCheckbox("AutConfig RIPng", 170, 330, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($autoconf_ripng), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$dhcp_ripng= GUICtrlCreateCheckbox("DHCP RIPng", 320, 330, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($dhcp_ripng), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$pppoe_ripng = GUICtrlCreateCheckbox("PPPoE  RIPng", 470, 330, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($pppoe_ripng), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$6to4_ripng = GUICtrlCreateCheckbox("6to4 RIPng", 620, 330, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($6to4_ripng), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$6rd_ripng = GUICtrlCreateCheckbox("6rd RIPng", 20, 350, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($6rd_ripng), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)

	$select_st = GUICtrlCreateCheckbox("Netgear ST test case", 20, 380, 200, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_st), "wstr", 0, "wstr", 0)
	GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
	$CTC_T64803 = GUICtrlCreateCheckbox("CTC-T64803", 20, 400, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($CTC_T64803), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$CTC_T38550 = GUICtrlCreateCheckbox("CTC-T38550", 170, 400, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($CTC_T38550), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)

EndFunc   ;==>other2

Func GUI3()
	GUICtrlCreateTabItem("AutoDetect")

	$select_gui3 = GUICtrlCreateCheckbox("This page selects all", 20, 40, 200, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_gui3), "wstr", 0, "wstr", 0)
    GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)

	$rungui3 = GUICtrlCreateButton("Run Select", 250, 40, 110, 30)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)

	$select_autodetect = GUICtrlCreateCheckbox("IPv6 Auto Detect Test", 20, 70, 200, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($select_autodetect), "wstr", 0, "wstr", 0)
    GUICtrlSetColor(-1, 0x0000FF)
	GUICtrlSetFont(-1, 10, 400, 2, $Font)
	$passthrough = GUICtrlCreateCheckbox("Pass Through", 20, 90, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($passthrough), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$dhcp_detect = GUICtrlCreateCheckbox("DHCP", 420, 90, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($dhcp_detect), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$autoconfig = GUICtrlCreateCheckbox("Auto Config", 20, 120, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($autoconfig), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$6to4_dectect = GUICtrlCreateCheckbox("6to4", 420, 120, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($6to4_dectect), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$6rd_dectect = GUICtrlCreateCheckbox("6rd", 20, 150, 150, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($6rd_dectect), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)

	$passthrough_result = GUICtrlCreateLabel("", 180, 90, 200, 20)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$dhcp_detect_result = GUICtrlCreateLabel("", 580, 90, 200, 20)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$autoconfig_result = GUICtrlCreateLabel("", 180, 120, 200, 20)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$6to4_dectect_result = GUICtrlCreateLabel("", 580, 120, 200, 20)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)
	$6rd_dectect_result = GUICtrlCreateLabel("", 180, 150, 200, 20)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)

	;cat /proc/meminfo|grep SUnreclaim
	$memory = GUICtrlCreateButton("Memory Leak Get", 300, 200, 120,30)
	GUICtrlSetFont(-1, 9, 400, 1, $Font)
	$mem_label = GUICtrlCreateLabel("", 430, 205, 100,30)
	GUICtrlSetFont(-1, 10, 400, 1, $sFont)
	GUICtrlSetColor(-1, $COLOR_Blue)

	$mem_leak_box = GUICtrlCreateCheckbox("Memory Leak Stress Test", 20, 200, 220, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($mem_leak_box), "wstr", 0, "wstr", 0)
	GUICtrlSetFont(-1, 10, 400, 0, $Font)

EndFunc   ;==>GUI3

Func editgui()
	GUICtrlCreateTabItem("Ini Editor")
	$editlist = loaddutlist("Support DUT", 1)
	GUICtrlCreateLabel("Model Name :", 20, 50, 70, 20)
	$editmodelname = GUICtrlCreateCombo("", 90, 48, 90, 20, BitOR($CBS_DROPDOWN, $CBS_AUTOHSCROLL, $CBS_SORT, $WS_VSCROLL))
	GUICtrlSetData(-1, $editlist); default
	$addmodel = GUICtrlCreateButton("Add", 185, 48, 50, 20)
	$delmodel = GUICtrlCreateButton("delete", 235, 48, 50, 20)
	$add_result = GUICtrlCreateLabel("", 20, 75, 240, 20)
	GUICtrlSetFont(-1, 9, 300, 0, $Font)
	GUICtrlSetColor(-1, 0x0000FF)

	GUICtrlCreateGroup("", 295, 35, 500, 80)
	GUICtrlCreateLabel("Default IP:", 300, 50, 50, 20)
	$defip = GUICtrlCreateInput("", 300, 65, 90, 20)
	GUICtrlCreateLabel("SSID:", 300, 92, 30, 20)
	$ssid = GUICtrlCreateInput("", 330, 88, 100, 20)

	GUICtrlCreateLabel("Support ", 420, 50, 40, 20)
	$editsp1 = GUICtrlCreateCheckbox("Router", 460, 48, 50, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($editsp1), "wstr", 0, "wstr", 0)
	$editsp2 = GUICtrlCreateCheckbox("VDSL", 460, 68, 50, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($editsp2), "wstr", 0, "wstr", 0)
	$editsp3 = GUICtrlCreateCheckbox("ADSL", 460, 88, 50, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($editsp3), "wstr", 0, "wstr", 0)

	GUICtrlCreateLabel("Account :", 520, 50, 50, 20)
	$editacc = GUICtrlCreateInput("", 570, 48, 60, 18)
	GUICtrlCreateLabel("Ans 1", 640, 50, 30, 20)
	$Ans1 = GUICtrlCreateInput("", 670, 48, 40, 18)
	GUICtrlCreateLabel("Ans 2", 720, 50, 30, 20)
	$Ans2 = GUICtrlCreateInput("", 750, 48, 40, 18)
	GUICtrlCreateLabel("Password :", 520, 70, 50, 20)
	$editpw = GUICtrlCreateInput("", 570, 68, 80, 18)
	GUICtrlCreateLabel("Auth :", 520, 90, 50, 20)
	$editauth = GUICtrlCreateInput("", 570, 88, 150, 18, $ES_READONLY)

	$new_pw = GUICtrlCreateCheckbox("PW encrypt", 660, 68, 80, 20)
	DllCall("UxTheme.dll", "int", "SetWindowTheme", "hwnd", GUICtrlGetHandle($new_pw), "wstr", 0, "wstr", 0)

	$save = GUICtrlCreateButton("Save", 730, 88, 60, 20)
	$save_r = GUICtrlCreateLabel("", 740, 70, 60, 20)
	GUICtrlSetFont(-1, 9, 400, 0, $sFont)
	GUICtrlSetColor(-1, 0x0000FF)
	$next_button = GUICtrlCreateButton("Next", 380, 115, 70, 20)
	$Prev_button = GUICtrlCreateButton("Previous", 300, 115, 70, 20)
	GUICtrlSetState($Prev_button , $GUI_DISABLE)
	GUICtrlSetState($next_button , $GUI_DISABLE)
	GUICtrlSetState($Prev_button , $GUI_HIDE)
	GUICtrlSetState($next_button , $GUI_HIDE)

	GUICtrlCreateLabel("Function :", 20, 100, 50, 20)
	$menulist = GUICtrlCreateCombo("", 70, 98, 150, 20)
	$savedata = GUICtrlCreateButton("Save", 230, 100, 60, 20)
	$save_result = GUICtrlCreateLabel("", 210, 120, 80, 20, 2)
	GUICtrlSetFont(-1, 10, 600, 0, $sFont)
	GUICtrlSetColor(-1, 0x0000FF)

EndFunc   ;==>editgui

Func _Run_memoryleak()   ; Telnet
	If GUICtrlRead($Telnet_debug) = $GUI_CHECKED Then
		telnetonoff("Enable")
	ElseIf GUICtrlRead($Telnet_cmd) = $GUI_CHECKED Then
		telnetonoff_cmd()
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$account = loadini("Account Password", 1)
		$password = loadini("Account Password", 2)
		$telac = loadini("Telnet Setup", 6)
		$telpw = loadini("Telnet Setup", 7)
		ConsoleWrite("mem $Now_IP = " & $Now_IP &@CRLF)
		$try_temp = 0

		For $retry = 0 to 1
			$_sCmdLine= @ComSpec & " /c telnet "& $Now_IP &" -f mem_leak.txt"
			If @OSArch = "x64" Then
				DllCall("kernel32.dll", "boolean", "Wow64DisableWow64FsRedirection", "boolean", 1) ;~ Turns Off 64 Bit Redirection
					Run($_sCmdLine, "", @SW_HIDE)
				DllCall("kernel32.dll", "boolean", "Wow64DisableWow64FsRedirection", "boolean", 0) ;~ Turns Off 64 Bit Redirection
			Else
				Run($_sCmdLine, "", @SW_HIDE)
			EndIf
			Sleep (3000)
			If $telac = "yes" Then
				ControlSend("Telnet "&$Now_IP,"","",$account&"{ENTER}")
				Sleep(500)
			EndIf
				If $telpw = "yes" Then
				ControlSend("Telnet "&$Now_IP,"","",$password&"{ENTER}")
				Sleep(500)
			EndIf
			Sleep (3000)
			ControlSend("Telnet "&$Now_IP,"","","cat /proc/meminfo|grep SUnreclaim{ENTER}")
			Sleep (1000)
			ControlSend("Telnet "&$Now_IP,"","","exit{ENTER}")
			Sleep(1000)
			_Close_telnet()

			$mem_read = FileRead("mem_leak.txt")
			If $mem_read <> "" Then
				If StringInStr($mem_read, "kB") Then
					$mem_leak = _StringBetween($mem_read, 'SUnreclaim:', 'kB')
					$mem_leak = StringStripWS($mem_leak[0], 8)
					ConsoleWrite("mem_leak = " & $mem_leak &" kB"&@CRLF)
					GUICtrlSetData($testtime, "mem_leak = " & $mem_leak &" kB"&@CRLF, 1)
					Return $mem_leak
				Else
					$retry = $try_temp
					$try_temp = $try_temp + 1
					ConsoleWrite("********************* TRY = " & $try_temp & " **********************" &@CRLF)
				EndIf
			Else
				memoryleak_log(0, "Can not connect to telnet.")
			EndIf
		Next
	EndIf
EndFunc

Func memoryleak_log($leakid, $logtxt="")
	If GUICtrlRead($mem_leak) = $GUI_CHECKED Then
		ConsoleWrite("$leakid = " & $leakid & " $logtxt = " & $logtxt & @CRLF)
		Switch $leakid
			Case 0
				FileWriteLine(@WorkingDir&"\log\"& $mem_leak_log, $logtxt & @CRLF)
			Case 1
				FileWriteLine(@WorkingDir&"\log\"& $mem_leak_log, "After the Restore to Default - SUnreclaim : " & _Run_memoryleak() & " kB" & @CRLF)
			Case 2
				FileWriteLine(@WorkingDir&"\log\"& $mem_leak_log, "After DUT configure complete - SUnreclaim : " & _Run_memoryleak() & " kB" & @CRLF)
			Case 3
				FileWriteLine(@WorkingDir&"\log\"& $mem_leak_log, "After the CDRouter test - SUnreclaim : " & _Run_memoryleak() & " kB" & @CRLF)
			Case 4
				FileWriteLine(@WorkingDir&"\log\"& $mem_leak_log, "After delete DUT configure complete - SUnreclaim : " & _Run_memoryleak() & " kB" & @CRLF)
		EndSwitch
	EndIf
EndFunc

Func main()
	checkmodelname()
	While 1
		If GUICtrlRead($stop) = $GUI_CHECKED Then
			Sleep(1000)
			GUICtrlSetState($stop, $GUI_UNCHECKED)
		EndIf
		$msg = GUIGetMsg()
		Switch $msg
			Case $testbtn
;~ 				noauth()
;~ 				getfw_noauth()
				testbtn()
				
;~=============================================================================	
			Case $lantype_list
				If GUICtrlRead($lantype_list) = "ethernet" Then
				   GUICtrlSetState($securitychkbox, $GUI_DISABLE)
				   GUICtrlSetState($nonechkbox, $GUI_DISABLE)
				   GUICtrlSetState($wpachkbox, $GUI_DISABLE)
				   GUICtrlSetState($wpa2chkbox, $GUI_DISABLE)
				   GUICtrlSetState($wpaEnterprisechkbox, $GUI_DISABLE)
				   GUICtrlSetState($wpa2Enterprisechkbox, $GUI_DISABLE)
				EndIf

				If GUICtrlRead($lantype_list) = "smart_connect" Then
					GUICtrlSetState($securitychkbox, $GUI_ENABLE)
				EndIf

				If GUICtrlRead($lantype_list) = "2.4G" Then
					GUICtrlSetState($securitychkbox, $GUI_ENABLE)
				EndIf
;~
				If GUICtrlRead($lantype_list) = "5G" Then
					GUICtrlSetState($securitychkbox, $GUI_ENABLE)
				EndIf
				
;~=============================================================================		

			Case $securitychkbox
				If GUICtrlRead($securitychkbox) = $GUI_CHECKED Then
				   GUICtrlSetState($nonechkbox, $GUI_ENABLE)
				   GUICtrlSetState($wpachkbox, $GUI_ENABLE)
				   GUICtrlSetState($wpa2chkbox, $GUI_ENABLE)
				   GUICtrlSetState($wpaEnterprisechkbox, $GUI_ENABLE)
				   GUICtrlSetState($wpa2Enterprisechkbox, $GUI_ENABLE)
				Else
				   GUICtrlSetState($nonechkbox, $GUI_DISABLE)
				   GUICtrlSetState($wpachkbox, $GUI_DISABLE)
				   GUICtrlSetState($wpa2chkbox, $GUI_DISABLE)
				   GUICtrlSetState($wpaEnterprisechkbox, $GUI_DISABLE)
				   GUICtrlSetState($wpa2Enterprisechkbox, $GUI_DISABLE)
				EndIf


;~=============================================================================		

			Case $inicheck
				inicheck()

			Case $memory
;~ 				$msm_check=_Run_memoryleak()
;~ 				GUICtrlSetData($mem_label, $msm_check&" kB")
				WirelessSettings("enable")

			Case $modelname
				checkinifile()
				$model = GUICtrlRead($modelname)
				If FileExists("Netgear-" & $model & ".ini") Then
					checkdutip()
					If $Now_IP <> "" Then
;~ 						checkmodelname()
						$DF_IP = loaditem("DUT IP", "Default_IP")
						If $Now_IP <> 0 And $Now_IP <> "127.0.0.1" Then
							$pw = loaditem("Account Password", "Password")
							$auth = loaditem("Account Password", "auth")
							support()
							If String($day_after_login) = 'Yes' Then $cookie = ""
							If $httpauth = "Base64" Then
								If $base64_auth_token = "Yes" Then
									ConsoleWrite(" === getfw_noauth === " & @CRLF)
									getfw_noauth()
								Else
									ConsoleWrite(" === getfw === " & @CRLF)
									getfw()
								EndIf
							ElseIf $httpauth = "OAuth1" Then
								ConsoleWrite(" === ogetfw === " & @CRLF)
								ogetfw()
							Else
								ConsoleWrite(" === getfw === " & @CRLF)
								getfw()
							EndIf

						EndIf
						If $rrouter = 0 Then
							GUICtrlSetState($Radio_Router, $GUI_DISABLE)
						Else
							GUICtrlSetState($Radio_Router, $GUI_ENABLE)
						EndIf
						If $rvdsl = 0 Then
							GUICtrlSetState($Radio_VDSL, $GUI_DISABLE)
						Else
							GUICtrlSetState($Radio_VDSL, $GUI_ENABLE)
						EndIf
						If $radsl = 0 Then
							GUICtrlSetState($Radio_ADSL, $GUI_DISABLE)
						Else
							GUICtrlSetState($Radio_ADSL, $GUI_ENABLE)
						EndIf
						If $rsupportrm = 1 Then
							GUICtrlSetState($support_rm, $GUI_CHECKED)
						Else
							GUICtrlSetState($support_rm, $GUI_UNCHECKED)
						EndIf
						If $rsupportripauth = 1 Then
							GUICtrlSetState($support_rip_auth, $GUI_CHECKED)
						Else
							GUICtrlSetState($support_rip_auth, $GUI_UNCHECKED)
						EndIf
						If $rsupportoption6061 = 1 Then
							GUICtrlSetState($support_option6061, $GUI_CHECKED)
						Else
							GUICtrlSetState($support_option6061, $GUI_UNCHECKED)
						EndIf
					Else
						GUICtrlSetData($modelname, "")
						GUICtrlSetData($modelname, $dutlist)
					EndIf
					checkmodelname()
				Else
					MsgBox(0, "Error", "Error, not found configure files!!" & @CRLF & @CRLF & "Please create file name is " & "Netgear-" & $model & ".ini")
				EndIf

			Case $exit, $GUI_EVENT_CLOSE
				exitsave()
				Exit

			Case $http_on
				If GUICtrlRead($http_on) = $GUI_CHECKED Then
					http_on()
				EndIf

			Case $sp_dut
				MsgBox(0, "Support List", FileRead("Support-List.txt"))

			Case $hhelp
				MsgBox(0, "Release", "1.1.0 : Release auto config Netgear router tools for CDRouter test." & @CRLF _
				& "1.1.1 : DHCP mode setup RIPv2B and NAT Filtering configured to Open" & @CRLF _
				& "1.1.2 : Add Reload button, Reload Support DUT List." & @CRLF & "1.1.3 : Fixed some bugs." & @CRLF _
				& "1.1.4 : Add VLAN Enable." & @CRLF & "2.0.0 : Release, Add debug mode and ini editor." & @CRLF _
				& "2.0.1 : The blank state step is automatically added/removed." & @CRLF _
				& "2.0.2 : Add reset defalt and run cdrouter checkbox." & @CRLF & "2.0.3 : Fixed some bugs & compatible RAX120 V1.0.0.18."& @CRLF _
				& "2.0.4 : Fixed some issue."& @CRLF & "2.0.5 : Add IPv6 Auto Detect."& @CRLF &"2.0.6 : Add Enable/Disable NAT TCP timeout."& @CRLF _
				& "2.0.7 : Add Firewall / Nmap test case."& @CRLF & "2.0.8 : Remove VLAN and Add Boarddata modify."& @CRLF _
				& "2.0.9 : CDRouter DynDNS_10 fail."& @CRLF & "2.1.0 : Fix some issue and change GUI style."& @CRLF _
				& "2.1.1 : Add automatically generate HTTP authorization basic features."& @CRLF _
				& "2.1.2 : Auto save New password to INI file and blank state."& @CRLF _
				& "2.1.3 : Automatically clears the old log when the log is full."& @CRLF _
				& "2.1.4 : INI Editor adds modify SSID and blank state fix stop issue."& @CRLF _
				& "2.1.5 : Add Memory leak Test."& @CRLF _
				& "2.1.6 : Add IPSec/PPTP/L2TP Pass_Through Test."& @CRLF _
				& "2.1.7 : Fix some bugs."& @CRLF _
				& "2.1.8 : Add DHCP option 60/61, Add PR/RU pass-through(Other2) test case."& @CRLF _
				& "2.1.9 : Add using the telnetenable.exe tool to enable the telnet feature." & @CRLF _
				& "2.2.0 : Support WAX204 (V1.0.0.58) day_after_login." & @CRLF _
				& "2.2.1 : Support RAX10 password auth (blank state) modify." & @CRLF _
				& "2.2.2 : Fix telnet not support PR region. (change to RU)" & @CRLF _
				& "2.2.3 : Support WAX204 (V1.0.0.72) day_after_login." & @CRLF _
				& "2.2.4 : Added can use console to change the board data feature." & @CRLF _
				& "2.2.5 : Add enable/disable support Remote Management." & @CRLF _
				& "2.2.6 : Add sleeptime for port trigger/port forwarding/static route/address reservation/Block Service." & @CRLF _
				& "2.2.7 : Fix get timestam error. (RAX10 V1.0.1.79)" & @CRLF _
				& "2.2.8 : Add new features to check the ini file" & @CRLF _
				& "2.2.9 : Fix the model name contains space characters bug." & @CRLF _
				& "2.2.10 : Modify the console operating mode.(Teraterm is not required)" & @CRLF _
				& "2.2.11 : Add RIPv2 Simple and MD5 test." & @CRLF _
				& "2.2.12 : Add enable/disable Support Option 60/61 checkbox." & @CRLF _
				& "2.2.13 : Support RAX5 (oAuth)." & @CRLF _
				& "2.2.14 : Fix some bugs.(check auth mode)" & @CRLF _
				& "2.2.15 : Fix SXK30 http on issue."& @CRLF _
				& "2.2.16 : Fix RAX can't add vlan issue."& @CRLF _
				& "2.2.17 : Add Support MX region "& @CRLF _
				& "2.2.18 : Add WAN DHCP/PPPoE RIP test and IPv6 RIPng test."& @CRLF _
				& "2.2.19 : netgear ST test case."& @CRLF _
				& "2.2.20 : Fix blank state ts = 12345678 issue."& @CRLF _
				& "2.2.21 : Fix RAX10 blank state ts = 12345678 issue."& @CRLF _
				& "2.2.22 : Fix WAX204 timestemp format issue."& @CRLF _
				& "2.2.23 : Netgear SSO offline login."& @CRLF _
				& "2.2.24 : Answers are automatically filled into the ini file."& @CRLF _
				& "2.2.25 : Fixed Windows 10 base64 issue."& @CRLF _
				& "2.3.1 : Add OAUTH recognition algorithm."& @CRLF _
				& "2.3.2 : Fix answer1 and answer2 save issue."& @CRLF _
				& "2.3.3 : Fix the ST environment. Unable to get buddy ID issue."& @CRLF _
				& "2.3.4 : Support RAX70 jwt_local AUTH."& @CRLF _
				& "2.3.5 : Fix sometime post request error."& @CRLF _
				& "2.3.6 : Fix IPv6 6to4 and 6rd LAN No IP issue."& @CRLF _
				& "2.3.7 : Fixed some issues."& @CRLF _
				& "2.3.8 : Add Block Site / Block Services / Access Control function."& @CRLF _
				& "2.3.9 : Fix some bugs"& @CRLF _
				& "2.3.10 : Clear cookies."& @CRLF _
				& "2.4.1 : Support RAX10v2, [Support] add 'base64_auth_token=Yes'"& @CRLF _
				& "2.4.2 : Fix some bugs"& @CRLF _
				& "2.4.3 : Fix IGMPv2/v3 Script issue"& @CRLF _
				)

			Case $about
				MsgBox(0, "About", "Auto Setup Netgear Tools" & @LF & @LF & "Version " & $tool_ver & @LF & @LF & "Create by Andy Guo" & @LF & @LF & "Copyright(c) 2017-2025 by DNI SQAII")

			Case $FDBSbox
				If GUICtrlRead($FDBSbox) = $GUI_CHECKED Then
					GUICtrlSetState($blankstate, $GUI_DISABLE)
				Else
					GUICtrlSetState($blankstate, $GUI_ENABLE)
				EndIf
; GUI1
			Case $static
				$begin = TimerInit()
				_logs("Static Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($confdut) = $GUI_CHECKED Then
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
					Else
						If String($day_after_login) = 'Yes' Then $cookie = ""
					EndIf
;~ 					Wireless_Setup("smart_connect")
					LAN_Setup("RIPv2M")
					WAN_Setup("IGMP")
					PortForwarding()
					PortTrigger("PT")
					PortTriggerSetup("Enable")
					DynDNS("ON")
					StaticRoute()
					WAN_Static("default")
				EndIf
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdrrun("Static Mode") ;Static Mode /DHCP Mode/PPPoE Mode/PPTP Mode/L2TP Mode/DMZ Scale/Fixed Auto/Fixed DHCP/Autoconfig Auto
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $static_box
				If GUICtrlRead($static_box) =  $GUI_CHECKED Then
					GUICtrlSetState($nat_tcptimout, $GUI_ENABLE)
				Else
					GUICtrlSetState($nat_tcptimout, $GUI_DISABLE)
				EndIf

			Case $dhcp
				$begin = TimerInit()
				_logs("DHCP Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($confdut) = $GUI_CHECKED Then
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
					Else
						If String($day_after_login) = 'Yes' Then $cookie = ""
					EndIf
;~ 					Wireless_Setup("2.4G")
					LAN_Setup("RIPv2B")
					WAN_Setup("Open")
					PortForwarding()
					PortTrigger("PT")
					PortTriggerSetup("Enable")
					DynDNS("ON")
					StaticRoute()
					WAN_DHCP("default")
				EndIf
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdrrun("DHCP Mode")
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $pppoe
				$begin = TimerInit()
				_logs("PPPoE Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($confdut) = $GUI_CHECKED Then
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
					Else
						If String($day_after_login) = 'Yes' Then $cookie = ""
					EndIf
					WAN_Setup("IGMP")
					PortForwarding()
					PortTrigger("PT")
					PortTriggerSetup("Enable")
					DynDNS("ON")
					StaticRoute()
					WAN_PPPoE("AlwaysOn") ;"AlwaysOn" / "default"
				EndIf
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdrrun("PPPoE Mode")
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $pptp
				$begin = TimerInit()
				_logs("PPTP Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($confdut) = $GUI_CHECKED Then
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
					Else
						If String($day_after_login) = 'Yes' Then $cookie = ""
					EndIf
					WAN_Setup("IGMP")
					PortForwarding()
					PortTrigger("PT")
					PortTriggerSetup("Enable")
					DynDNS("ON")
					StaticRoute()
					WAN_PPTP("AlwaysOn")
				EndIf
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdrrun("PPTP Mode")
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $l2tp
				$begin = TimerInit()
				_logs("L2TP Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($confdut) = $GUI_CHECKED Then
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
					Else
						If String($day_after_login) = 'Yes' Then $cookie = ""
					EndIf
					WAN_Setup("IGMP")
					PortForwarding()
					PortTrigger("PT")
					PortTriggerSetup("Enable")
					DynDNS("ON")
					StaticRoute()
					WAN_L2TP("AlwaysOn")
				EndIf
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdrrun("L2TP Mode")
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $scale
				$begin = TimerInit()
				_logs("DMZ/Scaling Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($confdut) = $GUI_CHECKED Then
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
					Else
						If String($day_after_login) = 'Yes' Then $cookie = ""
					EndIf
					WAN_Setup("DMZ")
					Reservation()
					WAN_Static("user")
				EndIf
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdrrun("DMZ Scale")
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $v6sa
				$begin = TimerInit()
				_logs("IPv6 Static/Auto Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($confdut) = $GUI_CHECKED Then
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
					Else
						If String($day_after_login) = 'Yes' Then $cookie = ""
					EndIf
					WAN_Static("default")
					IPv6_Setup("IPv6 Fixed", "auto")
				EndIf
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdrrun("Fixed Auto")
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $v6sd
				$begin = TimerInit()
				_logs("IPv6 Static/DHCP Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($confdut) = $GUI_CHECKED Then
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
					Else
						If String($day_after_login) = 'Yes' Then $cookie = ""
					EndIf
					WAN_Static("default")
					IPv6_Setup("IPv6 Fixed", "dhcp")
				EndIf
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdrrun("Fixed DHCP")
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $v6aa
				$begin = TimerInit()
				_logs("IPv6 Autoconfig/Auto Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($confdut) = $GUI_CHECKED Then
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
					Else
						If String($day_after_login) = 'Yes' Then $cookie = ""
					EndIf
					WAN_Static("default")
					IPv6_Setup("IPv6 AutoConfig", "auto")
				EndIf
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdrrun("Autoconfig Auto")
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $v6ad
				$begin = TimerInit()
				_logs("IPv6 Autoconfig/DHCP Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($confdut) = $GUI_CHECKED Then
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
					Else
						If String($day_after_login) = 'Yes' Then $cookie = ""
					EndIf
					WAN_Static("default")
					IPv6_Setup("IPv6 AutoConfig", "dhcp")
				EndIf
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdrrun("Autoconfig DHCP")
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $v6da
				$begin = TimerInit()
				_logs("IPv6 DHCP/Auto Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($confdut) = $GUI_CHECKED Then
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
					Else
						If String($day_after_login) = 'Yes' Then $cookie = ""
					EndIf
					WAN_Static("default")
					IPv6_Setup("IPv6 DHCPv6", "auto")
				EndIf
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdrrun("DHCPv6 Auto")
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $v6dd
				$begin = TimerInit()
				_logs("IPv6 DHCP/DHCP Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($confdut) = $GUI_CHECKED Then
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
					Else
						If String($day_after_login) = 'Yes' Then $cookie = ""
					EndIf
					WAN_Static("default")
					IPv6_Setup("IPv6 DHCPv6", "dhcp")
				EndIf
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdrrun("DHCPv6 DHCP")
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $v6pa
				$begin = TimerInit()
				_logs("IPv6 PPPoE/Auto Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($confdut) = $GUI_CHECKED Then
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
					Else
						If String($day_after_login) = 'Yes' Then $cookie = ""
					EndIf
					WAN_Static("default")
					IPv6_Setup("IPv6 PPPoE", "auto")
				EndIf
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdrrun("PPPoE Auto")
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $v6pd
				$begin = TimerInit()
				_logs("IPv6 PPPoE/DHCP Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($confdut) = $GUI_CHECKED Then
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
					Else
						If String($day_after_login) = 'Yes' Then $cookie = ""
					EndIf
					WAN_Static("default")
					IPv6_Setup("IPv6 PPPoE", "dhcp")
				EndIf
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdrrun("PPPoE DHCP");6to4 Auto/6to4 DHCP/6rd Auto/6rd DHCP
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $v66a
				$begin = TimerInit()
				_logs("IPv6 6to4/Auto Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($confdut) = $GUI_CHECKED Then
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
					Else
						If String($day_after_login) = 'Yes' Then $cookie = ""
					EndIf
					WAN_Static("default")
					IPv6_Setup("IPv6 6to4", "auto")
				EndIf
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdrrun("6to4 Auto")
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $v66d
				$begin = TimerInit()
				_logs("IPv6 6to4/DHCP Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($confdut) = $GUI_CHECKED Then
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
					Else
						If String($day_after_login) = 'Yes' Then $cookie = ""
					EndIf
					WAN_Static("default")
					IPv6_Setup("IPv6 6to4", "dhcp")
				EndIf
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdrrun("6to4 DHCP")
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $v6ra
				$begin = TimerInit()
				_logs("IPv6 6rd/Auto Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($confdut) = $GUI_CHECKED Then
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
					Else
						If String($day_after_login) = 'Yes' Then $cookie = ""
					EndIf
					WAN_DHCP("default")
					IPv6_Setup("IPv6 6rd", "auto")
				EndIf
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdrrun("6rd Auto")
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $v6rd
				$begin = TimerInit()
				_logs("IPv6 6rd/DHCP Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($confdut) = $GUI_CHECKED Then
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
					Else
						If String($day_after_login) = 'Yes' Then $cookie = ""
					EndIf
					WAN_DHCP("default")
					IPv6_Setup("IPv6 6rd", "dhcp")
				EndIf
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdrrun("6rd DHCP")
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $checkip
				checkdutip()

			Case $rungui1
				If GUICTRLRead($mem_leak_box) = $GUI_CHECKED Then
					$mem_leak_log = GUICtrlRead($modelname)&"_"&GUICtrlRead($fw_ver)& "_"& time2file() &".txt"
					ConsoleWrite($mem_leak_log &@CRLF)
					If Not FileExists(@WorkingDir&"\log\"& $mem_leak_log) Then
						_FileCreate(@WorkingDir&"\log\"& $mem_leak_log)
					EndIf
					memoryleak_log(0, "======== " & GUICtrlRead($modelname) & " " & GUICtrlRead($fw_ver) & " ========")
				EndIf
				$check_cdrouterip = _check_cdrouter_ip()
				If $check_cdrouterip = 1 Then
					rungui1()
					GUICtrlSetData("All tests have been completed." & @TAB, 1)
				EndIf

			Case $rungui2
				If GUICTRLRead($mem_leak_box) = $GUI_CHECKED Then
					$mem_leak_log = GUICtrlRead($modelname)&"_"&GUICtrlRead($fw_ver)& "_"& time2file() &".txt"
					ConsoleWrite($mem_leak_log &@CRLF)
					If Not FileExists(@WorkingDir&"\log\"& $mem_leak_log) Then
						_FileCreate(@WorkingDir&"\log\"& $mem_leak_log)
					EndIf
					memoryleak_log(0, "======== " & GUICtrlRead($modelname) & " " & GUICtrlRead($fw_ver) & " ========")
				EndIf
				$check_cdrouterip = _check_cdrouter_ip()
				If $check_cdrouterip = 1 Then
					rungui2()
					GUICtrlSetData("All tests have been completed." & @TAB, 1)
				EndIf

			Case $rungui3
				If GUICTRLRead($mem_leak_box) = $GUI_CHECKED Then
					$mem_leak_log = GUICtrlRead($modelname)&"_"&GUICtrlRead($fw_ver)& "_"& time2file() &".txt"
					ConsoleWrite($mem_leak_log &@CRLF)
					If Not FileExists(@WorkingDir&"\log\"& $mem_leak_log) Then
						_FileCreate(@WorkingDir&"\log\"& $mem_leak_log)
					EndIf
					memoryleak_log(0, "======== " & GUICtrlRead($modelname) & " " & GUICtrlRead($fw_ver) & " ========")
				EndIf
				$check_cdrouterip = _check_cdrouter_ip()
				If $check_cdrouterip = 1 Then
					clear_gui3()
					rungui3()
					GUICtrlSetData("All tests have been completed." & @TAB, 1)
				EndIf
			

			Case $runall
				If String($day_after_login) = 'Yes' Then $cookie = ""
				If GUICTRLRead($mem_leak_box) = $GUI_CHECKED Then
					$mem_leak_log = GUICtrlRead($modelname)&"_"&GUICtrlRead($fw_ver)& "_"& time2file() &".txt"
					ConsoleWrite($mem_leak_log &@CRLF)
					If Not FileExists(@WorkingDir&"\log\"& $mem_leak_log) Then
						_FileCreate(@WorkingDir&"\log\"& $mem_leak_log)
					EndIf
					memoryleak_log(0, "======== " & GUICtrlRead($modelname) & " " & GUICtrlRead($fw_ver) & " ========")
				EndIf
				$Now_IP=_GUICtrlIpAddress_Get($dutIPnow)
				
					;20250520 add=======================================
				Local $wireless = GUICtrlRead($lantype_list)
				If ($wireless = "smart_connect" Or $wireless = "2.4G" Or $wireless = "5G") And GUICtrlRead($securitychkbox) = $GUI_CHECKED Then
					If GUICtrlRead($nonechkbox) = $GUI_CHECKED Then
						rungui1("none")
						ConsoleWrite("1KK"&@CRLF)
					EndIf

					If GUICtrlRead($wpachkbox) = $GUI_CHECKED Then
						rungui1("wpa")
						ConsoleWrite("2KK"&@CRLF)

					EndIf

					If GUICtrlRead($wpa2chkbox) = $GUI_CHECKED Then
						rungui1("wpa2")
						ConsoleWrite("3KK"&@CRLF)

					EndIf

					If GUICtrlRead($wpaEnterprisechkbox) = $GUI_CHECKED Then
						rungui1("wpaEnterprise")
						ConsoleWrite("4KK"&@CRLF)

					EndIf

					If GUICtrlRead($wpa2Enterprisechkbox) = $GUI_CHECKED Then
						rungui1("wpa2Enterprise")
						ConsoleWrite("5KK"&@CRLF)

					EndIf
					
				ElseIf ($wireless = "smart_connect" Or $wireless = "2.4G" Or $wireless = "5G") And GUICtrlRead($securitychkbox) = $GUI_UNCHECKED Then
					clear_gui3()
					rungui1("wpa")  ;Wireless_Setup() includes auto-PSK: WPA and WPA2
					rungui2()
					run_other2()
					rungui3()
				Else
					clear_gui3()
					rungui1()  ;Wireless_Setup() includes auto-PSK: WPA and WPA2
					rungui2()
					run_other2()
					rungui3()
				EndIf
					;=========================================================		
				GUICtrlSetData("All tests have been completed." & @TAB, 1)

			Case $Telnetbox1
				If GUICtrlRead($Telnetbox1) = $GUI_CHECKED Then
					If GUICtrlRead($Telnet_debug) = $GUI_CHECKED Then
						telnetonoff("Enable")
					Else
						telnetonoff_cmd()
					EndIf
					GUICtrlSetState($Telnetbox1, $GUI_UNCHECKED)
				EndIf

			Case $Telnet_ttl
				GUICtrlSetState($Telnetbox1, $GUI_DISABLE)
				GUICtrlSetState($console_lable, $GUI_SHOW)
				GUICtrlSetState($console_port, $GUI_SHOW)
				GUICtrlSetData($console_port, "")
				If loaditem("DUT IP", "Console port") = "" Then
					GUICtrlSetData($console_port, $console_port_list, _CommPortConnection())
				Else
					GUICtrlSetData($console_port, $console_port_list, loaditem("DUT IP", "Console port"))
				EndIf

			Case $Telnet_debug
				GUICtrlSetState($Telnetbox1, $GUI_ENABLE)
				GUICtrlSetState($console_lable, $GUI_HIDE)
				GUICtrlSetState($console_port, $GUI_HIDE)

			Case $Telnet_cmd
				GUICtrlSetState($Telnetbox1, $GUI_ENABLE)
				GUICtrlSetState($console_lable, $GUI_HIDE)
				GUICtrlSetState($console_port, $GUI_HIDE)

			Case $clearlog
				GUICtrlSetData($testtime, "")

			Case $reload
				If String($day_after_login) = 'Yes' Then $cookie = ""
				$dutlist = loaddutlist("Support DUT", 1)
				GUICtrlSetData($modelname, ""); default
				GUICtrlSetData($modelname, $dutlist); default
				GUICtrlSetData($fw_ver, ""); default
				_GUICtrlIpAddress_ClearAddress($dutIPnow); default
				checkmodelname()

			Case $debug_to
				GUICtrlSetData($debug_list, GUICtrlRead($debug_funclist) & @CRLF, 1)

			Case $debug_clear
				GUICtrlSetData($debug_list, "")

			Case $debug
				If String($day_after_login) = 'Yes' Then
					ConsoleWrite("Cookie clear......." & @CRLF)
					$cookie = ""
				EndIf
				$begin = TimerInit()
				_logs("Debug Mode Test" & @CRLF)
				$texttmp = StringSplit(GUICtrlRead($debug_list), @CRLF)
				For $i = 1 To $texttmp[0]
					If $texttmp[$i] = "" Then
					Else
						runmain($texttmp[$i])
					EndIf
				Next
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)

			Case $en_debug
				GUICtrlSetState($debug, $GUI_ENABLE)
				GUICtrlSetState($debug_funclist, $GUI_ENABLE)
				GUICtrlSetState($debug_to, $GUI_ENABLE)
				GUICtrlSetState($debug_list, $GUI_ENABLE)
				GUICtrlSetState($debug_clear, $GUI_ENABLE)
				GUICtrlSetState($en_debug, $GUI_DISABLE)
				GUICtrlSetState($ds_debug, $GUI_ENABLE)
				GUICtrlSetState($cdrconf, $GUI_ENABLE)
				GUICtrlSetState($pkgname, $GUI_ENABLE)
				GUICtrlSetState($cdrdebug, $GUI_ENABLE)
				GUICtrlSetState($debugcdr1, $GUI_ENABLE)
				GUICtrlSetState($debugcdr2, $GUI_ENABLE)
				cdrconf_menu()

			Case $ds_debug
				GUICtrlSetState($debug, $GUI_DISABLE)
				GUICtrlSetState($debug_funclist, $GUI_DISABLE)
				GUICtrlSetState($debug_to, $GUI_DISABLE)
				GUICtrlSetState($debug_clear, $GUI_DISABLE)
				GUICtrlSetState($debug_list, $GUI_DISABLE)
				GUICtrlSetState($ds_debug, $GUI_DISABLE)
				GUICtrlSetState($cdrconf, $GUI_DISABLE)
				GUICtrlSetState($cdredit, $GUI_DISABLE)
				GUICtrlSetState($pkgname, $GUI_DISABLE)
				GUICtrlSetState($cdrdebug, $GUI_DISABLE)
				GUICtrlSetState($debugcdr1, $GUI_DISABLE)
				GUICtrlSetState($debugcdr2, $GUI_DISABLE)
				GUICtrlSetState($en_debug, $GUI_ENABLE)

			Case $debugcdr1
				GUICtrlSetState($cdrconf, $GUI_ENABLE)
				GUICtrlSetState($cdredit, $GUI_DISABLE)

			Case $debugcdr2
				GUICtrlSetState($cdrconf, $GUI_DISABLE)
				GUICtrlSetState($cdredit, $GUI_ENABLE)

			Case $cdrdebug
				cdrrundebug()

			Case $factorydf
				If GUICtrlRead($FDBSbox) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
				Else
					Reset_Default()
				EndIf

			Case $reboot_dut
				If GUICtrlRead($chk_reboot) = $GUI_CHECKED Then
					If GUICtrlRead($Telnet_ttl) = 1 Then
						comm_reboot()
					Else
						telnet_reboot()
					EndIf
				Else
					dut_reboot()
				EndIf

			Case $blankstate
				Blank_State()

			Case $selectall
				selectall()

			Case $deselectall
				deselectall()

			Case $select_gui1
				selectgui1()

			Case $select_ipv4
				select_ipv4()

			Case $select_ipv6
				select_ipv6()

			Case $select_gui2
				selectgui2()

			Case $select_gui3
				selectgui3()

			Case $select_ppp
				select_ppp()

			Case $select_rip
				select_rip()

			Case $select_rip_dhcp
				select_rip_dhcp()

			Case $select_rip_pppoe
				select_rip_pppoe()

			Case $select_ripng
				select_ripng()

			Case $select_st
				select_st()

			Case $select_igmp
				select_igmp()

			Case $select_macclone
				select_macclone()

			Case $select_fqdn
				select_fqdn()

			Case $select_dhcp
				select_dhcp()

			Case $select_other
				select_other()
			;Other 2 page
			Case $select_other2
				select_other2()

			Case $select_pt
				select_pt()
			;GUI3
			Case $select_autodetect
				select_autodetect()

			Case $region_list
				telnetdut(GUICtrlRead($region_list))

			Case $stop
				If GUICtrlRead($stop) = $GUI_CHECKED Then
					GUICtrlSetState($stop, $GUI_UNCHECKED)
				EndIf

;================================================================================================================
;~ 	  	Case $GUI_EVENT_MINIMIZE
;~ 			GUISetState(@SW_HIDE, $Form1)
;~ 		 	Opt("TrayIconHide", 0)

				;Edit
			Case $editmodelname
				$Test = StringReplace($editlist, GUICtrlRead($editmodelname) & "|", "")
				func_menu()
				$checkpw = checkpw()
				$edithttpauth = editloaditem("Support", "httpauth")
				ConsoleWrite("AUTH A = " & $edithttpauth &@CRLF)
				loaddef()
;~ 				loadssid()
;~ 				cleardata()

			Case $delmodel
				GUICtrlSetData($menulist, "")
				GUICtrlSetData($add_result, "")
				If GUICtrlRead($editmodelname) = "" Then
					GUICtrlSetData($add_result, "Please select a model name.")
				Else
					$Test = StringReplace($editlist, GUICtrlRead($editmodelname) & "|", "")
					delini("Support DUT", 1, $Test)
					$editlist = loaddutlist("Support DUT", 1)
					GUICtrlSetData($editmodelname, ""); default
					GUICtrlSetData($editmodelname, $editlist); default
					cleardata()
					cleardef()
					GUICtrlSetData($add_result, "Remove from lise, INI file remains in disk.")
				EndIf

			Case $addmodel
				GUICtrlSetData($add_result, "")
				$a_name = GUICtrlRead($editmodelname)
				If $a_name = "" Then
					GUICtrlSetData($add_result, "Please input a model name.")
				Else
					$mmname = StringSplit($editlist, "|")
					$temp = ""
					For $i = 1 To $mmname[0]
;~ 					ConsoleWrite("$Name[" & $i & "] - " & $mmname[$i]&@CR)
						If $a_name = $mmname[$i] Then
							GUICtrlSetData($add_result, "The file name have already existed")
							$temp = "yes"
							ExitLoop
						EndIf
					Next
					If $temp = "" Then
						$data = $editlist & $a_name & "|"
						If FileExists("NETGEAR-" & GUICtrlRead($editmodelname) & ".ini") Then
							IniWrite("SupportDUT.ini", "Support DUT", "List", $data)
							$overwrite = MsgBox(4, "", "OverWrite")
							If $overwrite = 6 Then
								FileCopy("Netgear-default.ini", "NETGEAR-" & GUICtrlRead($editmodelname) & ".ini", $FC_OVERWRITE)
								GUICtrlSetData($add_result, "Overwrite OK!.")
							EndIf
						Else
							IniWrite("SupportDUT.ini", "Support DUT", "List", $data)
							FileCopy("Netgear-default.ini", "NETGEAR-" & GUICtrlRead($editmodelname) & ".ini", $FC_OVERWRITE)
							GUICtrlSetData($add_result, "Create OK!.")
						EndIf
					EndIf
					$editlist = loaddutlist("Support DUT", 1)
					GUICtrlSetData($editmodelname, ""); default
					GUICtrlSetData($editmodelname, $editlist, $a_name); default
					func_menu()
					loaddef()
				EndIf

			Case $save
				save()
				If GUICtrlRead($menulist) <> "" Then
					loaddata()
					If GUICtrlRead($menulist) = "Blank State_cycle" Then
						$bsc = GUICtrlRead($datab1)
					EndIf
				EndIf

			Case $savedata
				savedata()
				If GUICtrlRead($menulist) = "Blank State_cycle" Then
					If GUICtrlRead($datab1) < $bsc Then
						For $newbsc = (GUICtrlRead($datab1) + 1) To $bsc
							IniDelete("Netgear-" & $model & ".ini", "Blank State" & $newbsc)
						Next
						$bsc = GUICtrlRead($datab1)

					ElseIf GUICtrlRead($datab1) > $bsc Then
						For $newbsc = ($bsc + 1) To GUICtrlRead($datab1)
							IniWrite("Netgear-" & $model & ".ini", "Blank State" & $newbsc, "webpage", "")
							IniWrite("Netgear-" & $model & ".ini", "Blank State" & $newbsc, "referweb", "")
							IniWrite("Netgear-" & $model & ".ini", "Blank State" & $newbsc, "submit0", "")
							FileWriteLine("Netgear-" & $model & ".ini", "")
						Next
						$bsc = GUICtrlRead($datab1)
					EndIf
					func_menu()
					GUICtrlSetData($menulist, "Blank State_cycle")
				EndIf

			Case $menulist
				$load_temp = 0
				loaddata()
				If GUICtrlRead($menulist) = "Blank State_cycle" Then
					$bsc = GUICtrlRead($datab1)
				EndIf

			Case $editacc
				ConsoleWrite("AUTH = " & $edithttpauth &@CRLF)
				If $edithttpauth = "OAuth1" Then
					;OAuth Encode
					$oauth_B64E = "u=" & base64(Chr(Random(48,57,1))& base64(GUICtrlRead($editacc))&Chr(Random(48,57,1)))&"&" & "p=" & base64(Chr(Random(48,57,1))& base64(GUICtrlRead($editpw))&Chr(Random(48,57,1)))
					GUICtrlSetData($editauth, $oauth_B64E)
					ConsoleWrite($oauth_B64E &@CRLF)
					;Decode
					$temp_decode1 = StringSplit($oauth_B64E,"&")
					$str_ac= BinaryToString(base64(StringTrimRight(StringTrimLeft(BinaryToString(base64(StringReplace($temp_decode1[1],"u=",""), False)),1),1), False))
					$str_pw= BinaryToString(base64(StringTrimRight(StringTrimLeft(BinaryToString(base64(StringReplace($temp_decode1[2],"p=",""), False)),1),1), False))
					ConsoleWrite( $str_ac & "   @@   " & $str_pw &@CRLF)
				Else
					;Base64 Encode
					GUICtrlSetData($editauth,base64(GUICtrlRead($editacc)&":"&GUICtrlRead($editpw)))
					;Base64 Decode
					ConsoleWrite(BinaryToString(base64(GUICtrlRead($editauth), False)) & @CRLF)
				EndIf

			Case $editpw
				ConsoleWrite("AUTH = " & $edithttpauth &@CRLF)
				If $edithttpauth = "OAuth1" Then
					;OAuth Encode
					$oauth_B64E = "u=" & base64(Chr(Random(48,57,1))& base64(GUICtrlRead($editacc))&Chr(Random(48,57,1)))&"&" & "p=" & base64(Chr(Random(48,57,1))& base64(GUICtrlRead($editpw))&Chr(Random(48,57,1)))
					GUICtrlSetData($editauth, $oauth_B64E)
					ConsoleWrite($oauth_B64E &@CRLF)
					;Decode
					$temp_decode1 = StringSplit($oauth_B64E,"&")
					$str_ac= BinaryToString(base64(StringTrimRight(StringTrimLeft(BinaryToString(base64(StringReplace($temp_decode1[1],"u=",""), False)),1),1), False))
					$str_pw= BinaryToString(base64(StringTrimRight(StringTrimLeft(BinaryToString(base64(StringReplace($temp_decode1[2],"p=",""), False)),1),1), False))
					ConsoleWrite( $str_ac & "   @@   " & $str_pw &@CRLF)
				Else
					;Base64 Encode
					GUICtrlSetData($editauth,base64(GUICtrlRead($editacc)&":"&GUICtrlRead($editpw)))
					;Base64 Decode
					ConsoleWrite(BinaryToString(base64(GUICtrlRead($editauth), False)) & @CRLF)
				EndIf

			Case $next_button
				$load_temp = $load_temp + 15
				loaddata()

			Case $Prev_button   ; Previous
				$load_temp = $load_temp -15
				loaddata()

			Case $idTab
				ConsoleWrite("check = " & GUICtrlRead($editmodelname)& "---" & GUICtrlRead($idTab) & @CRLF)
				If GUICtrlRead($editmodelname) <> "" Then
					cleardata()
					If GUICtrlRead($idTab) = 4 and GUICtrlRead($menulist) <> "" Then
						loaddata()
					EndIf
				EndIf

			Case $support_rip_auth
				If GUICtrlRead($support_rip_auth) = $GUI_CHECKED Then
					GUICtrlSetState($ripv2bsimplechk, $GUI_ENABLE)
					GUICtrlSetState($ripv2bmd5chk, $GUI_ENABLE)
					GUICtrlSetState($ripv2msimplechk, $GUI_ENABLE)
					GUICtrlSetState($ripv2mmd5chk, $GUI_ENABLE)
					GUICtrlSetState($ripv2bsimplechk_dhcp, $GUI_ENABLE)
					GUICtrlSetState($ripv2bmd5chk_dhcp, $GUI_ENABLE)
					GUICtrlSetState($ripv2msimplechk_dhcp, $GUI_ENABLE)
					GUICtrlSetState($ripv2mmd5chk_dhcp, $GUI_ENABLE)
					GUICtrlSetState($ripv2bsimplechk_pppoe, $GUI_ENABLE)
					GUICtrlSetState($ripv2bmd5chk_pppoe, $GUI_ENABLE)
					GUICtrlSetState($ripv2msimplechk_pppoe, $GUI_ENABLE)
					GUICtrlSetState($ripv2mmd5chk_pppoe, $GUI_ENABLE)
				Else
					GUICtrlSetState($ripv2bsimplechk, $GUI_DISABLE)
					GUICtrlSetState($ripv2bmd5chk, $GUI_DISABLE)
					GUICtrlSetState($ripv2msimplechk, $GUI_DISABLE)
					GUICtrlSetState($ripv2mmd5chk, $GUI_DISABLE)
					GUICtrlSetState($ripv2bsimplechk, $GUI_UNCHECKED)
					GUICtrlSetState($ripv2bmd5chk, $GUI_UNCHECKED)
					GUICtrlSetState($ripv2msimplechk, $GUI_UNCHECKED)
					GUICtrlSetState($ripv2mmd5chk, $GUI_UNCHECKED)
					GUICtrlSetState($ripv2bsimplechk_dhcp, $GUI_DISABLE)
					GUICtrlSetState($ripv2bmd5chk_dhcp, $GUI_DISABLE)
					GUICtrlSetState($ripv2msimplechk_dhcp, $GUI_DISABLE)
					GUICtrlSetState($ripv2mmd5chk_dhcp, $GUI_DISABLE)
					GUICtrlSetState($ripv2bsimplechk_dhcp, $GUI_UNCHECKED)
					GUICtrlSetState($ripv2bmd5chk_dhcp, $GUI_UNCHECKED)
					GUICtrlSetState($ripv2msimplechk_dhcp, $GUI_UNCHECKED)
					GUICtrlSetState($ripv2mmd5chk_dhcp, $GUI_UNCHECKED)
					GUICtrlSetState($ripv2bsimplechk_pppoe, $GUI_DISABLE)
					GUICtrlSetState($ripv2bmd5chk_pppoe, $GUI_DISABLE)
					GUICtrlSetState($ripv2msimplechk_pppoe, $GUI_DISABLE)
					GUICtrlSetState($ripv2mmd5chk_pppoe, $GUI_DISABLE)
					GUICtrlSetState($ripv2bsimplechk_pppoe, $GUI_UNCHECKED)
					GUICtrlSetState($ripv2bmd5chk_pppoe, $GUI_UNCHECKED)
					GUICtrlSetState($ripv2msimplechk_pppoe, $GUI_UNCHECKED)
					GUICtrlSetState($ripv2mmd5chk_pppoe, $GUI_UNCHECKED)
				EndIf

			Case $support_option6061
				If GUICtrlRead($support_option6061) = $GUI_CHECKED Then
					GUICtrlSetState($opt60, $GUI_ENABLE)
					GUICtrlSetState($opt60vlan, $GUI_ENABLE)
					GUICtrlSetState($opt61, $GUI_ENABLE)
					GUICtrlSetState($opt61vlan, $GUI_ENABLE)
				Else
					GUICtrlSetState($opt60, $GUI_DISABLE)
					GUICtrlSetState($opt60vlan, $GUI_DISABLE)
					GUICtrlSetState($opt61, $GUI_DISABLE)
					GUICtrlSetState($opt61vlan, $GUI_DISABLE)
					GUICtrlSetState($opt60, $GUI_UNCHECKED)
					GUICtrlSetState($opt60vlan, $GUI_UNCHECKED)
					GUICtrlSetState($opt61, $GUI_UNCHECKED)
					GUICtrlSetState($opt61vlan, $GUI_UNCHECKED)
				EndIf

			Case $debug_btn
;~ 				If IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini","circle") <> 1 Then disablepage("circle")
				If IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini","ADT") <> 1 Then disablepage("ADT")
;~ 				If IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini","Armor") <> 1 Then disablepage("Armor")
		EndSwitch
	WEnd
EndFunc   ;==>main

Func post($dutip, $submit1, $password, $auth1, $webpage, $lreferer)
	$x = 0
	$j = 0
	ConsoleWrite( "$day_after_login = " & $day_after_login & ' Cookie ==> ' & $cookie & @CRLF)
	If String($day_after_login) = 'Yes' Then
		If $cookie = "" Then $cookie = day_after()
;~ 		$cookie = day_after()
		ConsoleWrite("1. Cookie ==> " & $cookie & @CRLF)
		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loadini("Account Password", 1)

			$hw_open = _WinHttpOpen($User_Agent)
			$hw_connect = _WinHttpConnect($hw_open, $dutip)

			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
			_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
			_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
			_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&"http://"& $dutip & "/adv_index.htm")
			_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
			_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)
			$httpreturnvalue = _WinHttpReadData($h_openRequest,0,16777215)
			$httpreturnvalue = StringReplace($httpreturnvalue, 'var ts = "12345678"', '')
			sleep(1000)
			;consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf

			ConsoleWrite("cookiepos value is = " & $cookiepos & @CR)

			If $cookiepos = 0 Or $cookiepos = 1 Then
				;MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray3a = _StringBetween($httpreturnvalue,  "var ts = '","'" )
				Local $aArray4 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("ck_v1 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v2 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v3 = " & $cookievalue & @CRLF)
				ElseIf $aArray3a<>0 Then
					$cookievalue=$aArray3a[0]
					consolewrite("3a = " & $cookievalue &@CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					;try start
					$httpback = $httpreturnvalue
					While $cookievalue = ""
						$aArray4 = _StringBetween($httpreturnvalue, 'timestamp=', '</html>')
						If @error Then
							$aArray4 = _StringBetween($httpback, 'var armorts="', '"')
							If $aArray4 <> 0 Then
								$cookievalue = $aArray4[0]
								ConsoleWrite("armor ts = " & $aArray4[0] &@CRLF)
							Else
								ConsoleWrite("ck4 = no timestame value" & @CRLF)
							EndIf
								ExitLoop
						EndIf
						$httpreturnvalue = $aArray4[0]
						Local $aArray4a = _StringBetween($httpreturnvalue, '', '"')
						$cookievalue = $aArray4a[0]

						If StringIsDigit($cookievalue) <> 1 Then
							$cookievalue = ""
						EndIf

						If $cookievalue <> "" Then
							ConsoleWrite("ck4 = " & $cookievalue & @CRLF)
							ExitLoop
						EndIf
						$httpreturnvalue = $httpreturnvalue & '</html>'
					WEnd

				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v5 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
				EndIf

				$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
				_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
				_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
				_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
				_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
				_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
				_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit1,StringLen($submit1))

				_WinHttpReceiveResponse($h_openRequest)
				_WinHttpReadData($h_openRequest, 0, 16777215)

;~ 				$check_cookie=_WinHttpReadData($h_openRequest,0,16777215)
;~ 				If StringInStr($httpreturnvalue, "cookie") <> 0 Then
;~ 					ConsoleWrite("$check_cookie = " & $check_cookie & @CRLF)
;~ 				Else
;~ 					ConsoleWrite("$check_cookie = 0 " & @CRLF & $check_cookie &@CRLF)
;~ 				EndIf

				_WinHttpCloseHandle($h_openRequest)
				_WinHttpCloseHandle($hw_connect)
				_WinHttpCloseHandle($hw_open)

				Return 0
			EndIf
		Next
	Else
;~ 		ConsoleWrite("auth1 ===> " & $auth1 &@CRLF)
;~ 		_logs("auth1 ===> " & $auth1 &@CRLF)
		For $j = 0 To 1
			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loaditem("Account Password", "Name")

			If $base64_auth_token = "Yes" Then
				;#############################################################################
				$hw_open = _WinHttpOpen($User_Agent)
				$hw_connect = _WinHttpConnect($hw_open, $dutip)
				$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
				_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")

;~ 					_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
;~ 					_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "& $auth_token_temp)

				_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
				_WinHttpReceiveResponse($h_openRequest)
				$header=_WinHttpQueryHeaders($h_openRequest)
				Sleep(1000)
				$status_code = _StringBetween($header, "HTTP/1.1 ", " ")
				If $status_code <> "200" Then
					$acookie = _StringBetween($header, "Set-Cookie: ",";")
					consolewrite("post 1 $header ==>" & $acookie[0] & @CRLF)
					$auth_token_temp = $acookie[0]
					$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
					_WinHttpAddRequestHeaders($h_openRequest, "Cookie: ")
					_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
					_WinHttpReceiveResponse($h_openRequest)
				EndIf
				$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215)
			Else
				;#############################################################################
				$hw_open = _WinHttpOpen($User_Agent)
				; Syntax.........: _WinHttpConnect($hSession, $sServerName [, $iServerPort = Default ])
				$hw_connect = _WinHttpConnect($hw_open, $dutip)
				;For Netgear, it must goto index.htm first
				$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
				_WinHttpSetCredentials($h_openRequest, $WINHTTP_AUTH_TARGET_SERVER, $WINHTTP_AUTH_SCHEME_BASIC, $username, $password)
				_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
				_WinHttpReceiveResponse($h_openRequest)

				$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215) & "</strend>"
			EndIf
;~ 	 		ConsoleWrite("Len = "& StringLen($httpreturnvalue)&@CRLF)
			Sleep(1000)
;~ 			consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf

			ConsoleWrite("cookiepos value is = " & $cookiepos & @CR)
			If $cookiepos = 0 Or $cookiepos = 1 Then
;~ 				ConsoleWrite("Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray3a = _StringBetween($httpreturnvalue,  "var ts = '","'" )
				Local $aArray4 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("ck_v1 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v2 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v3 = " & $cookievalue & @CRLF)
				ElseIf $aArray3a<>0 Then
					$cookievalue=$aArray3a[0]
					consolewrite("3a = " & $cookievalue &@CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					;try start
					$httpback = $httpreturnvalue
					While $cookievalue = ""
						$aArray4 = _StringBetween($httpreturnvalue, 'timestamp=', '</html>')
						If @error Then
							$aArray4 = _StringBetween($httpback, 'var armorts="', '"')
							If $aArray4 <> 0 Then
								$cookievalue = $aArray4[0]
								ConsoleWrite("armor ts= = " & $aArray4[0] &@CRLF)
							Else
								ConsoleWrite("ck4 = no timestame value" & @CRLF)
							EndIf
								ExitLoop
						EndIf
						$httpreturnvalue = $aArray4[0]
						Local $aArray4a = _StringBetween($httpreturnvalue, '', '"')
						$cookievalue = $aArray4a[0]

						If StringIsDigit($cookievalue) <> 1 Then
							$cookievalue = ""
						EndIf

						If $cookievalue <> "" Then
							ConsoleWrite("ck4 = " & $cookievalue & @CRLF)
							ExitLoop
						EndIf
						$httpreturnvalue = $httpreturnvalue & '</html>'
					WEnd

				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v5 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
				EndIf

				;#############################################################################
				$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue);webpage=/apply.cgi?/STR_routes.htm timestamp=
;~ 	 			consolewrite(@CR&$webpage&$cookievalue&@CR)
				;Send Post packet(1)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
				_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
				_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
				_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
				_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
				;_WinHttpAddRequestHeaders($h_openRequest, "Content-Length: 1238")
				_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
				_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
				_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
				_WinHttpAddRequestHeaders($h_openRequest, "Upgrade-Insecure-Requests: 1")
				;_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic YWRtaW46cGFzc3dvcmQ=")

				_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit1, StringLen($submit1))
				_WinHttpReceiveResponse($h_openRequest)
;~ 				_WinHttpReadData($h_openRequest, 0, 16777215)
				$check_cookie=_WinHttpReadData($h_openRequest,0,16777215)
;~ 				If StringInStr($check_cookie, "Set-Cookie") <> 0 Then
;~ 					ConsoleWrite("$check_cookie = " & @CRLF)
;~ 				Else
;~ 					ConsoleWrite("$check_cookie = 0 " & @CRLF)
;~ 				EndIf
				_WinHttpCloseHandle($h_openRequest)
				_WinHttpCloseHandle($hw_connect)
				_WinHttpCloseHandle($hw_open)
				Return 0
			EndIf
		Next
	EndIf
EndFunc   ;==>post

Func post2($dutip, $submit1, $password, $auth1, $webpage, $lreferer, $webpage2, $submit2)
	ConsoleWrite("AA " )
	$x = 0
	$j = 0
	If String($day_after_login) = 'Yes' Then
		If $cookie = "" Then $cookie = day_after()
;~ 		$cookie = day_after()
		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loaditem("Account Password", "Name")

			;#############################################################################
			$hw_open = _WinHttpOpen($User_Agent)
			$hw_connect = _WinHttpConnect($hw_open, $dutip)

			;For Netgear, it must goto index.htm first
			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
			_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
			_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
			_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&"http://"& $dutip & "/adv_index.htm")
			_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
			_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)
			$httpreturnvalue = _WinHttpReadData($h_openRequest,0,16777215)
			$httpreturnvalue = StringReplace($httpreturnvalue, 'var ts = "12345678"', '')
			sleep(1000)

			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf
	;~ 		ConsoleWrite("cookiepos value is = " & $cookiepos & @CR)
			If $cookiepos = 0 Or $cookiepos = 1 Then
				;MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray3a = _StringBetween($httpreturnvalue, "var ts = '", "'")
				Local $aArray4 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("ck_v21 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v22 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v23 = " & $cookievalue & @CRLF)
					If $cookievalue = 12345678 Then
						$cookievalue = $aArray4[0]
						If $cookievalue = "" Then
							$cookievalue = $aArray4[1]
						EndIf
						ConsoleWrite("ck_v24 = " & $cookievalue & @CRLF)
					EndIf
				ElseIf $aArray3a <> 0 Then
					$cookievalue = $aArray3a[0]
					ConsoleWrite("ck_v3a = " & $cookievalue & @CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					If $cookievalue = "" Then
						$cookievalue = $aArray4[1]
					EndIf
					ConsoleWrite("ck_v24 = " & $cookievalue & @CRLF)
				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v25 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
					ConsoleWrite("Post 2-1 Please check var ts= format")
					$cookievalue = 0
				EndIf
				If GUICtrlRead($stop) = $GUI_UNCHECKED Then
					$j = 1
					;#############################################################################
					$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
					_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
					_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
					_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
					_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit1,StringLen($submit1))

					_WinHttpReceiveResponse($h_openRequest)
					$httpreturnvalue2 = _WinHttpReadData($h_openRequest, 0, 16777215)
					$httpreturnvalue2 = StringReplace($httpreturnvalue2, 'var ts = "12345678"', '')

					Local $aArray1 = _StringBetween($httpreturnvalue2, 'var ts="', '"')
					Local $aArray2 = _StringBetween($httpreturnvalue2, "var ts='", "'")
					Local $aArray3 = _StringBetween($httpreturnvalue2, 'var ts = "', '"')
					Local $aArray3a = _StringBetween($httpreturnvalue2, "var ts = '", "'")
					Local $aArray4 = _StringBetween($httpreturnvalue2, ' timestamp=', '"')
					Local $aArray5 = _StringBetween($httpreturnvalue2, 'var timestampBuff="', '"')

					If $aArray1 <> 0 Then
						$cookievalue2 = $aArray1[0]
						ConsoleWrite("QQ1 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray2 <> 0 Then
						$cookievalue2 = $aArray2[0]
						ConsoleWrite("QQ2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray3 <> 0 Then
						$cookievalue2 = $aArray3[0]
						ConsoleWrite("QQ3 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray3a <> 0 Then
						$cookievalue2 = $aArray3a[0]
						ConsoleWrite("QQ3a = " & $cookievalue2 & @CRLF)
					ElseIf $aArray4 <> 0 Then
						$cookievalue2 = $aArray4[0]
						ConsoleWrite("QQ4 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray5 <> 0 Then
						$cookievalue2 = $aArray5[0]
						ConsoleWrite("QQ5 = " & $cookievalue2 & @CRLF)
					Else
						ConsoleWrite("Post 2 Please check var ts= format")
						MsgBox(0, "", "Please check var ts= format")
						$cookievalue2 = 0
					EndIf

					;#############################################################################
					$refererweb = $webpage & $cookievalue

					$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage2 & $cookievalue2)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
					_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
					_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
					_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
					_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit2,StringLen($submit2))

					_WinHttpReceiveResponse($h_openRequest)
					_WinHttpReadData($h_openRequest, 0, 16777215)
				EndIf
				_WinHttpCloseHandle($h_openRequest)
				_WinHttpCloseHandle($hw_connect)
				_WinHttpCloseHandle($hw_open)
			EndIf
		Next
	Else
		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loaditem("Account Password", "Name")

			If $base64_auth_token = "Yes" Then
				;#############################################################################
				$hw_open = _WinHttpOpen($User_Agent)
				$hw_connect = _WinHttpConnect($hw_open, $dutip)
				$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
				_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
				_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
				_WinHttpReceiveResponse($h_openRequest)
				$header=_WinHttpQueryHeaders($h_openRequest)
				Sleep(1000)

				$acookie = _StringBetween($header, "Set-Cookie: ",";")
				consolewrite("$header ==>" & $acookie[0] & @CRLF)
				$auth_token_temp = $acookie[0]

				$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
				_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
				_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
				_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "& $acookie[0])
				_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
				_WinHttpReceiveResponse($h_openRequest)
				$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215)
				$httpreturnvalue = StringReplace($httpreturnvalue, 'var ts = "12345678"', '')
			Else
				;#############################################################################
				$hw_open = _WinHttpOpen($User_Agent)
				$hw_connect = _WinHttpConnect($hw_open, $dutip)

				;For Netgear, it must goto index.htm first

				$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
				_WinHttpSetCredentials($h_openRequest, $WINHTTP_AUTH_TARGET_SERVER, $WINHTTP_AUTH_SCHEME_BASIC, $username, $password)
				_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
				_WinHttpReceiveResponse($h_openRequest)
				$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215)
				$httpreturnvalue = StringReplace($httpreturnvalue, 'var ts = "12345678"', '')
			EndIf
			;consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
			Sleep(1000)

			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf
	;~ 		ConsoleWrite("cookiepos value is = " & $cookiepos & @CR)
	;~ 		MsgBox(0,"",$cookiepos)
			If $cookiepos = 0 Or $cookiepos = 1 Then
				;MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray3a = _StringBetween($httpreturnvalue, "var ts = '", "'")
				Local $aArray4 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("ck_v21 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v22 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v23 = " & $cookievalue & @CRLF)
					If $cookievalue = 12345678 Then
						$cookievalue = $aArray4[0]
						If $cookievalue = "" Then
							$cookievalue = $aArray4[1]
						EndIf
						ConsoleWrite("ck_v24 = " & $cookievalue & @CRLF)
					EndIf
				ElseIf $aArray3a <> 0 Then
					$cookievalue2 = $aArray3a[0]
					ConsoleWrite($cookievalue2 & @CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					If $cookievalue = "" Then
						$cookievalue = $aArray4[1]
					EndIf
					ConsoleWrite("ck_v24 = " & $cookievalue & @CRLF)
				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v25 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
					$cookievalue = 0
				EndIf
				If GUICtrlRead($stop) = $GUI_UNCHECKED Then
					$j = 1
					;#############################################################################
					$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue);webpage=/apply.cgi?/STR_routes.htm timestamp=

		;~ 	consolewrite(@CR&$webpage&$cookievalue&@CR)
					;Send Post packet(1)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
					_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
					_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
					_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
					;_WinHttpAddRequestHeaders($h_openRequest, "Content-Length: 1238")
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
					_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
					;_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic YWRtaW46cGFzc3dvcmQ=")

					_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit1, StringLen($submit1))
					_WinHttpReceiveResponse($h_openRequest)
					$httpreturnvalue2 = _WinHttpReadData($h_openRequest, 0, 16777215)
					$httpreturnvalue2 = StringReplace($httpreturnvalue2, 'var ts = "12345678"', '')
					Local $aArray1 = _StringBetween($httpreturnvalue2, 'var ts="', '"')
					Local $aArray2 = _StringBetween($httpreturnvalue2, "var ts='", "'")
					Local $aArray3 = _StringBetween($httpreturnvalue2, 'var ts = "', '"')
					Local $aArray3a = _StringBetween($httpreturnvalue2, "var ts = '", "'")
					Local $aArray4 = _StringBetween($httpreturnvalue2, ' timestamp=', '"')
					Local $aArray5 = _StringBetween($httpreturnvalue2, 'var timestampBuff="', '"')

					If $aArray1 <> 0 Then
						$cookievalue2 = $aArray1[0]
						ConsoleWrite("QQQ1 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray2 <> 0 Then
						$cookievalue2 = $aArray2[0]
						ConsoleWrite("QQQ2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray3 <> 0 Then
						$cookievalue2 = $aArray3[0]
						ConsoleWrite("QQQ3 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray3a <> 0 Then
						$cookievalue2 = $aArray3a[0]
						ConsoleWrite($cookievalue2 & @CRLF)
					ElseIf $aArray4 <> 0 Then
						$cookievalue2 = $aArray4[0]
						ConsoleWrite("QQQ4 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray5 <> 0 Then
						$cookievalue2 = $aArray5[0]
						ConsoleWrite("QQQ5 = " & $cookievalue2 & @CRLF)
					Else
						MsgBox(0, "", "Please check var ts= format")
						$cookievalue2 = 0
					EndIf

					;#############################################################################
					$refererweb = $webpage & $cookievalue

					$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage2 & $cookievalue2);webpage=/apply.cgi?/STR_routes.htm timestamp=
					;Send Post packet(1)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
					_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
					_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
					_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
					_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
					_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit2, StringLen($submit2))
					_WinHttpReceiveResponse($h_openRequest)
					_WinHttpReadData($h_openRequest, 0, 16777215)
				EndIf
				_WinHttpCloseHandle($h_openRequest)
				_WinHttpCloseHandle($hw_connect)
				_WinHttpCloseHandle($hw_open)
			EndIf
		Next
	EndIf
EndFunc   ;==>post2

Func post3($dutip, $submit1, $password, $auth1, $webpage, $lreferer, $webpage2, $submit2, $webpage3, $submit3)
	ConsoleWrite("post 3" & @CRLF)
	$x = 0
	$j = 0
	If String($day_after_login) = 'Yes' Then
		If $cookie = "" Then $cookie = day_after()
;~ 		$cookie = day_after()
		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loaditem("Account Password", "Name")
			If $base64_auth_token = "Yes" Then
				;#############################################################################
				$hw_open = _WinHttpOpen($User_Agent)
				$hw_connect = _WinHttpConnect($hw_open, $dutip)
				$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
				_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
				_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
				_WinHttpReceiveResponse($h_openRequest)
				$header=_WinHttpQueryHeaders($h_openRequest)
				Sleep(1000)

				$acookie = _StringBetween($header, "Set-Cookie: ",";")
				consolewrite("$header ==>" & $acookie[0] & @CRLF)
				$auth_token_temp = $acookie[0]

				$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
				_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
				_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
				_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "& $acookie[0])
				_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
				_WinHttpReceiveResponse($h_openRequest)
				$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215)
			Else
				;#############################################################################
				$hw_open = _WinHttpOpen($User_Agent)
				$hw_connect = _WinHttpConnect($hw_open, $dutip)

				;For Netgear, it must goto index.htm first
				$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
				_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
				_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
				_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&"http://"& $dutip & "/adv_index.htm")
				_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
				_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
				_WinHttpReceiveResponse($h_openRequest)
				$httpreturnvalue = _WinHttpReadData($h_openRequest,0,16777215)
				$httpreturnvalue = StringReplace($httpreturnvalue, 'var ts = "12345678"', '')
			EndIf
			sleep(1000)

			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf

			If $cookiepos = 0 Or $cookiepos = 1 Then
				;MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray4 = _StringBetween($httpreturnvalue, 'var ts= "', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray6 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("1. ck_31 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v32-1 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v33-1 = " & $cookievalue & @CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					ConsoleWrite("ck_v34-1 = " & $cookievalue & @CRLF)
				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v35-1 = " & $cookievalue & @CRLF)
				ElseIf $aArray6 <> 0 Then
					$cookievalue = $aArray6[0]
					ConsoleWrite("ck_v36 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
					$cookievalue = 0
				EndIf

				If GUICtrlRead($stop) = $GUI_UNCHECKED Then
					$j = 1
					;#############################################################################
					$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
					_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
					_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
					_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
					_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit1,StringLen($submit1))

					_WinHttpReceiveResponse($h_openRequest)
					$httpreturnvalue2 = _WinHttpReadData($h_openRequest, 0, 16777215)
					$httpreturnvalue2 = StringReplace($httpreturnvalue2, 'var ts = "12345678"', '')
;~ 					ConsoleWrite("============>>>"& $httpreturnvalue2 &@CRLF)
					; Post #2
					Local $aArray1a = _StringBetween($httpreturnvalue2, 'var ts = "', '"')
					Local $aArray2a = _StringBetween($httpreturnvalue2, "var ts='", "'")
					Local $aArray3a = _StringBetween($httpreturnvalue2, 'var ts="', '"')
					Local $aArray4a = _StringBetween($httpreturnvalue2, 'var ts= "', '"')
					Local $aArray5a = _StringBetween($httpreturnvalue2, ' timestamp=', '"')
					Local $aArray6a = _StringBetween($httpreturnvalue2, 'var timestampBuff="', '"')

					If $aArray1a <> 0 Then
						$cookievalue2 = $aArray1a[0]
						ConsoleWrite("2 ck_31-2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray2a <> 0 Then
						$cookievalue2 = $aArray2a[0]
						ConsoleWrite("ck_v32-2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray3a <> 0 Then
						$cookievalue2 = $aArray3a[0]
						ConsoleWrite("ck_v33-2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray4a <> 0 Then
						$cookievalue2 = $aArray4a[0]
						ConsoleWrite("ck_v34-2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray5a <> 0 Then
						$cookievalue2 = $aArray5a[0]
						ConsoleWrite("ck_v35-2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray6a <> 0 Then
						$cookievalue2 = $aArray6a[0]
						ConsoleWrite("ck_v36 = " & $cookievalue2 & @CRLF)
					Else
						MsgBox(0, "", "Please check var ts= format")
						$cookievalue2 = 0
					EndIf

					If GUICtrlRead($stop) = $GUI_UNCHECKED Then
						Sleep(($stepstime * 1000))
						;#############################################################################
						$refererweb = $webpage & $cookievalue2
						$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage2 & $cookievalue2)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
						_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
						_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
						_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
						_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
						_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
						_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
						_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit2,StringLen($submit2))
						_WinHttpReceiveResponse($h_openRequest)
						$httpreturnvalue3 = _WinHttpReadData($h_openRequest, 0, 16777215)
						$httpreturnvalue3 = StringReplace($httpreturnvalue3, 'var ts = "12345678"', '')
						; Post #3
						Local $aArray1b = _StringBetween($httpreturnvalue3, 'var ts = "', '"')
						Local $aArray2b = _StringBetween($httpreturnvalue3, "var ts='", "'")
						Local $aArray3b = _StringBetween($httpreturnvalue3, 'var ts="', '"')
						Local $aArray4b = _StringBetween($httpreturnvalue3, 'var ts= "', '"')
						Local $aArray5b = _StringBetween($httpreturnvalue3, ' timestamp=', '"')
						Local $aArray6b = _StringBetween($httpreturnvalue3, 'var timestampBuff="', '"')

						If $aArray1b <> 0 Then
							$cookievalue3 = $aArray1b[0]
						ElseIf $aArray2b <> 0 Then
							$cookievalue3 = $aArray2b[0]
						ElseIf $aArray3b <> 0 Then
							$cookievalue3 = $aArray3b[0]
						ElseIf $aArray4b <> 0 Then
							$cookievalue3 = $aArray4b[0]
						ElseIf $aArray5b <> 0 Then
							$cookievalue3 = $aArray5b[0]
						ElseIf $aArray6b <> 0 Then
							$cookievalue3 = $aArray6b[0]
						Else
							MsgBox(0, "", "Please check var ts= format")
							$cookievalue3 = 0
						EndIf
						Sleep(($stepstime * 1000))
						;#############################################################################
						$refererweb = $webpage2 & $cookievalue3

						$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage3 & $cookievalue3)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
						_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
						_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
						_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
						_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
						_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
						_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
						_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit3,StringLen($submit3))
						_WinHttpReceiveResponse($h_openRequest)
						_WinHttpReadData($h_openRequest, 0, 16777215)
					EndIf
				EndIf
			EndIf
			_WinHttpCloseHandle($h_openRequest)
			_WinHttpCloseHandle($hw_connect)
			_WinHttpCloseHandle($hw_open)
		Next
	Else
		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loaditem("Account Password", "Name")
;~ 			If $base64_auth_token = "Yes" Then
;~ 				;#############################################################################
;~ 				$hw_open = _WinHttpOpen($User_Agent)
;~ 				$hw_connect = _WinHttpConnect($hw_open, $dutip)
;~ 				$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
;~ 				_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
;~ 				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
;~ 				_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
;~ 				_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
;~ 				_WinHttpReceiveResponse($h_openRequest)
;~ 				$header=_WinHttpQueryHeaders($h_openRequest)
;~ 				Sleep(1000)

;~ 				$acookie = _StringBetween($header, "Set-Cookie: ",";")
;~ 				consolewrite("$header ==>" & $acookie[0] & @CRLF)

;~ 				$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
;~ 				_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
;~ 				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
;~ 				_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
;~ 				_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
;~ 				_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "& $acookie[0])
;~ 				_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
;~ 				_WinHttpReceiveResponse($h_openRequest)
;~ 				$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215)
;~ 			Else
				;#############################################################################
				$hw_open = _WinHttpOpen($User_Agent)
				$hw_connect = _WinHttpConnect($hw_open, $dutip)

				;For Netgear, it must goto index.htm first
				$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
				_WinHttpSetCredentials($h_openRequest, $WINHTTP_AUTH_TARGET_SERVER, $WINHTTP_AUTH_SCHEME_BASIC, $username, $password)
				_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
				_WinHttpReceiveResponse($h_openRequest)
				$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215)
				$httpreturnvalue = StringReplace($httpreturnvalue, 'var ts = "12345678"', '')
;~ 			EndIf
	;~ 		consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
			Sleep(1000)
			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf

	;~ 		ConsoleWrite("cookiepos value is = " & $cookiepos & @CR)
	;~ 		MsgBox(0,"",$cookiepos)
			If $cookiepos = 0 Or $cookiepos = 1 Then
				;MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray4 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("1. ck_31 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v32 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v33 = " & $cookievalue & @CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					ConsoleWrite("ck_v34 = " & $cookievalue & @CRLF)
				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v35 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
					$cookievalue = 0
				EndIf

				If GUICtrlRead($stop) = $GUI_UNCHECKED Then
					$j = 1
					;#############################################################################
					$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue);webpage=/apply.cgi?/STR_routes.htm timestamp=
					;Send Post packet(1)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
					_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
					_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
					_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
					;_WinHttpAddRequestHeaders($h_openRequest, "Content-Length: 1238")
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
					_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)

					_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit1, StringLen($submit1))
					_WinHttpReceiveResponse($h_openRequest)
					$httpreturnvalue2 = _WinHttpReadData($h_openRequest, 0, 16777215)
					$httpreturnvalue2 = StringReplace($httpreturnvalue2, 'var ts = "12345678"', '')
	;~ 				ConsoleWrite("============>>>"& $httpreturnvalue2 &@CRLF)
					; Post #2
					Local $aArray1 = _StringBetween($httpreturnvalue2, 'var ts = "', '"')
					Local $aArray2 = _StringBetween($httpreturnvalue2, "var ts='", "'")
					Local $aArray3 = _StringBetween($httpreturnvalue2, 'var ts="', '"')
					Local $aArray4 = _StringBetween($httpreturnvalue2, ' timestamp=', '"')
					Local $aArray5 = _StringBetween($httpreturnvalue2, 'var timestampBuff="', '"')

					If $aArray1 <> 0 Then
						$cookievalue2 = $aArray1[0]
						ConsoleWrite("1. ck_31 = " & $cookievalue & @CRLF)
					ElseIf $aArray2 <> 0 Then
						$cookievalue2 = $aArray2[0]
						ConsoleWrite($cookievalue2 & @CRLF)
					ElseIf $aArray3 <> 0 Then
						$cookievalue2 = $aArray3[0]
						ConsoleWrite($cookievalue2 & @CRLF)
					ElseIf $aArray4 <> 0 Then
						$cookievalue2 = $aArray4[0]
						ConsoleWrite($cookievalue2 & @CRLF)
					ElseIf $aArray5 <> 0 Then
						$cookievalue2 = $aArray5[0]
						ConsoleWrite($cookievalue2 & @CRLF)
					Else
						MsgBox(0, "", "Please check var ts= format")
						$cookievalue2 = 0
					EndIf
					If GUICtrlRead($stop) = $GUI_UNCHECKED Then
						Sleep(($stepstime * 1000))
						;#############################################################################
						$refererweb = $webpage & $cookievalue2
						$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage2 & $cookievalue2);webpage=/apply.cgi?/STR_routes.htm timestamp=
						;Send Post packet(1)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
						_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
						_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
						_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
						_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
						_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
						_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
						_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
						_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
						_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit2, StringLen($submit2))
						_WinHttpReceiveResponse($h_openRequest)
						$httpreturnvalue3 = _WinHttpReadData($h_openRequest, 0, 16777215)
						$httpreturnvalue3 = StringReplace($httpreturnvalue3, 'var ts = "12345678"', '')
						; Post #3
						Local $aArray1 = _StringBetween($httpreturnvalue3, 'var ts = "', '"')
						Local $aArray2 = _StringBetween($httpreturnvalue3, "var ts='", "'")
						Local $aArray3 = _StringBetween($httpreturnvalue3, 'var ts="', '"')
						Local $aArray4 = _StringBetween($httpreturnvalue3, ' timestamp=', '"')
						Local $aArray5 = _StringBetween($httpreturnvalue3, 'var timestampBuff="', '"')

						If $aArray1 <> 0 Then
							$cookievalue3 = $aArray1[0]
							ConsoleWrite("1. ck_33 = " & $cookievalue & @CRLF)
						ElseIf $aArray2 <> 0 Then
							$cookievalue3 = $aArray2[0]
						ElseIf $aArray3 <> 0 Then
							$cookievalue3 = $aArray3[0]
						ElseIf $aArray4 <> 0 Then
							$cookievalue3 = $aArray4[0]
						ElseIf $aArray5 <> 0 Then
							$cookievalue3 = $aArray5[0]
						Else
							MsgBox(0, "", "Please check var ts= format")
							$cookievalue3 = 0
						EndIf
						Sleep(($stepstime * 1000))
						;#############################################################################
						$refererweb = $webpage2 & $cookievalue3
						$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage3 & $cookievalue3);webpage=/apply.cgi?/STR_routes.htm timestamp=
						;Send Post packet(1)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
						_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
						_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
						_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
						_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
						_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
						_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
						_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
						_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
						_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit3, StringLen($submit3))
						_WinHttpReceiveResponse($h_openRequest)
						_WinHttpReadData($h_openRequest, 0, 16777215)
					EndIf
				EndIf
			EndIf
			_WinHttpCloseHandle($h_openRequest)
			_WinHttpCloseHandle($hw_connect)
			_WinHttpCloseHandle($hw_open)
		Next
	EndIf
EndFunc   ;==>post3

Func post_blankstate($dutip, $submit1, $password, $auth1, $webpage, $lreferer)
	$x = 0
	$j = 0
	ConsoleWrite( "$day_after_login = " & $day_after_login & ' Cookie ==> ' & $cookie & @CRLF)
	If String($day_after_login) = 'Yes' Then
		If $cookie = "" Then $cookie = day_after()
;~ 		$cookie = day_after()
		ConsoleWrite("1. Cookie ==> " & $cookie & @CRLF)
		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loadini("Account Password", 1)

			$hw_open = _WinHttpOpen($User_Agent)
			$hw_connect = _WinHttpConnect($hw_open, $dutip)

			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
			_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
			_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
			_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&"http://"& $dutip & "/adv_index.htm")
			_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
			_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)
			$httpreturnvalue = _WinHttpReadData($h_openRequest,0,16777215)
			$httpreturnvalue = StringReplace($httpreturnvalue, 'var ts = "12345678"', '')
			sleep(1000)
			;consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf

			ConsoleWrite("cookiepos value is = " & $cookiepos & @CR)

			If $cookiepos = 0 Or $cookiepos = 1 Then
				;MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray3a = _StringBetween($httpreturnvalue,  "var ts = '","'" )
				Local $aArray4 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("ck_v1 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v2 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v3 = " & $cookievalue & @CRLF)
				ElseIf $aArray3a<>0 Then
					$cookievalue=$aArray3a[0]
					consolewrite("3a = " & $cookievalue &@CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					;try start
					$httpback = $httpreturnvalue
					While $cookievalue = ""
						$aArray4 = _StringBetween($httpreturnvalue, 'timestamp=', '</html>')
						If @error Then
							$aArray4 = _StringBetween($httpback, 'var armorts="', '"')
							If $aArray4 <> 0 Then
								$cookievalue = $aArray4[0]
								ConsoleWrite("armor ts = " & $aArray4[0] &@CRLF)
							Else
								ConsoleWrite("ck4 = no timestame value" & @CRLF)
							EndIf
								ExitLoop
						EndIf
						$httpreturnvalue = $aArray4[0]
						Local $aArray4a = _StringBetween($httpreturnvalue, '', '"')
						$cookievalue = $aArray4a[0]

						If StringIsDigit($cookievalue) <> 1 Then
							$cookievalue = ""
						EndIf

						If $cookievalue <> "" Then
							ConsoleWrite("ck4 = " & $cookievalue & @CRLF)
							ExitLoop
						EndIf
						$httpreturnvalue = $httpreturnvalue & '</html>'
					WEnd

				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v5 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
				EndIf

				$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
				_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
				_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
				_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
				_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
				_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
				_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit1,StringLen($submit1))

				_WinHttpReceiveResponse($h_openRequest)
				_WinHttpReadData($h_openRequest, 0, 16777215)

;~ 				$check_cookie=_WinHttpReadData($h_openRequest,0,16777215)
;~ 				If StringInStr($httpreturnvalue, "cookie") <> 0 Then
;~ 					ConsoleWrite("$check_cookie = " & $check_cookie & @CRLF)
;~ 				Else
;~ 					ConsoleWrite("$check_cookie = 0 " & @CRLF & $check_cookie &@CRLF)
;~ 				EndIf

				_WinHttpCloseHandle($h_openRequest)
				_WinHttpCloseHandle($hw_connect)
				_WinHttpCloseHandle($hw_open)

				Return 0
			EndIf
		Next
	Else
;~ 		ConsoleWrite("auth1 ===> " & $auth1 &@CRLF)
;~ 		_logs("auth1 ===> " & $auth1 &@CRLF)
		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loaditem("Account Password", "Name")

			;#############################################################################
			$hw_open = _WinHttpOpen($User_Agent)
			; Syntax.........: _WinHttpConnect($hSession, $sServerName [, $iServerPort = Default ])
			$hw_connect = _WinHttpConnect($hw_open, $dutip)
			;For Netgear, it must goto index.htm first
			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpSetCredentials($h_openRequest, $WINHTTP_AUTH_TARGET_SERVER, $WINHTTP_AUTH_SCHEME_BASIC, $username, $password)
			_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)

			$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215) & "</strend>"
;~ 	 		ConsoleWrite("Len = "& StringLen($httpreturnvalue)&@CRLF)
			Sleep(1000)
;~ 			consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf

			ConsoleWrite("cookiepos value is = " & $cookiepos & @CR)
			If $cookiepos = 0 Or $cookiepos = 1 Then
;~ 				ConsoleWrite("Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray3a = _StringBetween($httpreturnvalue,  "var ts = '","'" )
				Local $aArray4 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("ck_v1 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v2 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v3 = " & $cookievalue & @CRLF)
				ElseIf $aArray3a<>0 Then
					$cookievalue=$aArray3a[0]
					consolewrite("3a = " & $cookievalue &@CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					;try start
					$httpback = $httpreturnvalue
					While $cookievalue = ""
						$aArray4 = _StringBetween($httpreturnvalue, 'timestamp=', '</html>')
						If @error Then
							$aArray4 = _StringBetween($httpback, 'var armorts="', '"')
							If $aArray4 <> 0 Then
								$cookievalue = $aArray4[0]
								ConsoleWrite("armor ts= = " & $aArray4[0] &@CRLF)
							Else
								ConsoleWrite("ck4 = no timestame value" & @CRLF)
							EndIf
								ExitLoop
						EndIf
						$httpreturnvalue = $aArray4[0]
						Local $aArray4a = _StringBetween($httpreturnvalue, '', '"')
						$cookievalue = $aArray4a[0]

						If StringIsDigit($cookievalue) <> 1 Then
							$cookievalue = ""
						EndIf

						If $cookievalue <> "" Then
							ConsoleWrite("ck4 = " & $cookievalue & @CRLF)
							ExitLoop
						EndIf
						$httpreturnvalue = $httpreturnvalue & '</html>'
					WEnd

				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v5 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
				EndIf

				;#############################################################################
				$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue);webpage=/apply.cgi?/STR_routes.htm timestamp=
;~ 	 			consolewrite(@CR&$webpage&$cookievalue&@CR)
				;Send Post packet(1)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
				_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
				_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
				_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
				_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
				;_WinHttpAddRequestHeaders($h_openRequest, "Content-Length: 1238")
				_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
				_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
				_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
				_WinHttpAddRequestHeaders($h_openRequest, "Upgrade-Insecure-Requests: 1")
				;_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic YWRtaW46cGFzc3dvcmQ=")

				_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit1, StringLen($submit1))
				_WinHttpReceiveResponse($h_openRequest)
;~ 				_WinHttpReadData($h_openRequest, 0, 16777215)
				$check_cookie=_WinHttpReadData($h_openRequest,0,16777215)
;~ 				If StringInStr($check_cookie, "Set-Cookie") <> 0 Then
;~ 					ConsoleWrite("$check_cookie = " & @CRLF)
;~ 				Else
;~ 					ConsoleWrite("$check_cookie = 0 " & @CRLF)
;~ 				EndIf
				_WinHttpCloseHandle($h_openRequest)
				_WinHttpCloseHandle($hw_connect)
				_WinHttpCloseHandle($hw_open)
				Return 0
			EndIf
		Next
	EndIf
EndFunc   ;==>post_blankstate

Func post2_blankstate($dutip, $submit1, $password, $auth1, $webpage, $lreferer, $webpage2, $submit2)
	ConsoleWrite("AA " )
	$x = 0
	$j = 0
	If String($day_after_login) = 'Yes' Then
		If $cookie = "" Then $cookie = day_after()
;~ 		$cookie = day_after()
		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loaditem("Account Password", "Name")

			;#############################################################################
			$hw_open = _WinHttpOpen($User_Agent)
			$hw_connect = _WinHttpConnect($hw_open, $dutip)

			;For Netgear, it must goto index.htm first
			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
			_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
			_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
			_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&"http://"& $dutip & "/adv_index.htm")
			_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
			_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)
			$httpreturnvalue = _WinHttpReadData($h_openRequest,0,16777215)
			$httpreturnvalue = StringReplace($httpreturnvalue, 'var ts = "12345678"', '')
			sleep(1000)

			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf
	;~ 		ConsoleWrite("cookiepos value is = " & $cookiepos & @CR)
			If $cookiepos = 0 Or $cookiepos = 1 Then
				;MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray3a = _StringBetween($httpreturnvalue, "var ts = '", "'")
				Local $aArray4 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("ck_v21 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v22 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v23 = " & $cookievalue & @CRLF)
;~ 					If $cookievalue = 12345678 Then
;~ 						$cookievalue = $aArray4[0]
;~ 						If $cookievalue = "" Then
;~ 							$cookievalue = $aArray4[1]
;~ 						EndIf
;~ 						ConsoleWrite("ck_v24 = " & $cookievalue & @CRLF)
;~ 					EndIf
				ElseIf $aArray3a <> 0 Then
					$cookievalue = $aArray3a[0]
					ConsoleWrite("ck_v3a = " & $cookievalue & @CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					If $cookievalue = "" Then
						$cookievalue = $aArray4[1]
					EndIf
					ConsoleWrite("ck_v24 = " & $cookievalue & @CRLF)
				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v25 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
					ConsoleWrite("Post 2-1 Please check var ts= format")
					$cookievalue = 0
				EndIf
				If GUICtrlRead($stop) = $GUI_UNCHECKED Then
					$j = 1
					;#############################################################################
					$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
					_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
					_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
					_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
					_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit1,StringLen($submit1))

					_WinHttpReceiveResponse($h_openRequest)
					$httpreturnvalue2 = _WinHttpReadData($h_openRequest, 0, 16777215)
					$httpreturnvalue2 = StringReplace($httpreturnvalue2, 'var ts = "12345678"', '')

					Local $aArray1 = _StringBetween($httpreturnvalue2, 'var ts="', '"')
					Local $aArray2 = _StringBetween($httpreturnvalue2, "var ts='", "'")
					Local $aArray3 = _StringBetween($httpreturnvalue2, 'var ts = "', '"')
					Local $aArray3a = _StringBetween($httpreturnvalue2, "var ts = '", "'")
					Local $aArray4 = _StringBetween($httpreturnvalue2, ' timestamp=', '"')
					Local $aArray5 = _StringBetween($httpreturnvalue2, 'var timestampBuff="', '"')

					If $aArray1 <> 0 Then
						$cookievalue2 = $aArray1[0]
						ConsoleWrite("QQ1 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray2 <> 0 Then
						$cookievalue2 = $aArray2[0]
						ConsoleWrite("QQ2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray3 <> 0 Then
						$cookievalue2 = $aArray3[0]
						ConsoleWrite("QQ3 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray3a <> 0 Then
						$cookievalue2 = $aArray3a[0]
						ConsoleWrite("QQ3a = " & $cookievalue2 & @CRLF)
					ElseIf $aArray4 <> 0 Then
						$cookievalue2 = $aArray4[0]
						ConsoleWrite("QQ4 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray5 <> 0 Then
						$cookievalue2 = $aArray5[0]
						ConsoleWrite("QQ5 = " & $cookievalue2 & @CRLF)
					Else
						ConsoleWrite("Post 2 Please check var ts= format")
						MsgBox(0, "", "Please check var ts= format")
						$cookievalue2 = 0
					EndIf

					;#############################################################################
					$refererweb = $webpage & $cookievalue

					$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage2 & $cookievalue2)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
					_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
					_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
					_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
					_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit2,StringLen($submit2))

					_WinHttpReceiveResponse($h_openRequest)
					_WinHttpReadData($h_openRequest, 0, 16777215)
				EndIf
				_WinHttpCloseHandle($h_openRequest)
				_WinHttpCloseHandle($hw_connect)
				_WinHttpCloseHandle($hw_open)
			EndIf
		Next
	Else
		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loaditem("Account Password", "Name")

			;#############################################################################
			$hw_open = _WinHttpOpen($User_Agent)
			$hw_connect = _WinHttpConnect($hw_open, $dutip)

			;For Netgear, it must goto index.htm first

			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpSetCredentials($h_openRequest, $WINHTTP_AUTH_TARGET_SERVER, $WINHTTP_AUTH_SCHEME_BASIC, $username, $password)
			_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)

			$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215)
			$httpreturnvalue = StringReplace($httpreturnvalue, 'var ts = "12345678"', '')
			;consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
			Sleep(1000)

			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf
	;~ 		ConsoleWrite("cookiepos value is = " & $cookiepos & @CR)
	;~ 		MsgBox(0,"",$cookiepos)
			If $cookiepos = 0 Or $cookiepos = 1 Then
				;MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray3a = _StringBetween($httpreturnvalue, "var ts = '", "'")
				Local $aArray4 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("ck_v21 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v22 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v23 = " & $cookievalue & @CRLF)
					If $cookievalue = 12345678 Then
						$cookievalue = $aArray4[0]
						If $cookievalue = "" Then
							$cookievalue = $aArray4[1]
						EndIf
						ConsoleWrite("ck_v24 = " & $cookievalue & @CRLF)
					EndIf
				ElseIf $aArray3a <> 0 Then
					$cookievalue2 = $aArray3a[0]
					ConsoleWrite($cookievalue2 & @CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					If $cookievalue = "" Then
						$cookievalue = $aArray4[1]
					EndIf
					ConsoleWrite("ck_v24 = " & $cookievalue & @CRLF)
				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v25 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
					$cookievalue = 0
				EndIf
				If GUICtrlRead($stop) = $GUI_UNCHECKED Then
					$j = 1
					;#############################################################################
					$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue);webpage=/apply.cgi?/STR_routes.htm timestamp=

		;~ 	consolewrite(@CR&$webpage&$cookievalue&@CR)
					;Send Post packet(1)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
					_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
					_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
					_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
					;_WinHttpAddRequestHeaders($h_openRequest, "Content-Length: 1238")
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
					_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
					;_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic YWRtaW46cGFzc3dvcmQ=")

					_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit1, StringLen($submit1))
					_WinHttpReceiveResponse($h_openRequest)
					$httpreturnvalue2 = _WinHttpReadData($h_openRequest, 0, 16777215)
					$httpreturnvalue2 = StringReplace($httpreturnvalue2, 'var ts = "12345678"', '')
					Local $aArray1 = _StringBetween($httpreturnvalue2, 'var ts="', '"')
					Local $aArray2 = _StringBetween($httpreturnvalue2, "var ts='", "'")
					Local $aArray3 = _StringBetween($httpreturnvalue2, 'var ts = "', '"')
					Local $aArray3a = _StringBetween($httpreturnvalue2, "var ts = '", "'")
					Local $aArray4 = _StringBetween($httpreturnvalue2, ' timestamp=', '"')
					Local $aArray5 = _StringBetween($httpreturnvalue2, 'var timestampBuff="', '"')

					If $aArray1 <> 0 Then
						$cookievalue2 = $aArray1[0]
						ConsoleWrite("QQQ1 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray2 <> 0 Then
						$cookievalue2 = $aArray2[0]
						ConsoleWrite("QQQ2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray3 <> 0 Then
						$cookievalue2 = $aArray3[0]
						ConsoleWrite("QQQ3 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray3a <> 0 Then
						$cookievalue2 = $aArray3a[0]
						ConsoleWrite($cookievalue2 & @CRLF)
					ElseIf $aArray4 <> 0 Then
						$cookievalue2 = $aArray4[0]
						ConsoleWrite("QQQ4 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray5 <> 0 Then
						$cookievalue2 = $aArray5[0]
						ConsoleWrite("QQQ5 = " & $cookievalue2 & @CRLF)
					Else
						MsgBox(0, "", "Please check var ts= format")
						$cookievalue2 = 0
					EndIf

					;#############################################################################
					$refererweb = $webpage & $cookievalue

					$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage2 & $cookievalue2);webpage=/apply.cgi?/STR_routes.htm timestamp=
					;Send Post packet(1)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
					_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
					_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
					_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
					_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
					_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit2, StringLen($submit2))
					_WinHttpReceiveResponse($h_openRequest)
					_WinHttpReadData($h_openRequest, 0, 16777215)
				EndIf
				_WinHttpCloseHandle($h_openRequest)
				_WinHttpCloseHandle($hw_connect)
				_WinHttpCloseHandle($hw_open)
			EndIf
		Next
	EndIf
EndFunc   ;==>post2_blankstate

Func post3_blankstate($dutip, $submit1, $password, $auth1, $webpage, $lreferer, $webpage2, $submit2, $webpage3, $submit3)
	ConsoleWrite("post 3" & @CRLF)
	$x = 0
	$j = 0
	If String($day_after_login) = 'Yes' Then
		If $cookie = "" Then $cookie = day_after()
;~ 		$cookie = day_after()
		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loaditem("Account Password", "Name")

			;#############################################################################
			$hw_open = _WinHttpOpen($User_Agent)
			$hw_connect = _WinHttpConnect($hw_open, $dutip)

			;For Netgear, it must goto index.htm first
			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
			_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
			_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
			_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&"http://"& $dutip & "/adv_index.htm")
			_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
			_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)
			$httpreturnvalue = _WinHttpReadData($h_openRequest,0,16777215)
			$httpreturnvalue = StringReplace($httpreturnvalue, 'var ts = "12345678"', '')
			sleep(1000)

			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf

			If $cookiepos = 0 Or $cookiepos = 1 Then
				;MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray4 = _StringBetween($httpreturnvalue, 'var ts= "', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray6 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("1. ck_31 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v32-1 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v33-1 = " & $cookievalue & @CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					ConsoleWrite("ck_v34-1 = " & $cookievalue & @CRLF)
				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v35-1 = " & $cookievalue & @CRLF)
				ElseIf $aArray6 <> 0 Then
					$cookievalue = $aArray6[0]
					ConsoleWrite("ck_v36 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
					$cookievalue = 0
				EndIf

				If GUICtrlRead($stop) = $GUI_UNCHECKED Then
					$j = 1
					;#############################################################################
					$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
					_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
					_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
					_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
					_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit1,StringLen($submit1))

					_WinHttpReceiveResponse($h_openRequest)
					$httpreturnvalue2 = _WinHttpReadData($h_openRequest, 0, 16777215)
					$httpreturnvalue2 = StringReplace($httpreturnvalue2, 'var ts = "12345678"', '')
;~ 					ConsoleWrite("============>>>"& $httpreturnvalue2 &@CRLF)
					; Post #2
					Local $aArray1a = _StringBetween($httpreturnvalue2, 'var ts = "', '"')
					Local $aArray2a = _StringBetween($httpreturnvalue2, "var ts='", "'")
					Local $aArray3a = _StringBetween($httpreturnvalue2, 'var ts="', '"')
					Local $aArray4a = _StringBetween($httpreturnvalue2, 'var ts= "', '"')
					Local $aArray5a = _StringBetween($httpreturnvalue2, ' timestamp=', '"')
					Local $aArray6a = _StringBetween($httpreturnvalue2, 'var timestampBuff="', '"')

					If $aArray1a <> 0 Then
						$cookievalue2 = $aArray1a[0]
						ConsoleWrite("2 ck_31-2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray2a <> 0 Then
						$cookievalue2 = $aArray2a[0]
						ConsoleWrite("ck_v32-2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray3a <> 0 Then
						$cookievalue2 = $aArray3a[0]
						ConsoleWrite("ck_v33-2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray4a <> 0 Then
						$cookievalue2 = $aArray4a[0]
						ConsoleWrite("ck_v34-2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray5a <> 0 Then
						$cookievalue2 = $aArray5a[0]
						ConsoleWrite("ck_v35-2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray6a <> 0 Then
						$cookievalue2 = $aArray6a[0]
						ConsoleWrite("ck_v36 = " & $cookievalue2 & @CRLF)
					Else
						MsgBox(0, "", "Please check var ts= format")
						$cookievalue2 = 0
					EndIf

					If GUICtrlRead($stop) = $GUI_UNCHECKED Then
						Sleep(($stepstime * 1000))
						;#############################################################################
						$refererweb = $webpage & $cookievalue2
						$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage2 & $cookievalue2)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
						_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
						_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
						_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
						_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
						_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
						_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
						_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit2,StringLen($submit2))
						_WinHttpReceiveResponse($h_openRequest)
						$httpreturnvalue3 = _WinHttpReadData($h_openRequest, 0, 16777215)
						$httpreturnvalue3 = StringReplace($httpreturnvalue3, 'var ts = "12345678"', '')
						; Post #3
						Local $aArray1b = _StringBetween($httpreturnvalue3, 'var ts = "', '"')
						Local $aArray2b = _StringBetween($httpreturnvalue3, "var ts='", "'")
						Local $aArray3b = _StringBetween($httpreturnvalue3, 'var ts="', '"')
						Local $aArray4b = _StringBetween($httpreturnvalue3, 'var ts= "', '"')
						Local $aArray5b = _StringBetween($httpreturnvalue3, ' timestamp=', '"')
						Local $aArray6b = _StringBetween($httpreturnvalue3, 'var timestampBuff="', '"')

						If $aArray1b <> 0 Then
							$cookievalue3 = $aArray1b[0]
						ElseIf $aArray2b <> 0 Then
							$cookievalue3 = $aArray2b[0]
						ElseIf $aArray3b <> 0 Then
							$cookievalue3 = $aArray3b[0]
						ElseIf $aArray4b <> 0 Then
							$cookievalue3 = $aArray4b[0]
						ElseIf $aArray5b <> 0 Then
							$cookievalue3 = $aArray5b[0]
						ElseIf $aArray6b <> 0 Then
							$cookievalue3 = $aArray6b[0]
						Else
							MsgBox(0, "", "Please check var ts= format")
							$cookievalue3 = 0
						EndIf
						Sleep(($stepstime * 1000))
						;#############################################################################
						$refererweb = $webpage2 & $cookievalue3

						$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage3 & $cookievalue3)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
						_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
						_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
						_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
						_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
						_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
						_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
						_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit3,StringLen($submit3))
						_WinHttpReceiveResponse($h_openRequest)
						_WinHttpReadData($h_openRequest, 0, 16777215)
					EndIf
				EndIf
			EndIf
			_WinHttpCloseHandle($h_openRequest)
			_WinHttpCloseHandle($hw_connect)
			_WinHttpCloseHandle($hw_open)
		Next
	Else
		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loaditem("Account Password", "Name")

			;#############################################################################
			$hw_open = _WinHttpOpen($User_Agent)
			$hw_connect = _WinHttpConnect($hw_open, $dutip)

			;For Netgear, it must goto index.htm first
			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpSetCredentials($h_openRequest, $WINHTTP_AUTH_TARGET_SERVER, $WINHTTP_AUTH_SCHEME_BASIC, $username, $password)
			_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)
			$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215)
			$httpreturnvalue = StringReplace($httpreturnvalue, 'var ts = "12345678"', '')
	;~ 		consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
			Sleep(1000)
			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf

	;~ 		ConsoleWrite("cookiepos value is = " & $cookiepos & @CR)
	;~ 		MsgBox(0,"",$cookiepos)
			If $cookiepos = 0 Or $cookiepos = 1 Then
				;MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray4 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("1. ck_31 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v32 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v33 = " & $cookievalue & @CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					ConsoleWrite("ck_v34 = " & $cookievalue & @CRLF)
				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v35 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
					$cookievalue = 0
				EndIf

				If GUICtrlRead($stop) = $GUI_UNCHECKED Then
					$j = 1
					;#############################################################################
					$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue);webpage=/apply.cgi?/STR_routes.htm timestamp=
					;Send Post packet(1)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
					_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
					_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
					_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
					;_WinHttpAddRequestHeaders($h_openRequest, "Content-Length: 1238")
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
					_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)

					_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit1, StringLen($submit1))
					_WinHttpReceiveResponse($h_openRequest)
					$httpreturnvalue2 = _WinHttpReadData($h_openRequest, 0, 16777215)
					$httpreturnvalue2 = StringReplace($httpreturnvalue2, 'var ts = "12345678"', '')
	;~ 				ConsoleWrite("============>>>"& $httpreturnvalue2 &@CRLF)
					; Post #2
					Local $aArray1 = _StringBetween($httpreturnvalue2, 'var ts = "', '"')
					Local $aArray2 = _StringBetween($httpreturnvalue2, "var ts='", "'")
					Local $aArray3 = _StringBetween($httpreturnvalue2, 'var ts="', '"')
					Local $aArray4 = _StringBetween($httpreturnvalue2, ' timestamp=', '"')
					Local $aArray5 = _StringBetween($httpreturnvalue2, 'var timestampBuff="', '"')

					If $aArray1 <> 0 Then
						$cookievalue2 = $aArray1[0]
						ConsoleWrite("1. ck_31 = " & $cookievalue & @CRLF)
					ElseIf $aArray2 <> 0 Then
						$cookievalue2 = $aArray2[0]
						ConsoleWrite($cookievalue2 & @CRLF)
					ElseIf $aArray3 <> 0 Then
						$cookievalue2 = $aArray3[0]
						ConsoleWrite($cookievalue2 & @CRLF)
					ElseIf $aArray4 <> 0 Then
						$cookievalue2 = $aArray4[0]
						ConsoleWrite($cookievalue2 & @CRLF)
					ElseIf $aArray5 <> 0 Then
						$cookievalue2 = $aArray5[0]
						ConsoleWrite($cookievalue2 & @CRLF)
					Else
						MsgBox(0, "", "Please check var ts= format")
						$cookievalue2 = 0
					EndIf
					If GUICtrlRead($stop) = $GUI_UNCHECKED Then
						Sleep(($stepstime * 1000))
						;#############################################################################
						$refererweb = $webpage & $cookievalue2
						$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage2 & $cookievalue2);webpage=/apply.cgi?/STR_routes.htm timestamp=
						;Send Post packet(1)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
						_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
						_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
						_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
						_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
						_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
						_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
						_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
						_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
						_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit2, StringLen($submit2))
						_WinHttpReceiveResponse($h_openRequest)
						$httpreturnvalue3 = _WinHttpReadData($h_openRequest, 0, 16777215)
						$httpreturnvalue3 = StringReplace($httpreturnvalue3, 'var ts = "12345678"', '')
						; Post #3
						Local $aArray1 = _StringBetween($httpreturnvalue3, 'var ts = "', '"')
						Local $aArray2 = _StringBetween($httpreturnvalue3, "var ts='", "'")
						Local $aArray3 = _StringBetween($httpreturnvalue3, 'var ts="', '"')
						Local $aArray4 = _StringBetween($httpreturnvalue3, ' timestamp=', '"')
						Local $aArray5 = _StringBetween($httpreturnvalue3, 'var timestampBuff="', '"')

						If $aArray1 <> 0 Then
							$cookievalue3 = $aArray1[0]
							ConsoleWrite("1. ck_33 = " & $cookievalue & @CRLF)
						ElseIf $aArray2 <> 0 Then
							$cookievalue3 = $aArray2[0]
						ElseIf $aArray3 <> 0 Then
							$cookievalue3 = $aArray3[0]
						ElseIf $aArray4 <> 0 Then
							$cookievalue3 = $aArray4[0]
						ElseIf $aArray5 <> 0 Then
							$cookievalue3 = $aArray5[0]
						Else
							MsgBox(0, "", "Please check var ts= format")
							$cookievalue3 = 0
						EndIf
						Sleep(($stepstime * 1000))
						;#############################################################################
						$refererweb = $webpage2 & $cookievalue3
						$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage3 & $cookievalue3);webpage=/apply.cgi?/STR_routes.htm timestamp=
						;Send Post packet(1)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
						_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
						_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
						_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
						_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
						_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
						_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
						_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
						_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
						_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit3, StringLen($submit3))
						_WinHttpReceiveResponse($h_openRequest)
						_WinHttpReadData($h_openRequest, 0, 16777215)
					EndIf
				EndIf
			EndIf
			_WinHttpCloseHandle($h_openRequest)
			_WinHttpCloseHandle($hw_connect)
			_WinHttpCloseHandle($hw_open)
		Next
	EndIf
EndFunc   ;==>post3_blankstate

Func post_backup($dutip, $submit1, $password, $auth1, $webpage, $lreferer)
	$x = 0
	$j = 0
	ConsoleWrite( "$day_after_login = " & $day_after_login & ' Cookie ==> ' & $cookie & @CRLF)
	If String($day_after_login) = 'Yes' Then
		If $cookie = "" Then $cookie = day_after()
;~ 		$cookie = day_after()
		ConsoleWrite("1. Cookie ==> " & $cookie & @CRLF)
		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loadini("Account Password", 1)

			$hw_open = _WinHttpOpen($User_Agent)
			$hw_connect = _WinHttpConnect($hw_open, $dutip)

			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
			_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
			_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
			_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&"http://"& $dutip & "/adv_index.htm")
			_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
			_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)
			$httpreturnvalue = _WinHttpReadData($h_openRequest,0,16777215)
			$httpreturnvalue = StringReplace($httpreturnvalue, 'var ts = "12345678"', '')
			sleep(1000)
			;consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf

			ConsoleWrite("cookiepos value is = " & $cookiepos & @CR)

			If $cookiepos = 0 Or $cookiepos = 1 Then
				;MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray3a = _StringBetween($httpreturnvalue,  "var ts = '","'" )
				Local $aArray4 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("ck_v1 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v2 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v3 = " & $cookievalue & @CRLF)
				ElseIf $aArray3a<>0 Then
					$cookievalue=$aArray3a[0]
					consolewrite("3a = " & $cookievalue &@CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					;try start
					$httpback = $httpreturnvalue
					While $cookievalue = ""
						$aArray4 = _StringBetween($httpreturnvalue, 'timestamp=', '</html>')
						If @error Then
							$aArray4 = _StringBetween($httpback, 'var armorts="', '"')
							If $aArray4 <> 0 Then
								$cookievalue = $aArray4[0]
								ConsoleWrite("armor ts = " & $aArray4[0] &@CRLF)
							Else
								ConsoleWrite("ck4 = no timestame value" & @CRLF)
							EndIf
								ExitLoop
						EndIf
						$httpreturnvalue = $aArray4[0]
						Local $aArray4a = _StringBetween($httpreturnvalue, '', '"')
						$cookievalue = $aArray4a[0]

						If StringIsDigit($cookievalue) <> 1 Then
							$cookievalue = ""
						EndIf

						If $cookievalue <> "" Then
							ConsoleWrite("ck4 = " & $cookievalue & @CRLF)
							ExitLoop
						EndIf
						$httpreturnvalue = $httpreturnvalue & '</html>'
					WEnd

				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v5 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
				EndIf

				$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
				_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
				_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
				_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
				_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
				_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
				_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit1,StringLen($submit1))

				_WinHttpReceiveResponse($h_openRequest)
				_WinHttpReadData($h_openRequest, 0, 16777215)

;~ 				$check_cookie=_WinHttpReadData($h_openRequest,0,16777215)
;~ 				If StringInStr($httpreturnvalue, "cookie") <> 0 Then
;~ 					ConsoleWrite("$check_cookie = " & $check_cookie & @CRLF)
;~ 				Else
;~ 					ConsoleWrite("$check_cookie = 0 " & @CRLF & $check_cookie &@CRLF)
;~ 				EndIf

				_WinHttpCloseHandle($h_openRequest)
				_WinHttpCloseHandle($hw_connect)
				_WinHttpCloseHandle($hw_open)

				Return 0
			EndIf
		Next
	Else
;~ 		ConsoleWrite("auth1 ===> " & $auth1 &@CRLF)
;~ 		_logs("auth1 ===> " & $auth1 &@CRLF)
		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loaditem("Account Password", "Name")

			;#############################################################################
			$hw_open = _WinHttpOpen($User_Agent)
			; Syntax.........: _WinHttpConnect($hSession, $sServerName [, $iServerPort = Default ])
			$hw_connect = _WinHttpConnect($hw_open, $dutip)
			;For Netgear, it must goto index.htm first
			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpSetCredentials($h_openRequest, $WINHTTP_AUTH_TARGET_SERVER, $WINHTTP_AUTH_SCHEME_BASIC, $username, $password)
			_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)

			$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215) & "</strend>"
;~ 	 		ConsoleWrite("Len = "& StringLen($httpreturnvalue)&@CRLF)
			Sleep(1000)
;~ 			consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf

			ConsoleWrite("cookiepos value is = " & $cookiepos & @CR)
			If $cookiepos = 0 Or $cookiepos = 1 Then
;~ 				ConsoleWrite("Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray3a = _StringBetween($httpreturnvalue,  "var ts = '","'" )
				Local $aArray4 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("ck_v1 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v2 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v3 = " & $cookievalue & @CRLF)
				ElseIf $aArray3a<>0 Then
					$cookievalue=$aArray3a[0]
					consolewrite("3a = " & $cookievalue &@CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					;try start
					$httpback = $httpreturnvalue
					While $cookievalue = ""
						$aArray4 = _StringBetween($httpreturnvalue, 'timestamp=', '</html>')
						If @error Then
							$aArray4 = _StringBetween($httpback, 'var armorts="', '"')
							If $aArray4 <> 0 Then
								$cookievalue = $aArray4[0]
								ConsoleWrite("armor ts= = " & $aArray4[0] &@CRLF)
							Else
								ConsoleWrite("ck4 = no timestame value" & @CRLF)
							EndIf
								ExitLoop
						EndIf
						$httpreturnvalue = $aArray4[0]
						Local $aArray4a = _StringBetween($httpreturnvalue, '', '"')
						$cookievalue = $aArray4a[0]

						If StringIsDigit($cookievalue) <> 1 Then
							$cookievalue = ""
						EndIf

						If $cookievalue <> "" Then
							ConsoleWrite("ck4 = " & $cookievalue & @CRLF)
							ExitLoop
						EndIf
						$httpreturnvalue = $httpreturnvalue & '</html>'
					WEnd

				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v5 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
				EndIf

				;#############################################################################
				$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue);webpage=/apply.cgi?/STR_routes.htm timestamp=
;~ 	 			consolewrite(@CR&$webpage&$cookievalue&@CR)
				;Send Post packet(1)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
				_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
				_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
				_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
				_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
				;_WinHttpAddRequestHeaders($h_openRequest, "Content-Length: 1238")
				_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
				_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
				_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
				_WinHttpAddRequestHeaders($h_openRequest, "Upgrade-Insecure-Requests: 1")
				;_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic YWRtaW46cGFzc3dvcmQ=")

				_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit1, StringLen($submit1))
				_WinHttpReceiveResponse($h_openRequest)
;~ 				_WinHttpReadData($h_openRequest, 0, 16777215)
				$check_cookie=_WinHttpReadData($h_openRequest,0,16777215)
;~ 				If StringInStr($check_cookie, "Set-Cookie") <> 0 Then
;~ 					ConsoleWrite("$check_cookie = " & @CRLF)
;~ 				Else
;~ 					ConsoleWrite("$check_cookie = 0 " & @CRLF)
;~ 				EndIf
				_WinHttpCloseHandle($h_openRequest)
				_WinHttpCloseHandle($hw_connect)
				_WinHttpCloseHandle($hw_open)
				Return 0
			EndIf
		Next
	EndIf
EndFunc   ;==>post_backup

Func post2_backup($dutip, $submit1, $password, $auth1, $webpage, $lreferer, $webpage2, $submit2)
	ConsoleWrite("AA " )
	$x = 0
	$j = 0
	If String($day_after_login) = 'Yes' Then
		If $cookie = "" Then $cookie = day_after()
;~ 		$cookie = day_after()
		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loaditem("Account Password", "Name")

			;#############################################################################
			$hw_open = _WinHttpOpen($User_Agent)
			$hw_connect = _WinHttpConnect($hw_open, $dutip)

			;For Netgear, it must goto index.htm first
			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
			_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
			_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
			_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&"http://"& $dutip & "/adv_index.htm")
			_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
			_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)
			$httpreturnvalue = _WinHttpReadData($h_openRequest,0,16777215)
			$httpreturnvalue = StringReplace($httpreturnvalue, 'var ts = "12345678"', '')
			sleep(1000)

			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf
	;~ 		ConsoleWrite("cookiepos value is = " & $cookiepos & @CR)
			If $cookiepos = 0 Or $cookiepos = 1 Then
				;MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray3a = _StringBetween($httpreturnvalue, "var ts = '", "'")
				Local $aArray4 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("ck_v21 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v22 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v23 = " & $cookievalue & @CRLF)
;~ 					If $cookievalue = 12345678 Then
;~ 						$cookievalue = $aArray4[0]
;~ 						If $cookievalue = "" Then
;~ 							$cookievalue = $aArray4[1]
;~ 						EndIf
;~ 						ConsoleWrite("ck_v24 = " & $cookievalue & @CRLF)
;~ 					EndIf
				ElseIf $aArray3a <> 0 Then
					$cookievalue = $aArray3a[0]
					ConsoleWrite("ck_v3a = " & $cookievalue & @CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					If $cookievalue = "" Then
						$cookievalue = $aArray4[1]
					EndIf
					ConsoleWrite("ck_v24 = " & $cookievalue & @CRLF)
				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v25 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
					ConsoleWrite("Post 2-1 Please check var ts= format")
					$cookievalue = 0
				EndIf
				If GUICtrlRead($stop) = $GUI_UNCHECKED Then
					$j = 1
					;#############################################################################
					$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
					_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
					_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
					_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
					_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit1,StringLen($submit1))

					_WinHttpReceiveResponse($h_openRequest)
					$httpreturnvalue2 = _WinHttpReadData($h_openRequest, 0, 16777215)
					$httpreturnvalue2 = StringReplace($httpreturnvalue2, 'var ts = "12345678"', '')

					Local $aArray1 = _StringBetween($httpreturnvalue2, 'var ts="', '"')
					Local $aArray2 = _StringBetween($httpreturnvalue2, "var ts='", "'")
					Local $aArray3 = _StringBetween($httpreturnvalue2, 'var ts = "', '"')
					Local $aArray3a = _StringBetween($httpreturnvalue2, "var ts = '", "'")
					Local $aArray4 = _StringBetween($httpreturnvalue2, ' timestamp=', '"')
					Local $aArray5 = _StringBetween($httpreturnvalue2, 'var timestampBuff="', '"')

					If $aArray1 <> 0 Then
						$cookievalue2 = $aArray1[0]
						ConsoleWrite("QQ1 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray2 <> 0 Then
						$cookievalue2 = $aArray2[0]
						ConsoleWrite("QQ2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray3 <> 0 Then
						$cookievalue2 = $aArray3[0]
						ConsoleWrite("QQ3 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray3a <> 0 Then
						$cookievalue2 = $aArray3a[0]
						ConsoleWrite("QQ3a = " & $cookievalue2 & @CRLF)
					ElseIf $aArray4 <> 0 Then
						$cookievalue2 = $aArray4[0]
						ConsoleWrite("QQ4 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray5 <> 0 Then
						$cookievalue2 = $aArray5[0]
						ConsoleWrite("QQ5 = " & $cookievalue2 & @CRLF)
					Else
						ConsoleWrite("Post 2 Please check var ts= format")
						MsgBox(0, "", "Please check var ts= format")
						$cookievalue2 = 0
					EndIf

					;#############################################################################
					$refererweb = $webpage & $cookievalue

					$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage2 & $cookievalue2)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
					_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
					_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
					_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
					_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit2,StringLen($submit2))

					_WinHttpReceiveResponse($h_openRequest)
					_WinHttpReadData($h_openRequest, 0, 16777215)
				EndIf
				_WinHttpCloseHandle($h_openRequest)
				_WinHttpCloseHandle($hw_connect)
				_WinHttpCloseHandle($hw_open)
			EndIf
		Next
	Else
		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loaditem("Account Password", "Name")

			;#############################################################################
			$hw_open = _WinHttpOpen($User_Agent)
			$hw_connect = _WinHttpConnect($hw_open, $dutip)

			;For Netgear, it must goto index.htm first

			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpSetCredentials($h_openRequest, $WINHTTP_AUTH_TARGET_SERVER, $WINHTTP_AUTH_SCHEME_BASIC, $username, $password)
			_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)

			$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215)
			$httpreturnvalue = StringReplace($httpreturnvalue2, 'var ts = "12345678"', '')
			;consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
			Sleep(1000)

			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf
	;~ 		ConsoleWrite("cookiepos value is = " & $cookiepos & @CR)
	;~ 		MsgBox(0,"",$cookiepos)
			If $cookiepos = 0 Or $cookiepos = 1 Then
				;MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray3a = _StringBetween($httpreturnvalue, "var ts = '", "'")
				Local $aArray4 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("ck_v21 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v22 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v23 = " & $cookievalue & @CRLF)
					If $cookievalue = 12345678 Then
						$cookievalue = $aArray4[0]
						If $cookievalue = "" Then
							$cookievalue = $aArray4[1]
						EndIf
						ConsoleWrite("ck_v24 = " & $cookievalue & @CRLF)
					EndIf
				ElseIf $aArray3a <> 0 Then
					$cookievalue2 = $aArray3a[0]
					ConsoleWrite($cookievalue2 & @CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					If $cookievalue = "" Then
						$cookievalue = $aArray4[1]
					EndIf
					ConsoleWrite("ck_v24 = " & $cookievalue & @CRLF)
				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v25 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
					$cookievalue = 0
				EndIf
				If GUICtrlRead($stop) = $GUI_UNCHECKED Then
					$j = 1
					;#############################################################################
					$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue);webpage=/apply.cgi?/STR_routes.htm timestamp=

		;~ 	consolewrite(@CR&$webpage&$cookievalue&@CR)
					;Send Post packet(1)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
					_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
					_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
					_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
					;_WinHttpAddRequestHeaders($h_openRequest, "Content-Length: 1238")
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
					_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
					;_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic YWRtaW46cGFzc3dvcmQ=")

					_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit1, StringLen($submit1))
					_WinHttpReceiveResponse($h_openRequest)
					$httpreturnvalue2 = _WinHttpReadData($h_openRequest, 0, 16777215)
					$httpreturnvalue2 = StringReplace($httpreturnvalue2, 'var ts = "12345678"', '')
					Local $aArray1 = _StringBetween($httpreturnvalue2, 'var ts="', '"')
					Local $aArray2 = _StringBetween($httpreturnvalue2, "var ts='", "'")
					Local $aArray3 = _StringBetween($httpreturnvalue2, 'var ts = "', '"')
					Local $aArray3a = _StringBetween($httpreturnvalue2, "var ts = '", "'")
					Local $aArray4 = _StringBetween($httpreturnvalue2, ' timestamp=', '"')
					Local $aArray5 = _StringBetween($httpreturnvalue2, 'var timestampBuff="', '"')

					If $aArray1 <> 0 Then
						$cookievalue2 = $aArray1[0]
						ConsoleWrite("QQQ1 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray2 <> 0 Then
						$cookievalue2 = $aArray2[0]
						ConsoleWrite("QQQ2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray3 <> 0 Then
						$cookievalue2 = $aArray3[0]
						ConsoleWrite("QQQ3 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray3a <> 0 Then
						$cookievalue2 = $aArray3a[0]
						ConsoleWrite($cookievalue2 & @CRLF)
					ElseIf $aArray4 <> 0 Then
						$cookievalue2 = $aArray4[0]
						ConsoleWrite("QQQ4 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray5 <> 0 Then
						$cookievalue2 = $aArray5[0]
						ConsoleWrite("QQQ5 = " & $cookievalue2 & @CRLF)
					Else
						MsgBox(0, "", "Please check var ts= format")
						$cookievalue2 = 0
					EndIf

					;#############################################################################
					$refererweb = $webpage & $cookievalue

					$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage2 & $cookievalue2);webpage=/apply.cgi?/STR_routes.htm timestamp=
					;Send Post packet(1)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
					_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
					_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
					_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
					_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
					_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit2, StringLen($submit2))
					_WinHttpReceiveResponse($h_openRequest)
					_WinHttpReadData($h_openRequest, 0, 16777215)
				EndIf
				_WinHttpCloseHandle($h_openRequest)
				_WinHttpCloseHandle($hw_connect)
				_WinHttpCloseHandle($hw_open)
			EndIf
		Next
	EndIf
EndFunc   ;==>post2_backup

Func post3_backup($dutip, $submit1, $password, $auth1, $webpage, $lreferer, $webpage2, $submit2, $webpage3, $submit3)
	ConsoleWrite("post 3" & @CRLF)
	$x = 0
	$j = 0
	If String($day_after_login) = 'Yes' Then
		If $cookie = "" Then $cookie = day_after()
;~ 		$cookie = day_after()
		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loaditem("Account Password", "Name")

			;#############################################################################
			$hw_open = _WinHttpOpen($User_Agent)
			$hw_connect = _WinHttpConnect($hw_open, $dutip)

			;For Netgear, it must goto index.htm first
			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
			_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
			_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
			_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&"http://"& $dutip & "/adv_index.htm")
			_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
			_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)
			$httpreturnvalue = _WinHttpReadData($h_openRequest,0,16777215)
			$httpreturnvalue = StringReplace($httpreturnvalue, 'var ts = "12345678"', '')
			sleep(1000)

			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf

			If $cookiepos = 0 Or $cookiepos = 1 Then
				;MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray4 = _StringBetween($httpreturnvalue, 'var ts= "', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray6 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("1. ck_31 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v32-1 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v33-1 = " & $cookievalue & @CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					ConsoleWrite("ck_v34-1 = " & $cookievalue & @CRLF)
				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v35-1 = " & $cookievalue & @CRLF)
				ElseIf $aArray6 <> 0 Then
					$cookievalue = $aArray6[0]
					ConsoleWrite("ck_v36 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
					$cookievalue = 0
				EndIf

				If GUICtrlRead($stop) = $GUI_UNCHECKED Then
					$j = 1
					;#############################################################################
					$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
					_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
					_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
					_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
					_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit1,StringLen($submit1))

					_WinHttpReceiveResponse($h_openRequest)
					$httpreturnvalue2 = _WinHttpReadData($h_openRequest, 0, 16777215)
					$httpreturnvalue2 = StringReplace($httpreturnvalue2, 'var ts = "12345678"', '')
;~ 					ConsoleWrite("============>>>"& $httpreturnvalue2 &@CRLF)
					; Post #2
					Local $aArray1a = _StringBetween($httpreturnvalue2, 'var ts = "', '"')
					Local $aArray2a = _StringBetween($httpreturnvalue2, "var ts='", "'")
					Local $aArray3a = _StringBetween($httpreturnvalue2, 'var ts="', '"')
					Local $aArray4a = _StringBetween($httpreturnvalue2, 'var ts= "', '"')
					Local $aArray5a = _StringBetween($httpreturnvalue2, ' timestamp=', '"')
					Local $aArray6a = _StringBetween($httpreturnvalue2, 'var timestampBuff="', '"')

					If $aArray1a <> 0 Then
						$cookievalue2 = $aArray1a[0]
						ConsoleWrite("2 ck_31-2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray2a <> 0 Then
						$cookievalue2 = $aArray2a[0]
						ConsoleWrite("ck_v32-2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray3a <> 0 Then
						$cookievalue2 = $aArray3a[0]
						ConsoleWrite("ck_v33-2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray4a <> 0 Then
						$cookievalue2 = $aArray4a[0]
						ConsoleWrite("ck_v34-2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray5a <> 0 Then
						$cookievalue2 = $aArray5a[0]
						ConsoleWrite("ck_v35-2 = " & $cookievalue2 & @CRLF)
					ElseIf $aArray6a <> 0 Then
						$cookievalue2 = $aArray6a[0]
						ConsoleWrite("ck_v36 = " & $cookievalue2 & @CRLF)
					Else
						MsgBox(0, "", "Please check var ts= format")
						$cookievalue2 = 0
					EndIf

					If GUICtrlRead($stop) = $GUI_UNCHECKED Then
						Sleep(($stepstime * 1000))
						;#############################################################################
						$refererweb = $webpage & $cookievalue2
						$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage2 & $cookievalue2)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
						_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
						_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
						_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
						_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
						_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
						_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
						_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit2,StringLen($submit2))
						_WinHttpReceiveResponse($h_openRequest)
						$httpreturnvalue3 = _WinHttpReadData($h_openRequest, 0, 16777215)
						$httpreturnvalue3 = StringReplace($httpreturnvalue3, 'var ts = "12345678"', '')
						; Post #3
						Local $aArray1b = _StringBetween($httpreturnvalue3, 'var ts = "', '"')
						Local $aArray2b = _StringBetween($httpreturnvalue3, "var ts='", "'")
						Local $aArray3b = _StringBetween($httpreturnvalue3, 'var ts="', '"')
						Local $aArray4b = _StringBetween($httpreturnvalue3, 'var ts= "', '"')
						Local $aArray5b = _StringBetween($httpreturnvalue3, ' timestamp=', '"')
						Local $aArray6b = _StringBetween($httpreturnvalue3, 'var timestampBuff="', '"')

						If $aArray1b <> 0 Then
							$cookievalue3 = $aArray1b[0]
						ElseIf $aArray2b <> 0 Then
							$cookievalue3 = $aArray2b[0]
						ElseIf $aArray3b <> 0 Then
							$cookievalue3 = $aArray3b[0]
						ElseIf $aArray4b <> 0 Then
							$cookievalue3 = $aArray4b[0]
						ElseIf $aArray5b <> 0 Then
							$cookievalue3 = $aArray5b[0]
						ElseIf $aArray6b <> 0 Then
							$cookievalue3 = $aArray6b[0]
						Else
							MsgBox(0, "", "Please check var ts= format")
							$cookievalue3 = 0
						EndIf
						Sleep(($stepstime * 1000))
						;#############################################################################
						$refererweb = $webpage2 & $cookievalue3

						$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage3 & $cookievalue3)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
						_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
						_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
						_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
						_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
						_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
						_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
						_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit3,StringLen($submit3))
						_WinHttpReceiveResponse($h_openRequest)
						_WinHttpReadData($h_openRequest, 0, 16777215)
					EndIf
				EndIf
			EndIf
			_WinHttpCloseHandle($h_openRequest)
			_WinHttpCloseHandle($hw_connect)
			_WinHttpCloseHandle($hw_open)
		Next
	Else
		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loaditem("Account Password", "Name")

			;#############################################################################
			$hw_open = _WinHttpOpen($User_Agent)
			$hw_connect = _WinHttpConnect($hw_open, $dutip)

			;For Netgear, it must goto index.htm first
			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpSetCredentials($h_openRequest, $WINHTTP_AUTH_TARGET_SERVER, $WINHTTP_AUTH_SCHEME_BASIC, $username, $password)
			_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)
			$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215)
			$httpreturnvalue = StringReplace($httpreturnvalue, 'var ts = "12345678"', '')
	;~ 		consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
			Sleep(1000)
			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf

	;~ 		ConsoleWrite("cookiepos value is = " & $cookiepos & @CR)
	;~ 		MsgBox(0,"",$cookiepos)
			If $cookiepos = 0 Or $cookiepos = 1 Then
				;MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray4 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("1. ck_31 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v32 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v33 = " & $cookievalue & @CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					ConsoleWrite("ck_v34 = " & $cookievalue & @CRLF)
				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v35 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
					$cookievalue = 0
				EndIf

				If GUICtrlRead($stop) = $GUI_UNCHECKED Then
					$j = 1
					;#############################################################################
					$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue);webpage=/apply.cgi?/STR_routes.htm timestamp=
					;Send Post packet(1)
					_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
					_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
					_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
					_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
					_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
					_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
					;_WinHttpAddRequestHeaders($h_openRequest, "Content-Length: 1238")
					_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
					_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
					_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)

					_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit1, StringLen($submit1))
					_WinHttpReceiveResponse($h_openRequest)
					$httpreturnvalue2 = _WinHttpReadData($h_openRequest, 0, 16777215)
					$httpreturnvalue2 = StringReplace($httpreturnvalue2, 'var ts = "12345678"', '')
	;~ 				ConsoleWrite("============>>>"& $httpreturnvalue2 &@CRLF)
					; Post #2
					Local $aArray1 = _StringBetween($httpreturnvalue2, 'var ts = "', '"')
					Local $aArray2 = _StringBetween($httpreturnvalue2, "var ts='", "'")
					Local $aArray3 = _StringBetween($httpreturnvalue2, 'var ts="', '"')
					Local $aArray4 = _StringBetween($httpreturnvalue2, ' timestamp=', '"')
					Local $aArray5 = _StringBetween($httpreturnvalue2, 'var timestampBuff="', '"')

					If $aArray1 <> 0 Then
						$cookievalue2 = $aArray1[0]
						ConsoleWrite("1. ck_31 = " & $cookievalue & @CRLF)
					ElseIf $aArray2 <> 0 Then
						$cookievalue2 = $aArray2[0]
						ConsoleWrite($cookievalue2 & @CRLF)
					ElseIf $aArray3 <> 0 Then
						$cookievalue2 = $aArray3[0]
						ConsoleWrite($cookievalue2 & @CRLF)
					ElseIf $aArray4 <> 0 Then
						$cookievalue2 = $aArray4[0]
						ConsoleWrite($cookievalue2 & @CRLF)
					ElseIf $aArray5 <> 0 Then
						$cookievalue2 = $aArray5[0]
						ConsoleWrite($cookievalue2 & @CRLF)
					Else
						MsgBox(0, "", "Please check var ts= format")
						$cookievalue2 = 0
					EndIf
					If GUICtrlRead($stop) = $GUI_UNCHECKED Then
						Sleep(($stepstime * 1000))
						;#############################################################################
						$refererweb = $webpage & $cookievalue2
						$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage2 & $cookievalue2);webpage=/apply.cgi?/STR_routes.htm timestamp=
						;Send Post packet(1)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
						_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
						_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
						_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
						_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
						_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
						_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
						_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
						_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
						_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit2, StringLen($submit2))
						_WinHttpReceiveResponse($h_openRequest)
						$httpreturnvalue3 = _WinHttpReadData($h_openRequest, 0, 16777215)
						$httpreturnvalue3 = StringReplace($httpreturnvalue3, 'var ts = "12345678"', '')
						; Post #3
						Local $aArray1 = _StringBetween($httpreturnvalue3, 'var ts = "', '"')
						Local $aArray2 = _StringBetween($httpreturnvalue3, "var ts='", "'")
						Local $aArray3 = _StringBetween($httpreturnvalue3, 'var ts="', '"')
						Local $aArray4 = _StringBetween($httpreturnvalue3, ' timestamp=', '"')
						Local $aArray5 = _StringBetween($httpreturnvalue3, 'var timestampBuff="', '"')

						If $aArray1 <> 0 Then
							$cookievalue3 = $aArray1[0]
							ConsoleWrite("1. ck_33 = " & $cookievalue & @CRLF)
						ElseIf $aArray2 <> 0 Then
							$cookievalue3 = $aArray2[0]
						ElseIf $aArray3 <> 0 Then
							$cookievalue3 = $aArray3[0]
						ElseIf $aArray4 <> 0 Then
							$cookievalue3 = $aArray4[0]
						ElseIf $aArray5 <> 0 Then
							$cookievalue3 = $aArray5[0]
						Else
							MsgBox(0, "", "Please check var ts= format")
							$cookievalue3 = 0
						EndIf
						Sleep(($stepstime * 1000))
						;#############################################################################
						$refererweb = $webpage2 & $cookievalue3
						$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage3 & $cookievalue3);webpage=/apply.cgi?/STR_routes.htm timestamp=
						;Send Post packet(1)
						_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
						_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
						_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
						_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
						_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
						_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
						_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
						_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
						_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
						_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit3, StringLen($submit3))
						_WinHttpReceiveResponse($h_openRequest)
						_WinHttpReadData($h_openRequest, 0, 16777215)
					EndIf
				EndIf
			EndIf
			_WinHttpCloseHandle($h_openRequest)
			_WinHttpCloseHandle($hw_connect)
			_WinHttpCloseHandle($hw_open)
		Next
	EndIf
EndFunc   ;==>post3_backup

Func getfw()
	$x = 0
	$j = 0
	$dutip = _GUICtrlIpAddress_Get($dutIPnow)
	$username = loaditem("Account Password", "Name")
	$password = loaditem("Account Password", "Password")
	$auth1 = loaditem("Account Password", "auth")
	$lreferer = "/hidden_info.htm"
	$refererweb = "http://" & $dutip & $lreferer
	$checkpage = $lreferer
	$key1 = loaditem("hidden_info", "FW-key")
	$key2 = loaditem("hidden_info", "SN-key")
	$key3 = loaditem("hidden_info", "Region-key")
	$key4 = loaditem("hidden_info", "LAN MAC")
	;Start send HTTP get
;~ 	If String($day_after_login) = 'Yes' and String($ssologin) = 'Yes' Then
	If String($day_after_login) = 'Yes' Then
		If $cookie = "" Then $cookie = day_after()
		ConsoleWrite("Get FW ... cookit = " & $cookie & @CRLF)
		For $j = 1 To 1
			$hw_open = _WinHttpOpen($User_Agent)
			; Syntax.........: _WinHttpConnect($hSession, $sServerName [, $iServerPort = Default ])
			$hw_connect = _WinHttpConnect($hw_open, $dutip)
			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
			_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
			_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
			_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&"http://" & $dutip &$lreferer)
			_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
			_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)
			$httpreturnvalue = _WinHttpReadData($h_openRequest,0,16777215)
			Sleep(1000)
			$cookiepos = StringInStr($httpreturnvalue, "FW Version :")

			If $cookiepos = 0 Or $cookiepos = 1 Then
				;MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
	;~ 			Local $aArray1 = _StringBetween($httpreturnvalue,  'FW Version :','</TR>' )
				Local $aArray1 = _StringBetween($httpreturnvalue, $key1, '</TR>')
				If $aArray1 = 0 Then
	;~ 				GUICtrlSetData($testtime, "Region : Can't get FW Version" & @CRLF, 1)
					_logs("Region : get FW Version" & @CRLF)
				Else
					$cookievalue = $aArray1[0]
					$cookievalue = StringReplace($cookievalue, "</b>", "")
					$cookievalue = StringReplace($cookievalue, "</td>", "")
					$cookievalue = StringReplace($cookievalue, "<td>", "")
					$cookievalue = StringReplace($cookievalue, "</B>", "")
					$cookievalue = StringReplace($cookievalue, "</TD>", "")
					$cookievalue = StringReplace($cookievalue, "<TD>", "")
					$cookievalue = StringReplace($cookievalue, "&nbsp", "")
					$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
					$cookievalue = StringReplace($cookievalue, ":", "")
					$cookievalue = StringReplace($cookievalue, ";", "")
					$cookievalue = StringStripWS($cookievalue, 8)
					GUICtrlSetData($fw_ver, $cookievalue)
				EndIf
				$aArray1 = _StringBetween($httpreturnvalue, $key2, '</TR>')
				If $aArray1 = 0 Then
					_logs("Region : Can't get Series number" & @CRLF)
				Else
					$cookievalue = $aArray1[0]
					$cookievalue = StringReplace($cookievalue, "</b>", "")
					$cookievalue = StringReplace($cookievalue, "</td>", "")
					$cookievalue = StringReplace($cookievalue, "<td>", "")
					$cookievalue = StringReplace($cookievalue, "</B>", "")
					$cookievalue = StringReplace($cookievalue, "</TD>", "")
					$cookievalue = StringReplace($cookievalue, "<TD>", "")
					$cookievalue = StringReplace($cookievalue, "&nbsp", "")
					$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
					$cookievalue = StringReplace($cookievalue, ":", "")
					$cookievalue = StringReplace($cookievalue, ";", "")
					$cookievalue = StringStripWS($cookievalue, 8) ;1刪除文字前空白, 8 所有空白
					_logs("Series number : " & $cookievalue & @CRLF)
				EndIf
				$aArray1 = _StringBetween($httpreturnvalue, $key3, '</TR>')
				If $aArray1 = 0 Then
					_logs("Region : Can't get region" & @CRLF)
				Else
					$cookievalue = $aArray1[0]
					$cookievalue = StringReplace($cookievalue, "</b>", "")
					$cookievalue = StringReplace($cookievalue, "</td>", "")
					$cookievalue = StringReplace($cookievalue, "<td>", "")
					$cookievalue = StringReplace($cookievalue, "</B>", "")
					$cookievalue = StringReplace($cookievalue, "</TD>", "")
					$cookievalue = StringReplace($cookievalue, "<TD>", "")
					$cookievalue = StringReplace($cookievalue, "&nbsp", "")
					$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
					$cookievalue = StringReplace($cookievalue, ":", "")
					$cookievalue = StringReplace($cookievalue, ";", "")
					$cookievalue = StringStripWS($cookievalue, 8)
					_logs("Region : " & $cookievalue & @CRLF)
					GUICtrlSetData($region_list, $cookievalue )
				EndIf
				$aArray1 = _StringBetween($httpreturnvalue, $key4, '</TR>')
				If $aArray1 = 0 Then
					_logs("LAN MAC : Can't get LAN MAC" & @CRLF)
				Else
					$cookievalue = $aArray1[0]
					$cookievalue = StringReplace($cookievalue, "</b>", "")
					$cookievalue = StringReplace($cookievalue, "</td>", "")
					$cookievalue = StringReplace($cookievalue, "<td>", "")
					$cookievalue = StringReplace($cookievalue, "</B>", "")
					$cookievalue = StringReplace($cookievalue, "</TD>", "")
					$cookievalue = StringReplace($cookievalue, "<TD>", "")
					$cookievalue = StringReplace($cookievalue, "&nbsp", "")
					$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
					$cookievalue = StringReplace($cookievalue, ";", "")
					$cookievalue = StringStripWS($cookievalue, 8)
					_logs("LAN MAC : " & $cookievalue & @CRLF)
					$LAN_MAC = StringReplace($cookievalue, ":", "")
					ConsoleWrite("LAN MAC = " & $LAN_MAC & @CRLF)
				EndIf
			EndIf
		Next
	Else
		For $j = 1 To 1
			$hw_open = _WinHttpOpen($User_Agent)
			; Syntax.........: _WinHttpConnect($hSession, $sServerName [, $iServerPort = Default ])
			$hw_connect = _WinHttpConnect($hw_open, $dutip)
			;For Netgear, it must goto index.htm first
			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpSetCredentials($h_openRequest, $WINHTTP_AUTH_TARGET_SERVER, $WINHTTP_AUTH_SCHEME_BASIC, $username, $password)
			_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)
			$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215)
	;~	consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
			Sleep(1000)
	;~ 	If StringInStr($httpreturnvalue, "Firmware Version")<>0 Then
			$cookiepos = StringInStr($httpreturnvalue, "FW Version :")
	;~ 		 consolewrite(@CR&"cookiepos value is = "&$cookiepos&@CR)
	;~ 			consolewrite("return = "& $httpreturnvalue&@CRLF)
	;~  EndIf
			If $cookiepos = 0 Or $cookiepos = 1 Then
				;MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
	;~ 			Local $aArray1 = _StringBetween($httpreturnvalue,  'FW Version :','</TR>' )
				Local $aArray1 = _StringBetween($httpreturnvalue, $key1, '</TR>')
				If $aArray1 = 0 Then
	;~ 				GUICtrlSetData($testtime, "Region : Can't get FW Version" & @CRLF, 1)
					_logs("Region : Can't get FW Version" & @CRLF)
				Else
					$cookievalue = $aArray1[0]
					$cookievalue = StringReplace($cookievalue, "</b>", "")
					$cookievalue = StringReplace($cookievalue, "</td>", "")
					$cookievalue = StringReplace($cookievalue, "<td>", "")
					$cookievalue = StringReplace($cookievalue, "</B>", "")
					$cookievalue = StringReplace($cookievalue, "</TD>", "")
					$cookievalue = StringReplace($cookievalue, "<TD>", "")
					$cookievalue = StringReplace($cookievalue, "&nbsp", "")
					$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
					$cookievalue = StringReplace($cookievalue, ":", "")
					$cookievalue = StringReplace($cookievalue, ";", "")
					$cookievalue = StringStripWS($cookievalue, 8)
	;~ 			consolewrite($cookievalue &@CRLF)
					GUICtrlSetData($fw_ver, $cookievalue)
				EndIf
				$aArray1 = _StringBetween($httpreturnvalue, $key2, '</TR>')
				If $aArray1 = 0 Then
	;~ 				GUICtrlSetData($testtime, "Region : Can't get Series number" & @CRLF, 1)
					_logs("Region : Can't get Series number" & @CRLF)
				Else
					$cookievalue = $aArray1[0]
					$cookievalue = StringReplace($cookievalue, "</b>", "")
					$cookievalue = StringReplace($cookievalue, "</td>", "")
					$cookievalue = StringReplace($cookievalue, "<td>", "")
					$cookievalue = StringReplace($cookievalue, "</B>", "")
					$cookievalue = StringReplace($cookievalue, "</TD>", "")
					$cookievalue = StringReplace($cookievalue, "<TD>", "")
					$cookievalue = StringReplace($cookievalue, "&nbsp", "")
					$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
					$cookievalue = StringReplace($cookievalue, ":", "")
					$cookievalue = StringReplace($cookievalue, ";", "")
					$cookievalue = StringStripWS($cookievalue, 8) ;1刪除文字前空白, 8 所有空白
	;~ 			consolewrite($cookievalue &@CRLF)
	;~ 				GUICtrlSetData($testtime, "Series number : " & $cookievalue & @CRLF, 1)
					_logs("Series number : " & $cookievalue & @CRLF)
				EndIf
				$aArray1 = _StringBetween($httpreturnvalue, $key3, '</TR>')
				If $aArray1 = 0 Then
	;~ 				GUICtrlSetData($testtime, "Region : Can't get region" & @CRLF, 1)
					_logs("Region : Can't get region" & @CRLF)
				Else
					$cookievalue = $aArray1[0]
					$cookievalue = StringReplace($cookievalue, "</b>", "")
					$cookievalue = StringReplace($cookievalue, "</td>", "")
					$cookievalue = StringReplace($cookievalue, "<td>", "")
					$cookievalue = StringReplace($cookievalue, "</B>", "")
					$cookievalue = StringReplace($cookievalue, "</TD>", "")
					$cookievalue = StringReplace($cookievalue, "<TD>", "")
					$cookievalue = StringReplace($cookievalue, "&nbsp", "")
					$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
					$cookievalue = StringReplace($cookievalue, ":", "")
					$cookievalue = StringReplace($cookievalue, ";", "")
					$cookievalue = StringStripWS($cookievalue, 8)
	;~ 			consolewrite($cookievalue &@CRLF)
	;~ 				GUICtrlSetData($testtime, "Region : " & $cookievalue & @CRLF, 1)
					_logs("Region : " & $cookievalue & @CRLF)
					GUICtrlSetData($region_list, $cookievalue )
				EndIf
				$aArray1 = _StringBetween($httpreturnvalue, $key4, '</TR>')
				If $aArray1 = 0 Then
					_logs("LAN MAC : Can't get LAN MAC" & @CRLF)
				Else
					$cookievalue = $aArray1[0]
					$cookievalue = StringReplace($cookievalue, "</b>", "")
					$cookievalue = StringReplace($cookievalue, "</td>", "")
					$cookievalue = StringReplace($cookievalue, "<td>", "")
					$cookievalue = StringReplace($cookievalue, "</B>", "")
					$cookievalue = StringReplace($cookievalue, "</TD>", "")
					$cookievalue = StringReplace($cookievalue, "<TD>", "")
					$cookievalue = StringReplace($cookievalue, "&nbsp", "")
					$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
					$cookievalue = StringReplace($cookievalue, ";", "")
					$cookievalue = StringStripWS($cookievalue, 8)
	;~ 			consolewrite($cookievalue &@CRLF)
	;~ 				GUICtrlSetData($testtime, "Region : " & $cookievalue & @CRLF, 1)
					_logs("LAN MAC : " & $cookievalue & @CRLF)
					$LAN_MAC = StringReplace($cookievalue, ":", "")
					ConsoleWrite("LAN MAC = " & $LAN_MAC & @CRLF)
				EndIf
			EndIf
		Next
	EndIf
	_WinHttpReceiveResponse($h_openRequest)
	_WinHttpReadData($h_openRequest, 0, 16777215)
	_WinHttpCloseHandle($h_openRequest)
	_WinHttpCloseHandle($hw_connect)
	_WinHttpCloseHandle($hw_open)
	Return 0
EndFunc   ;==>getfw

Func getfw_noauth()
	$x = 0
	$j = 0
	$dutip = _GUICtrlIpAddress_Get($dutIPnow)
	$username = loaditem("Account Password", "Name")
	$password = loaditem("Account Password", "Password")
	$auth1 = loaditem("Account Password", "auth")
	$lreferer = "/hidden_info.htm"
	$refererweb = "http://" & $dutip & $lreferer
	$checkpage = $lreferer
	$key1 = loaditem("hidden_info", "FW-key")
	$key2 = loaditem("hidden_info", "SN-key")
	$key3 = loaditem("hidden_info", "Region-key")
	$key4 = loaditem("hidden_info", "LAN MAC")
	For $j = 1 To 1
		$hw_open = _WinHttpOpen($User_Agent)
		; Syntax.........: _WinHttpConnect($hSession, $sServerName [, $iServerPort = Default ])
		$hw_connect = _WinHttpConnect($hw_open, $dutip)
		;For Netgear, it must goto index.htm first
		$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
	;~ 	_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
		_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
		_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
		_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
;~ 		_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
;~ 		_WinHttpAddRequestHeaders($h_openRequest, "Upgrade-Insecure-Requests: 1")
		_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
		_WinHttpReceiveResponse($h_openRequest)
		$header=_WinHttpQueryHeaders($h_openRequest)
;~ 		$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215)
	;~ 	consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
	;~ 	consolewrite("$header ==>" & $header & @CRLF)
		Sleep(1000)
		$acookie = _StringBetween($header, "Set-Cookie: ",";")
	;~ 	consolewrite("$header ==>" & $acookie[0] & @CRLF)
		ConsoleWrite("UBound($acookie) ===> " & UBound($acookie) & @CRLF)
		If UBound($acookie) = 1 Then $auth_token_temp = $acookie[0]
;~ 		$hw_open = _WinHttpOpen($User_Agent)
		; Syntax.........: _WinHttpConnect($hSession, $sServerName [, $iServerPort = Default ])
;~ 		$hw_connect = _WinHttpConnect($hw_open, $dutip)
		;For Netgear, it must goto index.htm first
		$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
;~ 		_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
		_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
		_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
		_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
;~ 		_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
		_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
		_WinHttpAddRequestHeaders($h_openRequest, "Cookie: ")
;~ 		_WinHttpAddRequestHeaders($h_openRequest, "Upgrade-Insecure-Requests: 1")
		_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
		_WinHttpReceiveResponse($h_openRequest)
		$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215)
;~ 		consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
		Sleep(1000)

		$cookiepos = StringInStr($httpreturnvalue, "FW Version :")
		If $cookiepos = 0 Or $cookiepos = 1 Then
			;MsgBox(0,"Error","Please check that the password is correct?")
					$j = $x
					$x = $x + 1
		Else
			Local $aArray1 = _StringBetween($httpreturnvalue, $key1, '</TR>')
			If $aArray1 = 0 Then
				_logs("Region : Can't get FW Version" & @CRLF)
			Else
				$cookievalue = $aArray1[0]
				$cookievalue = StringReplace($cookievalue, "</b>", "")
				$cookievalue = StringReplace($cookievalue, "</td>", "")
				$cookievalue = StringReplace($cookievalue, "<td>", "")
				$cookievalue = StringReplace($cookievalue, "</B>", "")
				$cookievalue = StringReplace($cookievalue, "</TD>", "")
				$cookievalue = StringReplace($cookievalue, "<TD>", "")
				$cookievalue = StringReplace($cookievalue, "&nbsp", "")
				$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
				$cookievalue = StringReplace($cookievalue, ":", "")
				$cookievalue = StringReplace($cookievalue, ";", "")
				$cookievalue = StringStripWS($cookievalue, 8)
	;~ 			consolewrite($cookievalue &@CRLF)
				GUICtrlSetData($fw_ver, $cookievalue)
			EndIf
			$aArray1 = _StringBetween($httpreturnvalue, $key2, '</TR>')
			If $aArray1 = 0 Then
	;~ 			GUICtrlSetData($testtime, "Region : Can't get Series number" & @CRLF, 1)
				_logs("Region : Can't get Series number" & @CRLF)
			Else
				$cookievalue = $aArray1[0]
				$cookievalue = StringReplace($cookievalue, "</b>", "")
				$cookievalue = StringReplace($cookievalue, "</td>", "")
				$cookievalue = StringReplace($cookievalue, "<td>", "")
				$cookievalue = StringReplace($cookievalue, "</B>", "")
				$cookievalue = StringReplace($cookievalue, "</TD>", "")
				$cookievalue = StringReplace($cookievalue, "<TD>", "")
				$cookievalue = StringReplace($cookievalue, "&nbsp", "")
				$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
				$cookievalue = StringReplace($cookievalue, ":", "")
				$cookievalue = StringReplace($cookievalue, ";", "")
				$cookievalue = StringStripWS($cookievalue, 8) ;1刪除文字前空白, 8 所有空白
				_logs("Series number : " & $cookievalue & @CRLF)
			EndIf
			$aArray1 = _StringBetween($httpreturnvalue, $key3, '</TR>')
			If $aArray1 = 0 Then
				_logs("Region : Can't get region" & @CRLF)
			Else
				$cookievalue = $aArray1[0]
				$cookievalue = StringReplace($cookievalue, "</b>", "")
				$cookievalue = StringReplace($cookievalue, "</td>", "")
				$cookievalue = StringReplace($cookievalue, "<td>", "")
				$cookievalue = StringReplace($cookievalue, "</B>", "")
				$cookievalue = StringReplace($cookievalue, "</TD>", "")
				$cookievalue = StringReplace($cookievalue, "<TD>", "")
				$cookievalue = StringReplace($cookievalue, "&nbsp", "")
				$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
				$cookievalue = StringReplace($cookievalue, ":", "")
				$cookievalue = StringReplace($cookievalue, ";", "")
				$cookievalue = StringStripWS($cookievalue, 8)
				_logs("Region : " & $cookievalue & @CRLF)
				GUICtrlSetData($region_list, $cookievalue )
			EndIf
			$aArray1 = _StringBetween($httpreturnvalue, $key4, '</TR>')
			If $aArray1 = 0 Then
				_logs("LAN MAC : Can't get LAN MAC" & @CRLF)
			Else
				$cookievalue = $aArray1[0]
				$cookievalue = StringReplace($cookievalue, "</b>", "")
				$cookievalue = StringReplace($cookievalue, "</td>", "")
				$cookievalue = StringReplace($cookievalue, "<td>", "")
				$cookievalue = StringReplace($cookievalue, "</B>", "")
				$cookievalue = StringReplace($cookievalue, "</TD>", "")
				$cookievalue = StringReplace($cookievalue, "<TD>", "")
				$cookievalue = StringReplace($cookievalue, "&nbsp", "")
				$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
				$cookievalue = StringReplace($cookievalue, ";", "")
				$cookievalue = StringStripWS($cookievalue, 8)
				_logs("LAN MAC : " & $cookievalue & @CRLF)
				$LAN_MAC = StringReplace($cookievalue, ":", "")
				ConsoleWrite("LAN MAC = " & $LAN_MAC & @CRLF)
			EndIf
		EndIf
	Next
	_WinHttpReceiveResponse($h_openRequest)
	_WinHttpReadData($h_openRequest, 0, 16777215)
	_WinHttpCloseHandle($h_openRequest)
	_WinHttpCloseHandle($hw_connect)
	_WinHttpCloseHandle($hw_open)
	Return 0
EndFunc   ;==>getfw_noauth

Func day_after()
	$dutip=$Now_IP
	ConsoleWrite("$dutip = " & $Now_IP &@CRLF)
	$login_page = loaditem("Support", "SSO login page")
	If $login_page = "" Then
		IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Support", "SSO login page", "/")
		$login_page = ""
	EndIf
	; SSO = on or off ; on:answer login ;  off: AC/PW login
	If $ssologin = "Yes" Then
		$answer1 = loaditem("Account Password", "answer1")
		$answer2 = loaditem("Account Password", "answer2")
		$hw_open = _WinHttpOpen($User_Agent)
		$hw_connect = _WinHttpConnect($hw_open, $dutip)
		$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $login_page)
		_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&"http://"& $dutip)
		_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
		_WinHttpReceiveResponse($h_openRequest)
		$httpreturnvalue=_WinHttpReadData($h_openRequest,0,16777215)
		;consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
		;Analyze the return page timestamp value
		$cookiepos = StringInStr($httpreturnvalue, "var ts =")
		If $cookiepos=0 or $cookiepos=1 Then
			return 0
		Else
			Local $aArray1 = _StringBetween($httpreturnvalue,  "var ts = ",";" )
			$ar1_temp = StringReplace($aArray1[0], '"', '')
			$ar1_temp = StringReplace($ar1_temp, "'", "")
			$cookievalue=$ar1_temp
;~ 			Local $aArray1 = _StringBetween($httpreturnvalue,  "var ts = '","'" )
;~ 			$cookievalue=$aArray1[0]
			consolewrite("------>>> "&$cookievalue &@CRLF)
		EndIf

		$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", "apply.cgi?%20timestamp="&$cookievalue)
		_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
		_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
		_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")

		_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&"http://"& $dutip & $login_page)

;~ 		$submitdataoff="submit_flag=sso_login&localPasswd="&$password&"&sso_login_type=0"
		$submitdataoff="submit_flag=login_offline&answer1=" & $answer1 & "&answer2=" & $answer2

		_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submitdataoff,StringLen($submitdataoff))
		_WinHttpReceiveResponse($h_openRequest)
		$header=_WinHttpQueryHeaders($h_openRequest)
		$httpreturnvalue=_WinHttpReadData($h_openRequest,0,16777215)
		sleep(1000)
		$cookiepos = StringInStr($header, "Cookie:")
		ConsoleWrite("day_after cookiepos = " & $cookiepos &@CRLF)
		If $cookiepos=0 or $cookiepos=1 Then
;~ 			MsgBox(0,"Error","Cannot find string! Pls check your config.")
			return 0
		Else
			Local $aArray1 = _StringBetween($header,  "Cookie:",';' )
			$cookievalue=$aArray1[0]
		EndIf
	Else
;~ 		RAX70 SSO
		$password = loaditem("Account Password", "Password")
		$hw_open = _WinHttpOpen($User_Agent)
		$hw_connect = _WinHttpConnect($hw_open, $dutip)

;~ 		$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", "day_after_login.html")
		$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $login_page)
		_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&"http://"& $dutip)
		_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
		_WinHttpReceiveResponse($h_openRequest)
		$httpreturnvalue=_WinHttpReadData($h_openRequest,0,16777215)
		;consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
		;Analyze the return page timestamp value
		$cookiepos = StringInStr($httpreturnvalue, "var ts =")
		If $cookiepos=0 or $cookiepos=1 Then
			return 0
		Else
			Local $aArray1 = _StringBetween($httpreturnvalue,  'var ts = "','"')
			$cookievalue=$aArray1[0]
			consolewrite("-------------------------------------------"&$cookievalue &@CRLF)
		EndIf

		$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", "apply.cgi?%20timestamp="&$cookievalue)
		_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
		_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
		_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")

		_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&"http://"& $dutip &"/")

;~ 		$submitdataoff="submit_flag=sso_login&localPasswd="&$password&"&sso_login_type=0"
;~ 		$submitdataoff="submit_flag=admin_login&username=admin&password=KUGFzc3dvcmQxIQ%3D%3D"
		$submitdataoff="submit_flag=admin_login&username=admin&password="&Chr(Random(48,57,1)) & base64($password)
		
		If $2base64 = "Yes" Then $submitdataoff="submit_flag=admin_login&username=admin&password=" & base64(Chr(Random(48,57,1)) & base64($password) & Chr(Random(48,57,1)))
		
		_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submitdataoff,StringLen($submitdataoff))
		_WinHttpReceiveResponse($h_openRequest)
		$header =_WinHttpQueryHeaders($h_openRequest)          ; Get packets Header
		$httpreturnvalue=_WinHttpReadData($h_openRequest,0,16777215)
		sleep(1000)
		$cookiepos = StringInStr($header, "Cookie:")
		ConsoleWrite("day_after cookiepos = " & $cookiepos &@CRLF)
		If $cookiepos=0 or $cookiepos=1 Then
;~ 			MsgBox(0,"Error","Cannot find string! Pls check your config.")
			return 0
		Else
			Local $aArray1 = _StringBetween($header,  "Cookie:",';' )
			$cookievalue=$aArray1[0]
		EndIf
	EndIf
;~ 	ConsoleWrite(" cookie ===>"& $cookievalue &@CRLF)
	return $cookievalue
EndFunc

#cs
Func get_cookie()
	$username = loaditem("Account Password", "Name")
	$password = loaditem("Account Password", "Password")
	$dutip=$Now_IP
	ConsoleWrite("$dutip = " & $Now_IP &@CRLF)
	$hw_open = _WinHttpOpen("Mozilla/5.0 (Windows NT 5.1; rv:8.0) Gecko/20100101 Firefox/8.0")
	$hw_connect = _WinHttpConnect($hw_open, $dutip)

	$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", "/")
	_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&"http://"& $dutip)
	_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
	_WinHttpReceiveResponse($h_openRequest)
	$httpreturnvalue=_WinHttpReadData($h_openRequest,0,16777215)
	;consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
	;Analyze the return page timestamp value
	$cookiepos = StringInStr($httpreturnvalue, "start.htm timestamp=")
	If $cookiepos=0 or $cookiepos=1 Then
		return 0
	Else
		Local $aArray1 = _StringBetween($httpreturnvalue,  "start.htm timestamp=",'"' )
		$cookievalue=$aArray1[0]
		consolewrite("-------------------------------------------"&$cookievalue &@CRLF)
	EndIf

	$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", "sso_login.cgi?%20timestamp="&$cookievalue)
	_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
	_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
	_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")

	_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&"http://"& $dutip &"/day_after_login.html")

	$submitdataoff="submit_flag=sso_login&localPasswd="&$password&"&sso_login_type=0"
	_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submitdataoff,StringLen($submitdataoff))
	_WinHttpReceiveResponse($h_openRequest)
	$header=_WinHttpQueryHeaders($h_openRequest)
	$httpreturnvalue=_WinHttpReadData($h_openRequest,0,16777215)
	sleep(1000)
	$cookiepos = StringInStr($header, "Cookie:")
	ConsoleWrite("day_after cookiepos = " & $cookiepos &@CRLF)
	If $cookiepos=0 or $cookiepos=1 Then
		MsgBox(0,"Error","Cannot find string! Pls check your config.")
		return 0
	Else
		Local $aArray1 = _StringBetween($header,  "Cookie:",';' )
		$cookievalue=$aArray1[0]
	EndIf
	return $cookievalue
EndFunc
#ce

Func checkdutip()
	If _GUICtrlIpAddress_Get($dutIPnow) = "0.0.0.0" Then
		$D_IP = loaditem("DUT IP", "Default_IP")
		$iping = Ping($D_IP, 250)
		If $iping Then
			$Now_IP = $D_IP
;~ 			GUICtrlSetData($dutIPnow, $D_IP)
			_GUICtrlIpAddress_Set ($dutIPnow, $D_IP)
		Else
			$D_IP = "192.168.1.1"
			$iping = Ping($D_IP, 250)
			If $iping Then
				$Now_IP = $D_IP
;~ 				GUICtrlSetData($dutIPnow, $D_IP)
				_GUICtrlIpAddress_Set ($dutIPnow, $D_IP)
			Else
				$D_IP = InputBox("Create", "Enter DUT IP address.", "127.0.0.1", "")
				$iping = Ping($D_IP, 250)
				If $iping Then
					$Now_IP = $D_IP
;~ 					GUICtrlSetData($dutIPnow, $D_IP)
					_GUICtrlIpAddress_Set ($dutIPnow, $D_IP)
				Else
					MsgBox(0, "Error", "Please connection to DUT and check DUT IP or reset to default.")
				EndIf
			EndIf
		EndIf
	Else
		$D_IP = _GUICtrlIpAddress_Get($dutIPnow)
		$iping = Ping($D_IP, 250)
		If $iping Then
			$Now_IP = $D_IP
			_GUICtrlIpAddress_Set ($dutIPnow, $D_IP)
		EndIf
	EndIf
	ConsoleWrite($Now_IP & @CRLF)
;~ 	Return $Now_IP
EndFunc   ;==>checkdutip

Func checkmodelname()
	If GUICtrlRead($modelname) = "" Then
		GUICtrlSetState($static, $GUI_DISABLE)
		GUICtrlSetState($dhcp, $GUI_DISABLE)
		GUICtrlSetState($pppoe, $GUI_DISABLE)
		GUICtrlSetState($pptp, $GUI_DISABLE)
		GUICtrlSetState($l2tp, $GUI_DISABLE)
		GUICtrlSetState($scale, $GUI_DISABLE)
		GUICtrlSetState($v6sa, $GUI_DISABLE)
		GUICtrlSetState($v6sd, $GUI_DISABLE)
		GUICtrlSetState($v6aa, $GUI_DISABLE)
		GUICtrlSetState($v6ad, $GUI_DISABLE)
		GUICtrlSetState($v6da, $GUI_DISABLE)
		GUICtrlSetState($v6dd, $GUI_DISABLE)
		GUICtrlSetState($v6pa, $GUI_DISABLE)
		GUICtrlSetState($v6pd, $GUI_DISABLE)
		GUICtrlSetState($v66a, $GUI_DISABLE)
		GUICtrlSetState($nat_tcptimout, $GUI_DISABLE)
		GUICtrlSetState($v66d, $GUI_DISABLE)
		GUICtrlSetState($v6ra, $GUI_DISABLE)
		GUICtrlSetState($v6rd, $GUI_DISABLE)
		GUICtrlSetState($factorydf, $GUI_DISABLE)
		GUICtrlSetState($blankstate, $GUI_DISABLE)
		GUICtrlSetState($checkip, $GUI_DISABLE)
		GUICtrlSetState($FDBSbox, $GUI_DISABLE)
		GUICtrlSetState($Radio_Router, $GUI_DISABLE)
		GUICtrlSetState($Radio_ADSL, $GUI_DISABLE)
		GUICtrlSetState($Radio_VDSL, $GUI_DISABLE)
		GUICtrlSetState($mem_leak, $GUI_DISABLE)
		WinSetState($dutIPnow, "", @SW_DISABLE)
		GUICtrlSetState($region_list, $GUI_DISABLE)
		GUICtrlSetState($lantype_list, $GUI_DISABLE)
		GUICtrlSetState($securitychkbox, $GUI_DISABLE)
		GUICtrlSetState($nonechkbox, $GUI_DISABLE)
		GUICtrlSetState($wpachkbox, $GUI_DISABLE)
		GUICtrlSetState($wpa2chkbox, $GUI_DISABLE)
		GUICtrlSetState($wpaEnterprisechkbox, $GUI_DISABLE)
		GUICtrlSetState($wpa2Enterprisechkbox, $GUI_DISABLE)

		GUICtrlSetState($imb_label, $GUI_DISABLE)
		GUICtrlSetState($imb_radio1, $GUI_DISABLE)
		GUICtrlSetState($imb_radio2, $GUI_DISABLE)
		GUICtrlSetState($Telnetbox1, $GUI_DISABLE)
		GUICtrlSetState($Telnet_debug, $GUI_DISABLE)
		GUICtrlSetState($Telnet_cmd, $GUI_DISABLE)
		GUICtrlSetState($Telnet_ttl, $GUI_DISABLE)
		GUICtrlSetState($stop, $GUI_DISABLE)
		GUICtrlSetState($confdut, $GUI_DISABLE)
		GUICtrlSetState($cdrchk, $GUI_DISABLE)
		GUICtrlSetState($resetdf, $GUI_DISABLE)
		GUICtrlSetState($reboot_dut, $GUI_DISABLE)
		GUICtrlSetState($chk_reboot, $GUI_DISABLE)
		GUICtrlSetState($en_debug, $GUI_DISABLE)
		GUICtrlSetState($ds_debug, $GUI_DISABLE)
		GUICtrlSetState($debug, $GUI_DISABLE)
		GUICtrlSetState($testtime, $GUI_DISABLE)
		GUICtrlSetState($clearlog, $GUI_DISABLE)
		GUICtrlSetState($debug_funclist, $GUI_DISABLE)
		GUICtrlSetState($debug_to, $GUI_DISABLE)
		GUICtrlSetState($debug_clear, $GUI_DISABLE)
		GUICtrlSetState($debug_list, $GUI_DISABLE)
		GUICtrlSetState($en_debug, $GUI_DISABLE)
		GUICtrlSetState($ds_debug, $GUI_DISABLE)
		GUICtrlSetState($select_ppp, $GUI_DISABLE)
		GUICtrlSetState($select_igmp, $GUI_DISABLE)
		GUICtrlSetState($select_macclone, $GUI_DISABLE)
		GUICtrlSetState($select_fqdn, $GUI_DISABLE)
		GUICtrlSetState($select_dhcp, $GUI_DISABLE)
		GUICtrlSetState($select_other, $GUI_DISABLE)
		GUICtrlSetState($nmap, $GUI_DISABLE)
		GUICtrlSetState($memory, $GUI_DISABLE)
		GUICtrlSetState($mem_leak_box, $GUI_DISABLE)
		GUICtrlSetState($http_on, $GUI_DISABLE)
		GUICtrlSetState($support_rm, $GUI_DISABLE)
		GUICtrlSetState($support_rip_auth, $GUI_DISABLE)
		GUICtrlSetState($support_option6061, $GUI_DISABLE)
		GUICtrlSetState($inicheck, $GUI_DISABLE)
		;Other 2
		GUICtrlSetState($select_other2, $GUI_DISABLE)
		GUICtrlSetState($select_pt, $GUI_DISABLE)
		GUICtrlSetState($pt_01, $GUI_DISABLE)
		GUICtrlSetState($pt_02, $GUI_DISABLE)
		GUICtrlSetState($select_rip, $GUI_DISABLE)
		GUICtrlSetState($select_rip_dhcp, $GUI_DISABLE)
		GUICtrlSetState($select_rip_pppoe, $GUI_DISABLE)
		GUICtrlSetState($select_ripng, $GUI_DISABLE)
		GUICtrlSetState($select_st, $GUI_DISABLE)
		;EditGUI
		GUICtrlSetState($delmodel, $GUI_DISABLE)
		GUICtrlSetState($defip, $GUI_DISABLE)
		GUICtrlSetState($ssid, $GUI_DISABLE)
		GUICtrlSetState($Ans1, $GUI_DISABLE)
		GUICtrlSetState($Ans2, $GUI_DISABLE)
		GUICtrlSetState($editsp1, $GUI_DISABLE)
		GUICtrlSetState($editsp2, $GUI_DISABLE)
		GUICtrlSetState($editsp3, $GUI_DISABLE)
		GUICtrlSetState($editacc, $GUI_DISABLE)
		GUICtrlSetState($editpw, $GUI_DISABLE)
;~ 		GUICtrlSetState($old_pw, $GUI_DISABLE)
		GUICtrlSetState($new_pw, $GUI_DISABLE)
;~ 		GUICtrlSetState($editauth, $GUI_DISABLE)
		GUICtrlSetState($save, $GUI_DISABLE)
		GUICtrlSetState($menulist, $GUI_DISABLE)
		GUICtrlSetState($datab1, $GUI_DISABLE)
		GUICtrlSetState($datab2, $GUI_DISABLE)
		GUICtrlSetState($datab3, $GUI_DISABLE)
		GUICtrlSetState($datab4, $GUI_DISABLE)
		GUICtrlSetState($datab5, $GUI_DISABLE)
		GUICtrlSetState($datab6, $GUI_DISABLE)
		GUICtrlSetState($datab7, $GUI_DISABLE)
		GUICtrlSetState($datab8, $GUI_DISABLE)
		GUICtrlSetState($datab9, $GUI_DISABLE)
		GUICtrlSetState($datab10, $GUI_DISABLE)
		GUICtrlSetState($datab11, $GUI_DISABLE)
		GUICtrlSetState($datab12, $GUI_DISABLE)
		GUICtrlSetState($datab13, $GUI_DISABLE)
		GUICtrlSetState($datab14, $GUI_DISABLE)
		GUICtrlSetState($datab15, $GUI_DISABLE)
		GUICtrlSetState($savedata, $GUI_DISABLE)
;~ 		Function off
		GUICtrlSetState($static_box, $GUI_DISABLE)
		GUICtrlSetState($dhcp_box, $GUI_DISABLE)
		GUICtrlSetState($pppoe_box, $GUI_DISABLE)
		GUICtrlSetState($pptp_box, $GUI_DISABLE)
		GUICtrlSetState($l2tp_box, $GUI_DISABLE)
		GUICtrlSetState($scale_box, $GUI_DISABLE)
		GUICtrlSetState($v6sa_box, $GUI_DISABLE)
		GUICtrlSetState($v6sd_box, $GUI_DISABLE)
		GUICtrlSetState($v6aa_box, $GUI_DISABLE)
		GUICtrlSetState($v6ad_box, $GUI_DISABLE)
		GUICtrlSetState($v6da_box, $GUI_DISABLE)
		GUICtrlSetState($v6dd_box, $GUI_DISABLE)
		GUICtrlSetState($v6pa_box, $GUI_DISABLE)
		GUICtrlSetState($v6pd_box, $GUI_DISABLE)
		GUICtrlSetState($v66a_box, $GUI_DISABLE)
		GUICtrlSetState($v66d_box, $GUI_DISABLE)
		GUICtrlSetState($v6ra_box, $GUI_DISABLE)
		GUICtrlSetState($v6rd_box, $GUI_DISABLE)
		GUICtrlSetState($selectall, $GUI_DISABLE)
		GUICtrlSetState($deselectall, $GUI_DISABLE)
;~ 		GUICtrlSetState($cdrIP, $GUI_DISABLE)
		WinSetState($cdrIP, "", @SW_DISABLE)
		GUICtrlSetState($rungui1, $GUI_DISABLE)
		GUICtrlSetState($fw_ver, $GUI_DISABLE)
		GUICtrlSetState($runall, $GUI_DISABLE)
		GUICtrlSetState($select_gui1, $GUI_DISABLE)
		GUICtrlSetState($select_ipv4, $GUI_DISABLE)
		GUICtrlSetState($select_ipv6, $GUI_DISABLE)
		GUICtrlSetState($select_gui2, $GUI_DISABLE)
		GUICtrlSetState($pppoe01, $GUI_DISABLE)
		GUICtrlSetState($pppoe02, $GUI_DISABLE)
		GUICtrlSetState($pppoe03, $GUI_DISABLE)
		GUICtrlSetState($pppoe04, $GUI_DISABLE)
		GUICtrlSetState($pppoe05, $GUI_DISABLE)
		GUICtrlSetState($pptp01, $GUI_DISABLE)
		GUICtrlSetState($pptp02, $GUI_DISABLE)
		GUICtrlSetState($pptp03, $GUI_DISABLE)
		GUICtrlSetState($pptp04, $GUI_DISABLE)
		GUICtrlSetState($pptp05, $GUI_DISABLE)
		GUICtrlSetState($l2tp01, $GUI_DISABLE)
		GUICtrlSetState($l2tp02, $GUI_DISABLE)
		GUICtrlSetState($l2tp03, $GUI_DISABLE)
		GUICtrlSetState($l2tp04, $GUI_DISABLE)
		GUICtrlSetState($l2tp05, $GUI_DISABLE)
		GUICtrlSetState($ripv1chk, $GUI_DISABLE)
		GUICtrlSetState($ripv2bchk, $GUI_DISABLE)
		GUICtrlSetState($ripv2bsimplechk, $GUI_DISABLE)
		GUICtrlSetState($ripv2bmd5chk, $GUI_DISABLE)
		GUICtrlSetState($ripv2mchk, $GUI_DISABLE)
		GUICtrlSetState($ripv2msimplechk, $GUI_DISABLE)
		GUICtrlSetState($ripv2mmd5chk, $GUI_DISABLE)
		GUICtrlSetState($ripv1chk_dhcp, $GUI_DISABLE)
		GUICtrlSetState($ripv2bchk_dhcp, $GUI_DISABLE)
		GUICtrlSetState($ripv2bsimplechk_dhcp, $GUI_DISABLE)
		GUICtrlSetState($ripv2bmd5chk_dhcp, $GUI_DISABLE)
		GUICtrlSetState($ripv2mchk_dhcp, $GUI_DISABLE)
		GUICtrlSetState($ripv2msimplechk_dhcp, $GUI_DISABLE)
		GUICtrlSetState($ripv2mmd5chk_dhcp, $GUI_DISABLE)
		GUICtrlSetState($ripv1chk_pppoe, $GUI_DISABLE)
		GUICtrlSetState($ripv2bchk_pppoe, $GUI_DISABLE)
		GUICtrlSetState($ripv2bsimplechk_pppoe, $GUI_DISABLE)
		GUICtrlSetState($ripv2bmd5chk_pppoe, $GUI_DISABLE)
		GUICtrlSetState($ripv2mchk_pppoe, $GUI_DISABLE)
		GUICtrlSetState($ripv2msimplechk_pppoe, $GUI_DISABLE)
		GUICtrlSetState($ripv2mmd5chk_pppoe, $GUI_DISABLE)
		GUICtrlSetState($static_ripng, $GUI_DISABLE)
		GUICtrlSetState($dhcp_ripng, $GUI_DISABLE)
		GUICtrlSetState($pppoe_ripng, $GUI_DISABLE)
		GUICtrlSetState($autoconf_ripng, $GUI_DISABLE)
		GUICtrlSetState($6to4_ripng, $GUI_DISABLE)
		GUICtrlSetState($6rd_ripng, $GUI_DISABLE)
		GUICtrlSetState($CTC_T64803, $GUI_DISABLE)
		GUICtrlSetState($CTC_T38550, $GUI_DISABLE)
		GUICtrlSetState($igmpv2, $GUI_DISABLE)
		GUICtrlSetState($igmpv3, $GUI_DISABLE)
		GUICtrlSetState($igmpv2bt, $GUI_DISABLE)
		GUICtrlSetState($igmpv3bt, $GUI_DISABLE)
		GUICtrlSetState($mac_su, $GUI_DISABLE)
		GUICtrlSetState($mac_du, $GUI_DISABLE)
		GUICtrlSetState($mac_poeu, $GUI_DISABLE)
		GUICtrlSetState($mac_ptpu, $GUI_DISABLE)
		GUICtrlSetState($mac_l2u, $GUI_DISABLE)
		GUICtrlSetState($mac_spc, $GUI_DISABLE)
		GUICtrlSetState($mac_dpc, $GUI_DISABLE)
		GUICtrlSetState($mac_poepc, $GUI_DISABLE)
		GUICtrlSetState($mac_ptppc, $GUI_DISABLE)
		GUICtrlSetState($mac_l2pc, $GUI_DISABLE)
		GUICtrlSetState($fqdn_pptp1, $GUI_DISABLE)
		GUICtrlSetState($fqdn_pptp2, $GUI_DISABLE)
		GUICtrlSetState($fqdn_pptp3, $GUI_DISABLE)
		GUICtrlSetState($fqdn_l2tp1, $GUI_DISABLE)
		GUICtrlSetState($fqdn_l2tp2, $GUI_DISABLE)
		GUICtrlSetState($fqdn_l2tp3, $GUI_DISABLE)
		GUICtrlSetState($ds_dhcp, $GUI_DISABLE)
		GUICtrlSetState($classa, $GUI_DISABLE)
		GUICtrlSetState($classb, $GUI_DISABLE)
		GUICtrlSetState($imb1, $GUI_DISABLE)
		GUICtrlSetState($imb2, $GUI_DISABLE)
		GUICtrlSetState($opt33, $GUI_DISABLE)
		GUICtrlSetState($opt121, $GUI_DISABLE)
		GUICtrlSetState($opt249, $GUI_DISABLE)
		GUICtrlSetState($opt60, $GUI_DISABLE)
		GUICtrlSetState($opt61, $GUI_DISABLE)
		GUICtrlSetState($opt60vlan, $GUI_DISABLE)
		GUICtrlSetState($opt61vlan, $GUI_DISABLE)
		GUICtrlSetState($ds_pt, $GUI_DISABLE)
		GUICtrlSetState($dvsc, $GUI_DISABLE)
		GUICtrlSetState($dptc, $GUI_DISABLE)
		GUICtrlSetState($blservice, $GUI_DISABLE)
		GUICtrlSetState($blsite, $GUI_DISABLE)
		GUICtrlSetState($vlantag, $GUI_DISABLE)
		GUICtrlSetState($vlan100, $GUI_DISABLE)
		GUICtrlSetState($wlpb, $GUI_DISABLE)
		GUICtrlSetState($wigd, $GUI_DISABLE)
		GUICtrlSetState($ipv46pppoe, $GUI_DISABLE)
		GUICtrlSetState($wlanipv6, $GUI_DISABLE)
		GUICtrlSetState($rungui2, $GUI_DISABLE)
		GUICtrlSetState($cdrconf, $GUI_DISABLE)
		GUICtrlSetState($cdredit, $GUI_DISABLE)
		GUICtrlSetState($pkgname, $GUI_DISABLE)
		GUICtrlSetState($cdrdebug, $GUI_DISABLE)
		GUICtrlSetState($debugcdr1, $GUI_DISABLE)
		GUICtrlSetState($debugcdr2, $GUI_DISABLE)
		;GUI3
		GUICtrlSetState($select_gui3, $GUI_DISABLE)
		GUICtrlSetState($rungui3, $GUI_DISABLE)
		GUICtrlSetState($select_autodetect, $GUI_DISABLE)
		GUICtrlSetState($passthrough, $GUI_DISABLE)
		GUICtrlSetState($dhcp_detect, $GUI_DISABLE)
		GUICtrlSetState($autoconfig, $GUI_DISABLE)
		GUICtrlSetState($6to4_dectect, $GUI_DISABLE)
		GUICtrlSetState($6rd_dectect, $GUI_DISABLE)
	Else
		GUICtrlSetState($static, $GUI_ENABLE)
		GUICtrlSetState($dhcp, $GUI_ENABLE)
		GUICtrlSetState($pppoe, $GUI_ENABLE)
		GUICtrlSetState($pptp, $GUI_ENABLE)
		GUICtrlSetState($l2tp, $GUI_ENABLE)
		GUICtrlSetState($scale, $GUI_ENABLE)
		GUICtrlSetState($v6sa, $GUI_ENABLE)
		GUICtrlSetState($v6sd, $GUI_ENABLE)
		GUICtrlSetState($v6aa, $GUI_ENABLE)
		GUICtrlSetState($v6ad, $GUI_ENABLE)
		GUICtrlSetState($v6da, $GUI_ENABLE)
		GUICtrlSetState($v6dd, $GUI_ENABLE)
		GUICtrlSetState($v6pa, $GUI_ENABLE)
		GUICtrlSetState($v6pd, $GUI_ENABLE)
		GUICtrlSetState($v66a, $GUI_ENABLE)
		GUICtrlSetState($v66d, $GUI_ENABLE)
		GUICtrlSetState($v6ra, $GUI_ENABLE)
		GUICtrlSetState($v6rd, $GUI_ENABLE)
		If GUICtrlRead($static_box) =  $GUI_CHECKED Then
			GUICtrlSetState($nat_tcptimout, $GUI_ENABLE)
		EndIf
		GUICtrlSetState($factorydf, $GUI_ENABLE)
		GUICtrlSetState($reboot_dut, $GUI_ENABLE)
		GUICtrlSetState($checkip, $GUI_ENABLE)
		GUICtrlSetState($FDBSbox, $GUI_ENABLE)
		If GUICtrlRead($FDBSbox) = $GUI_CHECKED Then
			GUICtrlSetState($blankstate, $GUI_DISABLE)
		Else
			GUICtrlSetState($blankstate, $GUI_ENABLE)
		EndIf
		WinSetState($dutIPnow, "", @SW_ENABLE)
		GUICtrlSetState($chk_reboot, $GUI_ENABLE)
		GUICtrlSetState($imb_label, $GUI_ENABLE)
		GUICtrlSetState($imb_radio1, $GUI_ENABLE)
		GUICtrlSetState($imb_radio2, $GUI_ENABLE)
		GUICtrlSetState($Telnet_debug, $GUI_ENABLE)
		GUICtrlSetState($Telnet_cmd, $GUI_ENABLE)
		GUICtrlSetState($Telnet_ttl, $GUI_ENABLE)
		GUICtrlSetState($stop, $GUI_ENABLE)
		GUICtrlSetState($confdut, $GUI_ENABLE)
		GUICtrlSetState($cdrchk, $GUI_ENABLE)
		GUICtrlSetState($resetdf, $GUI_ENABLE)
		GUICtrlSetState($mem_leak, $GUI_ENABLE)
		GUICtrlSetState($testtime, $GUI_ENABLE)
		GUICtrlSetState($clearlog, $GUI_ENABLE)
		If GUICtrlRead($ds_debug) = 132 Then ; Hidden=132, show=68
			GUICtrlSetState($en_debug, $GUI_ENABLE)
		EndIf
		GUICtrlSetState($region_list, $GUI_ENABLE)
		GUICtrlSetState($lantype_list, $GUI_ENABLE)
;		GUICtrlSetState($securitychkbox, $GUI_ENABLE)
		


		GUICtrlSetState($memory, $GUI_ENABLE)
		GUICtrlSetState($http_on, $GUI_ENABLE)

		If loaditem("DUT IP", "Console port") <> "" Then
			GUICtrlSetData($console_port,"")
			GUICtrlSetState($Telnet_ttl, $GUI_CHECKED)
			GUICtrlSetState($console_lable, $GUI_SHOW)
			GUICtrlSetState($console_port, $GUI_SHOW)
			If loaditem("DUT IP", "Console port") = "" Then
				GUICtrlSetData($console_port, $console_port_list, _CommPortConnection())
			Else
				GUICtrlSetData($console_port, $console_port_list, loaditem("DUT IP", "Console port"))
			EndIf
		Else
			GUICtrlSetState($Telnet_debug, $GUI_CHECKED)
			GUICtrlSetState($console_lable, $GUI_HIDE)
			GUICtrlSetState($console_port, $GUI_HIDE)
		EndIf
		
		If loaditem("Support", "Base64 2") <> "" Then
			$2base64 = loaditem("Support", "Base64 2")
		Else
			IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Support", "Base64 2", "No")
			$2base64 = loaditem("Support", "Base64 2")
		EndIf

		If loaditem("http on", "start") <> "" Then
			GUICtrlSetState($http_on, $GUI_CHECKED)
		Else
			GUICtrlSetState($http_on, $GUI_UNCHECKED)
		EndIf
		If GUICtrlRead($Telnet_ttl) = $GUI_CHECKED Then
			GUICtrlSetState($Telnetbox1, $GUI_DISABLE)
		Else
			GUICtrlSetState($Telnetbox1, $GUI_ENABLE)
		EndIf
		GUICtrlSetState($support_rm, $GUI_ENABLE)
		GUICtrlSetState($support_rip_auth, $GUI_ENABLE)
		GUICtrlSetState($support_option6061, $GUI_ENABLE)
;~ 		Function off
		GUICtrlSetState($static_box, $GUI_ENABLE)
		GUICtrlSetState($dhcp_box, $GUI_ENABLE)
		GUICtrlSetState($pppoe_box, $GUI_ENABLE)
		GUICtrlSetState($pptp_box, $GUI_ENABLE)
		GUICtrlSetState($l2tp_box, $GUI_ENABLE)
		GUICtrlSetState($scale_box, $GUI_ENABLE)
		GUICtrlSetState($v6sa_box, $GUI_ENABLE)
		GUICtrlSetState($v6sd_box, $GUI_ENABLE)
		GUICtrlSetState($v6aa_box, $GUI_ENABLE)
		GUICtrlSetState($v6ad_box, $GUI_ENABLE)
		GUICtrlSetState($v6da_box, $GUI_ENABLE)
		GUICtrlSetState($v6dd_box, $GUI_ENABLE)
		GUICtrlSetState($v6pa_box, $GUI_ENABLE)
		GUICtrlSetState($v6pd_box, $GUI_ENABLE)
		GUICtrlSetState($v66a_box, $GUI_ENABLE)
		GUICtrlSetState($v66d_box, $GUI_ENABLE)
		GUICtrlSetState($v6ra_box, $GUI_ENABLE)
		GUICtrlSetState($v6rd_box, $GUI_ENABLE)
		GUICtrlSetState($selectall, $GUI_ENABLE)
		GUICtrlSetState($deselectall, $GUI_ENABLE)
;~ 		GUICtrlSetState($cdrIP, $GUI_ENABLE)
		WinSetState($cdrIP, "", @SW_ENABLE)
		GUICtrlSetState($rungui1, $GUI_ENABLE)
		GUICtrlSetState($fw_ver, $GUI_ENABLE)
		GUICtrlSetState($runall, $GUI_ENABLE)
		GUICtrlSetState($select_gui1, $GUI_ENABLE)
		GUICtrlSetState($select_ipv4, $GUI_ENABLE)
		GUICtrlSetState($select_ipv6, $GUI_ENABLE)
		GUICtrlSetState($select_gui2, $GUI_ENABLE)
		GUICtrlSetState($pppoe01, $GUI_ENABLE)
		GUICtrlSetState($pppoe02, $GUI_ENABLE)
		GUICtrlSetState($pppoe03, $GUI_ENABLE)
		GUICtrlSetState($pppoe04, $GUI_ENABLE)
		GUICtrlSetState($pppoe05, $GUI_ENABLE)
		GUICtrlSetState($pptp01, $GUI_ENABLE)
		GUICtrlSetState($pptp02, $GUI_ENABLE)
		GUICtrlSetState($pptp03, $GUI_ENABLE)
		GUICtrlSetState($pptp04, $GUI_ENABLE)
		GUICtrlSetState($pptp05, $GUI_ENABLE)
		GUICtrlSetState($l2tp01, $GUI_ENABLE)
		GUICtrlSetState($l2tp02, $GUI_ENABLE)
		GUICtrlSetState($l2tp03, $GUI_ENABLE)
		GUICtrlSetState($l2tp04, $GUI_ENABLE)
		GUICtrlSetState($l2tp05, $GUI_ENABLE)

		GUICtrlSetState($ripv1chk, $GUI_ENABLE)
		GUICtrlSetState($ripv2bchk, $GUI_ENABLE)
		GUICtrlSetState($ripv1chk_dhcp, $GUI_ENABLE)
		GUICtrlSetState($ripv2bchk_dhcp, $GUI_ENABLE)
		GUICtrlSetState($ripv1chk_pppoe, $GUI_ENABLE)
		GUICtrlSetState($ripv2bchk_pppoe, $GUI_ENABLE)
;~ 		ConsoleWrite("Enable 000 ==> " & GUICtrlRead($support_rip_auth) &@CRLF)
		If GUICtrlRead($support_rip_auth) = $GUI_CHECKED Then
;~ 			ConsoleWrite("Enable 111"&@CRLF)
			GUICtrlSetState($ripv2bsimplechk, $GUI_ENABLE)
			GUICtrlSetState($ripv2bmd5chk, $GUI_ENABLE)
			GUICtrlSetState($ripv2bsimplechk_dhcp, $GUI_ENABLE)
			GUICtrlSetState($ripv2bmd5chk_dhcp, $GUI_ENABLE)
			GUICtrlSetState($ripv2bsimplechk_pppoe, $GUI_ENABLE)
			GUICtrlSetState($ripv2bmd5chk_pppoe, $GUI_ENABLE)
		EndIf
		GUICtrlSetState($ripv2mchk, $GUI_ENABLE)
		GUICtrlSetState($ripv2mchk_dhcp, $GUI_ENABLE)
		GUICtrlSetState($ripv2mchk_pppoe, $GUI_ENABLE)
		If GUICtrlRead($support_rip_auth) = $GUI_CHECKED Then
;~ 			ConsoleWrite("Enable 222"&@CRLF)
			GUICtrlSetState($ripv2msimplechk, $GUI_ENABLE)
			GUICtrlSetState($ripv2mmd5chk, $GUI_ENABLE)
			GUICtrlSetState($ripv2msimplechk_dhcp, $GUI_ENABLE)
			GUICtrlSetState($ripv2mmd5chk_dhcp, $GUI_ENABLE)
			GUICtrlSetState($ripv2msimplechk_pppoe, $GUI_ENABLE)
			GUICtrlSetState($ripv2mmd5chk_pppoe, $GUI_ENABLE)
		EndIf
		GUICtrlSetState($static_ripng, $GUI_ENABLE)
		GUICtrlSetState($dhcp_ripng, $GUI_ENABLE)
		GUICtrlSetState($pppoe_ripng, $GUI_ENABLE)
		GUICtrlSetState($autoconf_ripng, $GUI_ENABLE)
		GUICtrlSetState($6to4_ripng, $GUI_ENABLE)
		GUICtrlSetState($6rd_ripng, $GUI_ENABLE)
		GUICtrlSetState($CTC_T64803, $GUI_ENABLE)
		GUICtrlSetState($CTC_T38550, $GUI_ENABLE)
		GUICtrlSetState($igmpv2, $GUI_ENABLE)
		GUICtrlSetState($igmpv3, $GUI_ENABLE)
		GUICtrlSetState($igmpv2bt, $GUI_ENABLE)
		GUICtrlSetState($igmpv3bt, $GUI_ENABLE)
		GUICtrlSetState($mac_su, $GUI_ENABLE)
		GUICtrlSetState($mac_du, $GUI_ENABLE)
		GUICtrlSetState($mac_poeu, $GUI_ENABLE)
		GUICtrlSetState($mac_ptpu, $GUI_ENABLE)
		GUICtrlSetState($mac_l2u, $GUI_ENABLE)
		GUICtrlSetState($mac_spc, $GUI_ENABLE)
		GUICtrlSetState($mac_dpc, $GUI_ENABLE)
		GUICtrlSetState($mac_poepc, $GUI_ENABLE)
		GUICtrlSetState($mac_ptppc, $GUI_ENABLE)
		GUICtrlSetState($mac_l2pc, $GUI_ENABLE)
		GUICtrlSetState($fqdn_pptp1, $GUI_ENABLE)
		GUICtrlSetState($fqdn_pptp2, $GUI_ENABLE)
		GUICtrlSetState($fqdn_pptp3, $GUI_ENABLE)
		GUICtrlSetState($fqdn_l2tp1, $GUI_ENABLE)
		GUICtrlSetState($fqdn_l2tp2, $GUI_ENABLE)
		GUICtrlSetState($fqdn_l2tp3, $GUI_ENABLE)
		GUICtrlSetState($ds_dhcp, $GUI_ENABLE)
		GUICtrlSetState($classa, $GUI_ENABLE)
		GUICtrlSetState($classb, $GUI_ENABLE)
		GUICtrlSetState($imb1, $GUI_ENABLE)
		GUICtrlSetState($imb2, $GUI_ENABLE)
		GUICtrlSetState($opt33, $GUI_ENABLE)
		GUICtrlSetState($opt121, $GUI_ENABLE)
		GUICtrlSetState($opt249, $GUI_ENABLE)
		If GUICtrlRead($support_option6061) = $GUI_CHECKED Then
			GUICtrlSetState($opt60, $GUI_ENABLE)
			GUICtrlSetState($opt61, $GUI_ENABLE)
			GUICtrlSetState($opt60vlan, $GUI_ENABLE)
			GUICtrlSetState($opt61vlan, $GUI_ENABLE)
		EndIf
		GUICtrlSetState($ds_pt, $GUI_ENABLE)
		GUICtrlSetState($dvsc, $GUI_ENABLE)
		GUICtrlSetState($dptc, $GUI_ENABLE)
		GUICtrlSetState($blservice, $GUI_ENABLE)
		GUICtrlSetState($blsite, $GUI_ENABLE)
		GUICtrlSetState($vlantag, $GUI_ENABLE)
		GUICtrlSetState($vlan100, $GUI_ENABLE)
		GUICtrlSetState($wlpb, $GUI_ENABLE)
		GUICtrlSetState($wigd, $GUI_ENABLE)
		GUICtrlSetState($ipv46pppoe, $GUI_ENABLE)
		GUICtrlSetState($wlanipv6, $GUI_ENABLE)
		GUICtrlSetState($nmap, $GUI_ENABLE)
		GUICtrlSetState($rungui2, $GUI_ENABLE)
		GUICtrlSetState($select_ppp, $GUI_ENABLE)
		GUICtrlSetState($select_rip, $GUI_ENABLE)
		GUICtrlSetState($select_rip_dhcp, $GUI_ENABLE)
		GUICtrlSetState($select_rip_pppoe, $GUI_ENABLE)
		GUICtrlSetState($select_ripng, $GUI_ENABLE)
		GUICtrlSetState($select_st, $GUI_ENABLE)
		GUICtrlSetState($select_igmp, $GUI_ENABLE)
		GUICtrlSetState($select_macclone, $GUI_ENABLE)
		GUICtrlSetState($select_fqdn, $GUI_ENABLE)
		GUICtrlSetState($select_dhcp, $GUI_ENABLE)
		GUICtrlSetState($select_other, $GUI_ENABLE)
		GUICtrlSetState($inicheck, $GUI_ENABLE)
		;other 2
		GUICtrlSetState($select_other2, $GUI_ENABLE)
		GUICtrlSetState($select_pt, $GUI_ENABLE)
		GUICtrlSetState($pt_01, $GUI_ENABLE)
		GUICtrlSetState($pt_02, $GUI_ENABLE)
		;GUI3
		GUICtrlSetState($select_gui3, $GUI_ENABLE)
		GUICtrlSetState($rungui3, $GUI_ENABLE)
		GUICtrlSetState($select_autodetect, $GUI_ENABLE)
		GUICtrlSetState($passthrough, $GUI_ENABLE)
		GUICtrlSetState($dhcp_detect, $GUI_ENABLE)
		GUICtrlSetState($autoconfig, $GUI_ENABLE)
		GUICtrlSetState($6to4_dectect, $GUI_ENABLE)
		GUICtrlSetState($6rd_dectect, $GUI_ENABLE)
		GUICtrlSetState($mem_leak_box, $GUI_ENABLE)
		_checkauth()
	EndIf
EndFunc   ;==>checkmodelname

Func loadini($title1, $i)
	$model = GUICtrlRead($modelname)
	If FileReadLine("Netgear-" & $model & ".ini", 2) = ('') Then
		MsgBox(0, "Error", "Error, not found configure files!!" & @CRLF & @CRLF & "The first used tool please configure and save.")
	Else
		IniReadSection("Netgear-" & $model & ".ini", $title1)
		If @error Then
			ConsoleWrite("No [" & $title1 & "] found in Netgear-" & $model & ".ini file" & @CRLF)
;~ 			GUICtrlSetData($testtime, "No [" & $title1 & "] found in Netgear-" & $model & ".ini file" & @CRLF, 1)
			_logs("No [" & $title1 & "] found in Netgear-" & $model & ".ini file" & @CRLF)
		Else
			$vartitle = IniReadSection("Netgear-" & $model & ".ini", $title1)
			$varmax = $vartitle[0][0]
			If $i > $varmax Then
				MsgBox(0, "Error", "Please check Netgear-" & $model & ".ini file." & @CRLF & "[" & $title1 & "] - " & $i)
			Else
				$a = String($vartitle[$i][1])
				Return $a
			EndIf
		EndIf
	EndIf
EndFunc   ;==>loadini

Func loaditem($section, $key)
	$model = GUICtrlRead($modelname)
	If FileReadLine("Netgear-" & $model & ".ini", 2) = ('') Then
		MsgBox(0,"Error","Error, not found SupportDUT.ini files!!"& @CRLF & @CRLF & "The first used tool please configure and save.")
	Else
		$vartitle = IniRead("Netgear-" & $model & ".ini", $section, $key ,"")
		If $vartitle = "" Then
			ConsoleWrite("No ["& $section &"] / ["& $key &"] found in Netgear-" & $model & ".ini"&@CRLF)
			If $key = "Remote Management" Then
				ConsoleWrite("save....."& $model & ".ini  "& $section & $key&@CRLF)
				IniWrite("Netgear-" & $model & ".ini", $section, $key, "1")
				$a=1
				Return $a
			EndIf
			Return 0
		Else
			$a=string($vartitle)
			Return $a
		EndIf
	EndIf
EndFunc

Func editloaditem($section,$key)
	$model = GUICtrlRead($editmodelname)
	If FileReadLine("Netgear-" & $model & ".ini", 2) = ('') Then
		MsgBox(0,"Error","Error, not found SupportDUT.ini files!!"& @CRLF & @CRLF & "The first used tool please configure and save.")
	Else
		$vartitle = IniRead("Netgear-" & $model & ".ini", $section, $key ,"")
		If $vartitle = "" Then
			ConsoleWrite("No ["& $section &"] / ["& $key &"] found in Netgear-" & $model & ".ini"&@CRLF)
			If $key = "Remote Management" Then
				ConsoleWrite("save....."& $model & ".ini  "& $section & $key&@CRLF)
				IniWrite("Netgear-" & $model & ".ini", $section, $key, "1")
				$a=1
				Return $a
			EndIf
			Return 0
		Else
			$a=string($vartitle)
			Return $a
		EndIf
	EndIf
EndFunc

Func loaddutlist($title1, $i)
	If FileReadLine("SupportDUT.ini", 2) = ('') Then
		MsgBox(0, "Error", "Error, not found SupportDUT.ini files!!" & @CRLF & @CRLF & "The first used tool please configure and save.")
	Else
		$vartitle = IniReadSection("SupportDUT.ini", $title1)
		$a = String($vartitle[$i][1])
		Return $a
	EndIf
EndFunc   ;==>loaddutlist

Func LAN_Setup($mode)
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "LAN Setup"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
;~ 		Switch $mode
;~ 			Case "none"
;~ 				$lsubmit = loadini($funcpage, 4)
;~ 			Case "RIPv1"
;~ 				$lsubmit = loadini($funcpage, 5)
;~ 			Case "RIPv2B"
;~ 				$lsubmit = loadini($funcpage, 6)
;~ 			Case "RIPv2M"
;~ 				$lsubmit = loadini($funcpage, 7)
;~ 			Case "Disable DHCP"
;~ 				$lsubmit = loadini($funcpage, 8)
;~ 			Case "Class A"
;~ 				$lsubmit = loadini($funcpage, 9)
;~ 			Case "Class B"
;~ 				$lsubmit = loadini($funcpage, 10)
;~ 		EndSwitch
		$lsubmit = loaditem($funcpage,$mode)
;~ 		ConsoleWrite("lsubmit ===> " & $lsubmit & @CRLF)
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post(_GUICtrlIpAddress_Get($dutIPnow), $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		_GUICtrlIpAddress_Set ($dutIPnow, "192.168.1.1")
		$Now_IP = _GUICtrlIpAddress_Get($dutIPnow)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>LAN_Setup

Func Reservation()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Reservation"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$z = loadini($funcpage, 3)
		$s = loaditem($funcpage, "sleep")
		For $i = 1 To $z
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			$lwebpage = loadini($funcpage, 1)
			$lrefer = loadini($funcpage, 2)
			$lsubmit = loaditem($funcpage, "submit"&$i-1)
			If $httpauth = "OAuth1" Then
				$method= loaditem($funcpage, "method")
				oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
			Else
				post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
			EndIf
			If $s = "" Then
				sleep(1000)
			Else
				sleep($s*1000)
			EndIf
			ProgressSet($i*(100/$z))
			ProgressSet($i * (100 / $z))
			GUICtrlSetData($Progress1, $i * (100 / $z))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($z-$i)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
		LAN_Setup("submit")
	EndIf
EndFunc   ;==>Reservation

Func Wireless_Setup($mode,$securitylist)
    If $mode = "ethernet" Then Return

    If GUICtrlRead($stop) = $GUI_UNCHECKED Then
        $funcpage = "Wireless Setup"
        $begin1 = TimerInit()
        _logs($funcpage & @TAB)
        $Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
        $progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
        $lwebpage = loadini($funcpage, 1)
        $lrefer = loadini($funcpage, 2)
        $sleeptime = loadini($funcpage, 3)
        If GUICtrlRead($Radio_Router) = $GUI_CHECKED Then
            Switch $mode
				Case "smart_connect"
					If GUICtrlRead($securitychkbox)=$GUI_CHECKED Then
						Switch $securitylist
							Case "none"
								$lsubmit = loaditem($funcpage, "smart_connect")

							Case "wpa"
								$lsubmit = loaditem($funcpage, "smart_connect")
								$lsubmit = StringReplace($lsubmit, "wl_sec_wpaphrase_len=", "wl_sec_wpaphrase_len=8")
								$lsubmit = StringReplace($lsubmit, "wla_sec_wpaphrase_len=", "wla_sec_wpaphrase_len=8")
								$lsubmit = StringReplace($lsubmit, "wl_hidden_wpa_psk=", "wl_hidden_wpa_psk=12345678")
								$lsubmit = StringReplace($lsubmit, "wla_hidden_wpa_psk=", "wla_hidden_wpa_psk=12345678")
								$lsubmit = StringReplace($lsubmit, "wpas_press_flag=0", "wpas_press_flag=1")
								$lsubmit = StringReplace($lsubmit, "wla_wpas_press_flag=0", "wla_wpas_press_flag=1")				
;~ 							=20250721add==============================	
;~ 								$lsubmit = StringReplace($lsubmit, "wpas_press_flag=0", "wpas_press_flag=1")
;~ 								$lsubmit = StringReplace($lsubmit, "wla_wpas_press_flag=0", "wla_wpas_press_flag=1")				
;~ 							========================================
								$lsubmit = StringReplace($lsubmit, "wl_hidden_sec_type=1", "wl_hidden_sec_type=5")
								$lsubmit = StringReplace($lsubmit, "wla_hidden_sec_type=1", "wla_hidden_sec_type=5")
								$lsubmit = StringReplace($lsubmit, "security_type=Disable", "security_type=AUTO-PSK&passphrase=12345678")

							Case "wpa2"
								$lsubmit = loaditem($funcpage, "smart_connect")
								$lsubmit = StringReplace($lsubmit, "wl_sec_wpaphrase_len=", "wl_sec_wpaphrase_len=8")
								$lsubmit = StringReplace($lsubmit, "wla_sec_wpaphrase_len=", "wla_sec_wpaphrase_len=8")
								$lsubmit = StringReplace($lsubmit, "wl_hidden_wpa_psk=", "wl_hidden_wpa_psk=12345678")
								$lsubmit = StringReplace($lsubmit, "wla_hidden_wpa_psk=", "wla_hidden_wpa_psk=12345678")
								$lsubmit = StringReplace($lsubmit, "wl_hidden_sec_type=1", "wl_hidden_sec_type=4")
								$lsubmit = StringReplace($lsubmit, "wla_hidden_sec_type=1", "wla_hidden_sec_type=4")
								$lsubmit = StringReplace($lsubmit, "security_type=Disable", "security_type=WPA2-PSK&passphrase=12345678")

							Case "wpaEnterprise"
								$lsubmit = loaditem($funcpage, "smart_connect")
								$lsubmit = StringReplace($lsubmit, "wla_sec_wpaphrase_len=", "wla_sec_wpaphrase_len=8")
								$lsubmit = StringReplace($lsubmit, "wla_hidden_wpa_psk=", "wla_hidden_wpa_psk=12345678")
								$lsubmit = StringReplace($lsubmit, "wl_hidden_sec_type=1", "wl_hidden_sec_type=6")
								$lsubmit = StringReplace($lsubmit, "wla_hidden_sec_type=1", "wla_hidden_sec_type=5")
								$lsubmit = StringReplace($lsubmit, "radiusServerIP=", "radiusServerIP=3.3.3.3")
								$lsubmit = StringReplace($lsubmit, "hidden_WpaeRadiusSecret=", "hidden_WpaeRadiusSecret=qacafe123")
								$lsubmit = StringReplace($lsubmit, "security_type=Disable", "security_type=WPA-Enterprise&wpae_mode=WPAE-TKIPAES&radiusIPAddr1=3&radiusIPAddr2=3&radiusIPAddr3=3&radiusIPAddr4=3&textWpaeRadiusPort=1812&textWpaeRadiusSecret=qacafe123")

							Case "wpa2Enterprise"
								$lsubmit = loaditem($funcpage, "smart_connect")
								$lsubmit = StringReplace($lsubmit, "wla_sec_wpaphrase_len=", "wla_sec_wpaphrase_len=8")
								$lsubmit = StringReplace($lsubmit, "wla_hidden_wpa_psk=", "wla_hidden_wpa_psk=12345678")
								$lsubmit = StringReplace($lsubmit, "wl_hidden_sec_type=1", "wl_hidden_sec_type=6")
								$lsubmit = StringReplace($lsubmit, "wla_hidden_sec_type=1", "wla_hidden_sec_type=5")
								$lsubmit = StringReplace($lsubmit, "radiusServerIP=", "radiusServerIP=3.3.3.3")
								$lsubmit = StringReplace($lsubmit, "hidden_WpaeRadiusSecret=", "hidden_WpaeRadiusSecret=qacafe123")
								$lsubmit = StringReplace($lsubmit, "security_type=Disable", "security_type=WPA-Enterprise&wpae_mode=WPAE-AES&radiusIPAddr1=3&radiusIPAddr2=3&radiusIPAddr3=3&radiusIPAddr4=3&textWpaeRadiusPort=1812&textWpaeRadiusSecret=qacafe123")

						EndSwitch
					Else
								$lsubmit = loaditem($funcpage, "smart_connect")
								$lsubmit = StringReplace($lsubmit, "wl_sec_wpaphrase_len=", "wl_sec_wpaphrase_len=8")
								$lsubmit = StringReplace($lsubmit, "wla_sec_wpaphrase_len=", "wla_sec_wpaphrase_len=8")
								$lsubmit = StringReplace($lsubmit, "wl_hidden_wpa_psk=", "wl_hidden_wpa_psk=12345678")
								$lsubmit = StringReplace($lsubmit, "wla_hidden_wpa_psk=", "wla_hidden_wpa_psk=12345678")
								$lsubmit = StringReplace($lsubmit, "wl_hidden_sec_type=1", "wl_hidden_sec_type=5")
								$lsubmit = StringReplace($lsubmit, "wla_hidden_sec_type=1", "wla_hidden_sec_type=5")
								$lsubmit = StringReplace($lsubmit, "security_type=Disable", "security_type=AUTO-PSK&passphrase=12345678")
					EndIf

				Case "2.4G"
					If GUICtrlRead($securitychkbox)=$GUI_CHECKED Then
						Switch $securitylist
							Case "none"
								$lsubmit = loaditem($funcpage, "2.4G")

							Case "wpa"
								$lsubmit = loaditem($funcpage, "2.4G")
								$lsubmit = StringReplace($lsubmit, "wl_sec_wpaphrase_len=", "wl_sec_wpaphrase_len=8")
								$lsubmit = StringReplace($lsubmit, "wl_hidden_wpa_psk=", "wl_hidden_wpa_psk=12345678")
								$lsubmit = StringReplace($lsubmit, "wpas_press_flag=0", "wpas_press_flag=1")
								$lsubmit = StringReplace($lsubmit, "wla_wpas_press_flag=0", "wla_wpas_press_flag=1")				
;~ 							=20250721add==============================	
;~ 								$lsubmit = StringReplace($lsubmit, "wpas_press_flag=0", "wpas_press_flag=1")
;~ 								$lsubmit = StringReplace($lsubmit, "wla_wpas_press_flag=0", "wla_wpas_press_flag=1")				
;~ 							========================================
								$lsubmit = StringReplace($lsubmit, "wl_hidden_sec_type=1", "wl_hidden_sec_type=5")
								$lsubmit = StringReplace($lsubmit, "security_type=Disable", "security_type=AUTO-PSK&passphrase=12345678")

							Case "wpa2"
								$lsubmit = loaditem($funcpage, "2.4G")
								$lsubmit = StringReplace($lsubmit, "wl_sec_wpaphrase_len=", "wl_sec_wpaphrase_len=8")
								$lsubmit = StringReplace($lsubmit, "wl_hidden_wpa_psk=", "wl_hidden_wpa_psk=12345678")
								$lsubmit = StringReplace($lsubmit, "wl_hidden_sec_type=1", "wl_hidden_sec_type=4")
								$lsubmit = StringReplace($lsubmit, "security_type=Disable", "security_type=WPA2-PSK&passphrase=12345678")

							Case "wpaEnterprise"
								$lsubmit = loaditem($funcpage, "2.4G")
								$lsubmit = StringReplace($lsubmit, "wl_hidden_sec_type=1", "wl_hidden_sec_type=6")
								$lsubmit = StringReplace($lsubmit, "radiusServerIP=", "radiusServerIP=3.3.3.3")
								$lsubmit = StringReplace($lsubmit, "hidden_WpaeRadiusSecret=", "hidden_WpaeRadiusSecret=qacafe123")
								$lsubmit = StringReplace($lsubmit, "security_type=Disable", "security_type=WPA-Enterprise&wpae_mode=WPAE-TKIPAES&radiusIPAddr1=3&radiusIPAddr2=3&radiusIPAddr3=3&radiusIPAddr4=3&textWpaeRadiusPort=1812&textWpaeRadiusSecret=qacafe123")

							Case "wpa2Enterprise"
								$lsubmit = loaditem($funcpage, "2.4G")
								$lsubmit = StringReplace($lsubmit, "wl_hidden_sec_type=1", "wl_hidden_sec_type=6")
								$lsubmit = StringReplace($lsubmit, "radiusServerIP=", "radiusServerIP=3.3.3.3")
								$lsubmit = StringReplace($lsubmit, "hidden_WpaeRadiusSecret=", "hidden_WpaeRadiusSecret=qacafe123")
								$lsubmit = StringReplace($lsubmit, "security_type=Disable", "security_type=WPA-Enterprise&wpae_mode=WPAE-AES&radiusIPAddr1=3&radiusIPAddr2=3&radiusIPAddr3=3&radiusIPAddr4=3&textWpaeRadiusPort=1812&textWpaeRadiusSecret=qacafe123")
								
						EndSwitch
					Else
								$lsubmit = loaditem($funcpage, "2.4G")
								$lsubmit = StringReplace($lsubmit, "wl_sec_wpaphrase_len=", "wl_sec_wpaphrase_len=8")
								$lsubmit = StringReplace($lsubmit, "wl_hidden_wpa_psk=", "wl_hidden_wpa_psk=12345678")
								$lsubmit = StringReplace($lsubmit, "wl_hidden_sec_type=1", "wl_hidden_sec_type=5")
								$lsubmit = StringReplace($lsubmit, "security_type=Disable", "security_type=AUTO-PSK&passphrase=12345678")
					EndIf
                Case "5G"
					If GUICtrlRead($securitychkbox)=$GUI_CHECKED Then
						Switch $securitylist
							Case "none"
							$lsubmit = loaditem($funcpage, "5G")

							Case "wpa"
							$lsubmit = loaditem($funcpage, "5G")
							$lsubmit = StringReplace($lsubmit, "wla_sec_wpaphrase_len=", "wla_sec_wpaphrase_len=8")
							$lsubmit = StringReplace($lsubmit, "wla_hidden_wpa_psk=", "wla_hidden_wpa_psk=12345678")
							$lsubmit = StringReplace($lsubmit, "wpas_press_flag=0", "wpas_press_flag=1")
							$lsubmit = StringReplace($lsubmit, "wla_wpas_press_flag=0", "wla_wpas_press_flag=1")				
;~ 						=20250721add==============================	
;~ 								$lsubmit = StringReplace($lsubmit, "wpas_press_flag=0", "wpas_press_flag=1")
;~ 								$lsubmit = StringReplace($lsubmit, "wla_wpas_press_flag=0", "wla_wpas_press_flag=1")				
;~ 						========================================
							$lsubmit = StringReplace($lsubmit, "wla_hidden_sec_type=1", "wla_hidden_sec_type=5")
							$lsubmit = StringReplace($lsubmit, "security_type_an=Disable", "security_type_an=AUTO-PSK&passphrase_an=12345678")

							Case "wpa2"
							$lsubmit = loaditem($funcpage, "5G")
							$lsubmit = StringReplace($lsubmit, "wla_sec_wpaphrase_len=", "wla_sec_wpaphrase_len=8")
							$lsubmit = StringReplace($lsubmit, "wla_hidden_wpa_psk=", "wla_hidden_wpa_psk=12345678")
							$lsubmit = StringReplace($lsubmit, "wla_hidden_sec_type=1", "wla_hidden_sec_type=4")
							$lsubmit = StringReplace($lsubmit, "security_type_an=Disable", "security_type_an=WPA2-PSK&passphrase_an=12345678")

							Case "wpaEnterprise"
							$lsubmit = loaditem($funcpage, "5G")
							$lsubmit = StringReplace($lsubmit, "wla_hidden_sec_type=1", "wla_hidden_sec_type=6")
							$lsubmit = StringReplace($lsubmit, "radiusServerIP_a=", "radiusServerIP_a=3.3.3.3")
							$lsubmit = StringReplace($lsubmit, "hidden_WpaeRadiusSecret_a=", "hidden_WpaeRadiusSecret_a=qacafe123")
							$lsubmit = StringReplace($lsubmit, "security_type_an=Disable", "security_type_an=WPA-Enterprise&wpae_mode_an=WPAE-TKIPAES&radiusIPAddr1_an=3&radiusIPAddr2_an=3&radiusIPAddr3_an=3&radiusIPAddr4_an=3&textWpaeRadiusPort_an=1812&textWpaeRadiusSecret_an=qacafe123")

							Case "wpa2Enterprise"
							$lsubmit = loaditem($funcpage, "5G")
							$lsubmit = StringReplace($lsubmit, "wla_hidden_sec_type=1", "wla_hidden_sec_type=6")
							$lsubmit = StringReplace($lsubmit, "radiusServerIP_a=", "radiusServerIP_a=3.3.3.3")
							$lsubmit = StringReplace($lsubmit, "hidden_WpaeRadiusSecret_a=", "hidden_WpaeRadiusSecret_a=qacafe123")
							$lsubmit = StringReplace($lsubmit, "security_type_an=Disable", "security_type_an=WPA-Enterprise&wpae_mode_an=WPAE-AES&radiusIPAddr1_an=3&radiusIPAddr2_an=3&radiusIPAddr3_an=3&radiusIPAddr4_an=3&textWpaeRadiusPort_an=1812&textWpaeRadiusSecret_an=qacafe123")

						EndSwitch
					Else
							$lsubmit = loaditem($funcpage, "5G")
							$lsubmit = StringReplace($lsubmit, "wla_sec_wpaphrase_len=", "wla_sec_wpaphrase_len=8")
							$lsubmit = StringReplace($lsubmit, "wla_hidden_wpa_psk=", "wla_hidden_wpa_psk=12345678")
							$lsubmit = StringReplace($lsubmit, "wla_hidden_sec_type=1", "wla_hidden_sec_type=5")
							$lsubmit = StringReplace($lsubmit, "security_type_an=Disable", "security_type_an=AUTO-PSK&passphrase_an=12345678")
					EndIf
						
            EndSwitch
        EndIf
    
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>Wireless_Setup

Func WAN_Setup($mode)
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "WAN Setup"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		If GUICtrlRead($Radio_Router) = $GUI_CHECKED Then
			Switch $mode
				Case "IGMP"
					$lsubmit = loaditem($funcpage, "Ethe_IGMP_on")
				Case "Secured"
					$lsubmit = loaditem($funcpage, "Ethe_Secured")
				Case "Open"
					$lsubmit = loaditem($funcpage, "Ethe_Open")
				Case "DMZ"
					$lsubmit = loaditem($funcpage, "Ethe_DMZ")
				Case "default"
					$lsubmit = loaditem($funcpage, "default")
				Case "pass-through"
					$lsubmit = loaditem($funcpage, "pass-t")
				Case "IGMPBT"
					$lsubmit = loaditem($funcpage, "Ethe_IGMP_bt")
			EndSwitch
		EndIf
		If GUICtrlRead($Radio_ADSL) = $GUI_CHECKED Or GUICtrlRead($Radio_VDSL) = $GUI_CHECKED Then
			Switch $mode
				Case "IGMP"
					$lsubmit = loadini($funcpage, 5)
				Case "Secured"
					$lsubmit = loadini($funcpage, 7)
				Case "Open"
					$lsubmit = loadini($funcpage, 9)
				Case "DMZ"
					$lsubmit = loadini($funcpage, 11)
				Case "default"
					$lsubmit = loadini($funcpage, 12)
				Case "pass-through"
					$lsubmit = loadini($funcpage, 15)
			EndSwitch
		EndIf
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>WAN_Setup

Func WAN_Static($mode) ; "default" / "computer" / "user" / "diffsubnet"
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "WAN static"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		Switch $mode
			Case "default"
				$lsubmit = loadini($funcpage, 4)
			Case "computer"
				$lsubmit = loadini($funcpage, 5)
			Case "user"
				$lsubmit = loadini($funcpage, 6)
			Case "diffsubnet"
				$lsubmit = loadini($funcpage, 7)
		EndSwitch
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
	If GUICtrlRead($chk_reboot) = $GUI_CHECKED Then
		dut_reboot()
	EndIf
EndFunc   ;==>WAN_Static

Func WAN_DHCP($mode) ; "default" / "computer" / "user"
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "WAN DHCP"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		Switch $mode
			Case "default"
				$lsubmit = loadini($funcpage, 4)
			Case "computer"
				$lsubmit = loadini($funcpage, 5)
			Case "user"
				$lsubmit = loadini($funcpage, 6)
			Case "option60"
				$lsubmit = loadini($funcpage, 7)
			Case "option61"
				$lsubmit = loadini($funcpage, 8)
		EndSwitch
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>WAN_DHCP

Func WAN_PPPoE($mode) ;AlwaysOn / "default" / "computer" / "user"
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "WAN PPPoE"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		Switch $mode
			Case "AlwaysOn"
				$lsubmit = loadini($funcpage, 4)
			Case "default"
				$lsubmit = loadini($funcpage, 5)
			Case "computer"
				$lsubmit = loadini($funcpage, 6)
			Case "user"
				$lsubmit = loadini($funcpage, 7)
		EndSwitch
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf

EndFunc   ;==>WAN_PPPoE

Func WAN_PPTP($mode) ;AlwaysOn / "default" / "computer" / "user" / "fqdn" / "fqdndm" / "fqdnsm"
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "WAN PPTP"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		Switch $mode
			Case "AlwaysOn"
				$lsubmit = loadini($funcpage, 4)
			Case "default"
				$lsubmit = loadini($funcpage, 5)
			Case "computer"
				$lsubmit = loadini($funcpage, 6)
			Case "user"
				$lsubmit = loadini($funcpage, 7)
			Case "fqdn"
				$lsubmit = loadini($funcpage, 8)
			Case "fqdndm"
				$lsubmit = loadini($funcpage, 9)
			Case "fqdnsm"
				$lsubmit = loadini($funcpage, 10)
		EndSwitch
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf

EndFunc   ;==>WAN_PPTP

Func WAN_L2TP($mode) ;AlwaysOn / "default" / "computer" / "user" / "fqdn" / "fqdndm" / "fqdnsm"
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "WAN L2TP"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		Switch $mode
			Case "AlwaysOn"
				$lsubmit = loadini($funcpage, 4)
			Case "default"
				$lsubmit = loadini($funcpage, 5)
			Case "computer"
				$lsubmit = loadini($funcpage, 6)
			Case "user"
				$lsubmit = loadini($funcpage, 7)
			Case "fqdn"
				$lsubmit = loadini($funcpage, 8)
			Case "fqdndm"
				$lsubmit = loadini($funcpage, 9)
			Case "fqdnsm"
				$lsubmit = loadini($funcpage, 10)
		EndSwitch
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf

EndFunc   ;==>WAN_L2TP

Func PortForwarding()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Forwarding"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$z = loaditem($funcpage, "cycle")
		$s = loaditem($funcpage, "sleep")
		For $i = 1 To $z
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			If $httpauth = "OAuth1" Then
				$lwebpage = loadini($funcpage, 1)
				$lwebpage1 = loadini($funcpage&"1", 1)
				$lrefer = loadini($funcpage, 2)
				$lrefer1 = loadini($funcpage&"1", 2)
				$method = loaditem($funcpage, "method")
				$method1 = loaditem($funcpage&"1", "method")
				$lsubmit = loaditem($funcpage, "submit"&$i-1)
				$lsubmit1 = loaditem($funcpage&"1", "submit"&$i-1)
				oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
				oauthpost($Now_IP, $lsubmit1, $lwebpage1, $lrefer1, $method1)
			Else
				$lwebpage = loadini($funcpage, 1)
				If $i = 1 Then
					$lrefer = loadini($funcpage, 3)
				Else
					$lrefer = loadini($funcpage, 2)
				EndIf
				$lsubmit = loaditem($funcpage, "submit"&$i-1)
				post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
			EndIf

			If $s = "" Then
				sleep(1000)
			Else
				sleep($s*1000)
			EndIf
			ProgressSet($i*(100/$z))
			GUICtrlSetData($Progress1, $i * (100 / $z))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($z-$i)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>PortForwarding

Func DEL_PF()
	$funcpage="DEL Forwarding"
	$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
	$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
	$z=$lsubmit=loadini($funcpage,4)
	for $i=1 to $z
		If GUICtrlRead($stop)=$GUI_CHECKED Then
			ExitLoop
		EndIf
		$lwebpage=loadini($funcpage,1)
		$lrefer=loadini($funcpage,2)
		$lsubmit=loadini($funcpage,3)
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		sleep(1000)
		GUICtrlSetData($Progress1, $i * (100 / $z))
		GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($z-$i)&" Sec.")
	Next
	GUICtrlDelete($Progress1)
	GUICtrlDelete($progress_lable)
	_logs($funcpage & " Complete!!"&@CRLF)
EndFunc

Func PortForwardingCoExist()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Forwarding CoExist"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$z = loadini($funcpage, 3)
		$s = loaditem($funcpage, "sleep")
		For $i = 1 To $z
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			$lsubmit = loaditem($funcpage, "submit"&$i-1)
			If $httpauth = "OAuth1" Then
				$method= loaditem($funcpage, "method")
				oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
			Else
				post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
			EndIf
			If $s = "" Then
				sleep(1000)
			Else
				sleep($s*1000)
			EndIf
			ProgressSet($i*(100/$z))
			GUICtrlSetData($Progress1, $i * (100 / $z))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($z-$i)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>PortForwardingCoExist

Func PortForwardingT38550()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Forwarding T38550"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$z = loadini($funcpage, 3)
		$s = loaditem($funcpage, "sleep")
		For $i = 1 To $z
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			$lsubmit = loaditem($funcpage, "submit"&$i-1)
			If $httpauth = "OAuth1" Then
				$method= loaditem($funcpage, "method")
				oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
			Else
				post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
			EndIf
			If $s = "" Then
				sleep(1000)
			Else
				sleep($s*1000)
			EndIf
			ProgressSet($i*(100/$z))
			GUICtrlSetData($Progress1, $i * (100 / $z))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($z-$i)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>PortForwardingT38550

Func PortTriggerSetup($mode)
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Port Trigger Setup"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		Switch $mode
			Case "Enable"
				$lsubmit = loadini($funcpage, 3)
			Case "Disable"
				$lsubmit = loadini($funcpage, 4)
		EndSwitch
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
	sleep(3000)
EndFunc   ;==>PortTriggerSetup

Func DEL_PT()
	$funcpage="DEL Trigger"
	$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
	$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
	$z=loadini($funcpage,4)
	for $i=1 to $z
		If GUICtrlRead($stop)=$GUI_CHECKED Then
			ExitLoop
		EndIf
		$lwebpage=loadini($funcpage,1)
		$lrefer=loadini($funcpage,2)
		$lsubmit=loadini($funcpage,3)
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		sleep(500)
		GUICtrlSetData($Progress1, $i * (100 / $z))
		GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($z-$i)&" Sec.")
	Next
	GUICtrlDelete($Progress1)
	GUICtrlDelete($progress_lable)
	_logs($funcpage & " Complete!!"&@CRLF)
EndFunc

Func PortTrigger($mode)
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		Switch $mode
			Case "PT"
				$funcpage = "Port Trigger"
			Case "PTC"
				$funcpage = "Port Trigger CoExist"
		EndSwitch
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$z = loadini($funcpage, 3)
		$s = loaditem($funcpage, "sleep")
		For $i = 1 To $z
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf

			If $httpauth = "OAuth1" Then
				$lwebpage = loadini($funcpage, 1)
				$lwebpage1 = loadini($funcpage&"1", 1)
				$lrefer = loadini($funcpage, 2)
				$lrefer1 = loadini($funcpage&"1", 2)
				$method = loaditem($funcpage, "method")
				$method1 = loaditem($funcpage&"1", "method")
				$lsubmit = loaditem($funcpage, "submit"&$i-1)
				$lsubmit1 = loaditem($funcpage&"1", "submit"&$i-1)
				oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
				oauthpost($Now_IP, $lsubmit1, $lwebpage1, $lrefer1, $method1)
			Else
				$lwebpage = loadini($funcpage, 1)
				$lrefer = loadini($funcpage, 2)
				$lsubmit = loaditem($funcpage, "submit"&$i-1)
				post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
			EndIf
			If $s = "" Then
				sleep(1000)
			Else
				sleep($s*1000)
			EndIf
			ProgressSet($i*(100/$z))
			GUICtrlSetData($Progress1, $i * (100 / $z))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($z-$i)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
	Sleep(2000)
EndFunc   ;==>PortTrigger

Func StaticRoute()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Static Routes"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$z = loadini($funcpage, 3)
		$s = loaditem($funcpage, "sleep")
		For $i = 1 To $z
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			$lwebpage = loadini($funcpage, 1)
			$lrefer = loadini($funcpage, 2)
			$lsubmit = loaditem($funcpage, "submit"&$i-1)
			If $httpauth = "OAuth1" Then
				$method= loaditem($funcpage, "method")
				oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
			Else
				post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
			EndIf
			If $s = "" Then
				sleep(1000)
			Else
				sleep($s*1000)
			EndIf
			ProgressSet($i*(100/$z))
			GUICtrlSetData($Progress1, $i * (100 / $z))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($z-$i)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>StaticRoute

Func DEL_SR()
	$funcpage="DEL S_Routes"
	$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
	$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
	$z=loadini($funcpage,4)
	for $i=1 to $z
		If GUICtrlRead($stop)=$GUI_CHECKED Then
			ExitLoop
		EndIf
		$lwebpage=loadini($funcpage,1)
		$lrefer=loadini($funcpage,2)
		$lsubmit=loadini($funcpage,3)
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		sleep(500)
		GUICtrlSetData($Progress1, $i * (100 / $z))
		GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($z-$i)&" Sec.")
	Next
	GUICtrlDelete($Progress1)
	GUICtrlDelete($progress_lable)
	_logs($funcpage & " Complete!!"&@CRLF)
EndFunc

Func Block_Service($mode) ;Never/ Always /PerSchdule
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Block Service"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		Switch $mode
			Case "Never"
				$lsubmit = loadini($funcpage, 4)
			Case "PerSchdule"
				$lsubmit = loadini($funcpage, 5)
			Case "Always"
				$lsubmit = loadini($funcpage, 6)
		EndSwitch
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>Block_Service

Func Add_BService()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Add Block Service"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$z = loadini($funcpage, 3)
		$s = loaditem($funcpage, "sleep")
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		For $i = 1 To $z
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			$lsubmit = loaditem($funcpage, "submit"&$i-1)
			If $httpauth = "OAuth1" Then
				$method= loaditem($funcpage, "method")
				oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
			Else
				post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
			EndIf
			If $s = "" Then
				sleep(1000)
			Else
				sleep($s*1000)
			EndIf
			ProgressSet($i*(100/$z))
			GUICtrlSetData($Progress1, $i * (100 / $z))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($z-$i)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>Add_BService

Func Block_Site() ;Never/ Always /PerSchdule
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Block Site"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		$lsubmit = loadini($funcpage, 4)
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>Block_Site

Func wireless()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Wireless Setup"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		$lsubmit = loadini($funcpage, 4)
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>wireless

Func Vlan($mode) ;"Disable" / "tag" / "bridge"
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "VLAN"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		Switch $mode
			Case "Disable"
				$lsubmit = loadini($funcpage, 4)
			Case "tag"
				$lsubmit = loadini($funcpage, 5)
			Case "bridge"
				$lsubmit = loadini($funcpage, 6)
			Case "vlan100"
				$lsubmit = loadini($funcpage, 7)
		EndSwitch
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>Vlan

Func Add_Vlan()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Add VLAN"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$linetmp = IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini", $funcpage)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$lsubmit = loadini($funcpage, 3)
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			If $linetmp > 3 Then
				$lwebpage2 = loadini($funcpage, 4)
				$lsubmit2 = loadini($funcpage, 5)
				post2($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer, $lwebpage2, $lsubmit2)
			Else
				post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
			EndIf
		EndIf
		$sleeptime = loadini("VLAN", 3)
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>Add_Vlan

Func DynDNS($sw1)
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "DynDNS"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		GUICtrlSetData($Progress1, 50)
		GUICtrlSetData($progress_lable, $funcpage & " Waiting...1 Sec.")
		Switch $sw1
			Case "ON"
				$lsubmit = loadini($funcpage, 3)
			Case "OFF"
				$lsubmit = loadini($funcpage, 4)
		EndSwitch
;~ 		ConsoleWrite("====>" & $pw& " ========= " & $auth &@CRLF)
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		Sleep(2000)
		GUICtrlSetData($Progress1, 100)
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>DynDNS

Func RemoteManagement($sw1)
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Remote Management"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		GUICtrlSetData($Progress1, 50)
		GUICtrlSetData($progress_lable, $funcpage & " Waiting... 1 Sec.")
		Switch $sw1
			Case "ON"
				$lsubmit = loadini($funcpage, 3)
			Case "OFF"
				$lsubmit = loadini($funcpage, 4)
		EndSwitch
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		Sleep(2000)
		GUICtrlSetData($Progress1, 100)
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>RemoteManagement

Func IPv6_Setup($wmode, $lmode) ;"IPv6 Fixed" / "IPv6 AutoConfig" / "IPv6 DHCPv6" / "IPv6 PPPoE" / "IPv6 6to4" / "IPv6 6rd" || "auto" / "dhcp"
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = $wmode
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		ConsoleWrite($wmode & " - " & $lmode & @CRLF)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		Switch $lmode
			Case "auto"
				$lsubmit = loadini($funcpage, 4)
			Case "dhcp"
				$lsubmit = loadini($funcpage, 5)
			Case "sameipv4" ;IPv6 PPPoE only
				$lsubmit = loadini($funcpage, 6)
		EndSwitch
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>IPv6_Setup

Func adsl()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "ADSL Settings"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		$lsubmit = loadini($funcpage, 4)
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>adsl

Func WirelessSettings($mode) ; "enable / disable / dsbale_PMF / disable_MU-MIMO / disable_Beamforming / disable_All"
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Wireless Settings"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		Switch $mode
			Case "enable"
				$lsubmit = loadini($funcpage, 4)
			Case "disable"
				$lsubmit = loadini($funcpage, 5)
			Case "dsbale_PMF"
				$lsubmit = loadini($funcpage, 6)
			Case "disable_MU-MIMO"
				$lsubmit = loadini($funcpage, 7)
			Case "disable_Beamforming"
				$lsubmit = loadini($funcpage, 8)
			Case "disable_All"
				$lsubmit = loadini($funcpage, 8)
		EndSwitch
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>WirelessSettings

Func Reset_Default()
	ConsoleWrite("Reset Default day after login check ==> " & $day_after_login & @CRLF)
	If String($day_after_login) = 'Yes' Then
		ConsoleWrite("Cookie clear......." & @CRLF)
		$cookie = ""
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Reset Default"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$Now_IP=_GUICtrlIpAddress_Get($dutIPnow)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		$lsubmit = loadini($funcpage, 4)
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$Now_IP = loadini("DUT IP", 1)
		_GUICtrlIpAddress_Set ($dutIPnow, $Now_IP)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
		While 1
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			_RunDos("arp -d")
			$result = ping("192.168.1.1")
			ConsoleWrite("ping = " & $result & @CRLF)
			ExitLoop(1)
		WEnd
		If GUICtrlRead($http_on) = $GUI_CHECKED Then
			http_on()
		EndIf
	EndIf
	$cookie = ""
EndFunc   ;==>Reset_Default

Func Blank_State()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$begin1 = TimerInit()
		_logs("Blank State - " & $httpauth & @TAB)
		$cycle = loadini("Blank State_cycle", 1)
		$stepstime = loadini("Blank State_cycle", 2)
		; check steps
		$i = 1
		While 1
			IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini", "Blank State" & $i)
			If @error Then
				$i = $i - 1
				ExitLoop (1)
			Else
				$i = $i + 1
			EndIf
		WEnd
		If $cycle <> $i Then
			$check_cycle = MsgBox($MB_YESNO, "Blank State", "Blank State cycle and steps no match, change cycle " & $cycle & " => " & $i)
			Switch $check_cycle
				Case 6
					$cycle = $i
					IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Blank State_cycle", "BlankState_Cycle", $i)
				Case 7

			EndSwitch
		EndIf
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		If $httpauth = "OAuth1" Then
			oauthwizardpost($Progress1,$progress_lable)
		Else
			For $runtime = 1 To $cycle
				If GUICtrlRead($stop) = $GUI_CHECKED Then
					ExitLoop
				EndIf
				$linearray = IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini", "Blank State" & $runtime)
	 			ConsoleWrite($linearray[0][0] & @CRLF)
				$line = $linearray[0][0]
				$funcpage = "Blank State" & $runtime
				$lwebpage = loadini($funcpage, 1)
				$lrefer = loadini($funcpage, 2)
				$lsubmit = loadini($funcpage, 3)
				If $line > 3 Then
					If GUICtrlRead($stop) = $GUI_CHECKED Then
						ExitLoop
					EndIf
					$lwebpage2 = loadini($funcpage, 4)
					$lsubmit2 = loadini($funcpage, 5)
					If $line > 5 Then
						If GUICtrlRead($stop) = $GUI_CHECKED Then
							ExitLoop
						EndIf
						$lwebpage3 = loadini($funcpage, 6)
						$lsubmit3 = loadini($funcpage, 7)
					EndIf
				EndIf
				Switch $line
					Case 3
						post_blankstate($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
					Case 5
						post2_blankstate($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer, $lwebpage2, $lsubmit2)
					Case 7
						post3_blankstate($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer, $lwebpage2, $lsubmit2, $lwebpage3, $lsubmit3)
				EndSwitch
				For $ti = 1 to $stepstime
					Sleep(1000)
					GUICtrlSetData($Progress1, $ti*(100/$stepstime))
					GUICtrlSetData($progress_lable, $funcpage &"/" & $cycle & "Waiting... " & $stepstime - $ti +1 & " Sec." )
				Next
			Next
		EndIf
		Sleep(500)
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
		If GUICtrlRead($Radio_ADSL) = $GUI_CHECKED Then
			adsl()
		EndIf
		If $httpauth <> "OAuth1" Then
			If $DF_IP <> "192.168.1.1" Then
				LAN_Setup("submit")
			EndIf
			If BitOR($rvdsl, $radsl) = 1 Then
				WAN_Setup("default")
			EndIf
		EndIf
	EndIf
;~ 	$cookie = ""
	For $ii =  1 to 5
		If GUICtrlRead($stop) = $GUI_CHECKED Then ExitLoop
		sleep (1000)
	Next
;~ 	$aa=IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini","ADT")
;~ 	$bb=IniRead("Netgear-" & GUICtrlRead($modelname) & ".ini","ADT", "webpage","")
;~ 	ConsoleWrite("AAA = " & $aa& @TAB & "BBB = " & $bb& @CRLF)
	If IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini","circle") <> 1 Then disablepage("circle")

;~ 	ConsoleWrite("Disable ADT" &@CRLF)
	If IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini","ADT") <> 1 Then disablepage("ADT")
	If $day_after_login = "Yes" Then
		If $cookie = "" Then disablepage("ADT")
	EndIf
	ConsoleWrite("End ADT" &@CRLF)
	If IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini","Armor") <> 1 Then disablepage("Armor")
	If $day_after_login = "Yes" Then
		If $cookie = "" Then disablepage("Armor")
	EndIf
	ConsoleWrite("End Armor" &@CRLF)
;~ 	If $cookie <> "" Then $cookie = ""
;~ 	If IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini","ADT") <> 1 Then disablepage("ADT")
EndFunc   ;==>Blank_State

Func dut_reboot()
	If String($day_after_login) = 'Yes' Then $cookie = ""
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Reboot"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		$lsubmit = loadini($funcpage, 4)
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
	$cookie = ""
EndFunc	  ;==>dut_reboot

Func telnetonoff($mode)
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Telnet Setup"
		$begin1 = TimerInit()
		_logs($funcpage & " " & $mode & "." & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		Switch $mode
			Case "Enable"
				$lsubmit = loadini($funcpage, 4)
			Case "Disable"
				$lsubmit = loadini($funcpage, 5)
		EndSwitch
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>telnetonoff

Func telnetonoff_cmd()
	$account = loadini("Account Password", 1)
	$password = loadini("Account Password", 2)
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Telnet Setup"
		$begin1 = TimerInit()
		_logs($funcpage & " " & " Enable." & @TAB & @CRLF)
;~ 		ConsoleWrite("CMD = " & $dutip & " " & $LAN_MAC & " " & $account & " " & $password & @CRLF)
		For $getresule = 1 to 3
			Local $nResult = Run(@ComSpec & " /c " & "telnetenable.exe " & $dutip & " " & $LAN_MAC & " " & $account & " " & $password, "", @SW_HIDE, 10)
			ProcessWaitClose($nResult)
			$result2txt = StdoutRead($nResult)
			ConsoleWrite("nnn = " & $result2txt &@CRLF)
			If $result2txt <> "" Then ExitLoop
		Next
	EndIf
EndFunc	;==>telnetonoff_cmd
#cs
Func telnetonoff_ttl()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($Telnet_ttl) = $GUI_CHECKED Then
			;D:\Work\teraterm\ttpmacro.exe xxxxxx.ttl
;~ 			ConsoleWrite("D:\Work\teraterm\ttpmacro.exe " & @WorkingDir & '\region.ttl' & @CRLF)
			$swreg ="D:\Work\teraterm\ttpmacro.exe " & @WorkingDir & '\region.ttl'
			RunWait($swreg, @WorkingDir, @SW_HIDE)
			Sleep(1000)
		EndIf
	EndIf
EndFunc	;==>telnetonoff_cmd
#ce
Func region_ttl($region_sw)

	$CMPort = StringReplace(GUICtrlRead($console_port), "COM", "")
	_CommSetPort($CMPort, $sportSetError, $CmBoBaud, $CmboDataBits, $CmBoParity, $CmBoStop, $setflow)
	If @error Then
		MsgBox(16, "Error!", "Can't connect to Arduino on port - " & $CMPort & @CR & "Please close other console tools.")
	Else
		_CommSendString(@CR)
	;~ 	_CommSendString(""&@CRLF)
		_CommSendString('artmtd -w region '& $region_sw&@CR)
		Sleep(300)
		$c = _Commgetstring()
	;~ 	ConsoleWrite("c=" &$c &@CR)
		_logs($c&@CR)
		Sleep(300)
		_CommSendString('artmtd -r region '&@CR)
		Sleep(300)
		$d = _Commgetstring()
		_logs($d&@CR)
	;~ 	ConsoleWrite("d=" &$d &@CR)
		_CommClosePort()

	EndIf

EndFunc

#cs
Func region_ttl($region_sw)
	$dutname=GUICtrlRead($modelname)
	$dutname=StringReplace($dutname, "_agg", "")
	$dutname=StringReplace($dutname, "-2G", "")
	$dutname=StringReplace($dutname, "-5G", "")
	$dutname=StringReplace($dutname, "-10G", "")
	$comport = StringReplace(GUICtrlRead($console_port), "COM", "")
	If FileReadLine("region.ttl", 2) = ('') Then
		FileWriteLine("region.ttl", "connect '/C="& $comport &" /baud=115200'")
		FileWriteLine("region.ttl", "pause 2")
		FileWriteLine("region.ttl", "sendln ''")
		FileWriteLine("region.ttl", "wait 'root@"& $dutname &":'")
		FileWriteLine("region.ttl", 'sendln "artmtd -w region '& $region_sw &'"')
		FileWriteLine("region.ttl", 'pause 3')
		FileWriteLine("region.ttl", 'closett')
		FileWriteLine("region.ttl", 'end')
	Else
		FileDelete(@ScriptDir&"\region.ttl")
		FileWriteLine("region.ttl", "connect '/C="& $comport &" /baud=115200'")
		FileWriteLine("region.ttl", "pause 2")
		FileWriteLine("region.ttl", "sendln ''")
		FileWriteLine("region.ttl", "wait 'root@"& $dutname &":'")
		FileWriteLine("region.ttl", 'sendln "artmtd -w region '& $region_sw &'"')
		FileWriteLine("region.ttl", 'pause 3')
		FileWriteLine("region.ttl", 'closett')
		FileWriteLine("region.ttl", 'end')
	EndIf
EndFunc
#ce

Func telnetdut($region) ;US,WW,GR,PR,RU,BZ,IN,KO,JP,AU,CA
;~ 	$region_sw=$region
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($Telnet_ttl) = $GUI_UNCHECKED Then
			TCPStartup ()
			$account = loadini("Account Password", 1)
			$password = loadini("Account Password", 2)
			$telac = loadini("Telnet Setup", 6)
			$telpw = loadini("Telnet Setup", 7)
			For $i= 1 to 3
				$Conection = TCPConnect ( $Now_IP, 23 )
				If @error Then
					ConsoleWrite("Conection error = "& $i &@CRLF)
					If $i=3 Then
						MsgBox(0,"error","Not connect to telnet")
					EndIf
				Else
					sleep (3000)
					$recv = TCPRecv ( $Conection,2048 )
		;~ 			ConsoleWrite($recv&@CRLF)
				; Get 最後一行
					sleep (1000)
					$abcd = StringSplit( $recv,@CRLF)
			;~ 		ConsoleWrite($abcd[0]&@CRLF)
					$test1=$abcd[0]
			;~ 		ConsoleWrite("End = "&$abcd[$test1]&@CRLF)
				; 部份字串
			;~ 		$result= StringInStr($abcd[$test1], "password")
			;~ 		ConsoleWrite("check = "&$result&@CRLF)
					If $telac = "yes" Then
						TCPSend ( $Conection, $account & Chr ( 13 ) )
						$recv = TCPRecv ( $Conection,2048 )
						Sleep(1000)
		;~ 				ConsoleWrite("$recv1 ="&$recv&@CRLF)
					EndIf
					If $telpw = "yes" Then
						TCPSend ( $Conection, $password & Chr ( 13 ) )
						$recv = TCPRecv ( $Conection,2048 )
						Sleep(1000)
		;~ 				ConsoleWrite("$recv1 ="&$recv&@CRLF)
					EndIf
		;~ 			Sleep(1000)
		;~ 			ConsoleWrite("$recv2 ="&$recv&@CRLF)
					$recv = TCPRecv ( $Conection,2048 )

					TCPSend ( $Conection, "artmtd -w region "& $region & Chr ( 13 ) )
					Sleep(500)
					TCPSend ( $Conection, "artmtd -r region "& Chr ( 13 ) )
					$recv = TCPRecv ( $Conection,2048 )
					Sleep(500)
					ConsoleWrite("$recv3 ="&$recv&@CRLF)
					_logs($recv & @CRLF)
					TCPSend ( $Conection, "exit"& Chr ( 13 ) )
					$recv = TCPRecv ( $Conection,2048 )
					Sleep(1000)
					ConsoleWrite("3="&$recv&@CRLF)
					_logs($recv & @CRLF)
					ExitLoop
				EndIf
			Next
			TCPCloseSocket($Conection)
			TCPShutdown()
		Else
			region_ttl($region)
;~ 			telnetonoff_ttl()
		EndIf
		GUICtrlSetData($region_list, $region)
	EndIf
EndFunc

#cs
Func telnetdut($region) ;US,WW,GR,PR,RU,BZ,IN,KO,JP,AU,CA
;~ 	$region_sw=$region
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($Telnet_ttl) = $GUI_UNCHECKED Then
			TCPStartup ()
			$account = loadini("Account Password", 1)
			$password = loadini("Account Password", 2)
			$telac = loadini("Telnet Setup", 6)
			$telpw = loadini("Telnet Setup", 7)
			For $i= 1 to 3
				$Conection = TCPConnect ( $Now_IP, 23 )
				If @error Then
					ConsoleWrite("Conection error = "& $i &@CRLF)
					If $i=3 Then
						MsgBox(0,"error","Not connect to telnet")
					EndIf
				Else
					sleep (3000)
					$recv = TCPRecv ( $Conection,2048 )
		;~ 			ConsoleWrite($recv&@CRLF)
				; Get 最後一行
					sleep (1000)
					$abcd = StringSplit( $recv,@CRLF)
			;~ 		ConsoleWrite($abcd[0]&@CRLF)
					$test1=$abcd[0]
			;~ 		ConsoleWrite("End = "&$abcd[$test1]&@CRLF)
				; 部份字串
			;~ 		$result= StringInStr($abcd[$test1], "password")
			;~ 		ConsoleWrite("check = "&$result&@CRLF)
					If $telac = "yes" Then
						TCPSend ( $Conection, $account & Chr ( 13 ) )
						$recv = TCPRecv ( $Conection,2048 )
						Sleep(1000)
		;~ 				ConsoleWrite("$recv1 ="&$recv&@CRLF)
					EndIf
					If $telpw = "yes" Then
						TCPSend ( $Conection, $password & Chr ( 13 ) )
						$recv = TCPRecv ( $Conection,2048 )
						Sleep(1000)
		;~ 				ConsoleWrite("$recv1 ="&$recv&@CRLF)
					EndIf
		;~ 			Sleep(1000)
		;~ 			ConsoleWrite("$recv2 ="&$recv&@CRLF)
					$recv = TCPRecv ( $Conection,2048 )

					TCPSend ( $Conection, "artmtd -w region "& $region & Chr ( 13 ) )
					Sleep(500)
					TCPSend ( $Conection, "artmtd -r region "& Chr ( 13 ) )
					$recv = TCPRecv ( $Conection,2048 )
					Sleep(500)
					ConsoleWrite("$recv3 ="&$recv&@CRLF)
					_logs($recv & @CRLF)
					TCPSend ( $Conection, "exit"& Chr ( 13 ) )
					$recv = TCPRecv ( $Conection,2048 )
					Sleep(1000)
					ConsoleWrite("3="&$recv&@CRLF)
					_logs($recv & @CRLF)
					ExitLoop
				EndIf
			Next
			TCPCloseSocket($Conection)
			TCPShutdown()
		Else
			region_ttl($region)
;~ 			telnetonoff_ttl()
		EndIf
		GUICtrlSetData($region_list, $region)
	EndIf
EndFunc
#ce

Func Language($mode)
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Language"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		Switch $mode
			Case "pr"
				$lsubmit = loadini($funcpage, 4)
			Case "en"
				$lsubmit = loadini($funcpage, 5)
		EndSwitch
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>Language

Func Language1()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Language"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		$lsubmit = loadini($funcpage, 4)
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>Language

Func disablepage($item)
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = $item
		$begin1 = TimerInit()
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loaditem($funcpage, "webpage")
		$lrefer = loaditem($funcpage, "referweb")
		$sleeptime = loaditem($funcpage, "sleep")
		If $sleeptime < 1 Then $sleeptime = 1
		$lsubmit = loaditem($funcpage, "submit")
		If $httpauth = "OAuth1" Then
			ConsoleWrite("Oauth Post"&@CRLF)
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			ConsoleWrite("Disable " & $item & @CRLF)
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
;~ 		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>Disablepage

Func IPMAC_Binding($mode)
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "IPMac Setup"
		$begin1 = TimerInit()
		_logs($funcpage & " " & $mode & "." & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		Switch $mode
			Case "Enable"
				$lsubmit = loadini($funcpage, 4)
			Case "Disable"
				$lsubmit = loadini($funcpage, 5)
		EndSwitch
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>IPMAC_Binding

Func Add_IPMAC()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "Add IPMac"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$z = loadini($funcpage, 3)
		For $i = 1 To $z
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			$lwebpage = loadini($funcpage, 1)
			$lrefer = loadini($funcpage, 2)
			$lsubmit = loadini($funcpage, ($i + 3))
			If $httpauth = "OAuth1" Then
				$method= loaditem($funcpage, "method")
				oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
			Else
				post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
			EndIf
			Sleep(300)
			GUICtrlSetData($Progress1, $i * (100 / $z))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($z-$i)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
		LAN_Setup("submit")
	EndIf
EndFunc   ;==>Add_IPMAC

Func support()
	$rrouter = loaditem("Support", "Router")
	$rvdsl = loaditem("Support", "VDSL")
	$radsl = loaditem("Support", "ADSL")
	$rsupportrm = loaditem("Support", "Remote Management")
	$day_after_login = loaditem("Support", "day after login")
	$httpauth = loaditem("Support", "httpauth")
	$base64_auth_token = loaditem("Support", "base64_auth_token")
	$rsupportripauth = loaditem("Support", "RIP authentication")
	$rsupportoption6061=loaditem("Support", "Option6061")
	$ssologin=loaditem("Support", "SSO login")
	If $ssologin = "Yes" Then
		If loaditem("Account Password", "answer1") = "" or loaditem("Account Password", "answer2") = "" Then
			If loaditem("Account Password", "answer1") = "" Then IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Account Password", "answer1", "")
			If loaditem("Account Password", "answer2") = "" Then IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Account Password", "answer2", "")
			MsgBox(0,"answer1","No [Account Password] / answer1 or answer2 found in Netgear-" & GUICtrlRead($modelname) & ".ini")
		EndIf
	EndIf
	ConsoleWrite("day after login = " & $day_after_login &"    rip auth = " & $rsupportripauth & "    http auth = " & $httpauth & "    sso login = " & $ssologin & @TAB & "base64 auth token = " & $base64_auth_token & @CRLF)

	If $base64_auth_token = "" Then
		ConsoleWrite("Base 64 save to No." & @CRLF)
		$base64_auth_token = "No"
		IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Support", "base64_auth_token", $base64_auth_token)
	EndIf

;~ 	If $rsupportripauth = 1 Then
;~ 		GUICtrlSetState($ripv2bsimplechk, $GUI_ENABLE)
;~ 		GUICtrlSetState($ripv2bmd5chk, $GUI_ENABLE)
;~ 		GUICtrlSetState($ripv2msimplechk, $GUI_ENABLE)
;~ 		GUICtrlSetState($ripv2mmd5chk, $GUI_ENABLE)
;~ 	EndIf
;~ 	If $rsupportoption6061 = 1 Then
;~ 		GUICtrlSetState($opt60, $GUI_ENABLE)
;~ 		GUICtrlSetState($opt60vlan, $GUI_ENABLE)
;~ 		GUICtrlSetState($opt61, $GUI_ENABLE)
;~ 		GUICtrlSetState($opt61vlan, $GUI_ENABLE)
;~ 	EndIf
EndFunc   ;==>support

Func selectall()
	GUICtrlSetState($select_gui1, $GUI_CHECKED)
	Call("selectgui1")
	GUICtrlSetState($select_gui2, $GUI_CHECKED)
	Call("selectgui2")
	GUICtrlSetState($select_other2, $GUI_CHECKED)
	Call("select_other2")
	GUICtrlSetState($select_gui3, $GUI_CHECKED)
	Call("selectgui3")
EndFunc   ;==>selectall

Func deselectall()
	GUICtrlSetState($select_gui1, $GUI_UNCHECKED)
	Call("selectgui1")
	GUICtrlSetState($select_gui2, $GUI_UNCHECKED)
	Call("selectgui2")
	GUICtrlSetState($select_other2, $GUI_UNCHECKED)
	Call("select_other2")
	GUICtrlSetState($select_gui3, $GUI_UNCHECKED)
	Call("selectgui3")
EndFunc   ;==>deselectall

Func selectgui1()
	If GUICtrlRead($select_gui1) = $GUI_CHECKED Then
		GUICtrlSetData($select_gui1, "This page unselected all")
		GUICtrlSetState($select_ipv4, $GUI_CHECKED)
		GUICtrlSetState($select_ipv6, $GUI_CHECKED)
		Call("select_IPv4")
		Call("select_ipv6")
	Else
		GUICtrlSetData($select_gui1, "This page selects all")
		GUICtrlSetState($select_ipv4, $GUI_UNCHECKED)
		GUICtrlSetState($select_ipv6, $GUI_UNCHECKED)
		Call("select_IPv4")
		Call("select_ipv6")
	EndIf
EndFunc   ;==>selectgui1

Func selectgui2()
	If GUICtrlRead($select_gui2) = $GUI_CHECKED Then
		GUICtrlSetData($select_gui2, "This page unselected all")
		GUICtrlSetState($select_ppp, $GUI_CHECKED)
		GUICtrlSetState($select_igmp, $GUI_CHECKED)
		GUICtrlSetState($select_macclone, $GUI_CHECKED)
		GUICtrlSetState($select_fqdn, $GUI_CHECKED)
		GUICtrlSetState($select_dhcp, $GUI_CHECKED)
		GUICtrlSetState($select_other, $GUI_CHECKED)
		Call("select_ppp")
		Call("select_igmp")
		Call("select_macclone")
		Call("select_fqdn")
		Call("select_dhcp")
		Call("select_other")
	Else
		GUICtrlSetData($select_gui2, "This page selects all")
		GUICtrlSetState($select_ppp, $GUI_UNCHECKED)
		GUICtrlSetState($select_igmp, $GUI_UNCHECKED)
		GUICtrlSetState($select_macclone, $GUI_UNCHECKED)
		GUICtrlSetState($select_fqdn, $GUI_UNCHECKED)
		GUICtrlSetState($select_dhcp, $GUI_UNCHECKED)
		GUICtrlSetState($select_other, $GUI_UNCHECKED)
		Call("select_ppp")
		Call("select_igmp")
		Call("select_macclone")
		Call("select_fqdn")
		Call("select_dhcp")
		Call("select_other")
	EndIf
EndFunc   ;==>selectgui2

Func select_other2()
	If GUICtrlRead($select_other2) = $GUI_CHECKED Then
		GUICtrlSetData($select_other2, "This page unselected all")
		GUICtrlSetState($select_pt, $GUI_CHECKED)
		Call("select_pt")
		GUICtrlSetState($select_rip, $GUI_CHECKED)
		Call("select_rip")
		GUICtrlSetState($select_rip_dhcp, $GUI_CHECKED)
		GUICtrlSetState($select_rip_pppoe, $GUI_CHECKED)
		GUICtrlSetState($select_ripng, $GUI_CHECKED)
		GUICtrlSetState($select_st, $GUI_CHECKED)
		Call("select_rip_dhcp")
		Call("select_rip_pppoe")
		Call("select_ripng")
		Call("select_st")

	Else
		GUICtrlSetData($select_other2, "This page selects all")
		GUICtrlSetState($select_pt, $GUI_UNCHECKED)
		Call("select_pt")
		GUICtrlSetState($select_rip, $GUI_UNCHECKED)
		Call("select_rip")
		GUICtrlSetState($select_rip_dhcp, $GUI_UNCHECKED)
		GUICtrlSetState($select_rip_pppoe, $GUI_UNCHECKED)
		GUICtrlSetState($select_ripng, $GUI_UNCHECKED)
		GUICtrlSetState($select_st, $GUI_UNCHECKED)
		Call("select_rip_dhcp")
		Call("select_rip_pppoe")
		Call("select_ripng")
		Call("select_st")
	EndIf
EndFunc   ;==>selectgui2

Func selectgui3()
	If GUICtrlRead($select_gui3) = $GUI_CHECKED Then
		GUICtrlSetData($select_gui3, "This page unselected all")
		GUICtrlSetState($select_autodetect, $GUI_CHECKED)
		select_autodetect()
	Else
		GUICtrlSetData($select_gui3, "This page selects all")
		GUICtrlSetState($select_autodetect, $GUI_UNCHECKED)
		select_autodetect()
	EndIf
EndFunc   ;==>selectgui3

Func select_ipv4()
	If GUICtrlRead($select_ipv4) = $GUI_CHECKED Then
		GUICtrlSetState($static_box, $GUI_CHECKED)
		GUICtrlSetState($dhcp_box, $GUI_CHECKED)
		GUICtrlSetState($pppoe_box, $GUI_CHECKED)
		GUICtrlSetState($pptp_box, $GUI_CHECKED)
		GUICtrlSetState($l2tp_box, $GUI_CHECKED)
		GUICtrlSetState($scale_box, $GUI_CHECKED)
		GUICtrlSetState($nat_tcptimout, $GUI_CHECKED)
		If GUICtrlRead($static_box) =  $GUI_CHECKED Then
			GUICtrlSetState($nat_tcptimout, $GUI_ENABLE)
			GUICtrlSetState($nat_tcptimout, $GUI_CHECKED)
		EndIf
	Else
		GUICtrlSetState($static_box, $GUI_UNCHECKED)
		GUICtrlSetState($dhcp_box, $GUI_UNCHECKED)
		GUICtrlSetState($pppoe_box, $GUI_UNCHECKED)
		GUICtrlSetState($pptp_box, $GUI_UNCHECKED)
		GUICtrlSetState($l2tp_box, $GUI_UNCHECKED)
		GUICtrlSetState($scale_box, $GUI_UNCHECKED)
		GUICtrlSetState($nat_tcptimout, $GUI_UNCHECKED)
		If GUICtrlRead($static_box) =  $GUI_UNCHECKED Then
			GUICtrlSetState($nat_tcptimout, $GUI_DISABLE)
			GUICtrlSetState($nat_tcptimout, $GUI_UNCHECKED)
		EndIf
	EndIf
EndFunc   ;==>select_ipv4

Func select_ipv6()
	If GUICtrlRead($select_ipv6) = $GUI_CHECKED Then
		GUICtrlSetState($v6sa_box, $GUI_CHECKED)
		GUICtrlSetState($v6sd_box, $GUI_CHECKED)
		GUICtrlSetState($v6aa_box, $GUI_CHECKED)
		GUICtrlSetState($v6ad_box, $GUI_CHECKED)
		GUICtrlSetState($v6da_box, $GUI_CHECKED)
		GUICtrlSetState($v6dd_box, $GUI_CHECKED)
		GUICtrlSetState($v6pa_box, $GUI_CHECKED)
		GUICtrlSetState($v6pd_box, $GUI_CHECKED)
		GUICtrlSetState($v66a_box, $GUI_CHECKED)
		GUICtrlSetState($v66d_box, $GUI_CHECKED)
		GUICtrlSetState($v6ra_box, $GUI_CHECKED)
		GUICtrlSetState($v6rd_box, $GUI_CHECKED)
	Else
		GUICtrlSetState($v6sa_box, $GUI_UNCHECKED)
		GUICtrlSetState($v6sd_box, $GUI_UNCHECKED)
		GUICtrlSetState($v6aa_box, $GUI_UNCHECKED)
		GUICtrlSetState($v6ad_box, $GUI_UNCHECKED)
		GUICtrlSetState($v6da_box, $GUI_UNCHECKED)
		GUICtrlSetState($v6dd_box, $GUI_UNCHECKED)
		GUICtrlSetState($v6pa_box, $GUI_UNCHECKED)
		GUICtrlSetState($v6pd_box, $GUI_UNCHECKED)
		GUICtrlSetState($v66a_box, $GUI_UNCHECKED)
		GUICtrlSetState($v66d_box, $GUI_UNCHECKED)
		GUICtrlSetState($v6ra_box, $GUI_UNCHECKED)
		GUICtrlSetState($v6rd_box, $GUI_UNCHECKED)
	EndIf
EndFunc   ;==>select_ipv6

Func select_autodetect()
	If GUICtrlRead($select_autodetect) = $GUI_CHECKED Then
		GUICtrlSetState($passthrough, $GUI_CHECKED)
		GUICtrlSetState($dhcp_detect, $GUI_CHECKED)
		GUICtrlSetState($autoconfig, $GUI_CHECKED)
		GUICtrlSetState($6to4_dectect, $GUI_CHECKED)
		GUICtrlSetState($6rd_dectect, $GUI_CHECKED)
;~ 		GUICtrlSetState($mem_leak_box, $GUI_CHECKED)
	Else
		GUICtrlSetState($passthrough, $GUI_UNCHECKED)
		GUICtrlSetState($dhcp_detect, $GUI_UNCHECKED)
		GUICtrlSetState($autoconfig, $GUI_UNCHECKED)
		GUICtrlSetState($6to4_dectect, $GUI_UNCHECKED)
		GUICtrlSetState($6rd_dectect, $GUI_UNCHECKED)
		GUICtrlSetState($mem_leak_box, $GUI_UNCHECKED)
	EndIf
EndFunc   ;==>autodetect

Func select_ppp()
	If GUICtrlRead($select_ppp) = $GUI_CHECKED Then
		GUICtrlSetState($pppoe01, $GUI_CHECKED)
		GUICtrlSetState($pppoe02, $GUI_CHECKED)
		GUICtrlSetState($pppoe03, $GUI_CHECKED)
		GUICtrlSetState($pppoe04, $GUI_CHECKED)
		GUICtrlSetState($pppoe05, $GUI_CHECKED)
		GUICtrlSetState($pptp01, $GUI_CHECKED)
		GUICtrlSetState($pptp02, $GUI_CHECKED)
		GUICtrlSetState($pptp03, $GUI_CHECKED)
		GUICtrlSetState($pptp04, $GUI_CHECKED)
		GUICtrlSetState($pptp05, $GUI_CHECKED)
		GUICtrlSetState($l2tp01, $GUI_CHECKED)
		GUICtrlSetState($l2tp02, $GUI_CHECKED)
		GUICtrlSetState($l2tp03, $GUI_CHECKED)
		GUICtrlSetState($l2tp04, $GUI_CHECKED)
		GUICtrlSetState($l2tp05, $GUI_CHECKED)
	Else
		GUICtrlSetState($pppoe01, $GUI_UNCHECKED)
		GUICtrlSetState($pppoe02, $GUI_UNCHECKED)
		GUICtrlSetState($pppoe03, $GUI_UNCHECKED)
		GUICtrlSetState($pppoe04, $GUI_UNCHECKED)
		GUICtrlSetState($pppoe05, $GUI_UNCHECKED)
		GUICtrlSetState($pptp01, $GUI_UNCHECKED)
		GUICtrlSetState($pptp02, $GUI_UNCHECKED)
		GUICtrlSetState($pptp03, $GUI_UNCHECKED)
		GUICtrlSetState($pptp04, $GUI_UNCHECKED)
		GUICtrlSetState($pptp05, $GUI_UNCHECKED)
		GUICtrlSetState($l2tp01, $GUI_UNCHECKED)
		GUICtrlSetState($l2tp02, $GUI_UNCHECKED)
		GUICtrlSetState($l2tp03, $GUI_UNCHECKED)
		GUICtrlSetState($l2tp04, $GUI_UNCHECKED)
		GUICtrlSetState($l2tp05, $GUI_UNCHECKED)
	EndIf
EndFunc   ;==>select_ppp

Func select_igmp()
	If GUICtrlRead($select_igmp) = $GUI_CHECKED Then
		GUICtrlSetState($igmpv2, $GUI_CHECKED)
		GUICtrlSetState($igmpv3, $GUI_CHECKED)
		GUICtrlSetState($igmpv2bt, $GUI_CHECKED)
		GUICtrlSetState($igmpv3bt, $GUI_CHECKED)
	Else
		GUICtrlSetState($igmpv2, $GUI_UNCHECKED)
		GUICtrlSetState($igmpv3, $GUI_UNCHECKED)
		GUICtrlSetState($igmpv2bt, $GUI_UNCHECKED)
		GUICtrlSetState($igmpv3bt, $GUI_UNCHECKED)
	EndIf
EndFunc   ;==>select_igmp

Func select_rip()
	If GUICtrlRead($select_rip) = $GUI_CHECKED Then
		GUICtrlSetState($ripv1chk, $GUI_CHECKED)
		GUICtrlSetState($ripv2bchk, $GUI_CHECKED)
		GUICtrlSetState($ripv2mchk, $GUI_CHECKED)
		If GUICtrlread($support_rip_auth) = $GUI_CHECKED Then
			GUICtrlSetState($ripv2bsimplechk, $GUI_CHECKED)
			GUICtrlSetState($ripv2bmd5chk, $GUI_CHECKED)
			GUICtrlSetState($ripv2msimplechk, $GUI_CHECKED)
			GUICtrlSetState($ripv2mmd5chk, $GUI_CHECKED)
		EndIf
	Else
		GUICtrlSetState($ripv1chk, $GUI_UNCHECKED)
		GUICtrlSetState($ripv2bchk, $GUI_UNCHECKED)
		GUICtrlSetState($ripv2mchk, $GUI_UNCHECKED)
		GUICtrlSetState($ripv2bsimplechk, $GUI_UNCHECKED)
		GUICtrlSetState($ripv2bmd5chk, $GUI_UNCHECKED)
		GUICtrlSetState($ripv2msimplechk, $GUI_UNCHECKED)
		GUICtrlSetState($ripv2mmd5chk, $GUI_UNCHECKED)
	EndIf
EndFunc   ;==>select_rip

Func select_rip_dhcp()
	If GUICtrlRead($select_rip_dhcp) = $GUI_CHECKED Then
		GUICtrlSetState($ripv1chk_dhcp, $GUI_CHECKED)
		GUICtrlSetState($ripv2bchk_dhcp, $GUI_CHECKED)
		GUICtrlSetState($ripv2mchk_dhcp, $GUI_CHECKED)
		If GUICtrlread($support_rip_auth) = $GUI_CHECKED Then
			GUICtrlSetState($ripv2bsimplechk_dhcp, $GUI_CHECKED)
			GUICtrlSetState($ripv2bmd5chk_dhcp, $GUI_CHECKED)
			GUICtrlSetState($ripv2msimplechk_dhcp, $GUI_CHECKED)
			GUICtrlSetState($ripv2mmd5chk_dhcp, $GUI_CHECKED)
		EndIf
	Else
		GUICtrlSetState($ripv1chk_dhcp, $GUI_UNCHECKED)
		GUICtrlSetState($ripv2bchk_dhcp, $GUI_UNCHECKED)
		GUICtrlSetState($ripv2mchk_dhcp, $GUI_UNCHECKED)
		GUICtrlSetState($ripv2bsimplechk_dhcp, $GUI_UNCHECKED)
		GUICtrlSetState($ripv2bmd5chk_dhcp, $GUI_UNCHECKED)
		GUICtrlSetState($ripv2msimplechk_dhcp, $GUI_UNCHECKED)
		GUICtrlSetState($ripv2mmd5chk_dhcp, $GUI_UNCHECKED)
	EndIf
EndFunc   ;==>select_rip_dhcp

Func select_rip_pppoe()
	If GUICtrlRead($select_rip_pppoe) = $GUI_CHECKED Then
		GUICtrlSetState($ripv1chk_pppoe, $GUI_CHECKED)
		GUICtrlSetState($ripv2bchk_pppoe, $GUI_CHECKED)
		GUICtrlSetState($ripv2mchk_pppoe, $GUI_CHECKED)
		If GUICtrlread($support_rip_auth) = $GUI_CHECKED Then
			GUICtrlSetState($ripv2bsimplechk_pppoe, $GUI_CHECKED)
			GUICtrlSetState($ripv2bmd5chk_pppoe, $GUI_CHECKED)
			GUICtrlSetState($ripv2msimplechk_pppoe, $GUI_CHECKED)
			GUICtrlSetState($ripv2mmd5chk_pppoe, $GUI_CHECKED)
		EndIf
	Else
		GUICtrlSetState($ripv1chk_pppoe, $GUI_UNCHECKED)
		GUICtrlSetState($ripv2bchk_pppoe, $GUI_UNCHECKED)
		GUICtrlSetState($ripv2mchk_pppoe, $GUI_UNCHECKED)
		GUICtrlSetState($ripv2bsimplechk_pppoe, $GUI_UNCHECKED)
		GUICtrlSetState($ripv2bmd5chk_pppoe, $GUI_UNCHECKED)
		GUICtrlSetState($ripv2msimplechk_pppoe, $GUI_UNCHECKED)
		GUICtrlSetState($ripv2mmd5chk_pppoe, $GUI_UNCHECKED)
	EndIf
EndFunc   ;==>select_rip_pppoe

Func select_ripng()
	If GUICtrlRead($select_ripng) = $GUI_CHECKED Then
		GUICtrlSetState($static_ripng, $GUI_CHECKED)
		GUICtrlSetState($dhcp_ripng, $GUI_CHECKED)
		GUICtrlSetState($pppoe_ripng, $GUI_CHECKED)
		GUICtrlSetState($autoconf_ripng, $GUI_CHECKED)
		GUICtrlSetState($6to4_ripng, $GUI_CHECKED)
		GUICtrlSetState($6rd_ripng, $GUI_CHECKED)
	Else
		GUICtrlSetState($static_ripng, $GUI_UNCHECKED)
		GUICtrlSetState($dhcp_ripng, $GUI_UNCHECKED)
		GUICtrlSetState($pppoe_ripng, $GUI_UNCHECKED)
		GUICtrlSetState($autoconf_ripng, $GUI_UNCHECKED)
		GUICtrlSetState($6to4_ripng, $GUI_UNCHECKED)
		GUICtrlSetState($6rd_ripng, $GUI_UNCHECKED)
	EndIf
EndFunc   ;==>select_ripng

Func select_st()
	If GUICtrlRead($select_st) = $GUI_CHECKED Then
		GUICtrlSetState($CTC_T64803, $GUI_CHECKED)
		GUICtrlSetState($CTC_T38550, $GUI_CHECKED)
	Else
		GUICtrlSetState($CTC_T64803, $GUI_UNCHECKED)
		GUICtrlSetState($CTC_T38550, $GUI_UNCHECKED)
	EndIf
EndFunc   ;==>select_st

Func select_macclone()
	If GUICtrlRead($select_macclone) = $GUI_CHECKED Then
		GUICtrlSetState($mac_su, $GUI_CHECKED)
		GUICtrlSetState($mac_du, $GUI_CHECKED)
		GUICtrlSetState($mac_poeu, $GUI_CHECKED)
		GUICtrlSetState($mac_ptpu, $GUI_CHECKED)
		GUICtrlSetState($mac_l2u, $GUI_CHECKED)
		GUICtrlSetState($mac_spc, $GUI_CHECKED)
		GUICtrlSetState($mac_dpc, $GUI_CHECKED)
		GUICtrlSetState($mac_poepc, $GUI_CHECKED)
		GUICtrlSetState($mac_ptppc, $GUI_CHECKED)
		GUICtrlSetState($mac_l2pc, $GUI_CHECKED)
	Else
		GUICtrlSetState($mac_su, $GUI_UNCHECKED)
		GUICtrlSetState($mac_du, $GUI_UNCHECKED)
		GUICtrlSetState($mac_poeu, $GUI_UNCHECKED)
		GUICtrlSetState($mac_ptpu, $GUI_UNCHECKED)
		GUICtrlSetState($mac_l2u, $GUI_UNCHECKED)
		GUICtrlSetState($mac_spc, $GUI_UNCHECKED)
		GUICtrlSetState($mac_dpc, $GUI_UNCHECKED)
		GUICtrlSetState($mac_poepc, $GUI_UNCHECKED)
		GUICtrlSetState($mac_ptppc, $GUI_UNCHECKED)
		GUICtrlSetState($mac_l2pc, $GUI_UNCHECKED)
	EndIf
EndFunc   ;==>select_macclone

Func select_fqdn()
	If GUICtrlRead($select_fqdn) = $GUI_CHECKED Then
		GUICtrlSetState($fqdn_pptp1, $GUI_CHECKED)
		GUICtrlSetState($fqdn_pptp2, $GUI_CHECKED)
		GUICtrlSetState($fqdn_pptp3, $GUI_CHECKED)
		GUICtrlSetState($fqdn_l2tp1, $GUI_CHECKED)
		GUICtrlSetState($fqdn_l2tp2, $GUI_CHECKED)
		GUICtrlSetState($fqdn_l2tp3, $GUI_CHECKED)
	Else
		GUICtrlSetState($fqdn_pptp1, $GUI_UNCHECKED)
		GUICtrlSetState($fqdn_pptp2, $GUI_UNCHECKED)
		GUICtrlSetState($fqdn_pptp3, $GUI_UNCHECKED)
		GUICtrlSetState($fqdn_l2tp1, $GUI_UNCHECKED)
		GUICtrlSetState($fqdn_l2tp2, $GUI_UNCHECKED)
		GUICtrlSetState($fqdn_l2tp3, $GUI_UNCHECKED)
	EndIf
EndFunc   ;==>select_fdqn

Func select_dhcp()
	If GUICtrlRead($select_dhcp) = $GUI_CHECKED Then
		GUICtrlSetState($ds_dhcp, $GUI_CHECKED)
		GUICtrlSetState($classa, $GUI_CHECKED)
		GUICtrlSetState($classb, $GUI_CHECKED)
		GUICtrlSetState($imb1, $GUI_CHECKED)
		GUICtrlSetState($imb2, $GUI_CHECKED)
		GUICtrlSetState($opt33, $GUI_CHECKED)
		GUICtrlSetState($opt121, $GUI_CHECKED)
		GUICtrlSetState($opt249, $GUI_CHECKED)
		If GUICtrlread($support_option6061) = $GUI_CHECKED Then
			GUICtrlSetState($opt60, $GUI_CHECKED)
			GUICtrlSetState($opt61, $GUI_CHECKED)
			GUICtrlSetState($opt60vlan, $GUI_CHECKED)
			GUICtrlSetState($opt61vlan, $GUI_CHECKED)
		EndIf
	Else
		GUICtrlSetState($ds_dhcp, $GUI_UNCHECKED)
		GUICtrlSetState($classa, $GUI_UNCHECKED)
		GUICtrlSetState($classb, $GUI_UNCHECKED)
		GUICtrlSetState($imb1, $GUI_UNCHECKED)
		GUICtrlSetState($imb2, $GUI_UNCHECKED)
		GUICtrlSetState($opt33, $GUI_UNCHECKED)
		GUICtrlSetState($opt121, $GUI_UNCHECKED)
		GUICtrlSetState($opt249, $GUI_UNCHECKED)
		GUICtrlSetState($opt60, $GUI_UNCHECKED)
		GUICtrlSetState($opt61, $GUI_UNCHECKED)
		GUICtrlSetState($opt60vlan, $GUI_UNCHECKED)
		GUICtrlSetState($opt61vlan, $GUI_UNCHECKED)
	EndIf
EndFunc   ;==>select_dhcp

Func select_other()
	If GUICtrlRead($select_other) = $GUI_CHECKED Then
		GUICtrlSetState($ds_pt, $GUI_CHECKED)
		GUICtrlSetState($dvsc, $GUI_CHECKED)
		GUICtrlSetState($dptc, $GUI_CHECKED)
		GUICtrlSetState($blservice, $GUI_CHECKED)
		GUICtrlSetState($blsite, $GUI_CHECKED)
		GUICtrlSetState($vlantag, $GUI_CHECKED)
		GUICtrlSetState($vlan100, $GUI_CHECKED)
		GUICtrlSetState($wlpb, $GUI_CHECKED)
		GUICtrlSetState($wigd, $GUI_CHECKED)
		GUICtrlSetState($ipv46pppoe, $GUI_CHECKED)
		GUICtrlSetState($wlanipv6, $GUI_CHECKED)
		GUICtrlSetState($nmap, $GUI_CHECKED)
	Else
		GUICtrlSetState($ds_pt, $GUI_UNCHECKED)
		GUICtrlSetState($dvsc, $GUI_UNCHECKED)
		GUICtrlSetState($dptc, $GUI_UNCHECKED)
		GUICtrlSetState($blservice, $GUI_UNCHECKED)
		GUICtrlSetState($blsite, $GUI_UNCHECKED)
		GUICtrlSetState($vlantag, $GUI_UNCHECKED)
		GUICtrlSetState($vlan100, $GUI_UNCHECKED)
		GUICtrlSetState($wlpb, $GUI_UNCHECKED)
		GUICtrlSetState($wigd, $GUI_UNCHECKED)
		GUICtrlSetState($ipv46pppoe, $GUI_UNCHECKED)
		GUICtrlSetState($wlanipv6, $GUI_UNCHECKED)
		GUICtrlSetState($nmap, $GUI_UNCHECKED)
	EndIf
EndFunc   ;==>select_other

Func select_pt()
	If GUICtrlRead($select_pt) = $GUI_CHECKED Then
		GUICtrlSetState($pt_01, $GUI_CHECKED)
		GUICtrlSetState($pt_02, $GUI_CHECKED)
	Else
		GUICtrlSetState($pt_01, $GUI_UNCHECKED)
		GUICtrlSetState($pt_02, $GUI_UNCHECKED)
	EndIf
EndFunc   ;==>select_ppp

Func rungui1($security_list)
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($static_box) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("Static Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== Static Mode Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
 				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
;~ 				Wireless_Setup("5G")
				LAN_Setup("RIPv2M")
				WAN_Setup("IGMP")
				PortForwarding()
				PortTrigger("PT")
				PortTriggerSetup("Enable")
				DynDNS("ON")
				StaticRoute()
				WAN_Static("default")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				 WAN_Setup("Static Mode") ;Static Mode /DHCP Mode/PPPoE Mode/PPTP Mode/L2TP Mode/DMZ Scale/Fixed Auto/Fixed DHCP
;~  add cdrrun("Static Mode") by Harry
				cdrrun("Static Mode",$security_list)

				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($dhcp_box) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("DHCP Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== DHCP Mode Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				LAN_Setup("RIPv2B")
				WAN_Setup("Open")
				PortForwarding()
				PortTrigger("PT")
				PortTriggerSetup("Enable")
				DynDNS("ON")
				StaticRoute()
				WAN_DHCP("default")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("DHCP Mode",$security_list)
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($pppoe_box) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("PPPoE Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== PPPoE Mode Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Setup("IGMP")
				PortForwarding()
				PortTrigger("PT")
				PortTriggerSetup("Enable")
				DynDNS("ON")
				StaticRoute()
				WAN_PPPoE("AlwaysOn") ;"AlwaysOn" / "default"
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("PPPoE Mode",$security_list)
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($pptp_box) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("PPTP Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== PPTP Mode Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Setup("IGMP")
				PortForwarding()
				PortTrigger("PT")
				PortTriggerSetup("Enable")
				DynDNS("ON")
				StaticRoute()
				WAN_PPTP("AlwaysOn")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("PPTP Mode",$security_list)
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($l2tp_box) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("L2TP Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== L2TP Mode Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Setup("IGMP")
				PortForwarding()
				PortTrigger("PT")
				PortTriggerSetup("Enable")
				DynDNS("ON")
				StaticRoute()
				WAN_L2TP("AlwaysOn")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("L2TP Mode",$security_list)
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($scale_box) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("DMZ/Scaling Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== DMZ/Scaling Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Setup("DMZ")
				Reservation()
				WAN_Static("user")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("DMZ Scale",$security_list)
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($v6sa_box) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv6 Static/Auto Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "====  IPv6 Static/Auto Mode Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("default")
				IPv6_Setup("IPv6 Fixed", "auto")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("Fixed Auto",$security_list)
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($v6sd_box) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv6 Static/DHCP Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== IPv6 Static/DHCP Mode Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("default")
				IPv6_Setup("IPv6 Fixed", "dhcp")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("Fixed DHCP",$security_list)
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($v6aa_box) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv6 Autoconfig/Auto Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== IPv6 Autoconfig/Auto Mode Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("default")
				IPv6_Setup("IPv6 AutoConfig", "auto")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("Autoconfig Auto",$security_list)
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($v6ad_box) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv6 Autoconfig/DHCP Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== IPv6 Autoconfig/DHCP Mode Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("default")
				IPv6_Setup("IPv6 AutoConfig", "dhcp")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("Autoconfig DHCP",$security_list)
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($v6da_box) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv6 DHCP/Auto Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== IPv6 DHCP/Auto Mode Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("default")
				IPv6_Setup("IPv6 DHCPv6", "auto")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("DHCPv6 Auto",$security_list)
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($v6dd_box) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv6 DHCP/DHCP Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== IPv6 DHCP/DHCP Mode Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("default")
				IPv6_Setup("IPv6 DHCPv6", "dhcp")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("DHCPv6 DHCP",$security_list)
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($v6pa_box) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv6 PPPoE/Auto Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== IPv6 PPPoE/Auto Mode Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("default")
				IPv6_Setup("IPv6 PPPoE", "auto")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("PPPoE Auto",$security_list)
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($v6pd_box) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv6 PPPoE/DHCP Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== IPv6 PPPoE/DHCP Mode Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("default")
				IPv6_Setup("IPv6 PPPoE", "dhcp")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("PPPoE DHCP",$security_list)
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($v66a_box) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv6 6to4/Auto Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== IPv6 6to4/Auto Mode Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(2)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("default")
				IPv6_Setup("IPv6 6to4", "auto")
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("6to4 Auto",$security_list)
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($v66d_box) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv6 6to4/DHCP Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== IPv6 6to4/DHCP Mode Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("default")
				IPv6_Setup("IPv6 6to4", "dhcp")
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("6to4 DHCP",$security_list)
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($v6ra_box) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv6 6rd/Auto Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== IPv6 6rd/Auto Mode Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_DHCP("default")
				IPv6_Setup("IPv6 6rd", "auto")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("6rd Auto",$security_list)
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($v6rd_box) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv6 6rd/DHCP Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== IPv6 6rd/DHCP Mode Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_DHCP("default")
				IPv6_Setup("IPv6 6rd", "dhcp")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("6rd DHCP",$security_list)
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
EndFunc   ;==>rungui1

Func rungui2()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($pppoe01), GUICtrlRead($pppoe02), GUICtrlRead($pppoe03), GUICtrlRead($pppoe04), GUICtrlRead($pppoe05)) <> 4 Then
			memoryleak_log(0, "==== Config PPPoE ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_PPPoE("default") ;"AlwaysOn" / "default"
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($pppoe01) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPPoE PAP Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== PPPoE PAP Test ====")
						cdrrun("PPPoE PAP")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($pppoe02) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPPoE CHAP Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== PPPoE CHAP Test ====")
						cdrrun("PPPoE CHAP")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($pppoe03) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPPoE MSCHAP Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== PPPoE MSCHAP Test ====")
						cdrrun("PPPoE MSCHAP")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($pppoe04) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPPoE MSCHAPv2 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== PPPoE MSCHAPv2 Test ====")
						cdrrun("PPPoE MSCHAPv2")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($pppoe05) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPPoE None Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== PPPoE None Test ====")
						cdrrun("PPPoE None")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($pptp01), GUICtrlRead($pptp02), GUICtrlRead($pptp03), GUICtrlRead($pptp04), GUICtrlRead($pptp05)) <> 4 Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config PPTP ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_PPTP("default")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($pptp01) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPTP PAP Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== PPTP PAP Test ====")
						cdrrun("PPTP PAP")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($pptp02) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPTP CHAP Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== PPTP CHAP Test ====")
						cdrrun("PPTP CHAP")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($pptp03) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPTP MSCHAP Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== PPTP MSCHAP Test ====")
						cdrrun("PPTP MSCHAP ")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($pptp04) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPTP MSCHAPv2 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== PPTP MSCHAPv2 Test ====")
						cdrrun("PPTP MSCHAPv2")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($pptp05) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPTP None Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== PPTP None Test ====")
						cdrrun("PPTP None")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($l2tp01), GUICtrlRead($l2tp02), GUICtrlRead($l2tp03), GUICtrlRead($l2tp04), GUICtrlRead($l2tp05)) <> 4 Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config L2TP ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_L2TP("default")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($l2tp01) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("L2TP PAP Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== L2TP PAP Test ====")
						cdrrun("L2TP PAP")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($l2tp02) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("L2TP CHAP Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== L2TP CHAP Test ====")
						cdrrun("L2TP CHAP")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($l2tp03) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("L2TP MSCHAP Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== L2TP MSCHAP Test ====")
						cdrrun("L2TP MSCHAP ")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($l2tp04) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("L2TP MSCHAPv2 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== L2TP MSCHAPv2 Test ====")
						cdrrun("L2TP MSCHAPv2")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($l2tp05) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("L2TP None Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== L2TP None Test ====")
						cdrrun("L2TP None")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($igmpv2), GUICtrlRead($igmpv3)) <> 4 Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config IGMP ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("default")
				WAN_Setup("IGMP")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($igmpv2) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("IGMPv2 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== IGMPv2 Test ====")
						cdrrun("IGMPv2")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($igmpv3) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("IGMPv3 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== IGMPv3 Test ====")
						cdrrun("IGMPv3")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf

	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($igmpv2bt), GUICtrlRead($igmpv3bt)) <> 4 Then
			ConsoleWrite("IGMP v2/v3 BT test")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config IGMP ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_PPPoE("default")
				WAN_Setup("IGMP")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($igmpv2bt) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("IGMPv2 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== IGMPv2 Test ====")
						cdrrun("IGMPv2BT")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($igmpv3bt) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("IGMPv3 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== IGMPv3 Test ====")
						cdrrun("IGMPv3BT")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf

	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($mac_su), GUICtrlRead($mac_spc)) <> 4 Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config Static MAC Clone ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($mac_su) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("MAC Clone Static/User" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== MAC Clone Static/User Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_Static("user")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("MAC Clone User1")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($mac_spc) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("MAC Clone Static/PC" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== MAC Clone Static/PC Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_Static("computer")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("MAC Clone PC1")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($mac_du), GUICtrlRead($mac_dpc)) <> 4 Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config DHCP MAC Clone ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($mac_du) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("MAC Clone DHCP/User" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== MAC Clone DHCP/User Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_DHCP("user")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("MAC Clone User2")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($mac_dpc) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("MAC Clone DHCP/PC" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== MAC Clone DHCP/PC Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_DHCP("computer")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("MAC Clone PC2")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf

	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($mac_poeu), GUICtrlRead($mac_poepc)) <> 4 Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config PPPoE MAC Clone ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($mac_poeu) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("MAC Clone PPPoE/User" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== MAC Clone PPPoE/User Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_PPPoE("user")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("MAC Clone User3")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($mac_poepc) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("MAC Clone PPPoE/PC" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== MAC Clone PPPoE/PC Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_PPPoE("computer")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("MAC Clone PC3")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($mac_ptpu), GUICtrlRead($mac_ptppc)) <> 4 Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config PPTP MAC Clone ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($mac_ptpu) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("MAC Clone PPTP/User" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== MAC Clone PPTP/User Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_PPTP("user")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("MAC Clone User4")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($mac_ptppc) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("MAC Clone PPTP/PC" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== MAC Clone PPTP/PC Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_PPTP("computer")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("MAC Clone PC4")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($mac_l2u), GUICtrlRead($mac_l2pc)) <> 4 Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config L2TP MAC Clone ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($mac_l2u) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("MAC Clone L2TP/User" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== MAC Clone L2TP/User Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_L2TP("user")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("MAC Clone User5")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($mac_l2pc) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("MAC Clone L2TP/PC" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== MAC Clone L2TP/PC Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_L2TP("computer")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("MAC Clone PC5")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($fqdn_pptp1), GUICtrlRead($fqdn_pptp2), GUICtrlRead($fqdn_pptp3)) <> 4 Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config PPTP FQDN ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($fqdn_pptp1) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPTP DHCP FQDN" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== PPTP DHCP FQDN Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_PPTP("fqdn")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("FQDN PPTP1")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($fqdn_pptp2) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPTP DHCP FQDN/Manual DNS" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== PPTP DHCP FQDN/Manual Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_PPTP("fqdndm")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("FQDN PPTP2")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($fqdn_pptp3) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPTP Static FQDN/Manual DNS" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== PPTP Static FQDN/Manual Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_PPTP("fqdnsm")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("FQDN PPTP3")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($fqdn_l2tp1), GUICtrlRead($fqdn_l2tp2), GUICtrlRead($fqdn_l2tp3)) <> 4 Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config L2TP FQDN ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($fqdn_l2tp1) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("L2TP DHCP FQDN" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== L2TP DHCP FQDN Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_L2TP("fqdn")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("FQDN L2TP1")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($fqdn_l2tp2) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("L2TP DHCP FQDN/Manual DNS" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== L2TP DHCP FQDN/Manual Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_L2TP("fqdndm")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("FQDN L2TP2")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($fqdn_l2tp3) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("L2TP Static FQDN/Manual DNS" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== L2TP Static FQDN/Manual Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_L2TP("fqdnsm")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("FQDN L2TP3")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($ds_dhcp), GUICtrlRead($classa), GUICtrlRead($classb)) <> 4 Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config DHCP Test ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				WAN_Static("default")
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ds_dhcp) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("Disable DHCP Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== Disable DHCP Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("Disable DHCP")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("Disable DHCP")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($classa) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("Class A Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== Class A Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("Class A")
						_GUICtrlIpAddress_Set($dutIPnow, "10.0.0.1")
						$Now_IP=_GUICtrlIpAddress_Get($dutIPnow)
						ConsoleWrite("$Now_IP = " & $Now_IP)
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("Class A")
						memoryleak_log(3)
					EndIf
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("submit")
						_GUICtrlIpAddress_Set($dutIPnow,"192.168.1.1")
						$Now_IP=_GUICtrlIpAddress_Get($dutIPnow)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($classb) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("Class B Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== Class B Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("Class B")
						_GUICtrlIpAddress_Set($dutIPnow, "172.16.1.1")
						$Now_IP=_GUICtrlIpAddress_Get($dutIPnow)
						ConsoleWrite("$Now_IP = " & $Now_IP)
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("Class B")
						memoryleak_log(3)
					EndIf
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("submit")
						memoryleak_log(2)
						_GUICtrlIpAddress_Set($dutIPnow, "192.168.1.1")
						$Now_IP=_GUICtrlIpAddress_Get($dutIPnow)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($imb1), GUICtrlRead($imb2)) <> 4 Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config IP MAC Binding ====")
				If GUICtrlRead($stop) = $GUI_UNCHECKED Then
					If GUICtrlRead($region_list) <> "PR" Then
						If GUICtrlRead($imb_radio1) = $GUI_CHECKED Then
							If GUICtrlRead($Telnet_debug) = $GUI_CHECKED Then
								telnetonoff("Enable")
							ElseIf GUICtrlRead($Telnet_cmd) = $GUI_CHECKED Then
								telnetonoff_cmd()
							EndIf
							telnetdut("PR")
							If GUICtrlRead($resetdf) = $GUI_UNCHECKED Then
								Reset_Default()
								Blank_State()
								memoryleak_log(1)
							EndIf
						EndIf
					EndIf
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
						memoryleak_log(1)
					EndIf
					WAN_Static("default")
					memoryleak_log(2)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If BitOR(GUICtrlRead($imb1), GUICtrlRead($imb2)) <> 4 Then
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If GUICtrlRead($imb_radio2) = $GUI_CHECKED Then
							If String($day_after_login) = 'Yes' Then $cookie = ""
							Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
							Language("pr")
							IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini", "Language1")
							If @error Then
								ConsoleWrite("Error!!"&@CRLF)
							Else
								ConsoleWrite("Pass!!"&@CRLF)
								Language1()
							EndIf
						EndIf
					EndIf
					If GUICtrlRead($imb1) = $GUI_CHECKED Then
						$begin = TimerInit()
						_logs("IP MAC Binding 1 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
						memoryleak_log(0, "==== IP MAC Binding 1 Test ====")
						If GUICtrlRead($confdut) = $GUI_CHECKED Then
							If String($day_after_login) = 'Yes' Then $cookie = ""
							Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
							IPMAC_Binding("Enable")
							Add_IPMAC()
							memoryleak_log(2)
						EndIf
						If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
							cdrrun("MAC Binding1")
							memoryleak_log(3)
						EndIf
						$dif = TimerDiff($begin)
						_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
					EndIf
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If GUICtrlRead($imb_radio2) = $GUI_CHECKED Then
							If String($day_after_login) = 'Yes' Then $cookie = ""
							Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
							Language("en")
							IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini", "Language1")
							If @error Then
							Else
								Language1()
							EndIf
						EndIf
					EndIf
					If GUICtrlRead($imb2) = $GUI_CHECKED Then
						$begin = TimerInit()
						_logs("IP MAC Binding 2 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
						memoryleak_log(0, "==== IP MAC Binding 2 Test ====")
						If GUICtrlRead($confdut) = $GUI_CHECKED Then
							If String($day_after_login) = 'Yes' Then $cookie = ""
							If GUICtrlRead($imb_radio1) = $GUI_CHECKED Then
								If GUICtrlRead($imb1) = $GUI_CHECKED Then
									Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
									IPMAC_Binding("Disable")
								Else
									Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
									Add_IPMAC()
									IPMAC_Binding("Disable")
								EndIf
								memoryleak_log(2)
							EndIf
						EndIf
						If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
							cdrrun("MAC Binding2")
							memoryleak_log(3)
						EndIf
						$dif = TimerDiff($begin)
						_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
					EndIf
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					If GUICtrlRead($imb_radio1) = $GUI_CHECKED and GUICtrlRead($imb_radio2) = $GUI_UNCHECKED Then
						If BitOR(GUICtrlRead($imb1), GUICtrlRead($imb2)) <> 5 Then
							If GUICtrlRead($Telnet_debug) = $GUI_CHECKED Then
								telnetonoff("Enable")
							ElseIf GUICtrlRead($Telnet_cmd) = $GUI_CHECKED Then
								telnetonoff_cmd()
							EndIf
							telnetdut("WW")
							Reset_Default()
							Blank_State()
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($opt33), GUICtrlRead($opt121), GUICtrlRead($opt249), GUICtrlRead($opt60), GUICtrlRead($opt61), GUICtrlRead($opt60vlan), GUICtrlRead($opt61vlan)) <> 4 Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config DHCP Option ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If BitOR(GUICtrlRead($opt33), GUICtrlRead($opt121), GUICtrlRead($opt249)) <> 4 Then
					If String($day_after_login) = 'Yes' Then $cookie = ""
					Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
					WAN_DHCP("default")
				EndIf
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($opt33) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("Option 33 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== Option 33 Test ====")
						cdrrun("DHCP Option33")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($opt121) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("Option 121 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== Option 121 Test ====")
						cdrrun("DHCP Option121")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($opt249) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("Option 249 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== Option 249 Test ====")
						cdrrun("DHCP Option249")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($opt60) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("Option 60 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_DHCP("option60")
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== Option 60 Test ====")
						cdrrun("DHCP Option60")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($opt61) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("Option 61 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_DHCP("option61")
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== Option 61 Test ====")
						cdrrun("DHCP Option61")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($opt60vlan) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("Option 60 VLAN 10 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_DHCP("option60")
						Vlan("tag")
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== Option 60 VLAN 10 Test ====")
						cdrrun("DHCP Option60vlan")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($opt61vlan) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("Option 61 VLAN 10 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_DHCP("option61")
						Vlan("tag")
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== Option 61 VLAN 10 Test ====")
						cdrrun("DHCP Option61vlan")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($ds_pt), GUICtrlRead($dptc)) <> 4 Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config Port Trigger ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("default")
				PortTrigger("PTC")
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ds_pt) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("Disable Port Trigger" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== Disable Port Trigger Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						PortTriggerSetup("Disable")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("Disable PTrigger")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($dptc) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("DMZ PTrigger CoExist Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== DMZ PTrigger CoExist Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						PortTriggerSetup("Enable")
						WAN_Setup("DMZ")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("DMZ PTrigger CoExist")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($dvsc) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("DMZ VServer CoExist Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== DMZ VServer CoExist Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("default")
				PortForwardingCoExist()
				WAN_Setup("DMZ")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("DMZ VService CoExist")
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($blservice), GUICtrlRead($blsite)) <> 4 Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config Security ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				WAN_Static("default")
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($blservice) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("Block Service Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== Block Service Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						Add_BService()
						Block_Service("Always")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("Block Service")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($blsite) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("Block Site Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== Block Site Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						Block_Site()
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("Block Site")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($wigd) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("WAN IP/GW DiffSubnet" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== WAN IP/GW DiffSubnet Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("diffsubnet")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("WAN IP_GW DiffSubnet")
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($ipv46pppoe) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv4/IPv6 PPPoE Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== IPv4/IPv6 PPPoE Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_PPPoE("default")
				IPv6_Setup("IPv6 PPPoE", "sameipv4")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("IPv4_v6 PPPoE")
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($wlanipv6) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("WLAN IPv6 HTTP/FTP Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== WLAN IPv6 HTTP/FTP Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("default")
				IPv6_Setup("IPv6 Fixed", "dhcp")
				wireless()
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("WLAN IPv6")
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($vlantag) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("VLAN Tag Default Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== VLAN Tag Default Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("default")
				Vlan("tag")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("VLAN Tag Default")
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf

	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($vlan100) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("VLAN 100 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== VLAN 100 Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("default")
				Add_Vlan()
				Vlan("vlan100")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("VLAN 100")
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($wlpb) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("WAN/LAN Bridge Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== WAN/LAN Bridge Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("default")
				Vlan("bridge")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("WAN LAN Bridge")
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($nmap) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("Firewall / Nmap Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
			memoryleak_log(0, "==== Firewall / Nmap Test ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Static("default")
				IPv6_Setup("IPv6 DHCPv6", "dhcp")
				If GUICtrlRead($support_rm) = $GUI_CHECKED Then
					RemoteManagement("ON")
				EndIf
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("Nmap")
				memoryleak_log(3)
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf
EndFunc   ;==>rungui2

Func run_other2()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($pt_01), GUICtrlRead($pT_02)) <> 4 Then
			memoryleak_log(0, "==== Config Pass-Through ====")
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($stop) = $GUI_UNCHECKED Then
					If GUICtrlRead($region_list) <> "PR" Then
						If GUICtrlRead($imb_radio1) = $GUI_CHECKED Then
							If GUICtrlRead($Telnet_debug) = $GUI_CHECKED Then
								telnetonoff("Enable")
							ElseIf GUICtrlRead($Telnet_cmd) = $GUI_CHECKED Then
								telnetonoff_cmd()
							EndIf
							telnetdut("PR")
							If GUICtrlRead($resetdf) = $GUI_UNCHECKED Then
								Reset_Default()
								Blank_State()
								memoryleak_log(1)
							EndIf
						EndIf
					EndIf
					If GUICtrlRead($resetdf) = $GUI_CHECKED Then
						Reset_Default()
						Blank_State()
						memoryleak_log(1)
					EndIf
					If String($day_after_login) = 'Yes' Then $cookie = ""
					Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
					WAN_DHCP("default")
					memoryleak_log(2)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($pt_01) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("Disable Pass-Through" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== Disable Pass-Through Test ====")
						cdrrun("Disable PT")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($pt_02) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("Pass-Through Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						WAN_Setup("pass-through")
						WAN_DHCP("default")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						memoryleak_log(0, "==== Pass-Through Test ====")
						cdrrun("Pass-Through")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf

		If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					If GUICtrlRead($imb_radio1) = $GUI_CHECKED and GUICtrlRead($imb_radio2) = $GUI_UNCHECKED Then
						If BitOR(GUICtrlRead($imb1), GUICtrlRead($imb2)) <> 5 Then
							If GUICtrlRead($Telnet_debug) = $GUI_CHECKED Then
								telnetonoff("Enable")
							ElseIf GUICtrlRead($Telnet_cmd) = $GUI_CHECKED Then
								telnetonoff_cmd()
							EndIf
							telnetdut("WW")
							Reset_Default()
							Blank_State()
							Call("getfw")
						EndIf
					EndIf
				EndIf
			EndIf


		EndIf
	EndIf

	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($ripv1chk), GUICtrlRead($ripv2bchk), GUICtrlRead($ripv2bsimplechk),GUICtrlRead($ripv2bmd5chk),GUICtrlRead($ripv2mchk),GUICtrlRead($ripv2msimplechk),GUICtrlRead($ripv2mmd5chk)) <> 4 Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config RIP ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				WAN_Static("default")
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv1chk) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("RIPv1 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== RIPv1 Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv1")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("RIPv1")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv2bchk) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("RIPv2B Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== RIPv2B Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv2B")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("RIPv2B")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv2bsimplechk) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("RIPv2B Simple Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== RIPv2B Simple Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv2B Simple")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("RIPv2B-Simple")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv2bmd5chk) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("RIPv2B MD5 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== RIPv2B MD5 Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv2B MD5")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("RIPv2B-MD5")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf

			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv2mchk) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("RIPv2M Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== RIPv2M Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv2M")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("RIPv2M")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv2msimplechk) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("RIPv2M Simple Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== RIPv2M Simple Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv2M Simple")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("RIPv2M-Simple")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv2mmd5chk) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("RIPv2M MD5 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== RIPv2M MD5 Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv2M MD5")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("RIPv2M-MD5")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf

	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($ripv1chk_dhcp), GUICtrlRead($ripv2bchk_dhcp), GUICtrlRead($ripv2bsimplechk_dhcp),GUICtrlRead($ripv2bmd5chk_dhcp),GUICtrlRead($ripv2mchk_dhcp),GUICtrlRead($ripv2msimplechk_dhcp),GUICtrlRead($ripv2mmd5chk_dhcp)) <> 4 Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config RIP ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_DHCP("default")
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv1chk_dhcp) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("DHCP / RIPv1 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== DHCP / RIPv1 Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv1")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("DHCP RIPv1")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv2bchk_dhcp) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("DHCP / RIPv2B Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== DHCP / RIPv2B Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv2B")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("DHCP RIPv2B")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv2bsimplechk_dhcp) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("DHCP / RIPv2B Simple Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== DHCP / RIPv2B Simple Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv2B Simple")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("DHCP RIPv2B-Simple")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv2bmd5chk_dhcp) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("DHCP / RIPv2B MD5 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== DHCP / RIPv2B MD5 Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv2B MD5")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("DHCP RIPv2B-MD5")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf

			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv2mchk_dhcp) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("DHCP / RIPv2M Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== DHCP / RIPv2M Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv2M")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("DHCP RIPv2M")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv2msimplechk_dhcp) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("DHCP / RIPv2M Simple Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== DHCP / RIPv2M Simple Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv2M Simple")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("DHCP RIPv2M-Simple")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv2mmd5chk_dhcp) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("DHCP / RIPv2M MD5 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== DHCP / RIPv2M MD5 Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv2M MD5")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("DHCP RIPv2M-MD5")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf

	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If BitOR(GUICtrlRead($ripv1chk_pppoe), GUICtrlRead($ripv2bchk_pppoe), GUICtrlRead($ripv2bsimplechk_pppoe),GUICtrlRead($ripv2bmd5chk_pppoe),GUICtrlRead($ripv2mchk_pppoe),GUICtrlRead($ripv2msimplechk_pppoe),GUICtrlRead($ripv2mmd5chk_pppoe)) <> 4 Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Config RIP ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_PPPoE("default")
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv1chk_pppoe) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPPoE / RIPv1 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== PPPoE / RIPv1 Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv1")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("PPPoE RIPv1")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv2bchk_pppoe) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPPoE / RIPv2B Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== PPPoE / RIPv2B Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv2B")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("PPPoE RIPv2B")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv2bsimplechk_pppoe) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPPoE / RIPv2B Simple Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== PPPoE / RIPv2B Simple Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv2B Simple")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("PPPoE RIPv2B-Simple")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv2bmd5chk_pppoe) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPPoE / RIPv2B MD5 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== PPPoE / RIPv2B MD5 Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv2B MD5")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("PPPoE RIPv2B-MD5")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf

			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv2mchk_pppoe) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPPoE / RIPv2M Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== PPPoE / RIPv2M Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv2M")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("PPPoE RIPv2M")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv2msimplechk_pppoe) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPPoE / RIPv2M Simple Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== PPPoE / RIPv2M Simple Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv2M Simple")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("PPPoE RIPv2M-Simple")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				If GUICtrlRead($ripv2mmd5chk_pppoe) = $GUI_CHECKED Then
					$begin = TimerInit()
					_logs("PPPoE / RIPv2M MD5 Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
					memoryleak_log(0, "==== PPPoE / RIPv2M MD5 Test ====")
					If GUICtrlRead($confdut) = $GUI_CHECKED Then
						If String($day_after_login) = 'Yes' Then $cookie = ""
						Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
						LAN_Setup("RIPv2M MD5")
						memoryleak_log(2)
					EndIf
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("PPPoE RIPv2M-MD5")
						memoryleak_log(3)
					EndIf
					$dif = TimerDiff($begin)
					_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
				EndIf
			EndIf
		EndIf
	EndIf
;~ 	===============================================
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($static_ripng) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv6 Static/Auto Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				IPv6_Setup("IPv6 Fixed", "auto")
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("Static RIPng")
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf

	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($autoconf_ripng) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv6 Autoconfig/Auto Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				IPv6_Setup("IPv6 AutoConfig", "auto")
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("AutoConfig RIPng")
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf

	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($dhcp_ripng) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv6 DHCP/Auto Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				IPv6_Setup("IPv6 DHCPv6", "auto")
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("DHCP RIPng")
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf

	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($pppoe_ripng) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv6 PPPoE/Auto Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				IPv6_Setup("IPv6 PPPoE", "auto")
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("PPPoE RIPng")
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf

	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($6to4_ripng) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv6 6to4/Auto Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				IPv6_Setup("IPv6 6to4", "auto")
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("6to4 RIPng")
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf

	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($6rd_ripng) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("IPv6 6rd/Auto Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				IPv6_Setup("IPv6 6rd", "auto")
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("6rd RIPng")
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf

	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($CTC_T64803) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("CTC_T64803 Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_Setup("DMZ")
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("CTC_T64803")
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf

	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($CTC_T38550) = $GUI_CHECKED Then
			$begin = TimerInit()
			_logs("CTC_T38550 Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				PortForwardingT38550()
			EndIf
			If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
				cdrrun("CTC_T38550")
			EndIf
			$dif = TimerDiff($begin)
			_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
		EndIf
	EndIf

EndFunc

Func rungui3()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		If GUICtrlRead($passthrough) = $GUI_CHECKED Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== IPv6 Auto Detect Pass-Through Test ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_DHCP("default")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				$begin = TimerInit()
				_logs("IPv6 Auto Detect Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdr_IPv6_autodetect("AutoDetect PassThrough")
					memoryleak_log(3)
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
			EndIf
		EndIf
		If GUICtrlRead($dhcp_detect) = $GUI_CHECKED Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== IPv6 Auto Detect DHCP Test ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_DHCP("default")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				$begin = TimerInit()
				_logs("IPv6 Auto Detect Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdr_IPv6_autodetect("AutoDetect DHCP")
					memoryleak_log(3)
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
			EndIf
		EndIf

		If GUICtrlRead($autoconfig) = $GUI_CHECKED Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== IPv6 Auto Detect AutoConfig Test ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_DHCP("default")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				$begin = TimerInit()
				_logs("IPv6 Auto Detect Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdr_IPv6_autodetect("AutoDetect AutoConfig")
					memoryleak_log(3)
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
			EndIf
		EndIf

		If GUICtrlRead($6to4_dectect) = $GUI_CHECKED Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== IPv6 Auto Detect 6to4 Test ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_DHCP("default")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				$begin = TimerInit()
				_logs("IPv6 Auto Detect Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdr_IPv6_autodetect("AutoDetect 6to4")
					memoryleak_log(3)
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
			EndIf
		EndIf

		If GUICtrlRead($6rd_dectect) = $GUI_CHECKED Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== IPv6 Auto Detect 6rd Test ====")
				If GUICtrlRead($resetdf) = $GUI_CHECKED Then
					Reset_Default()
					Blank_State()
					memoryleak_log(1)
				EndIf
				If String($day_after_login) = 'Yes' Then $cookie = ""
				Wireless_Setup(GUICtrlRead($lantype_list),$security_list)
				WAN_DHCP("default")
				memoryleak_log(2)
			EndIf
			If GUICtrlRead($stop) = $GUI_UNCHECKED Then
				$begin = TimerInit()
				_logs("IPv6 Auto Detect Test" & @TAB & _NowDate() & _NowTime() & @CRLF)
				If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
					cdr_IPv6_autodetect("AutoDetect 6rd")
					memoryleak_log(3)
				EndIf
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
			EndIf
		EndIf

		If GUICtrlRead($mem_leak_box) = $GUI_CHECKED Then
			If GUICtrlRead($confdut) = $GUI_CHECKED Then
				memoryleak_log(0, "==== Memory Leak Stress test ====")
				$begin = TimerInit()
;~ 				_logs("Static Mode Setup" & @TAB & _NowDate() & _NowTime() & @CRLF)
				Reset_Default()
				Blank_State()
				wireless()
				WAN_Static("default")
				memoryleak_log(1)
				While 1
					WirelessSettings("enable")
					memoryleak_log(2)
					If GUICtrlRead($cdrchk) = $GUI_CHECKED Then
						cdrrun("Memory Leak")
						memoryleak_log(3)
					EndIf
					WirelessSettings("disable_All")
					If GUICtrlRead($stop) = $GUI_CHECKED Then ExitLoop
					memoryleak_log(4)
				WEnd
				$dif = TimerDiff($begin)
				_logs("Total Time : " & _string2time(Ceiling($dif / 1000)) & @CRLF)
			EndIf
		EndIf

	EndIf
EndFunc

Func _string2time($str)
	$strd = Int($str / 60 / 60 / 24) ;秒 => 日
	$strh = Int($str / 60 / 60) - ($strd * 24) ;秒 => 時
	$strm = Int(($str / 60) - ($strd * 24 * 60) - ($strh * 60)) ; 秒 => 分減時
	$strs = $str - Int((($strh * 60) * 60) + ($strm * 60) + ($strd * 24 * 60 * 60)) ;秒 減時減分

	If $strd = 0 Then
		If $strh = 0 Then
			If $strm = 0 Then
				Return $strs & " Sec"
			Else
				Return $strm & " Min " & $strs & " Sec"
			EndIf
		Else
			Return $strh & " Hrs " & $strm & " Min " & $strs & " Sec"
		EndIf
	Else
		Return $strd & " days " & $strh & " Hrs " & $strm & " Min " & $strs & " Sec"
	EndIf

EndFunc   ;==>_string2time

Func runmain($fccc)
	Switch $fccc
		Case "Block Site"
			Block_Site()

		Case "Block Services"
			Add_BService()
			Block_Service("Always")
;~ 			BlockServices()

		Case "Access Control"
			AccessControl()

		Case "Reset Default"
			Reset_Default()

		Case "Blank State"
			Blank_State()

		Case "LAN Setup RIPv1"
			LAN_Setup("RIPv1")

		Case "LAN Setup RIPv2B"
			LAN_Setup("RIPv2B")

		Case "LAN Setup RIPv2M"
			LAN_Setup("RIPv2M")

		Case "LAN Setup"
			LAN_Setup("submit")

		Case "WAN Setup IGMP"
			WAN_Setup("IGMP")

		Case "WAN Setup DMZ"
			WAN_Setup("DMZ")

		Case "WAN Static"
			WAN_Static("default")

		Case "WAN Static MAC"
			WAN_Static("user")

		Case "WAN DHCP"
			WAN_DHCP("default")

		Case "WAN PPPoE"
			WAN_PPPoE("default")

		Case "WAN PPTP"
			WAN_PPTP("default")

		Case "WAN L2TP"
			WAN_L2TP("default")

		Case "Port Forwarding"
			PortForwarding()

		Case "Port Trigger"
			PortTrigger("PT")

		Case "Port Trigger CoExist"
			PortTrigger("PT")

		Case "Port Trigger Disable"
			PortTriggerSetup("Disable")

		Case "Port Trigger Time"
			PortTriggerSetup("Enable")

		Case "Address Reservation"
			Reservation()

		Case "DynDNS"
			DynDNS("ON")

		Case "Static Route"
			StaticRoute()

		Case "IPv6Fixed Auto"
			IPv6_Setup("IPv6 Fixed", "auto")

		Case "IPv6Fixed DHCP"
			IPv6_Setup("IPv6 Fixed", "dhcp")

		Case "IPv6Autoconfig Auto"
			IPv6_Setup("IPv6 AutoConfig", "auto")

		Case "IPv6Autoconfig DHCP"
			IPv6_Setup("IPv6 AutoConfig", "dhcp")

		Case "IPv6DHCP Auto"
			IPv6_Setup("IPv6 DHCPv6", "auto")

		Case "IPv6DHCP DHCP"
			IPv6_Setup("IPv6 DHCPv6", "dhcp")

		Case "IPv6PPPoE Auto"
			IPv6_Setup("IPv6 PPPoE", "auto")

		Case "IPv6PPPoE DHCP"
			IPv6_Setup("IPv6 PPPoE", "dhcp")

		Case "IPv66to4 Auto"
			IPv6_Setup("IPv6 6to4", "auto")

		Case "IPv66to4 DHCP"
			IPv6_Setup("IPv6 6to4", "dhcp")

		Case "IPv66rd Auto"
			IPv6_Setup("IPv6 6rd", "auto")

		Case "IPv66rd DHCP"
			IPv6_Setup("IPv6 6rd", "dhcp")

		Case "VLAN"
			Vlan("tag")

		Case "VLAN vlan100"
			Vlan("vlan100")

		Case "VLAN bridge"
			Vlan("bridge")

		Case "Add VLAN"
			Add_Vlan()
			Vlan("vlan100")

		Case "Region WW"
			telnetdut("WW")

		Case "Reboot"
			dut_reboot()

		Case "Wireless"
			wireless()

		Case "Wireless Enable"
			WirelessSettings("enable")

		Case "Wireless Disable"
			WirelessSettings("disable")

		Case "Disable PMF"
			WirelessSettings("disable_PMF")

		Case "Disable MU-MIMO"
			WirelessSettings("disable_MU-MIMO")

		Case "Disable Beamforming"
			WirelessSettings("disable_Beamforming")

		Case "Port Forwarding CoExist"
			PortForwardingCoExist()

	EndSwitch

EndFunc   ;==>runmain

;~	Edit Sub function
Func delini($title1, $i, $data)
	ConsoleWrite($data & @CR)
	If FileReadLine("SupportDUT.ini", 2) = ('') Then
		MsgBox(0, "Error", "Error, not found SupportDUT.ini files!!" & @CRLF & @CRLF & "The first used tool please configure and save.")
	Else
		IniWrite("SupportDUT.ini", $title1, "List", $data)
;~ 		Return $a
	EndIf

EndFunc   ;==>delini

Func func_menu()
	$func_menu = ""
	Local $aArray = IniReadSectionNames("NETGEAR-" & GUICtrlRead($editmodelname) & ".ini")
	If Not @error Then
		For $i = 1 To $aArray[0]
			If $aArray[$i] = "DUT IP" Or $aArray[$i] = "Account Password" Then
			Else
				$func_menu = $func_menu & "|" & $aArray[$i]
			EndIf
		Next
	EndIf
	GUICtrlSetData($menulist, ""); default
	GUICtrlSetData($menulist, $func_menu); default
EndFunc   ;==>func_menu

Func loaddef()
	$model = GUICtrlRead($editmodelname)
	If FileReadLine("Netgear-" & $model & ".ini", 2) = ('') Then
		MsgBox(0, "Error", "Error, not found configure files!!" & @CRLF & @CRLF & "Please Add a new file.")
	Else
		GUICtrlSetData($defip, loadiniedit("DUT IP", 1))
		GUICtrlSetData($editacc, loaditemedit("Account Password", "Name"))
		GUICtrlSetData($editpw, loaditemedit("Account Password", "Password"))
		ConsoleWrite("AUTH A = " & $edithttpauth &@CRLF)
		If $edithttpauth = "OAuth1" Then
			GUICtrlSetData($editauth, loaditemedit("Account Password", "oauth"))
		Else
			GUICtrlSetData($editauth, loaditemedit("Account Password", "auth"))
		EndIf

		If loaditemedit("Account Password", "answer1") <> "" Then
			If $edithttpauth = "OAuth1" Then
				$k1 = BinaryToString(base64(loaditemedit("Account Password", "answer1"), False))
;~ 				$k1 = loaditemedit("Account Password", "answer1")
				ConsoleWrite("K1 = " & $k1 & @CRLF)
				GUICtrlSetData($Ans1, BinaryToString(base64(StringTrimRight(StringTrimLeft($k1,1),1), False)))
			Else
				If GUICtrlRead($new_pw) = $GUI_CHECKED Then
					GUICtrlSetData($Ans1, _answer_decode(loaditemedit("Account Password", "answer1")))
				Else
					GUICtrlSetData($Ans1, loaditemedit("Account Password", "answer1"))
				EndIf
			EndIf
		Else
			load_blank_state()
		EndIf
		If loaditemedit("Account Password", "answer2") <> "" Then
			If $edithttpauth = "OAuth1" Then
				$k1 = BinaryToString(base64(loaditemedit("Account Password", "answer2"), False))
				GUICtrlSetData($Ans2, BinaryToString(base64(StringTrimRight(StringTrimLeft($k1,1),1), False)))
			Else
				If GUICtrlRead($new_pw) = $GUI_CHECKED Then
					GUICtrlSetData($Ans2, _answer_decode(loaditemedit("Account Password", "answer2")))
				Else
					GUICtrlSetData($Ans2, loaditemedit("Account Password", "answer2"))
				EndIf
			EndIf
		Else
			load_blank_state()
		EndIf
		$support = loadiniedit("Support", 1)
		If $support = 1 Then
			GUICtrlSetState($editsp1, $GUI_CHECKED)
		Else
			GUICtrlSetState($editsp1, $GUI_UNCHECKED)
		EndIf

		$support = loadiniedit("Support", 2)
		If $support = 1 Then
			GUICtrlSetState($editsp2, $GUI_CHECKED)
		Else
			GUICtrlSetState($editsp2, $GUI_UNCHECKED)
		EndIf

		$support = loadiniedit("Support", 3)
		If $support = 1 Then
			GUICtrlSetState($editsp3, $GUI_CHECKED)
		Else
			GUICtrlSetState($editsp3, $GUI_UNCHECKED)
		EndIf
		GUICtrlSetState($delmodel, $GUI_ENABLE)
		GUICtrlSetState($defip, $GUI_ENABLE)
		GUICtrlSetState($editsp1, $GUI_ENABLE)
		GUICtrlSetState($editsp2, $GUI_ENABLE)
		GUICtrlSetState($editsp3, $GUI_ENABLE)
		GUICtrlSetState($editacc, $GUI_ENABLE)
		GUICtrlSetState($editpw, $GUI_ENABLE)
		GUICtrlSetState($save, $GUI_ENABLE)
		GUICtrlSetState($menulist, $GUI_ENABLE)
		GUICtrlSetState($Ans1, $GUI_ENABLE)
		GUICtrlSetState($Ans2, $GUI_ENABLE)
	EndIf
EndFunc   ;==>loaddef

Func loadssid()
	$model = GUICtrlRead($editmodelname)
	If FileReadLine("Netgear-" & $model & ".ini", 2) = ('') Then
		MsgBox(0, "Error", "Error, not found configure files!!" & @CRLF & @CRLF & "Please Add a new file.")
	Else
		$temp_ssid = loadiniedit("Wireless Setup", 4)
;~ 		ConsoleWrite("temp_ssid = " & $temp_ssid &@CRLF)
		$temp_ssid = _StringBetween($temp_ssid, "&wl_ssid=", "&")
		ConsoleWrite("SSID=" & $temp_ssid[0] &@CRLF)
		$get_ssid = $temp_ssid[0]

		GUICtrlSetData($ssid, $get_ssid)
	EndIf
	GUICtrlSetState($ssid, $GUI_ENABLE)
EndFunc   ;==>loadssid

Func save_ssid()
	$model = GUICtrlRead($editmodelname)
	If FileReadLine("Netgear-" & $model & ".ini", 2) = ('') Then
		MsgBox(0, "Error", "Error, not found configure files!!" & @CRLF & @CRLF & "Please Add a new file.")
	Else
		$temp_ssid = loadiniedit("Wireless Setup", 4)
;~ 		ConsoleWrite("temp_ssid = " & $temp_ssid &@CRLF)
		$temp = _StringBetween($temp_ssid, "&wl_ssid=", "&")
		ConsoleWrite("Old_SSID = " & $temp[0] &@CRLF)
		$oldssid = $temp[0]
		$newssid = GUICtrlRead($ssid)
		If $newssid <> $oldssid Then
			$update_ssid = StringReplace($temp_ssid, $oldssid, $newssid)
			IniWrite("Netgear-" & $model & ".ini", "Wireless Setup", "submit", $update_ssid)
		EndIf
		;BlankState SSID
		$blanksteps=loadiniedit("Blank State_cycle", 1)
		For $i=1 to $blanksteps
			$title_temp = IniReadSection("Netgear-" & $model & ".ini", "Blank State"& $i)
			$loop_cycle = string($title_temp[0][0])
			For $j = 3 to $loop_cycle step 2
				$string_temp = string($title_temp[$j][1])
				$string_temp1 = string($title_temp[$j][0])
;~ 				ConsoleWrite("string = "& $string_temp1 &@CRLF)
				If $newssid <> $oldssid Then
					$new_string = StringReplace($string_temp, $oldssid, $newssid)
					If $new_string <> $string_temp Then
						ConsoleWrite("New string = "& $new_string &@CRLF)
						IniWrite("Netgear-" & $model & ".ini", "Blank State"& $i, $string_temp1, $new_string)
					EndIf
				EndIf
			Next
		Next
		_logs("Save New SSID = "& GUICtrlRead($ssid) & @CRLF)
	EndIf
EndFunc   ;==>save_ssid()

Func save()
	$editmodel = GUICtrlRead($editmodelname)
	If $editmodel = "" Then
	Else
		$ip_temp = loadiniedit("DUT IP", 1)
		$account_temp = loadiniedit("Account Password", 1)
		$password_temp = loadiniedit("Account Password", 2)
;~ 		$auth_temp = loadiniedit("Account Password", 3)
		If $edithttpauth = "OAuth1" Then
			$auth_temp = editloaditem("Account Password", "oauth")
		Else
			$auth_temp = editloaditem("Account Password", "auth")
		EndIf

		If $ip_temp <> GUICtrlRead($defip) Then
			IniWrite("Netgear-" & $editmodel & ".ini", "DUT IP", "Default_IP", GUICtrlRead($defip))
		EndIf
		If $account_temp <> GUICtrlRead($editacc) Then
			IniWrite("Netgear-" & $editmodel & ".ini", "Account Password", "Name", GUICtrlRead($editacc))
		EndIf
		If $password_temp <> GUICtrlRead($editpw) or $checkpw <> GUICtrlRead($new_pw) Then
			IniWrite("Netgear-" & $editmodel & ".ini", "Account Password", "password", GUICtrlRead($editpw))
			save_blank_state($password_temp)
		EndIf
		If $auth_temp <> GUICtrlRead($editauth) Then
			If $edithttpauth = "OAuth1" Then
				IniWrite("Netgear-" & $editmodel & ".ini", "Account Password", "oauth", GUICtrlRead($editauth))
				IniWrite("Netgear-" & $editmodel & ".ini", "login", "submit", GUICtrlRead($editauth))
;~ 				$pw_temp = StringSplit(GUICtrlRead($editauth),"&")
;~ 				for $i=1 to UBound($pw_temp)-1
;~ 					ConsoleWrite(" pw_temp" & $i & " = " & $pw_temp[$i] & @CRLF)
;~ 				Next
;~ 				$blpw_temp = StringReplace($pw_temp[2], "p=", "")
;~ 				ConsoleWrite(" pw_temp => " & $blpw_temp & @CRLF)
;~ 				$bl_temp = editloaditem("Blank State3", "submit0")
;~ 				for $i=1 to UBound($bl_temp)-1
;~ 					ConsoleWrite(" bl_temp" & $i & " = " & $bl_temp[$i] & @CRLF)
;~ 				Next

			Else
				IniWrite("Netgear-" & $editmodel & ".ini", "Account Password", "auth", GUICtrlRead($editauth))
			Endif
		EndIf
		If GUICtrlRead($Ans1) = "" Then
			ConsoleWrite( "Ans1 cannot be empty"&@CRLF)
		Else
			; 判斷 answer Oauth or base64
			If $edithttpauth = "OAuth1" Then
				$ans_tmp1 = base64(Chr(Random(48,57,1))& base64(GUICtrlRead($Ans1))&Chr(Random(48,57,1)))
				IniWrite("Netgear-" & $editmodel & ".ini", "Account Password", "answer1", $ans_tmp1)
			Else
				If GUICtrlRead($new_pw) = $GUI_CHECKED Then
					$k1 = loaditemedit("Account Password", "answer1")
					If $k1 <> 0 Then
						$k1 = _answer_decode(loaditemedit("Account Password", "answer1"))
					EndIf
				Else
					$k1 = loaditemedit("Account Password", "answer1")
				EndIf
				ConsoleWrite(" $k1 = " & $k1 & " Ans1 : " & GUICtrlRead($Ans1)& @CRLF)
				If  $k1 <> GUICtrlRead($Ans1) or $k1 = 0 Then
					If GUICtrlRead($new_pw) = $GUI_CHECKED Then
						$ans_tmp1 = _answer_encode(GUICtrlRead($Ans1))
						ConsoleWrite( "$ans_tmp1 ===> " & $ans_tmp1 &@CRLF)
						IniWrite("Netgear-" & $editmodel & ".ini", "Account Password", "answer1", $ans_tmp1)
					Else
						$ans_tmp1 = GUICtrlRead($Ans1)
						ConsoleWrite( "$ans_tmp1 ===> " & $ans_tmp1 &@CRLF)
						IniWrite("Netgear-" & $editmodel & ".ini", "Account Password", "answer1", $ans_tmp1)
					EndIf
				EndIf
			EndIf
		EndIf
		If GUICtrlRead($Ans2) = "" Then
			ConsoleWrite( "Ans2 cannot be empty"&@CRLF)
		Else
			If $edithttpauth = "OAuth1" Then
				$ans_tmp1 = base64(Chr(Random(48,57,1))& base64(GUICtrlRead($Ans2))&Chr(Random(48,57,1)))
				IniWrite("Netgear-" & $editmodel & ".ini", "Account Password", "answer2", $ans_tmp1)
			Else
				If GUICtrlRead($new_pw) = $GUI_CHECKED Then
					$k2 = loaditemedit("Account Password", "answer2")
					If $k2 <> 0 Then
						$k2 = _answer_decode(loaditemedit("Account Password", "answer2"))
					EndIf
				Else
					$k2 = loaditemedit("Account Password", "answer2")
				EndIf
				ConsoleWrite(" $k2 = " & $k2 & " Ans2 : " & GUICtrlRead($Ans2)& @CRLF)
				If  $k2 <> GUICtrlRead($Ans2) or $k2 = 0 Then
					If GUICtrlRead($new_pw) = $GUI_CHECKED Then
						$ans_tmp2 = _answer_encode(GUICtrlRead($Ans2))
						ConsoleWrite( "$ans_tmp2===> " & $ans_tmp2 &@CRLF)
						IniWrite("Netgear-" & $editmodel & ".ini", "Account Password", "answer2", $ans_tmp2)
					Else
						$ans_tmp2 = GUICtrlRead($Ans2)
						ConsoleWrite( "$ans_tmp2 ===> " & $ans_tmp2 &@CRLF)
						IniWrite("Netgear-" & $editmodel & ".ini", "Account Password", "answer2", $ans_tmp2)
					EndIf
				EndIf
			EndIf
		EndIf
		save_ans_blankstate()

		If GUICtrlRead($editsp1) = $GUI_CHECKED Then
			IniWrite("Netgear-" & $editmodel & ".ini", "Support", "Router", "1")
		Else
			IniWrite("Netgear-" & $editmodel & ".ini", "Support", "Router", "0")
		EndIf
		If GUICtrlRead($editsp2) = $GUI_CHECKED Then
			IniWrite("Netgear-" & $editmodel & ".ini", "Support", "VDSL", "1")
		Else
			IniWrite("Netgear-" & $editmodel & ".ini", "Support", "VDSL", "0")
		EndIf
		If GUICtrlRead($editsp3) = $GUI_CHECKED Then
			IniWrite("Netgear-" & $editmodel & ".ini", "Support", "ADSL", "1")
		Else
			IniWrite("Netgear-" & $editmodel & ".ini", "Support", "ADSL", "0")
		EndIf

		GUICtrlSetData($save_r, "Save OK!!")
	EndIf
	ConsoleWrite("Ans1 : " & loaditemedit("Account Password", "answer1") & " / Ans2 : " & loaditemedit("Account Password", "answer2") &@CRLF)
	save_ssid()
EndFunc   ;==>save

Func loaddata()
	$menu = GUICtrlRead($menulist)
	If FileReadLine("Netgear-" & GUICtrlRead($editmodelname) & ".ini", 2) = ('') Then
		MsgBox(0, "Error", "Error, not found configure files!!" & @CRLF & @CRLF & "The first used tool please configure and save.")
	Else
		$vartitle = IniReadSection("Netgear-" & GUICtrlRead($editmodelname) & ".ini", $menu)
		If @error Then
			ConsoleWrite("No Data" &@CRLF)
		Else
			; Display Next & Previous Button
			If $vartitle[0][0] > 15 Then
				GUICtrlSetState($next_button , $GUI_SHOW)
				GUICtrlSetState($Prev_button , $GUI_SHOW)
				ConsoleWrite("$vartitle[0][0] = " & $vartitle[0][0] & " --- " &$load_temp&@CRLF)
				If $load_temp < 15 Then
					GUICtrlSetState($next_button , $GUI_ENABLE)
					GUICtrlSetState($Prev_button , $GUI_DISABLE)
				ElseIf $load_temp+15 >= $vartitle[0][0] Then
					GUICtrlSetState($Prev_button , $GUI_ENABLE)
					GUICtrlSetState($next_button , $GUI_DISABLE)
				Else
					GUICtrlSetState($Prev_button , $GUI_ENABLE)
					GUICtrlSetState($next_button , $GUI_ENABLE)
;~ 					$temp_rule = $vartitle[0][0]
				EndIf
			Else
				GUICtrlSetState($Prev_button , $GUI_DISABLE)
				GUICtrlSetState($next_button , $GUI_DISABLE)
				GUICtrlSetState($next_button , $GUI_HIDE)
				GUICtrlSetState($Prev_button , $GUI_HIDE)
			EndIf

			cleardata()
			$dataa1 = GUICtrlCreateLabel("", 20, 140, 90, 20, 2)
			$datab1 = GUICtrlCreateInput("", 120, 138, 660, 20)
			If $vartitle[0][0] > $load_temp Then
				GUICtrlSetData($dataa1, String($vartitle[$load_temp+1][0]))
				GUICtrlSetData($datab1, String($vartitle[$load_temp+1][1]))
			EndIf
			If $vartitle[0][0] > $load_temp+1 Then
				$dataa2 = GUICtrlCreateLabel("", 20, 170, 90, 20, 2)
				$datab2 = GUICtrlCreateInput("", 120, 168, 660, 20)
				GUICtrlSetData($dataa2, String($vartitle[$load_temp+2][0]))
				GUICtrlSetData($datab2, String($vartitle[$load_temp+2][1]))
			EndIf
			If $vartitle[0][0] > $load_temp+2 Then
				$dataa3 = GUICtrlCreateLabel("", 20, 200, 90, 20, 2)
				$datab3 = GUICtrlCreateInput("", 120, 198, 660, 20)
				GUICtrlSetData($dataa3, String($vartitle[$load_temp+3][0]))
				GUICtrlSetData($datab3, String($vartitle[$load_temp+3][1]))
			EndIf
			If $vartitle[0][0] > $load_temp+3 Then
				$dataa4 = GUICtrlCreateLabel("", 20, 230, 90, 20, 2)
				$datab4 = GUICtrlCreateInput("", 120, 228, 660, 20)
				GUICtrlSetData($dataa4, String($vartitle[$load_temp+4][0]))
				GUICtrlSetData($datab4, String($vartitle[$load_temp+4][1]))
			EndIf
			If $vartitle[0][0] > $load_temp+4 Then
				$dataa5 = GUICtrlCreateLabel("", 20, 260, 90, 20, 2)
				$datab5 = GUICtrlCreateInput("", 120, 258, 660, 20)
				GUICtrlSetData($dataa5, String($vartitle[$load_temp+5][0]))
				GUICtrlSetData($datab5, String($vartitle[$load_temp+5][1]))
			EndIf
			If $vartitle[0][0] > $load_temp+5 Then
				$dataa6 = GUICtrlCreateLabel("", 20, 290, 90, 20, 2)
				$datab6 = GUICtrlCreateInput("", 120, 288, 660, 20)
				GUICtrlSetData($dataa6, String($vartitle[$load_temp+6][0]))
				GUICtrlSetData($datab6, String($vartitle[$load_temp+6][1]))
			EndIf
			If $vartitle[0][0] > $load_temp+6 Then
				$dataa7 = GUICtrlCreateLabel("", 20, 320, 90, 20, 2)
				$datab7 = GUICtrlCreateInput("", 120, 318, 660, 20)
				GUICtrlSetData($dataa7, String($vartitle[$load_temp+7][0]))
				GUICtrlSetData($datab7, String($vartitle[$load_temp+7][1]))
			EndIf
			If $vartitle[0][0] > $load_temp+7 Then
				$dataa8 = GUICtrlCreateLabel("", 20, 350, 90, 20, 2)
				$datab8 = GUICtrlCreateInput("", 120, 348, 660, 20)
				GUICtrlSetData($dataa8, String($vartitle[$load_temp+8][0]))
				GUICtrlSetData($datab8, String($vartitle[$load_temp+8][1]))
			EndIf
			If $vartitle[0][0] > $load_temp+8 Then
				$dataa9 = GUICtrlCreateLabel("", 20, 380, 90, 20, 2)
				$datab9 = GUICtrlCreateInput("", 120, 378, 660, 20)
				GUICtrlSetData($dataa9, String($vartitle[$load_temp+9][0]))
				GUICtrlSetData($datab9, String($vartitle[$load_temp+9][1]))
			EndIf
			If $vartitle[0][0] > $load_temp+9 Then
				$dataa10 = GUICtrlCreateLabel("", 20, 410, 90, 20, 2)
				$datab10 = GUICtrlCreateInput("", 120, 408, 660, 20)
				GUICtrlSetData($dataa10, String($vartitle[$load_temp+10][0]))
				GUICtrlSetData($datab10, String($vartitle[$load_temp+10][1]))
			EndIf
			If $vartitle[0][0] > $load_temp+10 Then
				$dataa11 = GUICtrlCreateLabel("", 20, 440, 90, 20, 2)
				$datab11 = GUICtrlCreateInput("", 120, 438, 660, 20)
				GUICtrlSetData($dataa11, String($vartitle[$load_temp+11][0]))
				GUICtrlSetData($datab11, String($vartitle[$load_temp+11][1]))
			EndIf
			If $vartitle[0][0] > $load_temp+11 Then
				$dataa12 = GUICtrlCreateLabel("", 20, 470, 90, 20, 2)
				$datab12 = GUICtrlCreateInput("", 120, 468, 660, 20)
				GUICtrlSetData($dataa12, String($vartitle[$load_temp+12][0]))
				GUICtrlSetData($datab12, String($vartitle[$load_temp+12][1]))
			EndIf
			If $vartitle[0][0] > $load_temp+12 Then
				$dataa13 = GUICtrlCreateLabel("", 20, 500, 90, 20, 2)
				$datab13 = GUICtrlCreateInput("", 120, 498, 660, 20)
				GUICtrlSetData($dataa13, String($vartitle[$load_temp+13][0]))
				GUICtrlSetData($datab13, String($vartitle[$load_temp+13][1]))
			EndIf
			If $vartitle[0][0] > $load_temp+13 Then
				$dataa14 = GUICtrlCreateLabel("", 20, 530, 90, 20, 2)
				$datab14 = GUICtrlCreateInput("", 120, 528, 660, 20)
				GUICtrlSetData($dataa14, String($vartitle[$load_temp+14][0]))
				GUICtrlSetData($datab14, String($vartitle[$load_temp+14][1]))
			EndIf
			If $vartitle[0][0] > $load_temp+14 Then
				$dataa15 = GUICtrlCreateLabel("", 20, 560, 90, 20, 2)
				$datab15 = GUICtrlCreateInput("", 120, 558, 660, 20)
				GUICtrlSetData($dataa15, String($vartitle[$load_temp+15][0]))
				GUICtrlSetData($datab15, String($vartitle[$load_temp+15][1]))
			EndIf
			If GUICtrlRead($menulist) <> "" Then
				GUICtrlSetState($savedata, $GUI_ENABLE)
			EndIf
		EndIf
	EndIf

EndFunc   ;==>loaddata_new

Func cleardata()
		If $dataa1 <> "" Then
		GUICtrlDelete($dataa1)
		GUICtrlDelete($datab1)
	EndIf
	If $dataa2 <> "" Then
		GUICtrlDelete($dataa2)
		GUICtrlDelete($datab2)
	EndIf
	If $dataa3 <> "" Then
		GUICtrlDelete($dataa3)
		GUICtrlDelete($datab3)
	EndIf
	If $dataa4 <> "" Then
		GUICtrlDelete($dataa4)
		GUICtrlDelete($datab4)
	EndIf
	If $dataa5 <> "" Then
		GUICtrlDelete($dataa5)
		GUICtrlDelete($datab5)
	EndIf
	If $dataa6 <> "" Then
		GUICtrlDelete($dataa6)
		GUICtrlDelete($datab6)
	EndIf
	If $dataa7 <> "" Then
		GUICtrlDelete($dataa7)
		GUICtrlDelete($datab7)
	EndIf
	If $dataa8 <> "" Then
		GUICtrlDelete($dataa8)
		GUICtrlDelete($datab8)
	EndIf
	If $dataa9 <> "" Then
		GUICtrlDelete($dataa9)
		GUICtrlDelete($datab9)
	EndIf
	If $dataa10 <> "" Then
		GUICtrlDelete($dataa10)
		GUICtrlDelete($datab10)
	EndIf
	If $dataa11 <> "" Then
		GUICtrlDelete($dataa11)
		GUICtrlDelete($datab11)
	EndIf
	If $dataa12 <> "" Then
		GUICtrlDelete($dataa12)
		GUICtrlDelete($datab12)
	EndIf
	If $dataa13 <> "" Then
		GUICtrlDelete($dataa13)
		GUICtrlDelete($datab13)
	EndIf
	If $dataa14 <> "" Then
		GUICtrlDelete($dataa14)
		GUICtrlDelete($datab14)
	EndIf
	If $dataa15 <> "" Then
		GUICtrlDelete($dataa15)
		GUICtrlDelete($datab15)
	EndIf

	GUICtrlSetData($save_r, "")
	GUICtrlSetData($save_result, "")

EndFunc   ;==>cleardata

Func cleardef()
	GUICtrlSetData($defip, "")
	GUICtrlSetData($editsp1, "")
	GUICtrlSetData($editsp2, "")
	GUICtrlSetData($editsp3, "")
	GUICtrlSetData($editacc, "")
	GUICtrlSetData($editpw, "")
	GUICtrlSetData($editauth, "")
	GUICtrlSetData($ssid, "")
	GUICtrlSetData($Ans1, "")
	GUICtrlSetData($Ans2, "")
EndFunc   ;==>cleardef

Func savedata()
	GUICtrlSetData($save_result, "")
	Sleep(100)
	$model = GUICtrlRead($editmodelname)
	If $model = "" Then
	ElseIf GUICtrlRead($menulist) = "" Then
	Else
		If GUICtrlRead($dataa1) <> "" Then
			IniWrite("Netgear-" & $model & ".ini", GUICtrlRead($menulist), GUICtrlRead($dataa1), GUICtrlRead($datab1))
		EndIf
		If GUICtrlRead($dataa2) <> "" Then
			IniWrite("Netgear-" & $model & ".ini", GUICtrlRead($menulist), GUICtrlRead($dataa2), GUICtrlRead($datab2))
		EndIf
		If GUICtrlRead($dataa3) <> "" Then
			IniWrite("Netgear-" & $model & ".ini", GUICtrlRead($menulist), GUICtrlRead($dataa3), GUICtrlRead($datab3))
		EndIf
		If GUICtrlRead($dataa4) <> "" Then
			IniWrite("Netgear-" & $model & ".ini", GUICtrlRead($menulist), GUICtrlRead($dataa4), GUICtrlRead($datab4))
		EndIf
		If GUICtrlRead($dataa5) <> "" Then
			IniWrite("Netgear-" & $model & ".ini", GUICtrlRead($menulist), GUICtrlRead($dataa5), GUICtrlRead($datab5))
		EndIf
		If GUICtrlRead($dataa6) <> "" Then
			IniWrite("Netgear-" & $model & ".ini", GUICtrlRead($menulist), GUICtrlRead($dataa6), GUICtrlRead($datab6))
		EndIf
		If GUICtrlRead($dataa7) <> "" Then
			IniWrite("Netgear-" & $model & ".ini", GUICtrlRead($menulist), GUICtrlRead($dataa7), GUICtrlRead($datab7))
		EndIf
		If GUICtrlRead($dataa8) <> "" Then
			IniWrite("Netgear-" & $model & ".ini", GUICtrlRead($menulist), GUICtrlRead($dataa8), GUICtrlRead($datab8))
		EndIf
		If GUICtrlRead($dataa9) <> "" Then
			IniWrite("Netgear-" & $model & ".ini", GUICtrlRead($menulist), GUICtrlRead($dataa9), GUICtrlRead($datab9))
		EndIf
		If GUICtrlRead($dataa10) <> "" Then
			IniWrite("Netgear-" & $model & ".ini", GUICtrlRead($menulist), GUICtrlRead($dataa10), GUICtrlRead($datab10))
		EndIf
		If GUICtrlRead($dataa11) <> "" Then
			IniWrite("Netgear-" & $model & ".ini", GUICtrlRead($menulist), GUICtrlRead($dataa11), GUICtrlRead($datab11))
		EndIf
		If GUICtrlRead($dataa12) <> "" Then
			IniWrite("Netgear-" & $model & ".ini", GUICtrlRead($menulist), GUICtrlRead($dataa12), GUICtrlRead($datab12))
		EndIf
		If GUICtrlRead($dataa13) <> "" Then
			IniWrite("Netgear-" & $model & ".ini", GUICtrlRead($menulist), GUICtrlRead($dataa13), GUICtrlRead($datab13))
		EndIf
		If GUICtrlRead($dataa14) <> "" Then
			IniWrite("Netgear-" & $model & ".ini", GUICtrlRead($menulist), GUICtrlRead($dataa14), GUICtrlRead($datab14))
		EndIf
		If GUICtrlRead($dataa15) <> "" Then
			IniWrite("Netgear-" & $model & ".ini", GUICtrlRead($menulist), GUICtrlRead($dataa15), GUICtrlRead($datab15))
		EndIf
		GUICtrlSetData($save_result, "Save OK!!")
	EndIf
EndFunc   ;==>savedata

Func loadiniedit($title1, $i)
	$model = GUICtrlRead($editmodelname)
	If FileReadLine("Netgear-" & $model & ".ini", 2) = ('') Then
		MsgBox(0, "Error", "Error, not found configure files!!" & @CRLF & @CRLF & "The first used tool please configure and save.")
	Else
		$vartitle = IniReadSection("Netgear-" & $model & ".ini", $title1)
		$a = String($vartitle[$i][1])
		Return $a
	EndIf
EndFunc   ;==>loadiniedit

Func loaditemedit($section,$key)
	$model = GUICtrlRead($editmodelname)
	If FileReadLine("Netgear-" & $model & ".ini", 2) = ('') Then
		MsgBox(0,"Error","Error, not found SupportDUT.ini files!!"& @CRLF & @CRLF & "The first used tool please configure and save.")
	Else
		$vartitle = IniRead("Netgear-" & $model & ".ini", $section, $key ,"")
		If $vartitle = "" Then
			ConsoleWrite("No ["& $section &"] / ["& $key &"] found in Netgear-" & $model & ".ini"&@CRLF)
			If $key = "Remote Management" Then
				ConsoleWrite("save....."& $model & ".ini  "& $section & $key&@CRLF)
				IniWrite("Netgear-" & $model & ".ini", $section, $key, "1")
				$a=1
				Return $a
			EndIf
			Return 0
		Else
			$a=string($vartitle)
			Return $a
		EndIf
	EndIf
EndFunc		;loaditemedit

Func load_blank_state()
;~ 	ConsoleWrite("load_blank_state " &@CRLF)
	For $i=1 to 20
		$title_temp = IniReadSection("Netgear-" & GUICtrlRead($editmodelname) & ".ini", "Blank State"& $i)
		If @error Then
			ExitLoop
		Else
			$loop_cycle = string($title_temp[0][0])
;~ 			ConsoleWrite("$loop_cycle = "& $loop_cycle &@CRLF)
			For $j = 3 to $loop_cycle
				$string_temp = string($title_temp[$j][1])
				$string_temp1 = string($title_temp[$j][0])
;~ 				ConsoleWrite("string = "& $string_temp1 & " = " & $string_temp &@CRLF)
				If StringInStr($string_temp, "answer1=") <> 0 Then
					$ans_tmp1= _StringBetween($string_temp, 'answer1=', '&')
					$ans_tmp2= _StringBetween($string_temp, 'answer2=', '&')
					If $ans_tmp2 = '' Then $ans_tmp2= _StringBetween($string_temp, 'answer2=', '')
					ConsoleWrite("Ans1 = " & $ans_tmp1[0] & "  Ans2 = " &$ans_tmp2[0] &@CRLF)
					If StringLen($ans_tmp1[0]) < 4 Then
						GUICtrlSetData($Ans1, $ans_tmp1[0])
					Else
						GUICtrlSetData($Ans1, _answer_decode($ans_tmp1[0]))
					EndIf
					If StringLen($ans_tmp2[0]) < 4 Then
						GUICtrlSetData($Ans2, $ans_tmp2[0])
					Else
						GUICtrlSetData($Ans2, _answer_decode($ans_tmp2[0]))
					EndIf
				EndIf
			Next
		EndIf
	Next
EndFunc   ;==>load_blank_state

Func save_blank_state($password_temp)
;~ 	ConsoleWrite("====>> " & GUICtrlRead($new_pw) &@CRLF)
	For $i=1 to 20
		$title_temp = IniReadSection("Netgear-" & GUICtrlRead($editmodelname) & ".ini", "Blank State"& $i)
		If @error Then
			ExitLoop
		Else
			For $j = 3 to UBound($title_temp)-1
				$string_temp = string($title_temp[$j][1])
				$string_temp1 = string($title_temp[$j][0])
;~ 				ConsoleWrite("string = "& $string_temp1 & " = " & $string_temp &@CRLF)
				If StringInStr($string_temp, "&sysNewPasswd=") <> 0 Then
					ConsoleWrite("GUICtrlRead($new_pw) = " & GUICtrlRead($new_pw) &@CRLF)
					If GUICtrlRead($new_pw) = $GUI_CHECKED Then
						$auth_old = _StringBetween($string_temp, '&sysNewPasswd=', '&')
;~ 						ConsoleWrite('old = ' & $auth_old[0] & @CRLF)
;~ 						$auth_pwd = Chr(Random(48,57,1)) & _Base64Encode(GUICtrlRead($editpw))
						$auth_pwd = Chr(Random(48,57,1)) & base64(GUICtrlRead($editpw))
						$new_string = StringReplace($string_temp, $auth_old[0], $auth_pwd)
						$checkpw = 1
					Else
						$new_string = "submit_flag=hijack_passwd&hidden_enable_recovery=1&hid_save_time=5&sysNewPasswd=" & GUICtrlRead($editpw) & "&sysConfirmPasswd=" & GUICtrlRead($editpw) & "&question1=1&answer1=a&question2=1&answer2=a"
						$checkpw = 4
					EndIf
					_logs("Save New Password = "& GUICtrlRead($editpw) & @CRLF)
					IniWrite("Netgear-" & GUICtrlRead($editmodelname) & ".ini", "Blank State"& $i, $string_temp1, $new_string)

					ExitLoop 2

				ElseIf StringInStr($string_temp, "&sysNewPasswd=" & $password_temp &"&sysConfirmPasswd="& $password_temp) <> 0 Then
					If GUICtrlRead($new_pw) = $GUI_CHECKED Then
						$auth_pwd = Chr(Random(48,57,1)) & base64(GUICtrlRead($editpw))
;~ 						$auth_pwd = Chr(Random(48,57,1)) & _Base64Encode(GUICtrlRead($editpw))
						$new_string = "submit_flag=hijack_passwd&hidden_enable_recovery=1&hid_save_time=5&hidden_answer1=OYQ%3D%3D&hidden_answer2=hYQ%3D%3D&sysNewPasswd=" & $auth_pwd & "&sysConfirmPasswd=" & $auth_pwd & "&question1=1&answer1=******&question2=1&answer2=******"
						$checkpw = 1
					Else
						$new_string = StringReplace($string_temp, "&sysNewPasswd=" & $password_temp &"&sysConfirmPasswd="& $password_temp, "&sysNewPasswd=" & GUICtrlRead($editpw) &"&sysConfirmPasswd="& GUICtrlRead($editpw))
						$checkpw = 4
					EndIf
					ConsoleWrite("New string = "& $new_string &@CRLF)
					_logs("Save New Password = "& GUICtrlRead($editpw) & @CRLF)
					IniWrite("Netgear-" & GUICtrlRead($editmodelname) & ".ini", "Blank State"& $i, $string_temp1, $new_string)
					ExitLoop 2
				EndIf
			Next
		EndIf
	Next

EndFunc   ;==>save_blank_state

Func save_ans_blankstate()
	$ans_tmp1 = loaditemedit("Account Password", "answer1")
	$ans_tmp2 = loaditemedit("Account Password", "answer2")
	$pw_temp = StringSplit(GUICtrlRead($editauth),"&")
				for $i=1 to UBound($pw_temp)-1
					ConsoleWrite(" pw_temp" & $i & " = " & $pw_temp[$i] & @CRLF)
				Next
				$blpw_temp = StringReplace($pw_temp[2], "p=", "")
				ConsoleWrite(" pw_temp => " & $blpw_temp & @CRLF)


	For $i=1 to 20
		$title_temp = IniReadSection("Netgear-" & GUICtrlRead($editmodelname) & ".ini", "Blank State"& $i)
		If @error Then
			ExitLoop
		Else
			$loop_cycle = string($title_temp[0][0])
			For $j = 3 to $loop_cycle
				$string_temp = string($title_temp[$j][1])
				$string_temp1 = string($title_temp[$j][0])
				If StringInStr($string_temp, "answer") <> 0 Then
					If GUICtrlRead($new_pw) = $GUI_CHECKED Then
						Local $array1 = StringSplit($string_temp,"&")
;~ 						ConsoleWrite("UBound($array1) = " & UBound($array1) &@CRLF)
						For $k = 1 to UBound($array1)-1
;~ 							ConsoleWrite($k & " = " & $array1[$k] & @CRLF)
							If StringInStr($array1[$k], "password") Then
								$tmppw = StringSplit($array1[$k],"=")
								$tmppw = $tmppw[1] &"="& $blpw_temp
								$array1[$k] = $tmppw
							EndIf

							If StringInStr($array1[$k], "hidden_answer1") Then
								$tmppw = StringSplit($array1[$k],"=")
								$tmppw = $tmppw[1] &"="& $ans_tmp1
								$array1[$k] = $tmppw
							EndIf
							If StringInStr($array1[$k], "hidden_answer2") Then
								$tmppw = StringSplit($array1[$k],"=")
								$tmppw = $tmppw[1] &"="& $ans_tmp2
								$array1[$k] = $tmppw
							EndIf
						Next
						$new_str = ""
						For $k = 1 to UBound($array1)-1
							If $new_str = "" Then
								$new_str = $array1[$k]
							Else
								$new_str = $new_str & "&" & $array1[$k]
							EndIf
						Next
;~ 						ConsoleWrite("1 New_str = " & $new_str & @CRLF & "i = " & $i & " / $string_temp1 = " & $string_temp1 & " / $new_str = " & $new_str & @CRLF)
;~ 						IniWrite("Netgear-" & GUICtrlRead($editmodelname) & ".ini", "Blank State"& $i, $string_temp1, $new_str)
					Else
						Local $array1 = StringSplit($string_temp,"&")
;~ 						ConsoleWrite("UBound($array1) = " & UBound($array1) &@CRLF)
						For $k = 1 to UBound($array1)-1
;~ 							ConsoleWrite($k & " = " & $array1[$k] & @CRLF)

							If StringInStr($array1[$k], "password") Then
								$tmppw = StringSplit($array1[$k],"=")
								$tmppw = $tmppw[1] &"="& $blpw_temp
								$array1[$k] = $tmppw
							EndIf

							If $edithttpauth = "OAuth1" Then
								If StringInStr($array1[$k], "answer1") Then
									$tmppw = StringSplit($array1[$k],"=")
									$tmppw = $tmppw[1] &"="& $ans_tmp1
									$array1[$k] = $tmppw
								EndIf
								If StringInStr($array1[$k], "answer2") Then
									$tmppw = StringSplit($array1[$k],"=")
									$tmppw = $tmppw[1] &"="& $ans_tmp2
									$array1[$k] = $tmppw
								EndIf
							Else
								If StringInStr($array1[$k], "answer1") Then
									$tmppw = StringSplit($array1[$k],"=")
									$tmppw = $tmppw[1] &"="& GUICtrlRead($Ans1)
									$array1[$k] = $tmppw
								EndIf
								If StringInStr($array1[$k], "answer2") Then
									$tmppw = StringSplit($array1[$k],"=")
									$tmppw = $tmppw[1] &"="& GUICtrlRead($Ans2)
									$array1[$k] = $tmppw
								EndIf
							EndIf



						Next
						$new_str = ""
						For $k = 1 to UBound($array1)-1
							If $new_str = "" Then
								$new_str = $array1[$k]
							Else
								$new_str = $new_str & "&" & $array1[$k]
							EndIf
						Next
;~ 						ConsoleWrite("2 New_str = " & $new_str & @CRLF & "i = " & $i & " / $string_temp1 = " & $string_temp1 & " / $new_str = " & $new_str & @CRLF)
;~ 						IniWrite("Netgear-" & GUICtrlRead($editmodelname) & ".ini", "Blank State"& $i, $string_temp1, $new_str)
					EndIf
					ConsoleWrite("i = " & $i & " / $string_temp1 = " & $string_temp1 & " / $new_str = " & $new_str & @CRLF)
					IniWrite("Netgear-" & GUICtrlRead($editmodelname) & ".ini", "Blank State"& $i, $string_temp1, $new_str)
				EndIf
			Next
		EndIf
	Next
EndFunc

Func checkpw()
	GUICtrlSetState($new_pw, $GUI_ENABLE)
	For $i=1 to 20
		$title_temp = IniReadSection("Netgear-" & GUICtrlRead($editmodelname) & ".ini", "Blank State"& $i)
		If @error Then
			ExitLoop
		Else
			$loop_cycle = string($title_temp[0][0])
;~ 			ConsoleWrite("$loop_cycle = "& $loop_cycle &@CRLF)
			For $j = 3 to $loop_cycle
				$string_temp = string($title_temp[$j][1])
				$string_temp1 = string($title_temp[$j][0])
;~ 				ConsoleWrite("check string = "& $string_temp1 & " = " & $string_temp &@CRLF)
				$tempaa=StringInStr($string_temp, "&hidden_answer1")
;~ 				ConsoleWrite("tempaa = " & $tempaa &@CRLF)
				If StringInStr($string_temp, "&hidden_answer1") <> 0 Then
					GUICtrlSetState($new_pw, $GUI_CHECKED)
					return 1
					ExitLoop 2
				Elseif StringInStr($string_temp, "&sysNewPasswd=") <> 0 Then
					GUICtrlSetState($new_pw, $GUI_UNCHECKED)
					return 4
					ExitLoop 2
				EndIf
			Next
		EndIf
	Next

EndFunc   ;==>checkpw

; CDRouter Sub function
Func cdrrun($testcase,$securitylist)
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$productfw = GUICtrlRead($modelname) & "_" & GUICtrlRead($fw_ver)

		for $i=1 to StringLen($productfw)
			$a1=StringMid($productfw, $i, 1)
			If StringIsSpace($a1) Then
				$productfw = string('"'& $productfw &'"')
				ExitLoop
			Else
				$productfw = $productfw
			EndIf
		Next
		ConsoleWrite("$productfw = " & $productfw & @CRLF)
;20250716 add=============================================
	Local $local_lantype_list = GUICtrlRead($lantype_list)

    If $local_lantype_list = "ethernet" Then 
			$cdrcmdtmp = ""
			$icount = IniReadSection("CDRouter.ini", $testcase)
			$cdrpackagename = IniRead("CDRouter.ini", "CDR_Package_Name", $testcase, "")
			
	ElseIf ($local_lantype_list = "smart_connect" Or $local_lantype_list = "2.4G" Or $local_lantype_list = "5G") And GUICtrlRead($securitychkbox) = $GUI_UNCHECKED Then
			$cdrcmdtmp = ""
			$icount = IniReadSection("CDRouter_WLAN.ini", $testcase)
			$cdrpackagename = IniRead("CDRouter_WLAN.ini", "CDR_Package_Name", $testcase, "")
			$productfw = $productfw& "_" & "WLAN"

	ElseIf ($local_lantype_list = "smart_connect" Or $local_lantype_list = "2.4G" Or $local_lantype_list = "5G") And GUICtrlRead($securitychkbox) = $GUI_CHECKED Then
            Switch $securitylist
				Case "none"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_none.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_none.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "none"

				Case "wpa"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_wpa.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_wpa.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "wpa"

				Case "wpa2"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_wpa2.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_wpa2.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "wpa2"

				Case "wpaEnterprise"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_wpaEnterprise.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_wpaEnterprise.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "wpaEnterprise"

				Case "wpa2Enterprise"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_wpa2Enterprise.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_wpa2Enterprise.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "wpa2Enterprise"
			EndSwitch
	Else
			$cdrcmdtmp = ""
			$icount = IniReadSection("CDRouter.ini", $testcase)
			$cdrpackagename = IniRead("CDRouter.ini", "CDR_Package_Name", $testcase, "")
	EndIf
;======================================================

;20250418 add=======================================
;		Local $wireless = GUICtrlRead($lantype_list)
;
;		If ($wireless = "smart_connect" Or $wireless = "2.4G" Or $wireless = "5G") And GUICtrlRead($securitychkbox) = $GUI_CHECKED Then
;			$cdrcmdtmp = ""
;			$icount = IniReadSection("CDRouter_WLAN_Security_Basic.ini", $testcase)
;			$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic.ini", "CDR_Package_Name", $testcase, "")
;
;		ElseIf ($wireless = "smart_connect" Or $wireless = "2.4G" Or $wireless = "5G") And GUICtrlRead($securitychkbox) = $GUI_UNCHECKED Then
;			$cdrcmdtmp = ""
;			$icount = IniReadSection("CDRouter_WLAN.ini", $testcase)
;			$cdrpackagename = IniRead("CDRouter_WLAN.ini", "CDR_Package_Name", $testcase, "")
;			
;		Else
;~ 			$cdrcmdtmp = ""
;~ 			$icount = IniReadSection("CDRouter.ini", $testcase)
;~ 			$cdrpackagename = IniRead("CDRouter.ini", "CDR_Package_Name", $testcase, "")
;~ 		EndIf
;~ 		
;=========================================================		

		If GUICtrlRead($nat_tcptimout) = $GUI_CHECKED and GUICtrlRead($static_box) = $GUI_CHECKED Then
			$tcptimeout=loadini("NAT timeout",1)
			$cdrcmdtmp = "-testvar natTcpTimeout=" & $tcptimeout & " "
;~ 			ConsoleWrite($cdrcmdtmp&@CRLF)
		EndIf

		If $testcase = "DHCP Mode" or $testcase = "PPPoE Mode" or $testcase = "PPTP Mode" or $testcase = "L2TP Mode" Then
			$dyndns_modelname = GUICtrlRead($modelname)
			$dyndns_modelname=StringReplace($dyndns_modelname,"-5G" , "")
			$dyndns_modelname=StringReplace($dyndns_modelname,"-10G" , "")
			$dyndns_modelname=StringReplace($dyndns_modelname,"-2G" , "")
			$cdrcmdtmp = "-testvar dynDnsAgent=" & "'NETGEAR - "& $dyndns_modelname & " - " & GUICtrlRead($fw_ver) & "'" & " "
		EndIf
;~ 		ConsoleWrite("1="&$cdrpackagename&@CRLF)
		For $i = 1 To $icount[0][0]
			If GUICtrlRead($support_rm) = $GUI_UNCHECKED and $icount[$i][0] = "firewallTcpOpenPorts" Then
				ConsoleWrite("Not Add firewall TCP Open Port"&@CRLF)
			Else
				$cdrcmdtmp = $cdrcmdtmp & "-testvar " & $icount[$i][0] & "=" & $icount[$i][1] & " "
			EndIf
		Next
		$puttycommand = "buddyweb -jobid -tags " & $productfw & " -package " & $cdrpackagename & " -- " & $cdrcmdtmp
		ConsoleWrite($puttycommand&@CRLF)
		_logs("CMD = " & $puttycommand & @CRLF)
		Call("plinkcall", $puttycommand, $testcase)
	EndIf
EndFunc   ;==>cdrrun

; CDRouter debug function
Func cdrrundebug()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$productfw = GUICtrlRead($modelname) & "_" & GUICtrlRead($fw_ver)
		$cdrcmdtmp = ""
		$cdrpackagename = GUICtrlRead($pkgname)
		If GUICtrlRead($debugcdr1) = $GUI_CHECKED Then
			$testcase = GUICtrlRead($cdrconf)
			;$icount = IniReadSection("CDRouter_WLAN.ini", $testcase)

;20250716 add=============================================
	Local $local_lantype_list = GUICtrlRead($lantype_list)

    If $local_lantype_list = "ethernet" Then 
			$cdrcmdtmp = ""
			$icount = IniReadSection("CDRouter.ini", $testcase)
			$cdrpackagename = IniRead("CDRouter.ini", "CDR_Package_Name", $testcase, "")
			
	ElseIf ($local_lantype_list = "smart_connect" Or $local_lantype_list = "2.4G" Or $local_lantype_list = "5G") And GUICtrlRead($securitychkbox) = $GUI_UNCHECKED Then
			$cdrcmdtmp = ""
			$icount = IniReadSection("CDRouter_WLAN.ini", $testcase)
			$cdrpackagename = IniRead("CDRouter_WLAN.ini", "CDR_Package_Name", $testcase, "")
			$productfw = $productfw& "_" & "WLAN"

	ElseIf ($local_lantype_list = "smart_connect" Or $local_lantype_list = "2.4G" Or $local_lantype_list = "5G") And GUICtrlRead($securitychkbox) = $GUI_CHECKED Then
            Switch $securitylist
				Case "none"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_none.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_none.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "none"

				Case "wpa"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_wpa.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_wpa.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "wpa"

				Case "wpa2"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_wpa2.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_wpa2.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "wpa2"

				Case "wpaEnterprise"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_wpaEnterprise.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_wpaEnterprise.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "wpaEnterprise"

				Case "wpa2Enterprise"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_wpa2Enterprise.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_wpa2Enterprise.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "wpa2Enterprise"
			EndSwitch

	Else
			$cdrcmdtmp = ""
			$icount = IniReadSection("CDRouter.ini", $testcase)
			$cdrpackagename = IniRead("CDRouter.ini", "CDR_Package_Name", $testcase, "")
	EndIf
;======================================================

;20250418 add=======================================
;~ 		Local $wireless = GUICtrlRead($lantype_list)

;~ 		If ($wireless = "smart_connect" Or $wireless = "2.4G" Or $wireless = "5G") And GUICtrlRead($securitychkbox) = $GUI_CHECKED Then
;~ 			$icount = IniReadSection("CDRouter_WLAN_Security_Basic.ini", $testcase)
;~ 		ElseIf ($wireless = "smart_connect" Or $wireless = "2.4G" Or $wireless = "5G") And GUICtrlRead($securitychkbox) = $GUI_UNCHECKED Then
;~ 			$icount = IniReadSection("CDRouter_WLAN.ini", $testcase)
;~ 		Else
;~ 			$icount = IniReadSection("CDRouter.ini", $testcase)
;~ 		EndIf

;~ ;=========================================================		
			For $i = 1 To $icount[0][0]
				$cdrcmdtmp = $cdrcmdtmp & "-testvar " & $icount[$i][0] & "=" & $icount[$i][1] & " "
			Next
		Else
			$cdrcmdtmp = GUICtrlRead($cdredit)
			$cdrcmdtmp = StringReplace("-testvar " & $cdrcmdtmp, @CRLF, " -testvar ")
			While 1
				$chrnumber = StringLen($cdrcmdtmp)
				If StringRight($cdrcmdtmp, 1) = " " Then
					$cdrcmdtmp = StringLeft($cdrcmdtmp, ($chrnumber - 1))
				ElseIf StringRight($cdrcmdtmp, 9) = " -testvar" Then
					$cdrcmdtmp = StringLeft($cdrcmdtmp, ($chrnumber - 9))
				Else
					ExitLoop
				EndIf
			WEnd
		EndIf
		$puttycommand = "buddyweb -jobid -tags " & $productfw & " -package " & $cdrpackagename & " -- " & $cdrcmdtmp
		ConsoleWrite($puttycommand & @CRLF)
		Call("plinkcall", $puttycommand, $cdrpackagename)
	EndIf
EndFunc   ;==>cdrrundebug

Func plinkcall($puttycommanda, $wantypeb)
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		_logs("CDRouter " & $wantypeb & @CRLF)

		$username = "root"
		$password = "cdrouter"
		$_plink_logging = True ; Turn Logging ON (default is off)
		$_plink_display_messages = True ; Turn Screen Messages ON (default is on)
		$_plink_display_message_time = 5 ; Display message for 5 secs (default 1 sec)
		$cdripa = _GUICtrlIpAddress_Get($cdrIP)
		ConsoleWrite(@CR & "$cdripa ....." & $cdripa & @CR)
		$_plink_loc = @WorkingDir & "\plink.exe"
		$_plinkserver = $cdripa

		;_Start_plink($_plink_loc, $_plinkserver)
		For $try_login=1 to 5
			$_plinkhandle = _Start_plink(@WorkingDir & "\plink.exe", $cdripa)
			_Init_plink_log(@WorkingDir & "\plink.log")
			$loginreturn = _Expect("login as:")
			If $loginreturn = 1 Then
				ExitLoop
				; Check login
			EndIf
			_logs("No matched text found!" & @CRLF)
			ConsoleWrite("Sleep 60 Sec : ")
			For $wait_time = 1 To 60
				If GUICtrlRead($stop) = $GUI_CHECKED Then
					ExitLoop
				EndIf
				Sleep(1000)
				ConsoleWrite( $wait_time & " ")
			Next
			ConsoleWrite( @CRLF )
		Next
		If GUICtrlRead($stop) = $GUI_UNCHECKED Then
			_logs("login CDRouter as root" & @CRLF)
			If $loginreturn = "" Then
				_logs("Error!!!! Please make sure you can access CDRouter and then run the test again!" & @CRLF)
				Return 0
			Else
	;~ 			sleep(2000)
				_SayPlus($username)
				If GUICtrlRead($stop) = $GUI_UNCHECKED Then

					_ExpectTimed("root@" & $cdripa & "'s password:", 60000)
					_SayPlus($password)
					_logs("sending password ********" & @CRLF)

					$begin1 = TimerInit()
					Sleep(2000)
					_logs("sending command buddyweb -package~" & @CRLF)
					_SayPlus($puttycommanda)
					$buddyid = _Collect_stdout(40000)
;~ 					_logs("getting buddyweb jobid..." & $buddyid & @CRLF)
					ConsoleWrite("S buddyid ==> " & $buddyid & @CRLF & "************************" & @CRLF )
					_logs("getting buddyweb jobid..." & @CRLF)
					ConsoleWrite(@CR & "######################collected output is ###############################" & @CR & $buddyid & @CR & "############################## end ################" & @CR)
					Local $buddyidreplaceda = StringReplace($buddyid, @CRLF, "")
					$buddyidreplacedb = StringRegExpReplace($buddyidreplaceda, "\e", " ")
					$buddyidreplacedc = StringRegExpReplace($buddyidreplacedb, "\a", " ")
					$buddyidreplacedd = StringRegExpReplace($buddyidreplacedc, "]0;", " ")
					$buddyidreplaced = StringStripWS($buddyidreplacedd, 8)
					ConsoleWrite(@CR & "######################modified collected output is ###############################" & @CR & $buddyidreplaced & @CR & "############################## end ################" & @CR)
					_logs("$buddyidreplaced ===> " & $buddyidreplaced & @CRLF)
					Local $aArray1 = _StringBetween($buddyidreplaced, '-n"', "Package")
					If $aArray1 = 0 Then $aArray1 = _StringBetween($buddyidreplaced, '-n"', "@")
		;~ 			consolewrite(@CR&"array1 is " &$aArray1[0]&@CR)
					If $aArray1 <> 0 Then
						$cookievalue = $aArray1[0]
		;~ 			################################################################## 處理 buddyid
		;~ 	$Number = StringRegExp($cookievalue, '([0-9]{1,5})', 1)
						$Number = StringRegExp($cookievalue, _
								'([0-9]{1,5})', 1)
					Else
						_logs("Unable to find CDRouter jobid!" & @CRLF)
						$cookievalue = ""
;~ 						Return 0
					EndIf
					If $cookievalue = "" Then
						_logs("No CDRouter jobid found!" & @CRLF)
;~ 						Return 0
					EndIf
		;~ 	################################################################## 處理 buddyid
;~ 					_logs("Read Nomber[0] " & @CRLF)
					$buddyida = $Number[0]
		;~ 	##################################################################
					_logs(@CR & "buddyid" & @CR & "---- " & $buddyida & " ----" & @CR)
					ConsoleWrite(@CR & "buddyid" & @CR & "-----" & $buddyida & "-----" & @CR)
					$proggui = GUICtrlCreateProgress(10, 600, 500, 50, $PBS_MARQUEE)
					_ProgressMarquee_Start($proggui)
					$Font = "Comic Sans MS"
					$text1 = GUICtrlCreateLabel("CDRouter Run ...", 520, 615, 200, 50)
					GUICtrlSetFont(-1, 10, 400, 2, $Font)
					GUICtrlSetColor($text1, 0x0033ff)
					_logs("running CDRouter test with type " & $wantypeb & " id " & $buddyida & @CRLF)
					Sleep(3000)
					; Click 6to4 and 6rd IPv6 Apply button
					Switch $wantypeb
						Case "6to4 Auto"
							IPv6_Setup("IPv6 6to4", "auto")
						Case "6to4 DHCP"
							IPv6_Setup("IPv6 6to4", "dhcp")
						Case "6rd Auto"
							IPv6_Setup("IPv6 6rd", "auto")
						Case "6rd DHCP"
							IPv6_Setup("IPv6 6rd", "dhcp")
					EndSwitch

					$dif = TimerDiff($begin1)
					_logs("CDRouter Run ..." & @CRLF)
		;~ 			GUICtrlSetData($testtime,"Run Time: "&Int(Ceiling($dif/1000))& " seconds"&@CRLF,1)
	;~ 				$passtime = Int(Ceiling($dif / 1000))

					For $i = 1 To 23400
;~ 						GUICtrlSetData($plinkcall_loop, $i)
						;$percent=($i/144)
						If GUICtrlRead($stop) = $GUI_CHECKED Then
							GUICtrlSetData($proggui, 100)
							$dif = TimerDiff($begin1)
							_logs("Stop Test!! " & @TAB & _string2time(Ceiling($dif / 1000)) & @CRLF)
							ExitLoop
						EndIf
	;~ 					$passtimea = $passtime + $i

						Select
							Case Mod($i, 60) = 0   ; mod 餘數
								$a_time = TimerInit()
								_SayPlus("buddyweb -status " & $buddyida & @CRLF)
								$output_buffer_f = _ExpectTimed("ERROR", 3000)
								ConsoleWrite("output_buffer 1 = " & $output_buffer_f & @CRLF)
								If $output_buffer_f <> "" Then
									ConsoleWrite(@CR & "Find ERROR " & @CR & "will exit loop " & $output_buffer_f & @CR)
									ExitLoop
								Else
									Sleep(1)
								EndIf
								_SayPlus("buddyweb -status " & $buddyida & @CRLF)
								$output_buffer_f = _ExpectTimed("no-such-job", 3000)
								ConsoleWrite("output_buffer 2 = " & $output_buffer_f & @CRLF)
								If $output_buffer_f <> "" Then
									ConsoleWrite(@CR & "No such job " & @CR & "will exit loop " & $output_buffer_f & @CR)
									_logs("No such job" & @CRLF)
									ExitLoop
								Else
									Sleep(1)
								EndIf
								$add_i = Ceiling(TimerDiff($a_time)/1000)
								$i=$i + $add_i-1
		;~ 					GUICtrlSetData($label_runtime, "Run Time: "&$passtimea&" seconds")

							Case Mod($i, 30) = 0
								$b_time = TimerInit()
								_SayPlus("buddyweb -status " & $buddyida)
								;$output_buffer_r=_ExpectTimed("running",2000)
								$output_buffer_f = _ExpectTimed("finished", 3000)
								If $output_buffer_f = "" Then
									;ConsoleWrite(@CR&"not find return value a"&$output_buffer&@CR)
									;Else
									ConsoleWrite(@CR & $output_buffer_f & @CR & "unable to find return value finished" & @CR & "will wait another sec " &  @CR)
		;~ 							GUICtrlSetData($label_runtime, "Run Time: "&$passtimea&" seconds")
								Else
									$dif = TimerDiff($begin1)
									_logs("Job Finished!! " & @TAB & _string2time(Ceiling($dif / 1000)) & @CRLF)
									ConsoleWrite(@CR & "job finished" & @CR & "will go out " & $output_buffer_f & @CR)
									GUICtrlSetData($proggui, 100)
									ExitLoop
								EndIf
								$add_i = Ceiling(TimerDiff($b_time)/1000)
								$i=$i + $add_i-1
						EndSelect
						Sleep(1000)
					Next
;~ 					GUICtrlSetData($plinkcall_loop, "")
					_Plink_close(); shutdown plink session
					_Plink_close_logfile($_plink_logfile_handle);shutdown log file
					_ProgressMarquee_Stop($proggui, True)
					_logs("CDRouter End ")
				EndIf
			EndIf
		EndIf
;~ 		GUICtrlSetData($text1, "")
		GUICtrlDelete($text1)
		GUICtrlDelete($proggui)
	EndIf
EndFunc   ;==>plinkcall

Func _ProgressMarquee_Start($iControlID)
	Return GUICtrlSendMsg($iControlID, $PBM_SETMARQUEE, 1, 50)
EndFunc   ;==>_ProgressMarquee_Start

Func _ProgressMarquee_Stop($iControlID, $fReset = False)
	Local $iReturn = GUICtrlSendMsg($iControlID, $PBM_SETMARQUEE, 0, 50)
	If $fReset Then
		GUICtrlSetStyle($iControlID, $PBS_MARQUEE)
	EndIf
	Return $iReturn
EndFunc   ;==>_ProgressMarquee_Stop

Func tray()
	Opt("TrayIconHide", 1)
	GUISetState(@SW_SHOW, $Form1)
	WinActivate($Form1)
EndFunc   ;==>tray

Func _time()
	$b = @HOUR & ':' & @MIN & ':' & @SEC
	If GUICtrlRead($Label_time) <> $b Then GUICtrlSetData($Label_time, $b)
EndFunc   ;==>_time

Func cdrconf_menu()		; CDRouter_WLAN.ini [xxxxx] to list
	$cdrconf_menu = ""
	$pkg_menu = ""
	;$package_menu = ""
	;Local $aArray = IniReadSection("CDRouter_WLAN.ini","CDR_Package_Name")

;20250716 add=============================================
	Local $local_lantype_list = GUICtrlRead($lantype_list)

    If $local_lantype_list = "ethernet" Then 
			$cdrcmdtmp = ""
			$icount = IniReadSection("CDRouter.ini", $testcase)
			$cdrpackagename = IniRead("CDRouter.ini", "CDR_Package_Name", $testcase, "")
			
	ElseIf ($local_lantype_list = "smart_connect" Or $local_lantype_list = "2.4G" Or $local_lantype_list = "5G") And GUICtrlRead($securitychkbox) = $GUI_UNCHECKED Then
			$cdrcmdtmp = ""
			$icount = IniReadSection("CDRouter_WLAN.ini", $testcase)
			$cdrpackagename = IniRead("CDRouter_WLAN.ini", "CDR_Package_Name", $testcase, "")
			$productfw = $productfw& "_" & "WLAN"

	ElseIf ($local_lantype_list = "smart_connect" Or $local_lantype_list = "2.4G" Or $local_lantype_list = "5G") And GUICtrlRead($securitychkbox) = $GUI_CHECKED Then
            Switch $securitylist
				Case "none"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_none.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_none.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "none"

				Case "wpa"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_wpa.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_wpa.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "wpa"

				Case "wpa2"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_wpa2.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_wpa2.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "wpa2"

				Case "wpaEnterprise"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_wpaEnterprise.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_wpaEnterprise.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "wpaEnterprise"

				Case "wpa2Enterprise"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_wpa2Enterprise.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_wpa2Enterprise.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "wpa2Enterprise"
			EndSwitch
	Else
			$cdrcmdtmp = ""
			$icount = IniReadSection("CDRouter.ini", $testcase)
			$cdrpackagename = IniRead("CDRouter.ini", "CDR_Package_Name", $testcase, "")
	EndIf
;======================================================


;~ ;20250418 add=======================================
;~ 		Local $wireless = GUICtrlRead($lantype_list)

;~ 		If ($wireless = "smart_connect" Or $wireless = "2.4G" Or $wireless = "5G") And GUICtrlRead($securitychkbox) = $GUI_CHECKED Then
;~ 			Local $aArray = IniReadSection("CDRouter_WLAN_Security_Basic.ini","CDR_Package_Name")
;~ 		ElseIf ($wireless = "smart_connect" Or $wireless = "2.4G" Or $wireless = "5G") And GUICtrlRead($securitychkbox) = $GUI_UNCHECKED Then
;~ 			Local $aArray = IniReadSection("CDRouter_WLAN.ini","CDR_Package_Name")
;~ 		Else
;~ 			Local $aArray = IniReadSection("CDRouter.ini","CDR_Package_Name")
;~ 		EndIf

;~ ;=========================================================		
	If Not @error Then
		For $i = 1 To $aArray[0][0]
			$cdrconf_menu = $cdrconf_menu & "|" & $aArray[$i][0]
			$pkg_menu = $pkg_menu & "|" & $aArray[$i][1]
		Next
	EndIf
	GUICtrlSetData($cdrconf, ""); default
	GUICtrlSetData($cdrconf, $cdrconf_menu); default
	GUICtrlSetData($pkgname, ""); default
	GUICtrlSetData($pkgname, $pkg_menu); default

EndFunc   ;==>cdrconf_menu

#cs
Func _CloseIE()
	$Proc = "iexplore.exe"
	While ProcessExists($Proc)
		ProcessClose($Proc)
	WEnd
EndFunc   ;==>_CloseIE
#ce

Func _Close_telnet()
	$Proc = "telnet.exe"
	While ProcessExists($Proc)
		ProcessClose($Proc)
	WEnd
EndFunc   ;==>_CloseIE

Func cdr_IPv6_autodetect($testcase)
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$productfw = GUICtrlRead($modelname) & "_" & GUICtrlRead($fw_ver)
		$cdrcmdtmp = ""
		;$icount = IniReadSection("CDRouter_WLAN.ini", $testcase)
		;$cdrpackagename = IniRead("CDRouter_WLAN.ini", "CDR_Package_Name", $testcase, "")
		
;20250716 add=============================================
	Local $local_lantype_list = GUICtrlRead($lantype_list)

    If $local_lantype_list = "ethernet" Then 
			$cdrcmdtmp = ""
			$icount = IniReadSection("CDRouter.ini", $testcase)
			$cdrpackagename = IniRead("CDRouter.ini", "CDR_Package_Name", $testcase, "")
			
	ElseIf ($local_lantype_list = "smart_connect" Or $local_lantype_list = "2.4G" Or $local_lantype_list = "5G") And GUICtrlRead($securitychkbox) = $GUI_UNCHECKED Then
			$cdrcmdtmp = ""
			$icount = IniReadSection("CDRouter_WLAN.ini", $testcase)
			$cdrpackagename = IniRead("CDRouter_WLAN.ini", "CDR_Package_Name", $testcase, "")
			$productfw = $productfw& "_" & "WLAN"

	ElseIf ($local_lantype_list = "smart_connect" Or $local_lantype_list = "2.4G" Or $local_lantype_list = "5G") And GUICtrlRead($securitychkbox) = $GUI_CHECKED Then
            Switch $securitylist
				Case "none"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_none.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_none.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "none"

				Case "wpa"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_wpa.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_wpa.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "wpa"

				Case "wpa2"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_wpa2.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_wpa2.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "wpa2"

				Case "wpaEnterprise"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_wpaEnterprise.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_wpaEnterprise.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "wpaEnterprise"

				Case "wpa2Enterprise"
					$cdrcmdtmp = ""
					$icount = IniReadSection("CDRouter_WLAN_Security_Basic_wpa2Enterprise.ini", $testcase)
					$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic_wpa2Enterprise.ini", "CDR_Package_Name", $testcase, "")
					$productfw = $productfw& "_" & "wpa2Enterprise"
			EndSwitch

	Else
			$cdrcmdtmp = ""
			$icount = IniReadSection("CDRouter.ini", $testcase)
			$cdrpackagename = IniRead("CDRouter.ini", "CDR_Package_Name", $testcase, "")
	EndIf
;======================================================


;~ ;20250418 add=======================================
;~ 		Local $wireless = GUICtrlRead($lantype_list)

;~ 		If ($wireless = "smart_connect" Or $wireless = "2.4G" Or $wireless = "5G") And GUICtrlRead($securitychkbox) = $GUI_CHECKED Then
;~ 			$icount = IniReadSection("CDRouter_WLAN_Security_Basic.ini", $testcase)
;~ 			$cdrpackagename = IniRead("CDRouter_WLAN_Security_Basic.ini", "CDR_Package_Name", $testcase, "")
;~ 		ElseIf ($wireless = "smart_connect" Or $wireless = "2.4G" Or $wireless = "5G") And GUICtrlRead($securitychkbox) = $GUI_UNCHECKED Then
;~ 			$icount = IniReadSection("CDRouter_WLAN.ini", $testcase)
;~ 			$cdrpackagename = IniRead("CDRouter_WLAN.ini", "CDR_Package_Name", $testcase, "")
;~ 		Else
;~ 			$icount = IniReadSection("CDRouter.ini", $testcase)
;~ 			$cdrpackagename = IniRead("CDRouter.ini", "CDR_Package_Name", $testcase, "")		
;~ 		EndIf

;~ ;=========================================================		

;~ 		ConsoleWrite("1="&$cdrpackagename&@CRLF)
		For $i = 1 To $icount[0][0]
			$cdrcmdtmp = $cdrcmdtmp & "-testvar " & $icount[$i][0] & "=" & $icount[$i][1] & " "
		Next
		$puttycommand = "buddyweb -jobid -tags " & $productfw & " -package " & $cdrpackagename & " -- " & $cdrcmdtmp
;~ 		ConsoleWrite($puttycommand&@CRLF)
;~ 		Call("plinkcall", $puttycommand, $testcase)

		If GUICtrlRead($stop) = $GUI_UNCHECKED Then
			_logs("CDRouter " & $testcase & " Test" & @CRLF)

			$username = "root"
			$password = "cdrouter"
			$_plink_logging = True ; Turn Logging ON (default is off)
			$_plink_display_messages = True ; Turn Screen Messages ON (default is on)
			$_plink_display_message_time = 5 ; Display message for 5 secs (default 1 sec)
			$cdripa = _GUICtrlIpAddress_Get($cdrIP)
			ConsoleWrite(@CR & "$cdripa ....." & $cdripa & @CR)
			$_plink_loc = @WorkingDir & "\plink.exe"
			$_plinkserver = $cdripa

			;_Start_plink($_plink_loc, $_plinkserver)
			For $try_login=1 to 5
				$_plinkhandle = _Start_plink(@WorkingDir & "\plink.exe", $cdripa)
				_Init_plink_log(@WorkingDir & "\plink.log")
				$loginreturn = _Expect("login as:")
				If $loginreturn = 1 Then
					ExitLoop
				EndIf
				_logs("No matched text found!" & @CRLF)
			Next
			_logs("login CDRouter as root" & @CRLF)

			If $loginreturn = "" Then
				_logs("Error!!!! Please make sure you can access CDRouter and then run the test again!" & @CRLF)
				Return 0
			Else
	;~ 			sleep(2000)
				_SayPlus("root")

				_ExpectTimed("root@" & $cdripa & "'s password:", 60000)
				_SayPlus($password)
				_logs("sending password ********" & @CRLF)

				$begin1 = TimerInit()
				Sleep(2000)
				_logs("sending command buddyweb -package~" & @CRLF)
				_SayPlus($puttycommand)
				$buddyid = _Collect_stdout(40000)
				_logs("getting buddyweb jobid..." & @CRLF)
				ConsoleWrite(@CR & "######################collected output is ###############################" & @CR & $buddyid & @CR & "############################## end ################" & @CR)
				Local $buddyidreplaceda = StringReplace($buddyid, @CRLF, "")
				$buddyidreplacedb = StringRegExpReplace($buddyidreplaceda, "\e", " ")
				$buddyidreplacedc = StringRegExpReplace($buddyidreplacedb, "\a", " ")
				$buddyidreplacedd = StringRegExpReplace($buddyidreplacedc, "]0;", " ")
				$buddyidreplaced = StringStripWS($buddyidreplacedd, 8)
				ConsoleWrite(@CR & "######################modified collected output is ###############################" & @CR & $buddyidreplaced & @CR & "############################## end ################" & @CR)

				Local $aArray1 = _StringBetween($buddyidreplaced, '-n"', "Package")
	;~ 			consolewrite(@CR&"array1 is " &$aArray1[0]&@CR)
				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
	;~ 			################################################################## 處理 buddyid
					$Number = StringRegExp($cookievalue, _
							'([0-9]{1,5})', 1)
				Else
					_logs("Unable to find CDRouter jobid!" & @CRLF)
					Return 0
				EndIf
				If $cookievalue = "" Then
					_logs("No CDRouter jobid found!" & @CRLF)
					Return 0
				EndIf
	;~ 	################################################################## 處理 buddyid
				$buddyida = $Number[0]
				ConsoleWrite(@CR & "buddyid" & @CR & "-----" & $buddyida & "-----" & @CR)
	;~ 	##################################################################
				IPv6_autodetect()
				If $testcase = "AutoDetect 6rd" Then
					$sleeptime=180
				else
					$sleeptime=120
				EndIf
				For $runtime = 1 To $sleeptime
					If GUICtrlRead($stop) = $GUI_CHECKED Then
						ExitLoop
					EndIf
					Sleep(1000)
					ProgressSet($runtime * (100 / $sleeptime))
;~ 				GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
;~ 				GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
				Next
;~ 				GUICtrlDelete($Progress1)
;~ 				GUICtrlDelete($progress_lable)
				ProgressSet(100, "Done!")
				ProgressOff()
				If $httpauth = "OAuth1" Then
					$tempresult = oauthget_IPv6_autodetect()
				Else
					$tempresult = get_IPv6_autodetect()
				EndIf

				Switch $testcase
					Case "AutoDetect PassThrough"
						If $tempresult = "Pass Through" or $tempresult = "pass_through" Then
							GUICtrlSetData($passthrough_result, $tempresult& " -- Pass")
							GUICtrlSetColor(-1, $COLOR_BLUE)
						Else
							GUICtrlSetData($passthrough_result, $tempresult& " -- Fail")
							GUICtrlSetColor(-1, $COLOR_RED)
						EndIf

					Case "AutoDetect DHCP"
						If $tempresult = "DHCP" Then
							GUICtrlSetData($dhcp_detect_result, $tempresult& " -- Pass")
							GUICtrlSetColor(-1, $COLOR_BLUE)
						Else
							GUICtrlSetData($dhcp_detect_result, $tempresult& " -- Fail")
							GUICtrlSetColor(-1, $COLOR_RED)
						EndIf

					Case "AutoDetect AutoConfig"
						If $tempresult = "Auto Config" or $tempresult = "auto_config" Then
							GUICtrlSetData($autoconfig_result, $tempresult& " -- Pass")
							GUICtrlSetColor(-1, $COLOR_BLUE)
						Else
							GUICtrlSetData($autoconfig_result, $tempresult& " -- Fail")
							GUICtrlSetColor(-1, $COLOR_RED)
						EndIf

					Case "AutoDetect 6to4"
						If $tempresult = "6to4 Tunnel" or $tempresult = "6to4_tunnel" Then
							GUICtrlSetData($6to4_dectect_result, $tempresult& " -- Pass")
							GUICtrlSetColor(-1, $COLOR_BLUE)
						Else
							GUICtrlSetData($6to4_dectect_result, $tempresult& " -- Fail")
							GUICtrlSetColor(-1, $COLOR_RED)
						EndIf

					Case "AutoDetect 6rd"
						If $tempresult = "6rd Tunnel" or $tempresult = "6rd_tunnel" Then
							GUICtrlSetData($6rd_dectect_result, $tempresult& " -- Pass")
							GUICtrlSetColor(-1, $COLOR_BLUE)
						Else
							GUICtrlSetData($6rd_dectect_result, $tempresult& " -- Fail")
							GUICtrlSetColor(-1, $COLOR_RED)
						EndIf

				EndSwitch

	;~ 	##################################################################

				$proggui = GUICtrlCreateProgress(10, 600, 500, 50, $PBS_MARQUEE)
				_ProgressMarquee_Start($proggui)
				$Font = "Comic Sans MS"
				$text1 = GUICtrlCreateLabel("CDRouter Run ...", 520, 615, 200, 50)
				GUICtrlSetFont(-1, 10, 400, 2, $Font)
				GUICtrlSetColor($text1, 0x0033ff)
				_logs("running CDRouter test with type " & $testcase & " id " & $buddyida & @CRLF)
				Sleep(3000)
				$dif = TimerDiff($begin1)
				_logs("CDRouter Run ..." & @CRLF)

	;~ 			GUICtrlSetData($testtime,"Run Time: "&Int(Ceiling($dif/1000))& " seconds"&@CRLF,1)
;~ 				$passtime = Int(Ceiling($dif / 1000))

				For $i = 1 To 57600
					;$percent=($i/144)
					If GUICtrlRead($stop) = $GUI_CHECKED Then
						GUICtrlSetData($proggui, 100)
						$dif = TimerDiff($begin1)
						_logs("Stop Test!! " & @TAB & _string2time(Ceiling($dif / 1000)) & @CRLF)
						ExitLoop
					EndIf
;~ 					$passtimea = $passtime + $i

					Select
						Case Mod($i, 60) = 0
							_SayPlus("buddyweb -status " & $buddyida & @CRLF)
							$output_buffer_f = _ExpectTimed("ERROR", 3000)
							ConsoleWrite("output_buffer 1 = " & $output_buffer_f & @CRLF)
							If $output_buffer_f <> "" Then
								ConsoleWrite(@CR & "Find ERROR " & @CR & "will exit loop " & $output_buffer_f & @CR)
								ExitLoop
							Else
								Sleep(1)
							EndIf
							_SayPlus("buddyweb -status " & $buddyida & @CRLF)
							$output_buffer_f = _ExpectTimed("no-such-job", 3000)
							ConsoleWrite("output_buffer 2 = " & $output_buffer_f & @CRLF)
							If $output_buffer_f <> "" Then
								ConsoleWrite(@CR & "No such job " & @CR & "will exit loop " & $output_buffer_f & @CR)
								ExitLoop
							Else
								Sleep(1)
							EndIf

						Case Mod($i, 30) = 0
							_SayPlus("buddyweb -status " & $buddyida)
							;$output_buffer_r=_ExpectTimed("running",2000)
							$output_buffer_f = _ExpectTimed("finished", 2000)
							If $output_buffer_f = "" Then
								ConsoleWrite(@CR & "unable to find return value finished" & @CR & "will wait another sec " & $output_buffer_f & @CR)
							Else
								$dif = TimerDiff($begin1)
								_logs("Job Finished!! " & @TAB & _string2time(Ceiling($dif / 1000)) & @CRLF)
								ConsoleWrite(@CR & "job finished" & @CR & "will go out " & $output_buffer_f & @CR)
								GUICtrlSetData($proggui, 100)
								ExitLoop
							EndIf
					EndSelect
					Sleep(1000)
				Next
				_Plink_close(); shutdown plink session
				_Plink_close_logfile($_plink_logfile_handle);shutdown log file
				_ProgressMarquee_Stop($proggui, True)
				_logs("CDRouter End ")
			EndIf
		EndIf
		GUICtrlDelete($text1)
		GUICtrlDelete($proggui)
	EndIf
EndFunc   ;==>cdrrun

Func IPv6_autodetect()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "IPv6 Auto Detect"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		$lsubmit = loadini($funcpage, 4)
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc   ;==>IPv6_Setup

Func get_IPv6_autodetect()
	$dutip = _GUICtrlIpAddress_Get($dutIPnow)
	;Start send HTTP get
	$username = loadini("Account Password", 1)
	$password = loadini("Account Password", 2)
	$auth1 = loadini("Account Password", 3)
	$lreferer = loadini("Get Auto Detect", 1)
	$refererweb = "http://" & $dutip & $lreferer
	$checkpage = $lreferer
	$x = 0
	$j = 0
	If String($day_after_login) = 'Yes' Then
		If $cookie = "" Then $cookie = day_after()
		For $j = 1 To 1
			$hw_open = _WinHttpOpen($User_Agent)
			; Syntax.........: _WinHttpConnect($hSession, $sServerName [, $iServerPort = Default ])
			$hw_connect = _WinHttpConnect($hw_open, $dutip)
			;For Netgear, it must goto index.htm first
			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
			_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
			_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
			_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&"http://"& $dutip & $lreferer)
			_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
			_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)
			$httpreturnvalue=_WinHttpReadData($h_openRequest,0,16777215)
			Sleep(1000)
			$cookiepos = StringInStr($httpreturnvalue, "connection_type =")
			consolewrite(@CR&"cookiepos value is = "&$cookiepos&@CR)
			If $cookiepos = 0 Or $cookiepos = 1 Then
;~ 				MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'connection_type = "','"')
				If $aArray1 = 0 Then
					_logs("Can't get IPv6 page" & @CRLF)
				Else
					$cookievalue = $aArray1[0]
					_logs("IPv6 Detect resule = " & $cookievalue & @CRLF)
					Return $cookievalue
				EndIf

			EndIf
		Next
	Else
		For $j = 1 To 1
			If $base64_auth_token = "Yes" Then
				;#############################################################################
				$hw_open = _WinHttpOpen($User_Agent)
				$hw_connect = _WinHttpConnect($hw_open, $dutip)
				$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
				_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
				_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
				_WinHttpReceiveResponse($h_openRequest)
				$header=_WinHttpQueryHeaders($h_openRequest)
				Sleep(1000)

				$acookie = _StringBetween($header, "Set-Cookie: ",";")
				consolewrite("$header ==>" & $acookie[0] & @CRLF)
				$auth_token_temp = $acookie[0]

				$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
				_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
				_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
				_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "& $acookie[0])
				_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
				_WinHttpReceiveResponse($h_openRequest)
				$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215)
			Else
				$hw_open = _WinHttpOpen($User_Agent)
				; Syntax.........: _WinHttpConnect($hSession, $sServerName [, $iServerPort = Default ])
				$hw_connect = _WinHttpConnect($hw_open, $dutip)
				;For Netgear, it must goto index.htm first
				$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
				_WinHttpSetCredentials($h_openRequest, $WINHTTP_AUTH_TARGET_SERVER, $WINHTTP_AUTH_SCHEME_BASIC, $username, $password)
				_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
				_WinHttpReceiveResponse($h_openRequest)
				$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215)
			EndIf
	;~	consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
			Sleep(1000)
	;~ 	If StringInStr($httpreturnvalue, "Firmware Version")<>0 Then
			$cookiepos = StringInStr($httpreturnvalue, "connection_type =")
			 consolewrite(@CR&"cookiepos value is = "&$cookiepos&@CR)
	;~ 			consolewrite("return = "& $httpreturnvalue&@CRLF)
	;~  EndIf
			If $cookiepos = 0 Or $cookiepos = 1 Then
;~ 				MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'connection_type = "','"')
				If $aArray1 = 0 Then
					_logs("Region : Can't get IPv6 page" & @CRLF)
				Else
					$cookievalue = $aArray1[0]
					_logs("IPv6 Detect resule = " & $cookievalue & @CRLF)
					Return $cookievalue
				EndIf
			EndIf
		Next
	EndIf
	_WinHttpReceiveResponse($h_openRequest)
	_WinHttpReadData($h_openRequest, 0, 16777215)
	_WinHttpCloseHandle($h_openRequest)
	_WinHttpCloseHandle($hw_connect)
	_WinHttpCloseHandle($hw_open)

EndFunc   ;==>get_IPv6_autodetect

Func clear_gui3()
	GUICtrlSetData($passthrough_result, "")
	GUICtrlSetData($dhcp_detect_result, "")
	GUICtrlSetData($autoconfig_result, "")
	GUICtrlSetData($6to4_dectect_result, "")
	GUICtrlSetData($6rd_dectect_result, "")
EndFunc   ;==>clear_gui3

Func telnet_reboot()
	If GUICtrlRead($Telnet_debug) = $GUI_CHECKED Then
		telnetonoff("Enable")
	ElseIf GUICtrlRead($Telnet_cmd) = $GUI_CHECKED Then
		telnetonoff_cmd()
	EndIf
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$account = loadini("Account Password", 1)
		$password = loadini("Account Password", 2)
		BlockInput(1)
		$telac = loadini("Telnet Setup", 6)
		$telpw = loadini("Telnet Setup", 7)
		Run("telnet " & $Now_IP)
		Sleep(2000)
		If WinExists("Telnet") Then
			If $telac = "yes" Then
				WinWaitActive("Telnet " & $Now_IP)
				Send($account&"{Enter}")
				Sleep(500)
			EndIf
			If $telpw = "yes" Then
				WinWaitActive("Telnet " & $Now_IP)
				Send($password&"{Enter}")
				Sleep(500)
			EndIf
			WinWaitActive("Telnet " & $Now_IP)
			Send("reboot{Enter}")
			Sleep(500)
			WinClose("Telnet")
			BlockInput(0)
		Else
			_logs("Can't telnet to DUT." & @CRLF)
			BlockInput(0)
		EndIf
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$sleeptime = loadini("Reboot", 3)
		For $runtime = 1 To $sleeptime
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			Sleep(1000)
			GUICtrlSetData($Progress1, $runtime*(100/$sleeptime))
			GUICtrlSetData($progress_lable, "Reboot Waiting..."&($sleeptime-$runtime)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)

	EndIf

EndFunc   ;==>telnet_reboot

Func comm_reboot()
	$CMPort = StringReplace(GUICtrlRead($console_port), "COM", "")
	_CommSetPort($CMPort, $sportSetError, $CmBoBaud, $CmboDataBits, $CmBoParity, $CmBoStop, $setflow)
	If @error Then
		MsgBox(16, "Error!", "Can't connect to Arduino on port - " & $CMPort & @CR & "Please close other console tools.")
	Else
		_CommSendString(@CR)
	;~ 	$c = _Commgetstring()
		_CommSendString("reboot"&@CR)
		Sleep(100)
		$c = _Commgetstring()
		_logs($c&@CR)
		_CommClosePort()
	EndIf

EndFunc   ;==>comm_reboot

Func base64($vCode, $bEncode = True, $bUrl = False)

    Local $oDM = ObjCreate("Microsoft.XMLDOM")
    If Not IsObj($oDM) Then Return SetError(1, 0, 1)

    Local $oEL = $oDM.createElement("Tmp")
    $oEL.DataType = "bin.base64"

    If $bEncode then
        $oEL.NodeTypedValue = Binary($vCode)
        If Not $bUrl Then Return $oEL.Text
        Return StringReplace(StringReplace(StringReplace($oEL.Text, "+", "-"),"/", "_"), @LF, "")
    Else
        If $bUrl Then $vCode = StringReplace(StringReplace($vCode, "-", "+"), "_", "/")
        $oEL.Text = $vCode
        Return $oEL.NodeTypedValue
    EndIf

EndFunc ;==>base64
#cs
; User32.dll
Func _Base64Decode($Data)
	Local $Opcode = "0xC81000005356578365F800E8500000003EFFFFFF3F3435363738393A3B3C3DFFFFFF00FFFFFF000102030405060708090A0B0C0D0E0F10111213141516171819FFFFFFFFFFFF1A1B1C1D1E1F202122232425262728292A2B2C2D2E2F303132338F45F08B7D0C8B5D0831D2E9910000008365FC00837DFC047D548A034384C0750383EA033C3D75094A803B3D75014AB00084C0751A837DFC047D0D8B75FCC64435F400FF45FCEBED6A018F45F8EB1F3C2B72193C7A77150FB6F083EE2B0375F08A068B75FC884435F4FF45FCEBA68D75F4668B06C0E002C0EC0408E08807668B4601C0E004C0EC0208E08847018A4602C0E00624C00A46038847028D7F038D5203837DF8000F8465FFFFFF89D05F5E5BC9C21000"

	Local $CodeBuffer = DllStructCreate("byte[" & BinaryLen($Opcode) & "]")
	DllStructSetData($CodeBuffer, 1, $Opcode)

	Local $Ouput = DllStructCreate("byte[" & BinaryLen($Data) & "]")
	Local $Ret = DllCall("user32.dll", "int", "CallWindowProc", "ptr", DllStructGetPtr($CodeBuffer), _
													"str", $Data, _
													"ptr", DllStructGetPtr($Ouput), _
													"int", 0, _
													"int", 0)

	Return BinaryMid(DllStructGetData($Ouput, 1), 1, $Ret[0])
EndFunc   ;==>_Base64Decode

Func _Base64Encode($Data, $LineBreak = 76)
	Local $Opcode = "0x5589E5FF7514535657E8410000004142434445464748494A4B4C4D4E4F505152535455565758595A6162636465666768696A6B6C6D6E6F707172737475767778797A303132333435363738392B2F005A8B5D088B7D108B4D0CE98F0000000FB633C1EE0201D68A06880731C083F901760C0FB6430125F0000000C1E8040FB63383E603C1E60409C601D68A0688470183F90176210FB6430225C0000000C1E8060FB6730183E60FC1E60209C601D68A06884702EB04C647023D83F90276100FB6730283E63F01D68A06884703EB04C647033D8D5B038D7F0483E903836DFC04750C8B45148945FC66B80D0A66AB85C90F8F69FFFFFFC607005F5E5BC9C21000"

	Local $CodeBuffer = DllStructCreate("byte[" & BinaryLen($Opcode) & "]")
	DllStructSetData($CodeBuffer, 1, $Opcode)

	$Data = Binary($Data)
	Local $Input = DllStructCreate("byte[" & BinaryLen($Data) & "]")
	DllStructSetData($Input, 1, $Data)

	$LineBreak = Floor($LineBreak / 4) * 4
	Local $OputputSize = Ceiling(BinaryLen($Data) * 4 / 3)
	$OputputSize = $OputputSize + Ceiling($OputputSize / $LineBreak) * 2 + 4
ConsoleWrite("$OputputSize = " & $OputputSize &@CRLF)
	Local $Ouput = DllStructCreate("char[" & $OputputSize & "]")
	DllCall("user32.dll", "none", "CallWindowProc", "ptr", DllStructGetPtr($CodeBuffer), _
													"ptr", DllStructGetPtr($Input), _
													"int", BinaryLen($Data), _
													"ptr", DllStructGetPtr($Ouput), _
													"uint", $LineBreak)
	Return DllStructGetData($Ouput, 1)
EndFunc   ;==>_Base64Encode

;Crypt32.dll
Func ___Base64Encode($Data)

    $input = Binary($Data)
    Local $struct = DllStructCreate("byte[" & BinaryLen($Data) & "]")
    DllStructSetData($struct, 1, $Data)
    Local $strc = DllStructCreate("int")
    Local $a_Call = DllCall("Crypt32.dll", "int", "CryptBinaryToString", _
            "ptr", DllStructGetPtr($struct), _
            "int", DllStructGetSize($struct), _
            "int", 1, _
            "ptr", 0, _
            "ptr", DllStructGetPtr($strc))

    If @error Or Not $a_Call[0] Then
        Return SetError(1, 0, "") ; error calculating the length of the buffer needed
    EndIf
    Local $a = DllStructCreate("char[" & DllStructGetData($strc, 1) & "]")
    $a_Call = DllCall("Crypt32.dll", "int", "CryptBinaryToString", _
            "ptr", DllStructGetPtr($struct), _
            "int", DllStructGetSize($struct), _
            "int", 1, _
            "ptr", DllStructGetPtr($a), _
            "ptr", DllStructGetPtr($strc))

    If @error Or Not $a_Call[0] Then
        Return SetError(2, 0, ""); error encoding
    EndIf
    Return DllStructGetData($a, 1)

EndFunc   ;==>_Base64Encode

Func ___Base64Decode($Data)

    Local $struct = DllStructCreate("int")
    Local $a_Call = DllCall("Crypt32.dll", "int", "CryptStringToBinary", _
            "str", $Data, _
            "int", 0, _
            "int", 1, _
            "ptr", 0, _
            "ptr", DllStructGetPtr($struct, 1), _
            "ptr", 0, _
            "ptr", 0)

    If @error Or Not $a_Call[0] Then
        Return SetError(1, 0, "") ; error calculating the length of the buffer needed
    EndIf
    Local $a = DllStructCreate("byte[" & DllStructGetData($struct, 1) & "]")
    $a_Call = DllCall("Crypt32.dll", "int", "CryptStringToBinary", _
            "str", $Data, _
            "int", 0, _
            "int", 1, _
            "ptr", DllStructGetPtr($a), _
            "ptr", DllStructGetPtr($struct, 1), _
            "ptr", 0, _
            "ptr", 0)

    If @error Or Not $a_Call[0] Then
        Return SetError(2, 0, ""); error decoding
    EndIf
    Return DllStructGetData($a, 1)

EndFunc   ;==>_Base64Decode
#ce
Func _checkauth()
	$username=loaditem("Account Password", "Name")
	$password=loaditem("Account Password", "Password")
	$auth=loaditem("Account Password", "auth")
;~ 	If $auth = _Base64Encode($username &":"&$password) Then
	If $auth = base64($username &":"&$password) Then
		ConsoleWrite("Auth Check OK!!" & @CRLF)
	Else
;~ 		IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Account Password", "auth", _Base64Encode($username &":"&$password))
		IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Account Password", "auth", base64($username &":"&$password))
		ConsoleWrite("Test Save!!" & @CRLF)
	EndIf
EndFunc   ;==>_checkauth

Func _check_cdrouter_ip()
	$cdrip_temp	= "192.168.15.23"
	For $ipcheck = 1 to 3
		$cdripa = _GUICtrlIpAddress_Get($cdrIP)
		$iping=ping ($cdripa,250)
		If $iping Then
			$test = 1
			ExitLoop
		Else
			$cdrip_temp	= InputBox("Create", "Enter CDRouter IP address.", $cdrip_temp, "")
			ConsoleWrite($cdrip_temp & @CRLF)
			$iping = Ping($cdrip_temp, 250)
			If $iping Then
				_GUICtrlIpAddress_Set ($cdrIP, $cdrip_temp)
			Else
				MsgBox(0, "Error", "Please check CDRouter IP Address.")
			EndIf
		EndIf
		$test = 0
	Next
	Return $test
EndFunc   ;==>_check_cdrouter_ip

Func _logs($text)
	$chr_max=StringLen(GUICtrlRead($testtime))
	ConsoleWrite("chr = " & $chr_max & @CRLF)
	If $chr_max < 10000 Then
		GUICtrlSetData($testtime, $text, 1)
	Else
		GUICtrlSetData($testtime, $text, 1)
		$atext = GUICtrlRead($testtime)
		$btext=StringSplit($atext,Chr(13))
		$ctext=""
		For $itext = 10 to $btext[0]
			$ctext = $ctext & @CR &$btext[$itext]
		Next
		$ctext=StringStripWS($ctext, 1)
		$ctext=StringStripWS($ctext, 2)
		GUICtrlSetData($testtime,"")
		GUICtrlSetData($testtime, $ctext & @CRLF, 1)
	EndIf

EndFunc	  ;==>_logs

Func time2file()
	$timenow=String(_NowCalc())
	$time2file=StringReplace($timenow,"/","")
	$time2file=StringReplace($time2file,":","")
	$time2file=StringReplace($time2file," ","")
	ConsoleWrite("File Name = "&$time2file&@CRLF)
	Return $time2file
EndFunc	  ;==>time2file

Func exitsave()
	If GUICtrlRead($modelname) = "" Then
		ConsoleWrite("No Save" & @CRLF)
	Else
		; save support remote management
		If GUICtrlRead($support_rm) = $GUI_CHECKED Then
			$val=1
		Else
			$val=0
		EndIf
		If IniRead("Netgear-" & GUICtrlRead($modelname) & ".ini", "Support", "Remote Management", "") <> $val Then
			ConsoleWrite("SAVE INI" &@CRLF)
			IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Support", "Remote Management", $val)
		EndIf
		; save console port
		If GUICtrlRead($Telnet_ttl) = $GUI_CHECKED Then
			If IniRead("Netgear-" & GUICtrlRead($modelname) & ".ini", "DUT IP", "Console port", "") <> GUICtrlRead($console_port) Then
				ConsoleWrite("Save Console Port!!" &@CRLF)
				IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "DUT IP", "Console port", GUICtrlRead($console_port))
			EndIf
		EndIf
		; save support RIP auth
		If GUICtrlRead($support_rip_auth) = $GUI_CHECKED Then
			$val=1
		Else
			$val=0
		EndIf
	;~ 	ConsoleWrite("RIP auth ===> " & $val &@CRLF)
		If IniRead("Netgear-" & GUICtrlRead($modelname) & ".ini", "Support", "RIP authentication", "") <> $val Then
	;~ 		ConsoleWrite("SAVE RIP auth INI" &@CRLF)
			IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Support", "RIP authentication", $val)
		EndIf
		; save support Option 60/61
		If GUICtrlRead($support_option6061) = $GUI_CHECKED Then
			$val=1
		Else
			$val=0
		EndIf
		If IniRead("Netgear-" & GUICtrlRead($modelname) & ".ini", "Support", "Option6061", "") <> $val Then
			IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Support", "Option6061", $val)
		EndIf

		If IniRead("Netgear-" & GUICtrlRead($modelname) & ".ini", "Support", "httpauth", "") = "" Then
			IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Support", "httpauth", "Base64")
			ConsoleWrite("Save Base64"&@CRLF)
		EndIf

		If $day_after_login ="" Then
			IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Support", "day after login", "No")
			ConsoleWrite("Save day after login"&@CRLF)
		EndIf

		If $ssologin ="" Then
			IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Support", "SSO login", "No")
			ConsoleWrite("Save SSO login"&@CRLF)
		EndIf
	EndIf
EndFunc   ;==>exitsave

Func http_on()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$httpd_conf=loaditem("http on","lighttp_conf")
		$httpd_temp=loaditem("http on","lighttp_temp")
		$start=loaditem("http on","start")
		$end=loaditem("http on","end")
		$httpon_ver=loaditem("http on","version")
		ConsoleWrite("Start = " & $start &" , End = " & $end & @CRLF)
		$delay=loaditem("http on","delay")
		If $delay = "" Then
			 $delay = 300
			 IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "http on", "delay", "300")
		EndIf
		$CMPort = StringReplace(GUICtrlRead($console_port), "COM", "")
		_CommSetPort($CMPort, $sportSetError, $CmBoBaud, $CmboDataBits, $CmBoParity, $CmBoStop, $setflow)
		If @error Then
			MsgBox(16, "Error!", "Can't connect to Arduino on port - " & $CMPort & @CR & "Please close other console tools.")
		Else
			_CommSendString(@CR&@CR)
			Sleep($delay)
			; sed -i '2ilang:xxx' 檔名  ==> '2i' 第二行
			_CommSendString("sed '"&$start&","&$end&"d' " & $httpd_conf & " >> "& $httpd_temp & @CR)
			Sleep($delay)
			$c = _Commgetstring()
			_logs($c&@CR)
			If $httpon_ver = 1 Then
				Sleep($delay)
				_CommSendString("killall lighttpd"&@CR)
				Sleep($delay)
				$d = _Commgetstring()
				_logs($d&@CR)
			EndIf
			Sleep($delay)
			_CommSendString("cp " & $httpd_temp & " " & $httpd_conf & @CR)
			Sleep($delay)
			$d = _Commgetstring()
			_logs($d&@CR)

			Switch $httpon_ver
				case 1
					Sleep($delay)
					_CommSendString("/usr/sbin/lighttpd -f " & $httpd_conf & @CR)
					Sleep($delay)
					$d = _Commgetstring()
					_logs($d&@CR)

				Case 2
					Sleep($delay)
					_CommSendString("mv ./etc/dnilighttpd/conf.d/10-redirect.conf /tmp/" & @CR)
					Sleep($delay)
					$d = _Commgetstring()
					_logs($d&@CR)
					Sleep($delay)
					_CommSendString("/etc/monit.rc/dnilighttpd.init restart" & @CR)
					Sleep($delay)
					$d = _Commgetstring()
					_logs($d&@CR)

			EndSwitch

			_CommClosePort()
		EndIf
	EndIf
EndFunc   ;==>http_on

Func checkinifile()
	$model = GUICtrlRead($modelname)
	If $model = "" Then
	Else
;~ 		LAN MAC=LAN MAC :
		$lanmac_temp = IniRead("Netgear-" & $model & ".ini", "hidden_info", "LAN MAC","")
		If $lanmac_temp = "" Then
			IniWrite("Netgear-" & $model & ".ini", "hidden_info", "LAN MAC", "LAN MAC :")
			ConsoleWrite("write" &@CRLF)
		EndIf
	EndIf
EndFunc

Func inicheck()
;~ 	ConsoleWrite(" GO !!!!!!!!!!!!!!!!!!!!" & @CRLF)
	If FileReadLine("Netgear-" & GUICtrlRead($modelname) & ".ini", 2) = ('') Then
		MsgBox(0, "Error", "Error, not found configure files!!" & @CRLF & @CRLF & "The first used tool please configure and save.")
	Else
;~ 		LAN MAC=LAN MAC :
		$lanmac_temp = IniRead("Netgear-" & GUICtrlRead($modelname) & ".ini", "hidden_info", "LAN MAC","")
		If $lanmac_temp = "" Then
			IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "hidden_info", "LAN MAC", "LAN MAC :")
			ConsoleWrite("write" &@CRLF)
		EndIf

;~ 		Port Trigger
		$pt_cycle_temp = loaditem("Port Trigger", "cycle")
		If $pt_cycle_temp <> "4" Then
			ConsoleWrite("Port Trigger ==> cycle 4 / submit3"&@CRLF)
			IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Port Trigger", "cycle","4")
			IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Port Trigger", "submit3", "submit_flag=triggering_add&service_ip=any&hidden_pt_name=&pt_name=test4&src_ip_type=Any&pt_type=TCP&pt_port=23&in_port_type=TCP&in_port_start=80&in_port_end=80")
		EndIf

;~ 		Forwarding T38550
		$t38550temp = loaditem("Forwarding T38550", "webpage")
		If $t38550temp = "" Then
			IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Forwarding T38550", "webpage", "/apply.cgi?/forwarding.htm timestamp=")
			IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Forwarding T38550", "referweb", "/forwarding.htm")
			IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Forwarding T38550", "cycle", "3")
			IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Forwarding T38550", "submit0", "submit_flag=forwarding_hidden_add&select_edit=&select_edit_num=&select_del=&select_del_num=&hidden_service_name=FTP&hidden_protocol=TCP&hidden_external_portstart=20&hidden_external_portend=21&hidden_internal_portstart=20&hidden_internal_portend=21&service_ip=192.168.1.211&serflag=0&real_select=&hidden_same_range=1&serv_type=pf&svs_gm=FTP&SV_IP1=192&SV_IP2=168&SV_IP3=1&SV_IP4=211&Add=Add")
			IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Forwarding T38550", "submit1", "submit_flag=forwarding_hidden_add&select_edit=&select_edit_num=&select_del=&select_del_num=&hidden_service_name=HTTP&hidden_protocol=TCP&hidden_external_portstart=80&hidden_external_portend=80&hidden_internal_portstart=80&hidden_internal_portend=80&service_ip=192.168.1.212&serflag=0&real_select=&hidden_same_range=1&serv_type=pf&svs_gm=HTTP&SV_IP1=192&SV_IP2=168&SV_IP3=1&SV_IP4=212&Add=Add")
			IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Forwarding T38550", "submit2", "submit_flag=forwarding_hidden_add&select_edit=&select_edit_num=&select_del=&select_del_num=&hidden_service_name=Telnet&hidden_protocol=TCP&hidden_external_portstart=23&hidden_external_portend=23&hidden_internal_portstart=23&hidden_internal_portend=23&service_ip=192.168.1.213&serflag=0&real_select=&hidden_same_range=1&serv_type=pf&svs_gm=Telnet&SV_IP1=192&SV_IP2=168&SV_IP3=1&SV_IP4=213&Add=Add")
			IniWrite("Netgear-" & GUICtrlRead($modelname) & ".ini", "Forwarding T38550", "sleep", "3")
		EndIf

;~ 		Forwarding CoExist
		$vartitle = IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini", "Forwarding CoExist")
		If @error Then
			ConsoleWrite("No Data" &@CRLF)
		Else
			For $i=1 to $vartitle[0][0]
				$uu1 = String($vartitle[$i][0])
				$dd1 = String($vartitle[$i][1])
				For $j= 1 to 7
					If $uu1 = "PF0"& $j Then
						$cc = "submit"& $j-1
						ConsoleWrite( $uu1 &" ===> " & $cc &@CRLF)
						IniWrite("Netgear-" & $model & ".ini", "Forwarding CoExist", $cc, $dd1)
						IniDelete("Netgear-" & $model & ".ini", "Forwarding CoExist", $uu1)
					EndIf
				Next
			Next
			$sleep = loaditem("Forwarding CoExist","sleep")
			If $sleep = "" Then
				IniWrite("Netgear-" & $model & ".ini", "Forwarding CoExist", "sleep", "3")
			EndIf
		EndIf

;~ 		Port Trigger CoExist
		$vartitle = IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini", "Port Trigger CoExist")
		If @error Then
			ConsoleWrite("No Data" &@CRLF)
		Else
			For $i=1 to $vartitle[0][0]
				$uu1 = String($vartitle[$i][0])
				$dd1 = String($vartitle[$i][1])
				For $j= 1 to 12
					If $j < 10 Then
						If $uu1 = "PT0"& $j Then
							$cc = "submit"& $j-1
							ConsoleWrite( $uu1 &" ===> " & $cc &@CRLF)
							IniWrite("Netgear-" & $model & ".ini", "Port Trigger CoExist", $cc, $dd1)
							IniDelete("Netgear-" & $model & ".ini", "Port Trigger CoExist", $uu1)
						EndIf
					Else
						If $uu1 = "PT"& $j Then
							$cc = "submit"& $j-1
							ConsoleWrite( $uu1 &" ===> " & $cc &@CRLF)
							IniWrite("Netgear-" & $model & ".ini", "Port Trigger CoExist", $cc, $dd1)
							IniDelete("Netgear-" & $model & ".ini", "Port Trigger CoExist", $uu1)
						EndIf
					EndIf
				Next
			Next
			$sleep = loaditem("Port Trigger CoExist","sleep")
			If $sleep = "" Then
				IniWrite("Netgear-" & $model & ".ini", "Port Trigger CoExist", "sleep", "3")
			EndIf
		EndIf

;~ 		Static Routes
		$vartitle = IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini", "Static Routes")
		If @error Then
			ConsoleWrite("No Data" &@CRLF)
		Else
			For $i=1 to $vartitle[0][0]
				$uu1 = String($vartitle[$i][0])
				$dd1 = String($vartitle[$i][1])
				If $uu1 = "submit0" Then ExitLoop
				For $j= 1 to 2
					If $uu1 = "submit"& $j Then
						$cc = "tmp"& $j
						ConsoleWrite( $uu1 &" ===> " & $cc &@CRLF)
						IniWrite("Netgear-" & $model & ".ini", "Static Routes", $cc, $dd1)
						IniDelete("Netgear-" & $model & ".ini", "Static Routes", $uu1)
					EndIf
				Next
			Next
		EndIf
		If $uu1 <> "submit0" Then
			$vartitle = IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini", "Static Routes")
			If @error Then
				ConsoleWrite("No Data" &@CRLF)
			Else
				For $i=1 to $vartitle[0][0]
					$uu1 = String($vartitle[$i][0])
					$dd1 = String($vartitle[$i][1])
					If $uu1 = "submit0" Then ExitLoop
					For $j= 1 to 2
						If $uu1 = "tmp"& $j Then
							$cc = "submit"& $j-1
							ConsoleWrite( $uu1 &" ===> " & $cc &@CRLF)
							IniWrite("Netgear-" & $model & ".ini", "Static Routes", $cc, $dd1)
							IniDelete("Netgear-" & $model & ".ini", "Static Routes", $uu1)
						EndIf
					Next
				Next
			EndIf
		EndIf
;~ 		Add VLAN
		$vartitle = IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini", "Add VLAN")
		If @error Then
			ConsoleWrite("No Data" &@CRLF)
		Else
			For $i=1 to $vartitle[0][0]
				$uu1 = String($vartitle[$i][0])
				$dd1 = String($vartitle[$i][1])
				If $uu1 = "submit0" Then ExitLoop
				For $j= 1 to 2
					If $uu1 = "submit"& $j Then
						$cc = "tmp"& $j
						ConsoleWrite( $uu1 &" ===> " & $cc &@CRLF)
						IniWrite("Netgear-" & $model & ".ini", "Add VLAN", $cc, $dd1)
						IniDelete("Netgear-" & $model & ".ini", "Add VLAN", $uu1)
					EndIf
				Next
			Next
		EndIf
		If $uu1 <> "submit0" Then
			$vartitle = IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini", "Add VLAN")
			If @error Then
				ConsoleWrite("No Data" &@CRLF)
			Else
				For $i=1 to $vartitle[0][0]
					$uu1 = String($vartitle[$i][0])
					$dd1 = String($vartitle[$i][1])
					If $uu1 = "submit0" Then ExitLoop
					For $j= 1 to 2
						If $uu1 = "tmp"& $j Then
							$cc = "submit"& $j-1
							ConsoleWrite( $uu1 &" ===> " & $cc &@CRLF)
							IniWrite("Netgear-" & $model & ".ini", "Add VLAN", $cc, $dd1)
							IniDelete("Netgear-" & $model & ".ini", "Add VLAN", $uu1)
						EndIf
					Next
				Next
			EndIf
		EndIf
;~ 		Add Block Service
		$vartitle = IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini", "Add Block Service")
		If @error Then
			ConsoleWrite("No Data" &@CRLF)
		Else
			For $i=1 to $vartitle[0][0]
				$uu1 = String($vartitle[$i][0])
				$dd1 = String($vartitle[$i][1])
				If $uu1 = "submit0" Then ExitLoop
				For $j= 1 to 6
					If $uu1 = "submit"& $j Then
						$cc = "tmp"& $j
						ConsoleWrite( $uu1 &" ===> " & $cc &@CRLF)
						IniWrite("Netgear-" & $model & ".ini", "Add Block Service", $cc, $dd1)
						IniDelete("Netgear-" & $model & ".ini", "Add Block Service", $uu1)
					EndIf
				Next
			Next
		EndIf
		If $uu1 <> "submit0" Then
			$vartitle = IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini", "Add Block Service")
			If @error Then
				ConsoleWrite("No Data" &@CRLF)
			Else
				For $i=1 to $vartitle[0][0]
					$uu1 = String($vartitle[$i][0])
					$dd1 = String($vartitle[$i][1])
					For $j= 1 to 6
						If $uu1 = "tmp"& $j Then
							$cc = "submit"& $j-1
							ConsoleWrite( $uu1 &" ===> " & $cc &@CRLF)
							IniWrite("Netgear-" & $model & ".ini", "Add Block Service", $cc, $dd1)
							IniDelete("Netgear-" & $model & ".ini", "Add Block Service", $uu1)
						EndIf
					Next
				Next
			EndIf
		EndIf
;~ 		DynDNS
		$vartitle = IniReadSection("Netgear-" & GUICtrlRead($modelname) & ".ini", "DynDNS")
		If @error Then
			ConsoleWrite("No Data" &@CRLF)
		Else
			For $i=1 to $vartitle[0][0]
				$uu1 = String($vartitle[$i][0])
				$dd1 = String($vartitle[$i][1])
				If $uu1 = "submit0" Then ExitLoop
				If $uu1 = "submit1" Then
					$cc = "submit0"
					ConsoleWrite( $uu1 &" ===> " & $cc &@CRLF)
					IniWrite("Netgear-" & $model & ".ini", "DynDNS", $cc, $dd1)
					IniDelete("Netgear-" & $model & ".ini", "DynDNS", $uu1)
				EndIf
			Next
		EndIf
	EndIf

EndFunc   ;==>inicheck

Func oauthpost($dutip, $lsubmit, $lwebpage, $lrefer, $lmethod)

	;登入 DUT
	;post data 值為 method= login
	$method=loaditem("login", "method")
	$ref=loaditem("login", "referweb")
	$auth_token=""
	$dniToken=""

	;透過 post /dniapi/token 取得 timestamp
	$ts=Call ("gettoken_before_login",$method, $ref)
	consolewrite(@CR&"ts is "&$ts &@CRLF)

	$hw_open = _WinHttpOpen($User_Agent)
	$hw_connect = _WinHttpConnect($hw_open, $dutip)
	$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", "/dniapi/login")
	;$submitdataoff 好像是登入前的帳密吧,不須再更改
	$submitdataoff=loaditem("Account Password", "oauth")
	;~ https://carsonwah.github.io/http-authentication.html

	_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
	_WinHttpAddRequestHeaders($h_openRequest, "Host: "& $dutip)
	;Cookie 須帶入 timestamp
	_WinHttpAddRequestHeaders($h_openRequest, "Cookie: locale=English; dnicsrf="&$ts)
	_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
	;多了一個 csrfToken 的 header, 須帶入 timestamp
	_WinHttpAddRequestHeaders($h_openRequest, "csrfToken: "&$ts)
	_WinHttpAddRequestHeaders($h_openRequest, "Referer: http://"& $dutip & $ref)
	_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
	_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submitdataoff,StringLen($submitdataoff))

	_WinHttpReceiveResponse($h_openRequest)
	$returnheader=_WinHttpQueryHeaders($h_openRequest)
;~ 	ConsoleWrite("return header is "&$returnheader &@CR)
	$httpreturnvalue=_WinHttpReadData($h_openRequest,0,16777215)
	;取得 dniToken 和 auth_token, 在下一次設定 DUT 時會用到
	$dnitokenpos = StringInStr($httpreturnvalue, '"token":')
	If $dnitokenpos=0 or $dnitokenpos=1 Then
;~ 		MsgBox(0,"Error","auth token not found.")
		_logs("Error, auth token not found." & @CRLF)
		return 0
	Else
		Local $aArray1 = _StringBetween($httpreturnvalue,  '"token": "','"' )
		$dniToken=$aArray1[0]
		consolewrite("dniToken is "&$dniToken &@CRLF)
	EndIf

	$authtokenpos = StringInStr($returnheader, 'auth_token=')
	If $authtokenpos=0 or $authtokenpos=1 Then
;~ 		MsgBox(0,"Error","auth token not found.")
		_logs("Error, auth token not found." & @CRLF)
		return 0
	Else
		Local $aArray1 = _StringBetween($returnheader,  'auth_token=',';' )
		$auth_token=$aArray1[0]
		consolewrite("auth_token "&$auth_token&@CRLF)
	EndIf
	_WinHttpCloseHandle($h_openRequest)

	;設定 method
	;method= devname
	$method=$lmethod

	$ts=Call ("gettoken_after_login",$ts,$lmethod,$lrefer,$auth_token,$dniToken)
	consolewrite(@CR&"ts is "&$ts &@CRLF)

	$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $lwebpage)
	;設定 device name 的值
;~ 	$submitdataoff="device_name=tedyu555888"
	$submitdataoff=$lsubmit
	_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
	_WinHttpAddRequestHeaders($h_openRequest, "Host: "& $dutip )
	_WinHttpAddRequestHeaders($h_openRequest, "Referer: http://"& $dutip & $lrefer)
	;多了 csrfToken, 須帶入 timestamp
	_WinHttpAddRequestHeaders($h_openRequest, "csrfToken: "&$ts)
	;Authorization 須帶入 auth_token
	_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Bearer "&$auth_token)
	;Cookie 須帶入 timestamp, auth_token, dniToken
	_WinHttpAddRequestHeaders($h_openRequest, "Cookie: locale=English; dnicsrf="&$ts&"; auth_token="&$auth_token&"; dniToken="&$dniToken)

	_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
	_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
	_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submitdataoff,StringLen($submitdataoff))

	_WinHttpReceiveResponse($h_openRequest)
	$httpreturnvalue=_WinHttpReadData($h_openRequest,0,16777215)

	_WinHttpCloseHandle($h_openRequest)
	_WinHttpCloseHandle($hw_connect)
	_WinHttpCloseHandle($hw_open)
	Return 0
EndFunc

Func oauthwizardpost($Progress1,$progress_lable)
	;post data 值為 method = wizard
	$method="wizard"
	$ref="/wizard"
	$auth_token=""
	$dniToken=""

	;透過 post /dniapi/token 取得 timestamp
	$ts=Call ("gettoken_before_login", $method, $ref)
	consolewrite(@CR&"ts is "&$ts &@CRLF)
	$lwebpage = loaditem("Blank State1", "webpage")
	$submitdataoff = loaditem("Blank State1", "submit0")
	$lref = loaditem("Blank State1", "referweb")
	$hw_open = _WinHttpOpen($User_Agent)
	$dutip=$Now_IP
	$hw_connect = _WinHttpConnect($hw_open, $dutip)
	$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $lwebpage)
	_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
	_WinHttpAddRequestHeaders($h_openRequest, "Host: " & $dutip)
	_WinHttpAddRequestHeaders($h_openRequest, "Referer: http://" & $dutip & $lref)
	_WinHttpAddRequestHeaders($h_openRequest, "csrfToken: "&$ts)
	_WinHttpAddRequestHeaders($h_openRequest, "Cookie: locale=English; dnicsrf="&$ts)
	_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
	_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
	_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submitdataoff,StringLen($submitdataoff))

	_WinHttpReceiveResponse($h_openRequest)
	_WinHttpCloseHandle($h_openRequest)
	_WinHttpCloseHandle($hw_connect)
	_WinHttpCloseHandle($hw_open)

	$cycle=loaditem("Blank State_cycle", "BlankState_Cycle")
	$stepstime = loaditem("Blank State_cycle", "StepsDelay")
	For $x = 2 to $cycle
		If GUICtrlRead($stop) = $GUI_CHECKED Then
			ExitLoop
		EndIf
		$ts=Call ("gettoken_wizard",$method, $ref, $ts)
		$lwebpage = loaditem("Blank State"&$x, "webpage")
		$submitdataoff = loaditem("Blank State"&$x, "submit0")
		$lref = loaditem("Blank State"&$x, "referweb")
;~ 		ConsoleWrite(" *** " & $lwebpage & " *** " & $lref & " *** " & $submitdataoff &" *** " & $ts & " *** " & $dutip & @CRLF)

		$hw_open = _WinHttpOpen($User_Agent)
		$hw_connect = _WinHttpConnect($hw_open, $dutip)
		$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $lwebpage)
		_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
		_WinHttpAddRequestHeaders($h_openRequest, "Host: " & $dutip)
		_WinHttpAddRequestHeaders($h_openRequest, "Referer: http://" & $dutip & $lref)
		_WinHttpAddRequestHeaders($h_openRequest, "csrfToken: "&$ts)
		_WinHttpAddRequestHeaders($h_openRequest, "Cookie: locale=English; dnicsrf="& $ts)
		_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
		_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
		_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submitdataoff,StringLen($submitdataoff))

		_WinHttpReceiveResponse($h_openRequest)
		_WinHttpCloseHandle($h_openRequest)
		_WinHttpCloseHandle($hw_connect)
		_WinHttpCloseHandle($hw_open)
		For $ti = 1 to $stepstime
			Sleep(1000)
			GUICtrlSetData($Progress1, $ti*(100/$stepstime))
			GUICtrlSetData($progress_lable, "Blank State" & "Waiting... " & $stepstime - $ti +1 & " Sec." )
		Next
	Next
EndFunc

;取得 timestamp (未 login 前)
Func gettoken_before_login($mtd,$ref)
	$hw_open = _WinHttpOpen($User_Agent)
	$hw_connect = _WinHttpConnect($hw_open, $Now_IP)
	$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", "/dniapi/token")
	$submitdataoff="method="&$mtd
	_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
	_WinHttpAddRequestHeaders($h_openRequest, "Host: " & $Now_IP)
	_WinHttpAddRequestHeaders($h_openRequest, "Referer: http://" & $Now_IP & $ref)
	_WinHttpAddRequestHeaders($h_openRequest, "Cookie: locale=English")
	_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
	_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
	_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submitdataoff,StringLen($submitdataoff))
	;取得advanced home 的 ts
	_WinHttpReceiveResponse($h_openRequest)
	$httpreturnvalue=_WinHttpReadData($h_openRequest,0,16777215)
	_WinHttpCloseHandle($h_openRequest)
	_WinHttpCloseHandle($hw_connect)
	_WinHttpCloseHandle($hw_open)
	$cookiepos = StringInStr($httpreturnvalue, '"ts": "')
	If $cookiepos=0 or $cookiepos=1 Then
		_logs("Error, a Cannot find string! Pls check your config." & @CRLF)
		return 0
	Else
		Local $aArray1 = _StringBetween($httpreturnvalue,  '"ts": "','"' )
		$cookievalue=$aArray1[0]
		consolewrite($cookievalue &@CRLF)
	EndIf
	Return $cookievalue
EndFunc

;取得 timestamp (已 login ),須帶入 method, referer, auth_token, dniToken
Func gettoken_after_login($ts,$mtd,$ref,$auth_token,$dniToken)
	$hw_open = _WinHttpOpen($User_Agent)
	$hw_connect = _WinHttpConnect($hw_open, $Now_IP)
	$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", "/dniapi/token")
	$submitdataoff="method="&$mtd
	_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
	_WinHttpAddRequestHeaders($h_openRequest, "Host: "& $Now_IP)
	;Authorization 須帶入 auth_token
	_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Bearer "&$auth_token)
	_WinHttpAddRequestHeaders($h_openRequest, "Referer: http://" & $Now_IP & $ref)
	;將 auth_token, dniToken 帶入 Cookie
	_WinHttpAddRequestHeaders($h_openRequest, "Cookie: locale=English; dnicsrf="&$ts&" auth_token="&$auth_token&"; dniToken="&$dniToken)

	_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
	_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
	_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submitdataoff,StringLen($submitdataoff))
	;取得timestamp
	_WinHttpReceiveResponse($h_openRequest)
	$httpreturnvalue=_WinHttpReadData($h_openRequest,0,16777215)
	_WinHttpCloseHandle($h_openRequest)
	_WinHttpCloseHandle($hw_connect)
	_WinHttpCloseHandle($hw_open)

	$cookiepos = StringInStr($httpreturnvalue, '"ts": "')
	If $cookiepos=0 or $cookiepos=1 Then
;~ 		MsgBox(0,"Error","a Cannot find string! Pls check your config.")
		_logs("Error, a Cannot find string! Pls check your config.")
		return 0
	Else
		Local $aArray1 = _StringBetween($httpreturnvalue,  '"ts": "','"' )
		$cookievalue=$aArray1[0]
		consolewrite($cookievalue &@CRLF)
	EndIf

	Return $cookievalue
EndFunc

;oAuth get fw
Func ogetfw()
	ConsoleWrite("ogetFW" &@CRLF)
	$x = 0
	$j = 0
	$dutip = _GUICtrlIpAddress_Get($dutIPnow)
;~ 	$auth1 = loaditem("Account Password", "auth")
	$lreferer = "/hidden_info.htm"
	$key1 = loadini("hidden_info", 1)
	$key2 = loadini("hidden_info", 2)
	$key3 = loadini("hidden_info", 3)
	$key4 = loaditem("hidden_info", "LAN MAC")

	$method=loaditem("login", "method")
	$ref=loaditem("login", "referweb")
	$auth_token=""
	$dniToken=""
	;Start send HTTP get
	$ts=Call ("gettoken_before_login",$method,$ref)
	consolewrite(@CR&"ts is "&$ts &@CRLF)
	$hw_open = _WinHttpOpen($User_Agent)
	$hw_connect = _WinHttpConnect($hw_open, $dutip)
	$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", "/dniapi/login")
	;$submitdataoff 好像是登入前的帳密吧,不須再更改
	$submitdataoff=loaditem("Account Password", "oauth")
	;~ https://carsonwah.github.io/http-authentication.html

	_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
	_WinHttpAddRequestHeaders($h_openRequest, "Host: "& $dutip)
	;Cookie 須帶入 timestamp
	_WinHttpAddRequestHeaders($h_openRequest, "Cookie: locale=English; dnicsrf="&$ts)
	_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
	;多了一個 csrfToken 的 header, 須帶入 timestamp
	_WinHttpAddRequestHeaders($h_openRequest, "csrfToken: "&$ts)
	_WinHttpAddRequestHeaders($h_openRequest, "Referer: http://"& $dutip & $ref)
	_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
	_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submitdataoff,StringLen($submitdataoff))

	_WinHttpReceiveResponse($h_openRequest)
	$returnheader=_WinHttpQueryHeaders($h_openRequest)
;~ 	ConsoleWrite("return header is "&$returnheader &@CR)
	$httpreturnvalue=_WinHttpReadData($h_openRequest,0,16777215)

	;取得 dniToken 和 auth_token, 在下一次設定 DUT 時會用到
	$dnitokenpos = StringInStr($httpreturnvalue, '"token":')
	If $dnitokenpos=0 or $dnitokenpos=1 Then
;~ 		MsgBox(0,"Error","auth token not found.")
		_logs("Error, auth token not found.")
		return 0
	Else
		Local $aArray1 = _StringBetween($httpreturnvalue,  '"token": "','"' )
		$dniToken=$aArray1[0]
		consolewrite("dniToken is "&$dniToken &@CRLF)
	EndIf

	$authtokenpos = StringInStr($returnheader, 'auth_token=')
	If $authtokenpos=0 or $authtokenpos=1 Then
;~ 		MsgBox(0,"Error","auth token not found.")
		_logs("Error, auth token not found.")
		return 0
	Else
		Local $aArray1 = _StringBetween($returnheader,  'auth_token=',';' )
		$auth_token=$aArray1[0]
		consolewrite("auth_token "&$auth_token&@CRLF)
	EndIf
	_WinHttpCloseHandle($h_openRequest)

;	取得 hidden_info.htm
	$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $lreferer)
	_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
	_WinHttpAddRequestHeaders($h_openRequest, "Host: "& $dutip)
	_WinHttpAddRequestHeaders($h_openRequest, "Cookie: locale=English; dnicsrf="&$ts&"; auth_token="&$auth_token&"; dniToken="&$dniToken)
	_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
	_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
	_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
	_WinHttpReceiveResponse($h_openRequest)
	$httpreturnvalue=_WinHttpReadData($h_openRequest,0,16777215)
	Sleep(1000)
;~ 	取得 info
	$cookiepos = StringInStr($httpreturnvalue, "FW Version :")
	If $cookiepos = 0 Or $cookiepos = 1 Then
		$j = $x
		$x = $x + 1
	Else
		Local $aArray1 = _StringBetween($httpreturnvalue, $key1, '</TR>')
		If $aArray1 = 0 Then
	 		_logs("Region : get FW Version" & @CRLF)
		Else
			$cookievalue = $aArray1[0]
			$cookievalue = StringReplace($cookievalue, "</b>", "")
			$cookievalue = StringReplace($cookievalue, "</td>", "")
			$cookievalue = StringReplace($cookievalue, "<td>", "")
			$cookievalue = StringReplace($cookievalue, "</B>", "")
			$cookievalue = StringReplace($cookievalue, "</TD>", "")
			$cookievalue = StringReplace($cookievalue, "<TD>", "")
			$cookievalue = StringReplace($cookievalue, "&nbsp", "")
			$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
			$cookievalue = StringReplace($cookievalue, ":", "")
			$cookievalue = StringReplace($cookievalue, ";", "")
			$cookievalue = StringStripWS($cookievalue, 8)
			GUICtrlSetData($fw_ver, $cookievalue)
		EndIf
		$aArray1 = _StringBetween($httpreturnvalue, $key2, '</TR>')
		If $aArray1 = 0 Then
			_logs("Region : Can't get Series number" & @CRLF)
		Else
			$cookievalue = $aArray1[0]
			$cookievalue = StringReplace($cookievalue, "</b>", "")
			$cookievalue = StringReplace($cookievalue, "</td>", "")
			$cookievalue = StringReplace($cookievalue, "<td>", "")
			$cookievalue = StringReplace($cookievalue, "</B>", "")
			$cookievalue = StringReplace($cookievalue, "</TD>", "")
			$cookievalue = StringReplace($cookievalue, "<TD>", "")
			$cookievalue = StringReplace($cookievalue, "&nbsp", "")
			$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
			$cookievalue = StringReplace($cookievalue, ":", "")
			$cookievalue = StringReplace($cookievalue, ";", "")
			$cookievalue = StringStripWS($cookievalue, 8) ;1刪除文字前空白, 8 所有空白
			_logs("Series number : " & $cookievalue & @CRLF)
		EndIf
		$aArray1 = _StringBetween($httpreturnvalue, $key3, '</TR>')
		If $aArray1 = 0 Then
			_logs("Region : Can't get region" & @CRLF)
		Else
			$cookievalue = $aArray1[0]
			$cookievalue = StringReplace($cookievalue, "</b>", "")
			$cookievalue = StringReplace($cookievalue, "</td>", "")
			$cookievalue = StringReplace($cookievalue, "<td>", "")
			$cookievalue = StringReplace($cookievalue, "</B>", "")
			$cookievalue = StringReplace($cookievalue, "</TD>", "")
			$cookievalue = StringReplace($cookievalue, "<TD>", "")
			$cookievalue = StringReplace($cookievalue, "&nbsp", "")
			$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
			$cookievalue = StringReplace($cookievalue, ":", "")
			$cookievalue = StringReplace($cookievalue, ";", "")
			$cookievalue = StringStripWS($cookievalue, 8)
			_logs("Region : " & $cookievalue & @CRLF)
			GUICtrlSetData($region_list, $cookievalue )
		EndIf
		$aArray1 = _StringBetween($httpreturnvalue, $key4, '</TR>')
		If $aArray1 = 0 Then
			_logs("LAN MAC : Can't get LAN MAC" & @CRLF)
		Else
			$cookievalue = $aArray1[0]
			$cookievalue = StringReplace($cookievalue, "</b>", "")
			$cookievalue = StringReplace($cookievalue, "</td>", "")
			$cookievalue = StringReplace($cookievalue, "<td>", "")
			$cookievalue = StringReplace($cookievalue, "</B>", "")
			$cookievalue = StringReplace($cookievalue, "</TD>", "")
			$cookievalue = StringReplace($cookievalue, "<TD>", "")
			$cookievalue = StringReplace($cookievalue, "&nbsp", "")
			$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
			$cookievalue = StringReplace($cookievalue, ";", "")
			$cookievalue = StringStripWS($cookievalue, 8)
			_logs("LAN MAC : " & $cookievalue & @CRLF)
			$LAN_MAC = StringReplace($cookievalue, ":", "")
			ConsoleWrite("LAN MAC = " & $LAN_MAC & @CRLF)
		EndIf
	EndIf
	_WinHttpCloseHandle($h_openRequest)
	_WinHttpCloseHandle($hw_connect)
	_WinHttpCloseHandle($hw_open)
	Return 0
EndFunc   ;==>ogetfw

;取得 timestamp Wizard
Func gettoken_wizard($mtd, $ref, $old_ts)
	$hw_open = _WinHttpOpen($User_Agent)
	$hw_connect = _WinHttpConnect($hw_open, $dutip)
	$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", "/dniapi/token")

	$submitdataoff="method="&$mtd
	_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
	_WinHttpAddRequestHeaders($h_openRequest, "Host: " & $dutip)
	_WinHttpAddRequestHeaders($h_openRequest, "Referer: http://" & $dutip & $ref)
	_WinHttpAddRequestHeaders($h_openRequest, "Cookie: locale=English; dnicsrf="&$old_ts)
	_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
	_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
	_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submitdataoff,StringLen($submitdataoff))

	;取得advanced home 的 ts
	_WinHttpReceiveResponse($h_openRequest)
	$httpreturnvalue=_WinHttpReadData($h_openRequest,0,16777215)
	$cookiepos = StringInStr($httpreturnvalue, '"ts": "')
	If $cookiepos=0 or $cookiepos=1 Then
		ConsoleWrite("a Cannot find string! Pls check your config." &@CRLF)
		return 0
	Else
		Local $aArray1 = _StringBetween($httpreturnvalue,  '"ts": "','"' )
		$cookievalue=$aArray1[0]
;~ 		consolewrite("new TS : " & $cookievalue &@CRLF)
	EndIf
	Return $cookievalue

	_WinHttpCloseHandle($h_openRequest)
	_WinHttpCloseHandle($hw_connect)
	_WinHttpCloseHandle($hw_open)
EndFunc

Func oauthget_IPv6_autodetect()
	$dutip = _GUICtrlIpAddress_Get($dutIPnow)
	$lreferer = loaditem("Get Auto Detect", "webpage")
	$submitdataoff=loaditem("Account Password", "oauth")
	$method=loaditem("login", "method")
	$ref=loaditem("login", "referweb")
	$auth_token=""
	$dniToken=""
	;Start send HTTP get
	$ts=Call ("gettoken_before_login",$method,$ref)
	consolewrite(@CR&"ts is "&$ts &@CRLF)

	$hw_open = _WinHttpOpen($User_Agent)
	$hw_connect = _WinHttpConnect($hw_open, $dutip)
	$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", "/dniapi/login")
	;$submitdataoff 好像是登入前的帳密吧,不須再更改
	_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
	_WinHttpAddRequestHeaders($h_openRequest, "Host: "& $dutip)
	;Cookie 須帶入 timestamp
	_WinHttpAddRequestHeaders($h_openRequest, "Cookie: locale=English; dnicsrf="&$ts)
	_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
	;多了一個 csrfToken 的 header, 須帶入 timestamp
	_WinHttpAddRequestHeaders($h_openRequest, "csrfToken: "&$ts)
	_WinHttpAddRequestHeaders($h_openRequest, "Referer: http://"& $dutip & $ref)
	_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
	_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submitdataoff,StringLen($submitdataoff))

	_WinHttpReceiveResponse($h_openRequest)
	$returnheader=_WinHttpQueryHeaders($h_openRequest)
;~ 	ConsoleWrite("return header is "&$returnheader &@CR)
	$httpreturnvalue=_WinHttpReadData($h_openRequest,0,16777215)

	;取得 dniToken 和 auth_token, 在下一次設定 DUT 時會用到
	$dnitokenpos = StringInStr($httpreturnvalue, '"token":')

	If $dnitokenpos=0 or $dnitokenpos=1 Then
		_logs("Error, auth token not found.")
		return 0
	Else
		Local $aArray1 = _StringBetween($httpreturnvalue,  '"token": "','"' )
		$dniToken=$aArray1[0]
		consolewrite("dniToken is "&$dniToken &@CRLF)
	EndIf

	$authtokenpos = StringInStr($returnheader, 'auth_token=')
	If $authtokenpos=0 or $authtokenpos=1 Then
		_logs("Error, auth token not found.")
		return 0
	Else
		Local $aArray1 = _StringBetween($returnheader,  'auth_token=',';' )
		$auth_token=$aArray1[0]
		consolewrite("auth_token "&$auth_token&@CRLF)
	EndIf
	_WinHttpCloseHandle($h_openRequest)

;	取得 Get Auto Detect page
	$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $lreferer)
	_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
	_WinHttpAddRequestHeaders($h_openRequest, "Host: "& $dutip)
	_WinHttpAddRequestHeaders($h_openRequest, "Cookie: locale=English; dnicsrf="&$ts&"; auth_token="&$auth_token&"; dniToken="&$dniToken)
	_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
	_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
	_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
	_WinHttpReceiveResponse($h_openRequest)
	$httpreturnvalue=_WinHttpReadData($h_openRequest,0,16777215)
	Sleep(1000)
	_WinHttpReceiveResponse($h_openRequest)
	_WinHttpReadData($h_openRequest, 0, 16777215)
	_WinHttpCloseHandle($h_openRequest)
	_WinHttpCloseHandle($hw_connect)
	_WinHttpCloseHandle($hw_open)
	$cookiepos = StringInStr($httpreturnvalue, "ipv6_autodetect_conn_type")
	Local $aArray1 = _StringBetween($httpreturnvalue, 'ipv6_autodetect_conn_type": "','"')
	If $aArray1 = 0 Then
		_logs("Can't get IPv6 page" & @CRLF)
	Else
		$cookievalue = $aArray1[0]
		_logs("IPv6 Detect resule = " & $cookievalue & @CRLF)
		ConsoleWrite($cookievalue)
		Return $cookievalue
	EndIf


EndFunc   ;==>get_IPv6_autodetect

Func urlencode($str, $plus = True)
    Local $i, $return, $tmp, $exp
    $return = ""
    $exp = "[a-zA-Z0-9-._~]"
    If $plus Then
        $str = StringReplace ($str, " ", "+")
        $exp = "[a-zA-Z0-9-._~+]"
    EndIf
    For $i = 1 To StringLen($str)
        $tmp = StringMid($str, $i, 1)
        If StringRegExp($tmp, $exp, 0) = 1 Then
            $return &= $tmp
        Else
            $return &= StringMid(StringRegExpReplace(StringToBinary($tmp, 4), "([0-9A-Fa-f]{2})", "%$1"), 3)
        EndIf
    Next
    Return $return
EndFunc

Func urldecode($str)
    Local $i, $return, $tmp
    $return = ""
    $str = StringReplace ($str, "+", " ")
    For $i = 1 To StringLen($str)
        $tmp = StringMid($str, $i, 3)
        If StringRegExp($tmp, "%[0-9A-Fa-f]{2}", 0) = 1 Then
            $i += 2
            While StringRegExp(StringMid($str, $i+1, 3), "%[0-9A-Fa-f]{2}", 0) = 1
                $tmp = $tmp & StringMid($str, $i+2, 2)
                $i += 3
            Wend
            $return &= BinaryToString(StringRegExpReplace($tmp, "%([0-9A-Fa-f]*)", "0x$1"), 4)
        Else
            $return &= StringMid($str, $i, 1)
        EndIf
    Next
    Return $return
EndFunc

Func _answer_encode($ans_txt)
	While 1
		$num = Random(48, 122, 1)
		If $tmp_a <> $num Then
			If $num <= 57 Then ExitLoop		; 48-57 number
			If $num <= 90 And $num >= 65 Then ExitLoop		; 65-90 A to Z
			If $num >= 97 Then ExitLoop		; 97-122 a to z
		EndIf
	WEnd
	$tmp_a = $num
;~ 	$a=Chr($num) & urlencode(_Base64Encode($ans_txt))
	$a=Chr($num) & urlencode(base64($ans_txt))
	ConsoleWrite("answer encode = " & $a &@CRLF)
	Return $a
EndFunc

Func _answer_decode($ans_txt)
	$n=StringLen($ans_txt)
	$str_temp=StringRight($ans_txt, $n-1)

	$str_temp = urldecode($str_temp)
;~ 	$b = _HexToString(_Base64Decode($str_temp))
	$b = BinaryToString(base64($str_temp, False))
	ConsoleWrite("$str_temp = " & $str_temp & "  Return : " & $b &@CRLF)
	Return $b
EndFunc

Func EnableAC()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage="Enable Access Control"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)

		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		$sleeptime = loadini($funcpage, 3)
		If $httpauth = "OAuth1" Then
			$method= loaditem($funcpage, "method")
			oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
		Else
			post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		EndIf

		for $i=1 to 10
			If GUICtrlRead($stop)=$GUI_CHECKED Then
				ExitLoop
			EndIf
			sleep(1000)
			GUICtrlSetData($Progress1, $i*(100/10))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&(10-$i)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc

Func AccessControl()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage="Access Control"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)

		$z = loaditem($funcpage, "cycle")
		$s = loaditem($funcpage, "sleep")
		For $i = 1 To $z
			If GUICtrlRead($stop) = $GUI_CHECKED Then
				ExitLoop
			EndIf
			If $httpauth = "OAuth1" Then
				$lwebpage = loadini($funcpage, 1)
				$lwebpage1 = loadini($funcpage&"1", 1)
				$lrefer = loadini($funcpage, 2)
				$lrefer1 = loadini($funcpage&"1", 2)
				$method = loaditem($funcpage, "method")
				$method1 = loaditem($funcpage&"1", "method")
				$lsubmit = loaditem($funcpage, "submit"&$i-1)
				$lsubmit1 = loaditem($funcpage&"1", "submit"&$i-1)
				oauthpost($Now_IP, $lsubmit, $lwebpage, $lrefer, $method)
				oauthpost($Now_IP, $lsubmit1, $lwebpage1, $lrefer1, $method1)
			Else
				$lwebpage = loadini($funcpage, 1)
				If $i = 1 Then
					$lrefer = loadini($funcpage, 3)
				Else
					$lrefer = loadini($funcpage, 2)
				EndIf
				$lsubmit = loaditem($funcpage, "submit"&$i-1)
				post($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
			EndIf

			If $s = "" Then
				sleep(1000)
			Else
				sleep($s*1000)
			EndIf
			ProgressSet($i*(100/$z))
			GUICtrlSetData($Progress1, $i * (100 / $z))
			GUICtrlSetData($progress_lable, $funcpage & " Waiting..."&($z-$i)&" Sec.")
		Next
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc

Func noauth()
	$x = 0
	$j = 0
	$dutip = _GUICtrlIpAddress_Get($dutIPnow)
	$username = loaditem("Account Password", "Name")
	$password = loaditem("Account Password", "Password")
	$auth1 = loaditem("Account Password", "auth")
	$lreferer = "/hidden_info.htm"
	$refererweb = "http://" & $dutip & $lreferer
	$checkpage = $lreferer
	$key1 = loaditem("hidden_info", "FW-key")
	$key2 = loaditem("hidden_info", "SN-key")
	$key3 = loaditem("hidden_info", "Region-key")
	$key4 = loaditem("hidden_info", "LAN MAC")


	$hw_open = _WinHttpOpen("Mozilla/5.0 (Windows NT 6.1; rv:91.0) Gecko/20100101 Firefox/91.0")
	; Syntax.........: _WinHttpConnect($hSession, $sServerName [, $iServerPort = Default ])
	$hw_connect = _WinHttpConnect($hw_open, "192.168.1.1")
	;For Netgear, it must goto index.htm first
	$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", '/hidden_info.htm')
;~ 	_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
	_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
	_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
	_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
	_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
;~ 	_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic YWRtaW46UGFzc3dvcmQxIQ==")
	_WinHttpAddRequestHeaders($h_openRequest, "Upgrade-Insecure-Requests: 1")
;~ 	_WinHttpAddRequestHeaders($h_openRequest, "Cookie: jwt_local=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJleHAiOiI3MDE5IiwiaXNzIjoid3d3Lm5ldGdlYXIuY29tIiwic3ViIjoiTW96aWxsYS81LjAgKFdpbmRvd3MgTlQgNi4xOyBydjo5MS4wKSBHZWNrby8yMDEwMDEwMSBGaXJlZm94LzkxLjAifQ==.a3f320d87aa1db63ec5953d797c54c0eff0e945d37049a200b0b2ec62b4eb289; locale=English; dnicsrf=5006292827909953; dniToken=LevS18uP8HaditnI;")
	_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
	_WinHttpReceiveResponse($h_openRequest)
	$header=_WinHttpQueryHeaders($h_openRequest)
	$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215)
;~ 	consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
;~ 	consolewrite("$header ==>" & $header & @CRLF)
	Sleep(1000)
	$status_code = _StringBetween($header, "HTTP/1.1 ", " ")
	$acookie = _StringBetween($header, "Set-Cookie: ",";")
	consolewrite("$status_code ==>" & $status_code[0] & @CRLF & "$header ==>" & $acookie[0] & @CRLF)
	$auth_token_temp = $acookie[0]

	$hw_open = _WinHttpOpen($User_Agent)
	; Syntax.........: _WinHttpConnect($hSession, $sServerName [, $iServerPort = Default ])
	$hw_connect = _WinHttpConnect($hw_open, "192.168.1.1")
	;For Netgear, it must goto index.htm first
	$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", '/hidden_info.htm')
	_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
	_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
	_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
	_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
	_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
	_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic YWRtaW46UGFzc3dvcmQxIQ==")
	_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "& $acookie[0])
	_WinHttpAddRequestHeaders($h_openRequest, "Upgrade-Insecure-Requests: 1")
;~ 	_WinHttpAddRequestHeaders($h_openRequest, "Cookie: jwt_local=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJleHAiOiI3MDE5IiwiaXNzIjoid3d3Lm5ldGdlYXIuY29tIiwic3ViIjoiTW96aWxsYS81LjAgKFdpbmRvd3MgTlQgNi4xOyBydjo5MS4wKSBHZWNrby8yMDEwMDEwMSBGaXJlZm94LzkxLjAifQ==.a3f320d87aa1db63ec5953d797c54c0eff0e945d37049a200b0b2ec62b4eb289; locale=English; dnicsrf=5006292827909953; dniToken=LevS18uP8HaditnI;")
	_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
	_WinHttpReceiveResponse($h_openRequest)
	$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215)
;~ 	consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
	Sleep(1000)

	$cookiepos = StringInStr($httpreturnvalue, "FW Version :")

	If $cookiepos = 0 Or $cookiepos = 1 Then
		$j=1

	Else
		Local $aArray1 = _StringBetween($httpreturnvalue, $key1, '</TR>')
		If $aArray1 = 0 Then
			_logs("Region : Can't get FW Version" & @CRLF)
		Else
			$cookievalue = $aArray1[0]
			$cookievalue = StringReplace($cookievalue, "</b>", "")
			$cookievalue = StringReplace($cookievalue, "</td>", "")
			$cookievalue = StringReplace($cookievalue, "<td>", "")
			$cookievalue = StringReplace($cookievalue, "</B>", "")
			$cookievalue = StringReplace($cookievalue, "</TD>", "")
			$cookievalue = StringReplace($cookievalue, "<TD>", "")
			$cookievalue = StringReplace($cookievalue, "&nbsp", "")
			$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
			$cookievalue = StringReplace($cookievalue, ":", "")
			$cookievalue = StringReplace($cookievalue, ";", "")
			$cookievalue = StringStripWS($cookievalue, 8)
			GUICtrlSetData($fw_ver, $cookievalue)
		EndIf
		$aArray1 = _StringBetween($httpreturnvalue, $key2, '</TR>')
		If $aArray1 = 0 Then
;~ 			GUICtrlSetData($testtime, "Region : Can't get Series number" & @CRLF, 1)
			_logs("Region : Can't get Series number" & @CRLF)
		Else
			$cookievalue = $aArray1[0]
			$cookievalue = StringReplace($cookievalue, "</b>", "")
			$cookievalue = StringReplace($cookievalue, "</td>", "")
			$cookievalue = StringReplace($cookievalue, "<td>", "")
			$cookievalue = StringReplace($cookievalue, "</B>", "")
			$cookievalue = StringReplace($cookievalue, "</TD>", "")
			$cookievalue = StringReplace($cookievalue, "<TD>", "")
			$cookievalue = StringReplace($cookievalue, "&nbsp", "")
			$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
			$cookievalue = StringReplace($cookievalue, ":", "")
			$cookievalue = StringReplace($cookievalue, ";", "")
			$cookievalue = StringStripWS($cookievalue, 8) ;1刪除文字前空白, 8 所有空白
			_logs("Series number : " & $cookievalue & @CRLF)
		EndIf
		$aArray1 = _StringBetween($httpreturnvalue, $key3, '</TR>')
		If $aArray1 = 0 Then
;~ 			GUICtrlSetData($testtime, "Region : Can't get region" & @CRLF, 1)
			_logs("Region : Can't get region" & @CRLF)
		Else
			$cookievalue = $aArray1[0]
			$cookievalue = StringReplace($cookievalue, "</b>", "")
			$cookievalue = StringReplace($cookievalue, "</td>", "")
			$cookievalue = StringReplace($cookievalue, "<td>", "")
			$cookievalue = StringReplace($cookievalue, "</B>", "")
			$cookievalue = StringReplace($cookievalue, "</TD>", "")
			$cookievalue = StringReplace($cookievalue, "<TD>", "")
			$cookievalue = StringReplace($cookievalue, "&nbsp", "")
			$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
			$cookievalue = StringReplace($cookievalue, ":", "")
			$cookievalue = StringReplace($cookievalue, ";", "")
			$cookievalue = StringStripWS($cookievalue, 8)
			_logs("Region : " & $cookievalue & @CRLF)
			GUICtrlSetData($region_list, $cookievalue )
		EndIf
		$aArray1 = _StringBetween($httpreturnvalue, $key4, '</TR>')
		If $aArray1 = 0 Then
			_logs("LAN MAC : Can't get LAN MAC" & @CRLF)
		Else
			$cookievalue = $aArray1[0]
			$cookievalue = StringReplace($cookievalue, "</b>", "")
			$cookievalue = StringReplace($cookievalue, "</td>", "")
			$cookievalue = StringReplace($cookievalue, "<td>", "")
			$cookievalue = StringReplace($cookievalue, "</B>", "")
			$cookievalue = StringReplace($cookievalue, "</TD>", "")
			$cookievalue = StringReplace($cookievalue, "<TD>", "")
			$cookievalue = StringReplace($cookievalue, "&nbsp", "")
			$cookievalue = StringReplace($cookievalue, "<TD nowrap>", "")
			$cookievalue = StringReplace($cookievalue, ";", "")
			$cookievalue = StringStripWS($cookievalue, 8)
			_logs("LAN MAC : " & $cookievalue & @CRLF)
			$LAN_MAC = StringReplace($cookievalue, ":", "")
			ConsoleWrite("LAN MAC = " & $LAN_MAC & @CRLF)
		EndIf
	EndIf
	_WinHttpReceiveResponse($h_openRequest)
	_WinHttpReadData($h_openRequest, 0, 16777215)
	_WinHttpCloseHandle($h_openRequest)
	_WinHttpCloseHandle($hw_connect)
	_WinHttpCloseHandle($hw_open)

EndFunc

Func testbtn()
	If GUICtrlRead($stop) = $GUI_UNCHECKED Then
		$funcpage = "DynDNS"
		$begin1 = TimerInit()
		_logs($funcpage & @TAB & @TAB)
		$Progress1 = GUICtrlCreateProgress(10, 600, 500, 50)
		$progress_lable = GUICtrlCreateLabel("", 520, 620, 280, 20)
		$lwebpage = loadini($funcpage, 1)
		$lrefer = loadini($funcpage, 2)
		GUICtrlSetData($Progress1, 50)
		GUICtrlSetData($progress_lable, $funcpage & " Waiting...1 Sec.")
		$lsubmit = loadini($funcpage, 3)
		postbtn($Now_IP, $lsubmit, $pw, $auth, $lwebpage, $lrefer)
		Sleep(2000)
		GUICtrlSetData($Progress1, 100)
		GUICtrlDelete($Progress1)
		GUICtrlDelete($progress_lable)
		$dif = TimerDiff($begin1)
		_logs(_string2time(Ceiling($dif / 1000)) & @CRLF)
	EndIf
EndFunc

Func postbtn($dutip, $submit1, $password, $auth1, $webpage, $lreferer)
	$x = 0
	$j = 0
	ConsoleWrite( "$day_after_login = " & $day_after_login & ' Cookie ==> ' & $cookie & @CRLF)
	If String($day_after_login) = 'Yes' Then
		If $cookie = "" Then $cookie = day_after()
;~ 		$cookie = day_after()
		ConsoleWrite("1. Cookie ==> " & $cookie & @CRLF)
		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loadini("Account Password", 1)

			$hw_open = _WinHttpOpen($User_Agent)
			$hw_connect = _WinHttpConnect($hw_open, $dutip)

			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
			_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
			_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
			_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&"http://"& $dutip & "/adv_index.htm")
			_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
			_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)
			$httpreturnvalue = _WinHttpReadData($h_openRequest,0,16777215)
			$httpreturnvalue = StringReplace($httpreturnvalue, 'var ts = "12345678"', '')
			sleep(1000)
			;consolewrite(@CR&"return value is ------"&$httpreturnvalue&@CR)
			;Analyze the return page timestamp value
			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf

			ConsoleWrite("cookiepos value is = " & $cookiepos & @CR)

			If $cookiepos = 0 Or $cookiepos = 1 Then
				;MsgBox(0,"Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray3a = _StringBetween($httpreturnvalue,  "var ts = '","'" )
				Local $aArray4 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("ck_v1 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v2 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v3 = " & $cookievalue & @CRLF)
				ElseIf $aArray3a<>0 Then
					$cookievalue=$aArray3a[0]
					consolewrite("3a = " & $cookievalue &@CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					;try start
					$httpback = $httpreturnvalue
					While $cookievalue = ""
						$aArray4 = _StringBetween($httpreturnvalue, 'timestamp=', '</html>')
						If @error Then
							$aArray4 = _StringBetween($httpback, 'var armorts="', '"')
							If $aArray4 <> 0 Then
								$cookievalue = $aArray4[0]
								ConsoleWrite("armor ts = " & $aArray4[0] &@CRLF)
							Else
								ConsoleWrite("ck4 = no timestame value" & @CRLF)
							EndIf
								ExitLoop
						EndIf
						$httpreturnvalue = $aArray4[0]
						Local $aArray4a = _StringBetween($httpreturnvalue, '', '"')
						$cookievalue = $aArray4a[0]

						If StringIsDigit($cookievalue) <> 1 Then
							$cookievalue = ""
						EndIf

						If $cookievalue <> "" Then
							ConsoleWrite("ck4 = " & $cookievalue & @CRLF)
							ExitLoop
						EndIf
						$httpreturnvalue = $httpreturnvalue & '</html>'
					WEnd

				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v5 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
				EndIf

				$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
				_WinHttpAddRequestHeaders($h_openRequest, "Referer: "&$refererweb)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Language: zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7")
				_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
				_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
				_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: max-age=0")
				_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "&$cookie)
				_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded",$submit1,StringLen($submit1))

				_WinHttpReceiveResponse($h_openRequest)
				_WinHttpReadData($h_openRequest, 0, 16777215)
				_WinHttpCloseHandle($h_openRequest)
				_WinHttpCloseHandle($hw_connect)
				_WinHttpCloseHandle($hw_open)

				Return 0
			EndIf
		Next
	Else

		For $j = 0 To 1

			$refererweb = "http://" & $dutip & $lreferer
			$checkpage = $lreferer
			$username = loaditem("Account Password", "Name")

			;#############################################################################
			$hw_open = _WinHttpOpen($User_Agent)
			$hw_connect = _WinHttpConnect($hw_open, $dutip)
			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
			_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
			_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)
			$header=_WinHttpQueryHeaders($h_openRequest)
			Sleep(1000)
			$status_code = _StringBetween($header, "HTTP/1.1 ", " ")
			$acookie = _StringBetween($header, "Set-Cookie: ",";")
			$auth_token_temp = $acookie[0]

			$h_openRequest = _WinHttpOpenRequest($hw_connect, "GET", $checkpage)
			_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9")
			_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
			_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
			_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
			_WinHttpAddRequestHeaders($h_openRequest, "Cookie: "& $acookie[0])
			_WinHttpSendRequest($h_openRequest,"Content-Type: application/x-www-form-urlencoded")
			_WinHttpReceiveResponse($h_openRequest)
			$Available=_WinHttpReceiveResponse($h_openRequest)
			$httpreturnvalue = _WinHttpReadData($h_openRequest, 0, 16777215)
			Sleep(1000)

			If StringInStr($httpreturnvalue, "var ts = ") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts = ")
			ElseIf StringInStr($httpreturnvalue, "var ts=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "var ts="); capture timestamp , $cookiepops= timestamp value
			ElseIf StringInStr($httpreturnvalue, "timestamp=") <> 0 Then
				$cookiepos = StringInStr($httpreturnvalue, "timestamp=")
			Else
				$cookiepos = StringInStr($httpreturnvalue, "var timestampBuff=")
			EndIf

			ConsoleWrite("cookiepos value is = " & $cookiepos & @CR)
			If $cookiepos = 0 Or $cookiepos = 1 Then
;~ 				ConsoleWrite("Error","Please check that the password is correct?")
				$j = $x
				$x = $x + 1
			Else
				Local $aArray1 = _StringBetween($httpreturnvalue, 'var ts="', '"')
				Local $aArray2 = _StringBetween($httpreturnvalue, "var ts='", "'")
				Local $aArray3 = _StringBetween($httpreturnvalue, 'var ts = "', '"')
				Local $aArray3a = _StringBetween($httpreturnvalue,  "var ts = '","'" )
				Local $aArray4 = _StringBetween($httpreturnvalue, ' timestamp=', '"')
				Local $aArray5 = _StringBetween($httpreturnvalue, 'var timestampBuff="', '"')

				If $aArray1 <> 0 Then
					$cookievalue = $aArray1[0]
					ConsoleWrite("ck_v1 = " & $cookievalue & @CRLF)
				ElseIf $aArray2 <> 0 Then
					$cookievalue = $aArray2[0]
					ConsoleWrite("ck_v2 = " & $cookievalue & @CRLF)
				ElseIf $aArray3 <> 0 Then
					$cookievalue = $aArray3[0]
					ConsoleWrite("ck_v3 = " & $cookievalue & @CRLF)
				ElseIf $aArray3a<>0 Then
					$cookievalue=$aArray3a[0]
					consolewrite("3a = " & $cookievalue &@CRLF)
				ElseIf $aArray4 <> 0 Then
					$cookievalue = $aArray4[0]
					;try start
					$httpback = $httpreturnvalue
					While $cookievalue = ""
						$aArray4 = _StringBetween($httpreturnvalue, 'timestamp=', '</html>')
						If @error Then
							$aArray4 = _StringBetween($httpback, 'var armorts="', '"')
							If $aArray4 <> 0 Then
								$cookievalue = $aArray4[0]
								ConsoleWrite("armor ts= = " & $aArray4[0] &@CRLF)
							Else
								ConsoleWrite("ck4 = no timestame value" & @CRLF)
							EndIf
								ExitLoop
						EndIf
						$httpreturnvalue = $aArray4[0]
						Local $aArray4a = _StringBetween($httpreturnvalue, '', '"')
						$cookievalue = $aArray4a[0]

						If StringIsDigit($cookievalue) <> 1 Then
							$cookievalue = ""
						EndIf

						If $cookievalue <> "" Then
							ConsoleWrite("ck4 = " & $cookievalue & @CRLF)
							ExitLoop
						EndIf
						$httpreturnvalue = $httpreturnvalue & '</html>'
					WEnd

				ElseIf $aArray5 <> 0 Then
					$cookievalue = $aArray5[0]
					ConsoleWrite("ck_v5 = " & $cookievalue & @CRLF)
				Else
					MsgBox(0, "", "Please check var ts= format")
				EndIf

				;#############################################################################
				$h_openRequest = _WinHttpOpenRequest($hw_connect, "POST", $webpage & $cookievalue);webpage=/apply.cgi?/STR_routes.htm timestamp=
				_WinHttpAddRequestHeaders($h_openRequest, "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
				_WinHttpAddRequestHeaders($h_openRequest, "Referer: " & $refererweb)
				_WinHttpAddRequestHeaders($h_openRequest, "User-Agent: " & $User_Agent)
				_WinHttpAddRequestHeaders($h_openRequest, "Content-Type: application/x-www-form-urlencoded")
				_WinHttpAddRequestHeaders($h_openRequest, "Accept-Encoding: gzip, deflate")
				_WinHttpAddRequestHeaders($h_openRequest, "Host:" & $dutip)
				;_WinHttpAddRequestHeaders($h_openRequest, "Content-Length: 1238")
				_WinHttpAddRequestHeaders($h_openRequest, "Connection: Keep-Alive")
				_WinHttpAddRequestHeaders($h_openRequest, "Cache-Control: no-cache")
				_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic " & $auth1)
				_WinHttpAddRequestHeaders($h_openRequest, "Upgrade-Insecure-Requests: 1")
				;_WinHttpAddRequestHeaders($h_openRequest, "Authorization: Basic YWRtaW46cGFzc3dvcmQ=")

				_WinHttpSendRequest($h_openRequest, "Content-Type: application/x-www-form-urlencoded", $submit1, StringLen($submit1))
				_WinHttpReceiveResponse($h_openRequest)
;~ 				_WinHttpReadData($h_openRequest, 0, 16777215)
				$check_cookie=_WinHttpReadData($h_openRequest,0,16777215)
				_WinHttpCloseHandle($h_openRequest)
				_WinHttpCloseHandle($hw_connect)
				_WinHttpCloseHandle($hw_open)
				Return 0
			EndIf
		Next
	EndIf
EndFunc   ;==>post
