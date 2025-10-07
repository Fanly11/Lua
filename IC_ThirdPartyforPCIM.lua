--------------------------
--------------------------
------For 国显
------做为客户端使用
------2021.03.10
--------------------------
--------------------------
G_channel = 1
gPanelId = ""
gSwitchALLPtn = 0
gQRCode = ""



tRetResp = {strResult ="OK"}

--[02]SP,C,,,1,1,1,0[03] --poweroff
--[02]SP,C,,,1,1,1,1[03] --poweron
local function F_POWER_FUNC(thirdCfg)
	local ret = "OK" 
	local res = {}
	local powerret = 0

	if thirdCfg.param[2] == "1" then
		--QE打开使用，产线屏蔽使用
		--[[
		MSG.Println("111111Func %s,status %s",thirdCfg.param[1],thirdCfg.param[2])
		local state = SYS.GetPowerStatus()
		if state == "off" then
			powerret = F_STEP_01()
			g_StepNo = 1;
		end
		if powerret ~= 0 then
			MSG.Println("POWER ON  NG");
			res = {"POWER ON  NG"}
			ret = "NG"
			return ret,res
		end
		--]]
	elseif thirdCfg.param[2] == "0" and gSwitchALLPtn == 0 then
		MSG.Println("111111Func %s,status %s",thirdCfg.param[1],thirdCfg.param[2])
	
		F_STEP_RESET()
		clearstepno()
		if  tRetResp.strResult == "NG" then
			 MSG.Println("POWER OFF  NG");
			 res = {"POWER OFF NG"}
			 ret = "NG"
			 return ret,res
		end
	else
		MSG.Error("Wrong param")
		ret = "NG"
	end
	return ret,res
end

--[02]CONTACT,C,,,1,1,1[03]
local function F_CONTACT(thirdCfg)
	local ret = "OK" 
	local res = {""}
	MSG.Println("CONTACT")
	GPIO.SetGpioOutVol(3, 0) ----1~10 gpio 1.8V
--

	GPIO.SetGpioOutOnOff(24, 0)--24    24 0 
	TIME.Delay(500);
	
	GPIO.SetGpioOutOnOff(23, 1)--23  1   23  0 
	TIME.Delay(500);

	GPIO.SetGpioOutOnOff(24, 1)--24    24 0 
	--GPIO.SetGpioOutOnOff(25, 0) --5  1
	TIME.Delay(500);

	--GPIO.SetGpioOutOnOff(26, 0) --7  1
	ret = "OK"
	
	return ret,res
end

--[02]UNCONTACT,C,,,1,1,1[03]
local function F_UNCONTACT(thirdCfg)
	local ret = "OK" 
	local res = {}
		
	MSG.Println("UNCONTACT")
	GPIO.SetGpioOutVol(3, 0) ----1~10 gpio 1.8V
--
	GPIO.SetGpioOutOnOff(24, 0)--24    24 0 
	TIME.Delay(500);
	GPIO.SetGpioOutOnOff(23, 0)--23  1   23  0 
	TIME.Delay(500);
	
	
	return ret,res
end


--[02]CP,C,,,1,1,1,index[03]
local function F_SWITCH_PTN_BY_INDEX(thirdCfg)
	local ret = "OK" 
	local res = {}
	
	MSG.Println("111111Func %s,status %s",thirdCfg.param[1],thirdCfg.param[2])
	
	SYS.SwitchPtn(gChannel, PatternTable[tonumber(thirdCfg.param[2])])
	
	res = {"switch PTN OK"}
	return ret,res
end

--[02]NP,C,,,1,1,1,ptnname[03]
local function F_SWITCH_PTN_BY_PTNNAME(thirdCfg)
	local ret = "OK" 
	local res = {}
	
	MSG.Println("111111Func %s,status %s",thirdCfg.param[1],thirdCfg.param[2])
	SYS.SwitchPtn(gChannel, thirdCfg.param[2]);
	
	res = {"switch PTN OK"}
	return ret,res
end

function GetFileSize (file)
  local current = file:seek();
  local size = file:seek("end");
  file:seek("set", current);
  return size;
end

--[02]TBC,C,,,1,1,ALL,0[03]
--[02]TBC,C,,,1,1,ALL,1,F:\burn.bin,IC.lua,4000,F:\burn.mcr,F:\aass\burn1.bin[03]
--[02]TBC,C,,,1,1,ALL,2[03]
--[02]TBC,C,,,1,1,ALL,3[03]
local function F_DEMURA_FUNC(thirdCfg)
	local ret = "OK" 
	local res = {}
	
	MSG.Println("111111Func %s,status %s",thirdCfg.param[1],thirdCfg.param[2])
		
	if  thirdCfg.param[2] == "0" then
		MSG.Println("demura")
		DemuraOffExcute()
		if  tRetResp.strResult == "NG" then
			 MSG.Println("DEMURA OFF  NG");
			 res = {"DEMURA OFF  NG"}
			 ret = "NG"
			 return ret,res
		end
		ret = "OK"
		res = {"DEMURA OFF OK"}
	elseif  thirdCfg.param[2] == "1" then
		MSG.Println("?demura?")
		DemuraBurnExcute()
		if  tRetResp.strResult == "NG" then
			 MSG.Println("DEMURA  NG");
			 res = {"DEMURA  NG"}
			 ret = "NG"
			 return ret,res
		end
		ret = "OK"
		res = {"DEMURA OK"}
		local filedata = {};
		local fileToOpen = "//opt//program//demura//demura.bin"
		local fread = io.open(fileToOpen, "rb");
		local tfileSize = GetFileSize(fread);
		
		for line in fread:lines() do
			MSG.Println("BIN %d",tonumber(line,16))
		end
		MSG.Println("BINSize %s",tfileSize)
		fread:close();
		
	elseif  thirdCfg.param[2] == "2" then
		MSG.Println("demura")
		DemuraOnExcute()
    
    
    
    
    --------一  白画面----------------------------
    SYS.SwitchRGB(255, 255, 255)
    TIME.Delay(100);
    
    --------白画面vdd信息--------------------
    local respmsgvdd = {}
    local retvdd = 0;
    retvdd,respmsgvdd = PWR.GetPwrInfo(1, POWER_TYPE_VDD);
    
    --------判断vdd电压值是否在区间内--------
    local resvddv = ""
    if 0 <= respmsgvdd[4] and respmsgvdd[4] <=  gVDD_Limit_OVP then
      resvddv = "OK"
    else
      resvddv = "NG"
    end
    
    --------判断vdd功率是否在区间内--------
    local resvddw = ""
    if 0 <= respmsgvdd[4]*(respmsgvdd[13]/10000) and respmsgvdd[4]*(respmsgvdd[13]/10000) <=  gVDD_Limit_OVP*gVDD_Limit_OCP then
      resvddw = "OK"
    else
      resvddw = "NG"
    end
    
    --------判断vdd电流值是否在区间内--------
    local resvddc = ""
    if 0 <= respmsgvdd[13]/10000 and respmsgvdd[13]/10000 <=  gVDD_Limit_OCP then
      resvddc = "OK"
    else
      resvddc = "NG"
    end
    
    --------打印白画面vdd 电压电流--------
    local powervddv1 = ""
    local powervddc1 = ""
    local powervddw1 = ""
    powervddv1 =  "POWER_1^VDD^WHITE_60HZ^0^"..gVDD_Limit_OVP.."^"..respmsgvdd[4].."^"..resvddv;
    powervddc1 =  "POWER_1^VDD^WHITE_60HZ^0^"..gVDD_Limit_OCP.."^"..(respmsgvdd[13]/10000).."^"..resvddc; --mA
    powervddw1 =  "POWER_1^VDD_MAXV^WHITE^60HZ^^^"..respmsgvdd[4]*(respmsgvdd[13]/10000).."^"..resvddw;


    --------白画面vddio信息--------------------
    local respmsgvddio = {}
    local retvddio = 0;
    retvddio,respmsgvddio = PWR.GetPwrInfo(1, POWER_TYPE_VDDIO);
    
    --------判断vddio电压值是否在区间内--------
    local resvddiov = ""
    if 0 <= respmsgvddio[4] and respmsgvddio[4] <=  gVDDIO_Limit_OVP then
      resvddiov = "OK"
    else
      resvddiov = "NG"
    end
    
    --------判断vddio功率是否在区间内--------
    local resvddiow = ""
    if 0 <= respmsgvddio[4]*(respmsgvddio[13]/10000) and respmsgvddio[4]*(respmsgvddio[13]/10000) <=  gVDDIO_Limit_OVP*gVDDIO_Limit_OCP then
      resvddiow = "OK"
    else
      resvddiow = "NG"
    end
    
    --------判断vddio电流值是否在区间内--------
    local resvddioc = ""
    if 0 <= respmsgvddio[13]/10000 and respmsgvddio[13]/10000 <=  gVDDIO_Limit_OCP then
      resvddioc = "OK"
    else
      resvddioc = "NG"
    end
    
    --------打印白画面vddio 电压电流--------
    local powervddiov1 = ""
    local powervddioc1 = ""
    local powervddiow1 = ""
    powervddiov1 =  "POWER_1^VDDIO^WHITE_60HZ^0^"..gVDDIO_Limit_OVP.."^"..respmsgvddio[4].."^"..resvddiov;
    powervddioc1 =  "POWER_1^VDDIO^WHITE_60HZ^0^"..gVDDIO_Limit_OCP.."^"..(respmsgvddio[13]/10000).."^"..resvddioc; --mA
    powervddiow1 =  "POWER_1^VDDIO_MAXV^WHITE^60HZ^^^"..respmsgvddio[4]*(respmsgvddio[13]/10000).."^"..resvddiow;



    --------白画面ELVDD信息--------------------
    local respmsgELVDD = {}
    local retELVDD = 0;
    retELVDD,respmsgELVDD = PWR.GetPwrInfo(1, POWER_TYPE_ELVDD);
    
    --------判断ELVDD电压值是否在区间内--------
    local resELVDDv = ""
    if 0 <= respmsgELVDD[4] and respmsgELVDD[4] <=  gELVDD_Limit_OVP then
      resELVDDv = "OK"
    else
      resELVDDv = "NG"
    end
    
    --------判断ELVDD功率是否在区间内--------
    local resELVDDw = ""
    if 0 <= respmsgELVDD[4]*(respmsgELVDD[13]/10000) and respmsgELVDD[4]*(respmsgELVDD[13]/10000) <=  gELVDD_Limit_OVP*gELVDD_Limit_OCP then
      resELVDDw = "OK"
    else
      resELVDDw = "NG"
    end
    
    --------判断ELVDD电流值是否在区间内--------
    local resELVDDc = ""
    if 0 <= respmsgELVDD[13]/10000 and respmsgELVDD[13]/10000 <=  gELVDD_Limit_OCP then
      resELVDDc = "OK"
    else
      resELVDDc = "NG"
    end
    
    --------打印白画面ELVDD 电压电流--------
    local powerELVDDv1 = ""
    local powerELVDDc1 = ""
    local powerELVDDw1 = ""
    powerELVDDv1 =  "POWER_1^ELVDD^WHITE_60HZ^0^"..gELVDD_Limit_OVP.."^"..respmsgELVDD[4].."^"..resELVDDv;
    powerELVDDc1 =  "POWER_1^ELVDD^WHITE_60HZ^0^"..gELVDD_Limit_OCP.."^"..(respmsgELVDD[13]/10000).."^"..resELVDDc; --mA
    powerELVDDw1 =  "POWER_1^ELVDD_MAXV^WHITE^60HZ^^^"..respmsgELVDD[4]*(respmsgELVDD[13]/10000).."^"..resELVDDw;

    --------白画面ELVDD信息--------------------
    local respmsgELVSS = {}
    local retELVSS = 0;
    retELVSS,respmsgELVSS = PWR.GetPwrInfo(1, POWER_TYPE_ELVSS);
    
    --------判断ELVSS电压值是否在区间内--------
    local resELVSSv = ""
    if 0 <= respmsgELVSS[4] and respmsgELVSS[4] <=  gELVSS_Limit_OVP then
      resELVSSv = "OK"
    else
      resELVSSv = "NG"
    end
    
    --------判断ELVSS功率是否在区间内--------
    local resELVSSw = ""
    if 0 <= respmsgELVSS[4]*(respmsgELVSS[13]/10000) and respmsgELVSS[4]*(respmsgELVSS[13]/10000) <=  gELVSS_Limit_OVP*gELVSS_Limit_OCP then
      resELVSSw = "OK"
    else
      resELVSSw = "NG"
    end
    
    --------判断ELVSS电流值是否在区间内--------
    local resELVSSc = ""
    if 0 <= respmsgELVSS[13]/10000 and respmsgELVSS[13]/10000 <=  gELVSS_Limit_OCP then
      resELVSSc = "OK"
    else
      resELVSSc = "NG"
    end
    
    --------打印白画面ELVSS 电压电流--------
    local powerELVSSv1 = ""
    local powerELVSSc1 = ""
    local powerELVSSw1 = ""
    powerELVSSv1 =  "POWER_1^ELVSS^WHITE_60HZ^0^"..gELVSS_Limit_OVP.."^"..respmsgELVSS[4].."^"..resELVSSv;
    powerELVSSc1 =  "POWER_1^ELVSS^WHITE_60HZ^0^"..gELVSS_Limit_OCP.."^"..(respmsgELVSS[13]/10000).."^"..resELVSSc; --mA
    powerELVSSw1 =  "POWER_1^ELVSS_MAXV^WHITE^60HZ^^^"..respmsgELVSS[4]*(respmsgELVSS[13]/10000).."^"..resELVSSw;


    --------白画面VBL信息--------------------
    local respmsgVBL = {}
    local retVBL = 0;
    retVBL,respmsgVBL = PWR.GetPwrInfo(1, POWER_TYPE_VBL);
    
    --------判断VBL电压值是否在区间内--------
    local resVBLv = ""
    if 0 <= respmsgVBL[4] and respmsgVBL[4] <=  gVBL_Limit_OVP then
      resVBLv = "OK"
    else
      resVBLv = "NG"
    end
    
    --------判断VBL功率是否在区间内--------
    local resVBLw = ""
    if 0 <= respmsgVBL[4]*(respmsgVBL[13]/10000) and respmsgVBL[4]*(respmsgVBL[13]/10000) <=  gVBL_Limit_OVP*gVBL_Limit_OCP then
      resVBLw = "OK"
    else
      resVBLw = "NG"
    end
    
    --------判断VBL电流值是否在区间内--------
    local resVBLc = ""
    if 0 <= respmsgVBL[13]/10000 and respmsgVBL[13]/10000 <=  gVBL_Limit_OCP then
      resVBLc = "OK"
    else
      resVBLc = "NG"
    end
    
    --------打印白画面VBL 电压电流--------
    local powerVBLv1 = ""
    local powerVBLc1 = ""
    local powerVBLw1 = ""
    powerVBLv1 =  "POWER_1^VBL^WHITE_60HZ^0^"..gVBL_Limit_OVP.."^"..respmsgVBL[4].."^"..resVBLv;
    powerVBLc1 =  "POWER_1^VBL^WHITE_60HZ^0^"..gVBL_Limit_OCP.."^"..(respmsgVBL[13]/10000).."^"..resVBLc; --mA
    powerVBLw1 =  "POWER_1^VBL_MAXV^WHITE^60HZ^^^"..respmsgVBL[4]*(respmsgVBL[13]/10000).."^"..resVBLw;


    --------打印白画面总实际功率--------

    local powerwtotal1 = ""

    powerwtotal1 =  "TOTAL_POWER^W^WHITE^60HZ^^^"..(respmsgvdd[4]*(respmsgvdd[13]/10000)+respmsgvddio[4]*(respmsgvddio[13]/10000)+respmsgELVDD[4]*(respmsgELVDD[13]/10000)+respmsgELVSS[4]*(respmsgELVSS[13]/10000)+respmsgVBL[4]*(respmsgVBL[13]/10000)).."^";

   --------打印白画面最低功率--------
    local powerwLOWER1 = ""

    powerwLOWER1 =  "LOWER_LIMIT^W^WHITE^60HZ^^0.00^^";

   --------打印白画面最高功率--------
    local powerwUPPER1 = ""

    powerwUPPER1 =  "UPPER_LIMIT^W^WHITE^60HZ^^0.00^"..gVDD_Limit_OVP*gVDD_Limit_OCP+gVDDIO_Limit_OVP*gVDDIO_Limit_OCP+gELVDD_Limit_OVP*gELVDD_Limit_OCP+gELVSS_Limit_OVP*gELVSS_Limit_OCP+gVBL_Limit_OVP*gVBL_Limit_OCP.."^";



    --------二  黑画面----------------------------
    SYS.SwitchRGB(0, 0, 0)
    TIME.Delay(100);
    
    --------黑画面vdd信息--------------------
    respmsgvdd = {}
    retvdd = 0;
    retvdd,respmsgvdd = PWR.GetPwrInfo(1, POWER_TYPE_VDD);
    
    --------判断vdd电压值是否在区间内--------
    resvddv = ""
    if 0 <= respmsgvdd[4] and respmsgvdd[4] <=  gVDD_Limit_OVP then
      resvddv = "OK"
    else
      resvddv = "NG"
    end
    
    --------判断vdd功率是否在区间内--------
    resvddw = ""
    if 0 <= respmsgvdd[4]*(respmsgvdd[13]/10000) and respmsgvdd[4]*(respmsgvdd[13]/10000) <=  gVDD_Limit_OVP*gVDD_Limit_OCP then
      resvddw = "OK"
    else
      resvddw = "NG"
    end
    
    --------判断vdd电流值是否在区间内--------
    resvddc = ""
    if 0 <= respmsgvdd[13]/10000 and respmsgvdd[13]/10000 <=  gVDD_Limit_OCP then
      resvddc = "OK"
    else
      resvddc = "NG"
    end
    
    --------打印黑画面vdd 电压电流--------
    local powervddv2 = ""
    local powervddc2 = ""
    local powervddw2 = ""
    powervddv2 =  "POWER_1^VDD^BLACK_60HZ^0^"..gVDD_Limit_OVP.."^"..respmsgvdd[4].."^"..resvddv;
    powervddc2 =  "POWER_1^VDD^BLACK_60HZ^0^"..gVDD_Limit_OCP.."^"..(respmsgvdd[13]/10000).."^"..resvddc; --mA
    powervddw2 =  "POWER_1^VDD_MAXV^BLACK^60HZ^^^"..respmsgvdd[4]*(respmsgvdd[13]/10000).."^"..resvddw;


    --------黑画面vddio信息--------------------
    respmsgvddio = {}
    retvddio = 0;
    retvddio,respmsgvddio = PWR.GetPwrInfo(1, POWER_TYPE_VDDIO);
    
    --------判断vddio电压值是否在区间内--------
    resvddiov = ""
    if 0 <= respmsgvddio[4] and respmsgvddio[4] <=  gVDDIO_Limit_OVP then
      resvddiov = "OK"
    else
      resvddiov = "NG"
    end
    
    --------判断vddio功率是否在区间内--------
    resvddiow = ""
    if 0 <= respmsgvddio[4]*(respmsgvddio[13]/10000) and respmsgvddio[4]*(respmsgvddio[13]/10000) <=  gVDDIO_Limit_OVP*gVDDIO_Limit_OCP then
      resvddiow = "OK"
    else
      resvddiow = "NG"
    end
    
    --------判断vddio电流值是否在区间内--------
    resvddioc = ""
    if 0 <= respmsgvddio[13]/10000 and respmsgvddio[13]/10000 <=  gVDDIO_Limit_OCP then
      resvddioc = "OK"
    else
      resvddioc = "NG"
    end
    
    --------打印黑画面vddio 电压电流--------
    local powervddiov2 = ""
    local powervddioc2 = ""
    local powervddiow2 = ""
    powervddiov2 =  "POWER_1^VDDIO^BLACK_60HZ^0^"..gVDDIO_Limit_OVP.."^"..respmsgvddio[4].."^"..resvddiov;
    powervddioc2 =  "POWER_1^VDDIO^BLACK_60HZ^0^"..gVDDIO_Limit_OCP.."^"..(respmsgvddio[13]/10000).."^"..resvddioc; --mA
    powervddiow2 =  "POWER_1^VDDIO_MAXV^BLACK^60HZ^^^"..respmsgvddio[4]*(respmsgvddio[13]/10000).."^"..resvddiow;


    --------黑画面ELVDD信息--------------------
    respmsgELVDD = {}
    retELVDD = 0;
    retELVDD,respmsgELVDD = PWR.GetPwrInfo(1, POWER_TYPE_ELVDD);
    
    --------判断ELVDD电压值是否在区间内--------
    resELVDDv = ""
    if 0 <= respmsgELVDD[4] and respmsgELVDD[4] <=  gELVDD_Limit_OVP then
      resELVDDv = "OK"
    else
      resELVDDv = "NG"
    end
    
    --------判断ELVDD功率是否在区间内--------
    resELVDDw = ""
    if 0 <= respmsgELVDD[4]*(respmsgELVDD[13]/10000) and respmsgELVDD[4]*(respmsgELVDD[13]/10000) <=  gELVDD_Limit_OVP*gELVDD_Limit_OCP then
      resELVDDw = "OK"
    else
      resELVDDw = "NG"
    end
    
    --------判断ELVDD电流值是否在区间内--------
    resELVDDc = ""
    if 0 <= respmsgELVDD[13]/10000 and respmsgELVDD[13]/10000 <=  gELVDD_Limit_OCP then
      resELVDDc = "OK"
    else
      resELVDDc = "NG"
    end
    
    --------打印黑画面ELVDD 电压电流--------
    local powerELVDDv2 = ""
    local powerELVDDc2 = ""
    local powerELVDDw2 = ""
    powerELVDDv2 =  "POWER_1^ELVDD^BLACK_60HZ^0^"..gELVDD_Limit_OVP.."^"..respmsgELVDD[4].."^"..resELVDDv;
    powerELVDDc2 =  "POWER_1^ELVDD^BLACK_60HZ^0^"..gELVDD_Limit_OCP.."^"..(respmsgELVDD[13]/10000).."^"..resELVDDc; --mA
    powerELVDDw2 =  "POWER_1^ELVDD_MAXV^BLACK^60HZ^^^"..respmsgELVDD[4]*(respmsgELVDD[13]/10000).."^"..resELVDDw;



    --------黑画面ELVSS信息--------------------
    respmsgELVSS = {}
    retELVSS = 0;
    retELVSS,respmsgELVSS = PWR.GetPwrInfo(1, POWER_TYPE_ELVSS);
    
    --------判断ELVSS电压值是否在区间内--------
    resELVSSv = ""
    if 0 <= respmsgELVSS[4] and respmsgELVSS[4] <=  gELVSS_Limit_OVP then
      resELVSSv = "OK"
    else
      resELVSSv = "NG"
    end
    
    --------判断ELVSS功率是否在区间内--------
    resELVSSw = ""
    if 0 <= respmsgELVSS[4]*(respmsgELVSS[13]/10000) and respmsgELVSS[4]*(respmsgELVSS[13]/10000) <=  gELVSS_Limit_OVP*gELVSS_Limit_OCP then
      resELVSSw = "OK"
    else
      resELVSSw = "NG"
    end
    
    --------判断ELVSS电流值是否在区间内--------
    resELVSSc = ""
    if 0 <= respmsgELVSS[13]/10000 and respmsgELVSS[13]/10000 <=  gELVSS_Limit_OCP then
      resELVSSc = "OK"
    else
      resELVSSc = "NG"
    end
    
    --------打印黑画面ELVSS 电压电流--------
    local powerELVSSv2 = ""
    local powerELVSSc2 = ""
    local powerELVSSw2 = ""
    powerELVSSv2 =  "POWER_1^ELVSS^BLACK_60HZ^0^"..gELVSS_Limit_OVP.."^"..respmsgELVSS[4].."^"..resELVSSv;
    powerELVSSc2 =  "POWER_1^ELVSS^BLACK_60HZ^0^"..gELVSS_Limit_OCP.."^"..(respmsgELVSS[13]/10000).."^"..resELVSSc; --mA
    powerELVSSw2 =  "POWER_1^ELVSS_MAXV^BLACK^60HZ^^^"..respmsgELVSS[4]*(respmsgELVSS[13]/10000).."^"..resELVSSw;


    --------黑画面VBL信息--------------------
    respmsgVBL = {}
    retVBL = 0;
    retVBL,respmsgVBL = PWR.GetPwrInfo(1, POWER_TYPE_VBL);
    
    --------判断VBL电压值是否在区间内--------
    resVBLv = ""
    if 0 <= respmsgVBL[4] and respmsgVBL[4] <=  gVBL_Limit_OVP then
      resVBLv = "OK"
    else
      resVBLv = "NG"
    end
    
    --------判断VBL功率是否在区间内--------
    resVBLw = ""
    if 0 <= respmsgVBL[4]*(respmsgVBL[13]/10000) and respmsgVBL[4]*(respmsgVBL[13]/10000) <=  gVBL_Limit_OVP*gVBL_Limit_OCP then
      resVBLw = "OK"
    else
      resVBLw = "NG"
    end
    
    --------判断VBL电流值是否在区间内--------
    resVBLc = ""
    if 0 <= respmsgVBL[13]/10000 and respmsgVBL[13]/10000 <=  gVBL_Limit_OCP then
      resVBLc = "OK"
    else
      resVBLc = "NG"
    end
    
    --------打印黑画面VBL 电压电流--------
    local powerVBLv2 = ""
    local powerVBLc2 = ""
    local powerVBLw2 = ""
    powerVBLv2 =  "POWER_1^VBL^BLACK_60HZ^0^"..gVBL_Limit_OVP.."^"..respmsgVBL[4].."^"..resVBLv;
    powerVBLc2 =  "POWER_1^VBL^BLACK_60HZ^0^"..gVBL_Limit_OCP.."^"..(respmsgVBL[13]/10000).."^"..resVBLc; --mA
    powerVBLw2 =  "POWER_1^VBL_MAXV^BLACK^60HZ^^^"..respmsgVBL[4]*(respmsgVBL[13]/10000).."^"..resVBLw;



    --------打印hei画面总实际功率--------

    local powerwtotal2 = ""

    powerwtotal2 =  "TOTAL_POWER^W^BLACK^60HZ^^^"..(respmsgvdd[4]*(respmsgvdd[13]/10000)+respmsgvddio[4]*(respmsgvddio[13]/10000)+respmsgELVDD[4]*(respmsgELVDD[13]/10000)+respmsgELVSS[4]*(respmsgELVSS[13]/10000)+respmsgVBL[4]*(respmsgVBL[13]/10000)).."^";

   --------打印黑画面最低功率--------
    local powerwLOWER2 = ""

    powerwLOWER2 =  "LOWER_LIMIT^W^BLACK^60HZ^^0.00^^";

   --------打印黑画面最高功率--------
    local powerwUPPER2 = ""

    powerwUPPER2 =  "UPPER_LIMIT^W^BLACK^60HZ^^0.00^"..gVDD_Limit_OVP*gVDD_Limit_OCP+gVDDIO_Limit_OVP*gVDDIO_Limit_OCP+gELVDD_Limit_OVP*gELVDD_Limit_OCP+gELVSS_Limit_OVP*gELVSS_Limit_OCP+gVBL_Limit_OVP*gVBL_Limit_OCP.."^";













    --------三   SLEEP IN----------------------------
    REGS.WRITE(1,0x05,0x28)
    TIME.Delay(100);
    REGS.WRITE(1,0x05,0x10)
    TIME.Delay(100);
    
    --------SLEEP IN vdd信息--------------------
    respmsgvdd = {}
    retvdd = 0;
    retvdd,respmsgvdd = PWR.GetPwrInfo(1, POWER_TYPE_VDD);
    
    --------判断vdd电压值是否在区间内--------
    resvddv = ""
    if 0 <= respmsgvdd[4] and respmsgvdd[4] <=  gVDD_Limit_OVP then
      resvddv = "OK"
    else
      resvddv = "NG"
    end
    
    --------判断vdd功率是否在区间内--------
    resvddw = ""
    if 0 <= respmsgvdd[4]*(respmsgvdd[13]/10000) and respmsgvdd[4]*(respmsgvdd[13]/10000) <=  gVDD_Limit_OVP*gVDD_Limit_OCP then
      resvddw = "OK"
    else
      resvddw = "NG"
    end
    
    --------判断vdd电流值是否在区间内--------
    resvddc = ""
    if 0 <= respmsgvdd[13]/10000 and respmsgvdd[13]/10000 <=  gVDD_Limit_OCP then
      resvddc = "OK"
    else
      resvddc = "NG"
    end
    
    --------打印SLEEP IN vdd 电压电流--------
    local  powervddv3 = ""
    local  powervddc3 = ""
    local  powervddw3 = ""
    powervddv3 =  "POWER_1^VDD^SLEEP_IN_60HZ^0^"..gVDD_Limit_OVP.."^"..respmsgvdd[4].."^"..resvddv;
    powervddc3 =  "POWER_1^VDD^SLEEP_IN_60HZ^0^"..gVDD_Limit_OCP.."^"..(respmsgvdd[13]/10000).."^"..resvddc; --mA
    powervddw3 =  "POWER_1^VDD_MAXV^SLEEP_IN^60HZ^^^"..respmsgvdd[4]*(respmsgvdd[13]/10000).."^"..resvddw;

    --------打印DEEP SLEEP IN vdd 电压电流--------
    local  powervddv4 = ""
    local  powervddc4 = ""
    local  powervddw4 = ""
    powervddv4 =  "POWER_1^VDD^DEEP_SLEEP_IN_60HZ^0^"..gVDD_Limit_OVP.."^"..respmsgvdd[4].."^"..resvddv;
    powervddc4 =  "POWER_1^VDD^DEEP_SLEEP_IN_60HZ^0^"..gVDD_Limit_OCP.."^"..(respmsgvdd[13]/10000).."^"..resvddc; --mA
    powervddw4 =  "POWER_1^VDD_MAXV^DEEP_SLEEP_IN^60HZ^^^"..respmsgvdd[4]*(respmsgvdd[13]/10000).."^"..resvddw;



    --------SLEEP IN vddio信息--------------------
    respmsgvddio = {}
    retvddio = 0;
    retvddio,respmsgvddio = PWR.GetPwrInfo(1, POWER_TYPE_VDD);
    
    --------判断vddio电压值是否在区间内--------
    resvddiov = ""
    if 0 <= respmsgvddio[4] and respmsgvddio[4] <=  gVDDIO_Limit_OVP then
      resvddiov = "OK"
    else
      resvddiov = "NG"
    end
    
    --------判断vddio功率是否在区间内--------
    resvddiow = ""
    if 0 <= respmsgvddio[4]*(respmsgvddio[13]/10000) and respmsgvddio[4]*(respmsgvddio[13]/10000) <=  gVDDIO_Limit_OVP*gVDDIO_Limit_OCP then
      resvddiow = "OK"
    else
      resvddiow = "NG"
    end
    
    --------判断vddio电流值是否在区间内--------
    resvddioc = ""
    if 0 <= respmsgvddio[13]/10000 and respmsgvddio[13]/10000 <=  gVDDIO_Limit_OCP then
      resvddioc = "OK"
    else
      resvddioc = "NG"
    end
    
    --------打印SLEEP INvddio 电压电流--------
    local powervddiov3 = ""
    local powervddioc3 = ""
    local powervddiow3 = ""
    powervddiov3 =  "POWER_1^VDDIO^SLEEP_IN_60HZ^0^"..gVDDIO_Limit_OVP.."^"..respmsgvddio[4].."^"..resvddiov;
    powervddioc3 =  "POWER_1^VDDIO^SLEEP_IN_60HZ^0^"..gVDDIO_Limit_OCP.."^"..(respmsgvddio[13]/10000).."^"..resvddioc; --mA
    powervddiow3 =  "POWER_1^VDDIO_MAXV^SLEEP_IN^60HZ^^^"..respmsgvddio[4]*(respmsgvddio[13]/10000).."^"..resvddiow;
    
    --------打印DEEP_SLEEP_IN vddio 电压电流--------
    local powervddiov4 = ""
    local powervddioc4 = ""
    local powervddiow4 = ""
    powervddiov4 =  "POWER_1^VDDIO^DEEP_SLEEP_IN_60HZ^0^"..gVDDIO_Limit_OVP.."^"..respmsgvddio[4].."^"..resvddiov;
    powervddioc4 =  "POWER_1^VDDIO^DEEP_SLEEP_IN_60HZ^0^"..gVDDIO_Limit_OCP.."^"..(respmsgvddio[13]/10000).."^"..resvddioc; --mA
    powervddiow4 =  "POWER_1^VDDIO_MAXV^DEEP_SLEEP_IN^60HZ^^^"..respmsgvddio[4]*(respmsgvddio[13]/10000).."^"..resvddiow;


    --------SLEEP_INELVDD信息--------------------
    respmsgELVDD = {}
    retELVDD = 0;
    retELVDD,respmsgELVDD = PWR.GetPwrInfo(1, POWER_TYPE_ELVDD);
    
    --------判断ELVDD电压值是否在区间内--------
    resELVDDv = ""
    if 0 <= respmsgELVDD[4] and respmsgELVDD[4] <=  gELVDD_Limit_OVP then
      resELVDDv = "OK"
    else
      resELVDDv = "NG"
    end
    
    --------判断ELVDD功率是否在区间内--------
    resELVDDw = ""
    if 0 <= respmsgELVDD[4]*(respmsgELVDD[13]/10000) and respmsgELVDD[4]*(respmsgELVDD[13]/10000) <=  gELVDD_Limit_OVP*gELVDD_Limit_OCP then
      resELVDDw = "OK"
    else
      resELVDDw = "NG"
    end
    
    --------判断ELVDD电流值是否在区间内--------
    resELVDDc = ""
    if 0 <= respmsgELVDD[13]/10000 and respmsgELVDD[13]/10000 <=  gELVDD_Limit_OCP then
      resELVDDc = "OK"
    else
      resELVDDc = "NG"
    end
    
    --------打印SLEEP_INELVDD 电压电流--------
    local powerELVDDv3 = ""
    local powerELVDDc3 = ""
    local powerELVDDw3 = ""
    powerELVDDv3 =  "POWER_1^ELVDD^SLEEP_IN_60HZ^0^"..gELVDD_Limit_OVP.."^"..respmsgELVDD[4].."^"..resELVDDv;
    powerELVDDc3 =  "POWER_1^ELVDD^SLEEP_IN_60HZ^0^"..gELVDD_Limit_OCP.."^"..(respmsgELVDD[13]/10000).."^"..resELVDDc; --mA
    powerELVDDw3 =  "POWER_1^ELVDD_MAXV^SLEEP_IN^60HZ^^^"..respmsgELVDD[4]*(respmsgELVDD[13]/10000).."^"..resELVDDw;

    --------打印DEEP_SLEEP_IN ELVDD 电压电流--------
    local powerELVDDv4 = ""
    local powerELVDDc4 = ""
    local powerELVDDw4 = ""
    powerELVDDv4 =  "POWER_1^ELVDD^DEEP_SLEEP_IN_60HZ^0^"..gELVDD_Limit_OVP.."^"..respmsgELVDD[4].."^"..resELVDDv;
    powerELVDDc4 =  "POWER_1^ELVDD^DEEP_SLEEP_IN_60HZ^0^"..gELVDD_Limit_OCP.."^"..(respmsgELVDD[13]/10000).."^"..resELVDDc; --mA
    powerELVDDw4 =  "POWER_1^ELVDD_MAXV^DEEP_SLEEP_IN^60HZ^^^"..respmsgELVDD[4]*(respmsgELVDD[13]/10000).."^"..resELVDDw;


    --------SLEEP_INELVSS信息--------------------
    respmsgELVSS = {}
    retELVSS = 0;
    retELVSS,respmsgELVSS = PWR.GetPwrInfo(1, POWER_TYPE_ELVSS);
    
    --------判断ELVSS电压值是否在区间内--------
    resELVSSv = ""
    if 0 <= respmsgELVSS[4] and respmsgELVSS[4] <=  gELVSS_Limit_OVP then
      resELVSSv = "OK"
    else
      resELVSSv = "NG"
    end
    
    --------判断ELVSS功率是否在区间内--------
    resELVSSw = ""
    if 0 <= respmsgELVSS[4]*(respmsgELVSS[13]/10000) and respmsgELVSS[4]*(respmsgELVSS[13]/10000) <=  gELVSS_Limit_OVP*gELVSS_Limit_OCP then
      resELVSSw = "OK"
    else
      resELVSSw = "NG"
    end
    
    --------判断ELVSS电流值是否在区间内--------
    resELVSSc = ""
    if 0 <= respmsgELVSS[13]/10000 and respmsgELVSS[13]/10000 <=  gELVSS_Limit_OCP then
      resELVSSc = "OK"
    else
      resELVSSc = "NG"
    end
    
    --------打印SLEEP_INELVSS 电压电流--------
    local powerELVSSv3 = ""
    local powerELVSSc3 = ""
    local powerELVSSw3 = ""
    powerELVSSv3 =  "POWER_1^ELVSS^SLEEP_IN_60HZ^0^"..gELVSS_Limit_OVP.."^"..respmsgELVSS[4].."^"..resELVSSv;
    powerELVSSc3 =  "POWER_1^ELVSS^SLEEP_IN_60HZ^0^"..gELVSS_Limit_OCP.."^"..(respmsgELVSS[13]/10000).."^"..resELVSSc; --mA
    powerELVSSw3 =  "POWER_1^ELVSS_MAXV^SLEEP_IN^60HZ^^^"..respmsgELVSS[4]*(respmsgELVSS[13]/10000).."^"..resELVSSw;

    --------打印DEEP_SLEEP_IN ELVSS 电压电流--------
    local powerELVSSv4 = ""
    local powerELVSSc4 = ""
    local powerELVSSw4 = ""
    powerELVSSv4 =  "POWER_1^ELVSS^DEEP_SLEEP_IN_60HZ^0^"..gELVSS_Limit_OVP.."^"..respmsgELVSS[4].."^"..resELVSSv;
    powerELVSSc4 =  "POWER_1^ELVSS^DEEP_SLEEP_IN_60HZ^0^"..gELVSS_Limit_OCP.."^"..(respmsgELVSS[13]/10000).."^"..resELVSSc; --mA
    powerELVSSw4 =  "POWER_1^ELVSS_MAXV^DEEP_SLEEP_IN^60HZ^^^"..respmsgELVSS[4]*(respmsgELVSS[13]/10000).."^"..resELVSSw;


    --------SLEEP_INVBL信息--------------------
    respmsgVBL = {}
    retVBL = 0;
    retVBL,respmsgVBL = PWR.GetPwrInfo(1, POWER_TYPE_VBL);
    
    --------判断VBL电压值是否在区间内--------
    resVBLv = ""
    if 0 <= respmsgVBL[4] and respmsgVBL[4] <=  gVBL_Limit_OVP then
      resVBLv = "OK"
    else
      resVBLv = "NG"
    end
    
    --------判断VBL功率是否在区间内--------
    resVBLw = ""
    if 0 <= respmsgVBL[4]*(respmsgVBL[13]/10000) and respmsgVBL[4]*(respmsgVBL[13]/10000) <=  gVBL_Limit_OVP*gVBL_Limit_OCP then
      resVBLw = "OK"
    else
      resVBLw = "NG"
    end
    
    --------判断VBL电流值是否在区间内--------
    resVBLc = ""
    if 0 <= respmsgVBL[13]/10000 and respmsgVBL[13]/10000 <=  gVBL_Limit_OCP then
      resVBLc = "OK"
    else
      resVBLc = "NG"
    end
    
    --------打印SLEEP_INVBL 电压电流--------
    local powerVBLv3 = ""
    local powerVBLc3 = ""
    local powerVBLw3 = ""
    powerVBLv3 =  "POWER_1^VBL^SLEEP_IN_60HZ^0^"..gVBL_Limit_OVP.."^"..respmsgVBL[4].."^"..resVBLv;
    powerVBLc3 =  "POWER_1^VBL^SLEEP_IN_60HZ^0^"..gVBL_Limit_OCP.."^"..(respmsgVBL[13]/10000).."^"..resVBLc; --mA
    powerVBLw3 =  "POWER_1^VBL_MAXV^SLEEP_IN^60HZ^^^"..respmsgVBL[4]*(respmsgVBL[13]/10000).."^"..resVBLw;

    --------打印DEEP_SLEEP_IN VBL 电压电流--------
    local powerVBLv4 = ""
    local powerVBLc4 = ""
    local powerVBLw4 = ""
    powerVBLv4 =  "POWER_1^VBL^DEEP_SLEEP_IN_60HZ^0^"..gVBL_Limit_OVP.."^"..respmsgVBL[4].."^"..resVBLv;
    powerVBLc4 =  "POWER_1^VBL^DEEP_SLEEP_IN_60HZ^0^"..gVBL_Limit_OCP.."^"..(respmsgVBL[13]/10000).."^"..resVBLc; --mA
    powerVBLw4 =  "POWER_1^VBL_MAXV^DEEP_SLEEP_IN^60HZ^^^"..respmsgVBL[4]*(respmsgVBL[13]/10000).."^"..resVBLw;



    --------打印SLEEP_IN画面总实际功率--------

    local powerwtotal3 = ""

    powerwtotal3 =  "TOTAL_POWER^W^SLEEP_IN^60HZ^^^"..(respmsgvdd[4]*(respmsgvdd[13]/10000)+respmsgvddio[4]*(respmsgvddio[13]/10000)+respmsgELVDD[4]*(respmsgELVDD[13]/10000)+respmsgELVSS[4]*(respmsgELVSS[13]/10000)+respmsgVBL[4]*(respmsgVBL[13]/10000)).."^";

   --------打印SLEEP_IN最低功率--------
    local powerwLOWER3 = ""

    powerwLOWER3 =  "LOWER_LIMIT^W^SLEEP_IN^60HZ^^0.00^^";

   --------打印SLEEP_IN最高功率--------
    local powerwUPPER3 = ""

    powerwUPPER3 =  "UPPER_LIMIT^W^SLEEP_IN^60HZ^^0.00^"..gVDD_Limit_OVP*gVDD_Limit_OCP+gVDDIO_Limit_OVP*gVDDIO_Limit_OCP+gELVDD_Limit_OVP*gELVDD_Limit_OCP+gELVSS_Limit_OVP*gELVSS_Limit_OCP+gVBL_Limit_OVP*gVBL_Limit_OCP.."^";


    --------打印DEEP_SLEEP_IN画面总实际功率--------

    local powerwtotal4 = ""

    powerwtotal4 =  "TOTAL_POWER^W^DEEP_SLEEP_IN^60HZ^^^"..(respmsgvdd[4]*(respmsgvdd[13]/10000)+respmsgvddio[4]*(respmsgvddio[13]/10000)+respmsgELVDD[4]*(respmsgELVDD[13]/10000)+respmsgELVSS[4]*(respmsgELVSS[13]/10000)+respmsgVBL[4]*(respmsgVBL[13]/10000)).."^";

   --------打印DEEP_SLEEP_IN最低功率--------
    local powerwLOWER4 = ""

    powerwLOWER4 =  "LOWER_LIMIT^W^DEEP_SLEEP_IN^60HZ^^0.00^^";

   --------打印DEEP_SLEEP_IN最高功率--------
    local powerwUPPER4 = ""

    powerwUPPER4 =  "UPPER_LIMIT^W^DEEP_SLEEP_IN^60HZ^^0.00^"..gVDD_Limit_OVP*gVDD_Limit_OCP+gVDDIO_Limit_OVP*gVDDIO_Limit_OCP+gELVDD_Limit_OVP*gELVDD_Limit_OCP+gELVSS_Limit_OVP*gELVSS_Limit_OCP+gVBL_Limit_OVP*gVBL_Limit_OCP.."^";





    
    
    
		if  tRetResp.strResult == "NG" then
			 MSG.Println("DEMURA ON  NG");
			 res = {"DEMURA ON  NG"}
			 ret = "NG"
			 return ret,res
		end
		ret = "OK"
		res = {"DEMURA ON OK",powervddv1,powervddv2,powervddv3,powervddv4,powervddc1,powervddc2,powervddc3,powervddc4,powervddw1,powervddw2,powervddw3,powervddw4,powervddiov1,powervddiov2,powervddiov3,powervddiov4,powervddioc1,powervddioc2,powervddioc3,powervddioc4,powervddiow1,powervddiow2,powervddiow3,powervddiow4,powerELVDDv1,powerELVDDv2,powerELVDDv3,powerELVDDv4,powerELVDDc1,powerELVDDc2,powerELVDDc3,powerELVDDc4,powerELVDDw1,powerELVDDw2,powerELVDDw3,powerELVDDw4,powerELVSSv1,powerELVSSv2,powerELVSSv3,powerELVSSv4,powerELVSSc1,powerELVSSc2,powerELVSSc3,powerELVSSc4,powerELVSSw1,powerELVSSw2,powerELVSSw3,powerELVSSw4,powerVBLv1,powerVBLv2,powerVBLv3,powerVBLv4,powerVBLc1,powerVBLc2,powerVBLc3,powerVBLc4,powerVBLw1,powerVBLw2,powerVBLw3,powerVBLw4,powerwtotal1,powerwtotal2,powerwtotal3,powerwtotal4,powerwLOWER1,powerwLOWER2,powerwLOWER3,powerwLOWER4,powerwUPPER1,powerwUPPER2,powerwUPPER3,powerwUPPER4}
	elseif  thirdCfg.param[2] == "3" then
		MSG.Println("Erase")
		DemuraClearExcute()
		if  tRetResp.strResult == "NG" then
			 MSG.Println("DEMURA ERASE  NG");
			 res = {"DEMURA ERASE  NG"}
			 ret = "NG"
			 return ret,res
		end
		ret = "OK"
		res = {"DEMURA ERASE OK"}
	else
		MSG.Error("Wrong param")
	end
	
	return ret,res
end

--[02]EXEC_SCRIPT,C,,,1,1,1,FUNCEX,255[03]
local function F_FUNCEX(thirdCfg)
	local ret = "OK" 
	local res = {}
	
   MSG.Println("111111Func %s,status %s",thirdCfg.param[1],thirdCfg.param[2])

	return ret,res
end

--[02]WRITE_REG_IIC,C,,,1,1,1,0,0x20,1,0x02,1,1,0x01,,[03]
local function F_WRITE_IIC(thirdCfg)
	MSG.Debug("F_WRITE_IIC")
	local Ret = "OK"
	local res = {}
	local I2CId = tonumber(thirdCfg.param[8])
	local DevAddr = tonumber(thirdCfg.param[9])
	local RegLen =tonumber(thirdCfg.param[10])
	local RegAddr = tonumber(thirdCfg.param[11])
	local WriteLen = tonumber(thirdCfg.param[12])
	local WriteUnit = tonumber(thirdCfg.param[13])
	local WriteData ={tonumber(thirdCfg.param[14])}
	
	ret = I2C.WriteI2C(I2CId, DevAddr, RegLen, RegAddr, WriteLen, WriteUnit, WriteData)
	if ret ~= 0 then
		Ret = "NG"
	end
res = {"Write IIC"}

return Ret,res;
end

local function F_GP(thirdCfg)
	local ret = "OK" 
	local res = {}
	
	MSG.Println("111111Func %s,status %s",thirdCfg.param[1],thirdCfg.param[2],thirdCfg.param[3],thirdCfg.param[4]);
	local r = tonumber(thirdCfg.param[2]);
	local g = tonumber(thirdCfg.param[3]);
	local b  = tonumber(thirdCfg.param[4]);
	if r == 0 and g == 0 and b~=0 then
		SYS.SwitchPtn(gChannel, string.format("%db.a1",b));
	elseif r == 0 and b == 0 and g~=0 then
		SYS.SwitchPtn(gChannel, string.format("%dg.a1",g));
	elseif b == 0 and g == 0 and r~=0 then
		SYS.SwitchPtn(gChannel, string.format("%dr.a1",r));
	else
		SYS.SwitchPtn(gChannel, string.format("%dw.a1",r));
	end
	TIME.Delay(100)
	return ret,res
end

--[02]NP,C,,,1,1,1,patternName[03]
local function F_NP(thirdCfg)
	local ret = "OK" 
	local res = {}
	
	MSG.Println("111111Func %s,status %s",thirdCfg.param[1],thirdCfg.param[2])
	
	local patternName = thirdCfg.param[2] ;
	SYS.CloseRGB();
	SYS.SwitchPtn(gChannel, patternName);
	
	return ret,res
end

--[02]GPMVTID,C,,,1,1,1[03]
local function F_GPMVTID(thirdCfg)
    local ret = "OK"   
	local res = {"AGC OK"}    
  
  pannelid = "123456"
  
  if ret == 1 then
    ret = "NG"  
    res = {"GPMVTID NG"}   
  else
    
    ret = "OK"  
    res = {"GPMVTID OK"}   
  end

	return ret,res,pannelid
end

--[02]AGC,C,,,1,1,1,mode[03]
local function F_AGC(thirdCfg)
    local ret = "OK"   
	local res = {"AGC OK"}    
  
  ret = F_START_GAMMA()
  
  if ret == 1 then
    ret = "NG"  
    res = {"AGC NG"}   
  else
    ret = "OK"  
    res = {"AGC OK"}   
  end

	return ret,res
end

--[02]AGR,C,,,1,1,1[03]
local function F_AGR(thirdCfg)
    local ret = "OK"   
	local res = {"AGR OK"}    
  
  ret = F_START_GAMMA()
  
  if ret == 1 then
    ret = "NG"  
    --res = {"AGR NG"}   
  else
    ret = "OK"  
    --res = {"AGR OK"}   
  end

	return ret,res
end

--[02]PINF,C,,,1,1,1,panelid[03]
local function F_PINF(thirdCfg)
    local ret = "OK"   
	local res = {"PINF OK"}    
  
  
  if thirdCfg.param[2] == nil then
    ret = "NG"  
    res = {"PINF NG"}   
  else
    ret = "OK"  
    res = {"PINF OK"}   
	gPanelId = thirdCfg.param[2]
	MSG.Println("panelid_Func %s,status %s",thirdCfg.param[1],gPanelId)
  end
  
	return ret,res
end


function F_JUDGE_VDD2()
  local respmsg = {}
  local nRet = 1;
  TIME.Delay(100);
  ret,respmsg = PWR.GetPwrInfo(1, POWER_TYPE_VDD);
  local nMinCurrent = 100;  
  local nMaxCurrent = 700000;--- 35000  nA
  MSG.Warning ( "START VDD");
  MSG.Warning ( "VDD1 respmsg[5]:".. respmsg[5]);
  -- ELVSS   VGH  VDDIO VDD  VBL
  if tonumber(respmsg[5]) > nMaxCurrent or tonumber(respmsg[5]) < nMinCurrent then
   return 1;
  end
  return 0;
end


function F_GET_DEV_INFO()
	local ret = "OK"
	local res = {}
	local moduleName, moduleExist = GetModuleName();
	local fpgaversion = GetFPGAVersion();
	local armversion = GetArmVersion()

	res = {"RECIPE_NAME="..moduleName..","..
				"PG_VERSION="..armversion..","..
				"FPGA_VERSION="..fpgaversion..","..
				"VCI_V="..tostring(gVDD)..","..
				"VDDIO_V="..tostring(gVDDIO)..","..
				"ELVSS_V="..tostring(gELVSS)..","..
				"ELVDD_V="..tostring(gELVDD)..","..
				"AVDD_V="..tostring(gVBL)..","..
				"DVDD_V="..tostring(gVGH)..","..
				"MTP_V="..tostring(gVDD)..","..
				"TP-DVDD_V="..tostring(gTPVDD)..","..
				"EXT1_V=".."NILL"..","..
				"VCI0_V=".."NILL"..","..
				"VCI_CURRENT_UP_LIMIT="..tostring(gVDD_Limit_OCP)..","..
				"VCI_CURRENT_DOWN_LIMIT="..tostring(gVDD_Limit_UCP)..","..
				"VDDIO_CURRENT_UP_LIMIT="..tostring(gVDDIO_Limit_OCP)..","..
				"VDDIO_CURRENT_DOWN_LIMIT="..tostring(gVDDIO_Limit_UCP)..","..
				"ELVSS_CURRENT_UP_LIMIT="..tostring(gELVSS_Limit_OCP)..","..
				"ELVSS_CURRENT_DOWN_LIMIT="..tostring(gELVSS_Limit_UCP)..","..
				"ELVDD_CURRENT_UP_LIMIT="..tostring(gELVDD_Limit_OCP)..","..
				"ELVDD_CURRENT_DOWN_LIMIT="..tostring(gELVDD_Limit_UCP)..","..
				"AVDD_CURRENT_UP_LIMIT="..tostring(gVBL_Limit_OCP)..","..
				"AVDD_CURRENT_DOWN_LIMIT="..tostring(gVBL_Limit_UCP)..","..
				"DVDD_CURRENT_UP_LIMIT="..tostring(gVGH_Limit_OCP)..","..
				"DVDD_CURRENT_DOWN_LIMIT="..tostring(gVGH_Limit_UCP)..","..
				"MTP_CURRENT_UP_LIMIT="..tostring(gVDD_Limit_OCP)..","..
				"MTP_CURRENT_DOWN_LIMIT="..tostring(gVDD_Limit_UCP)..","..
				"TP-DVDD_CURRENT_UP_LIMIT="..tostring(gTPVDD_Limit_OCP)..","..
				"TP-DVDD_CURRENT_DOWN_LIMIT="..tostring(gTPVDD_Limit_UCP)..","..
				"EXT1_CURRENT_UP_LIMIT=".."NILL"..","..
				"EXT1_CURRENT_DOWN_LIMIT=".."NILL"..","..
				"EXT2_CURRENT_UP_LIMIT=".."NILL"..","..
				"EXT2_CURRENT_DOWN_LIMIT=".."NILL"}
	return ret,res
end
--[02]CGMT,C,,,1,1,1,panelid[03]
function F_CGMT()
	local ret = "OK"
	local res = {}
	local moduleName, moduleExist = GetModuleName();

	res = {"RECIPE_NAME="..moduleName}
	return ret,res
end


--[02]GCV,C,,,1,1,3F[03]
function F_GET_VolCurInfo(thirdCfg)
	
	local respmsg = {}
	local ret = "OK"
	local res = {}
	local nret = 0
	
	MSG.Println("GCV Command Start")
	--MSG.Println(tonumber(thirdCfg.param[2],16))
	local flag = 0x3f
	res[1]=""
	--local flag = tonumber(thirdCfg.param[2],16)
	gChannel = 1
	if flag & 0x20 == 0x20 then
		respmsg = {}
		nret,respmsg = PWR.GetPwrInfo(1, POWER_TYPE_VDD);
		if nret ~= 0 then
			ret = "NG"
			return ret,res
		end
		--table.insert(res,"VDD Vol= ".. respmsg[4] .." VDD Cur= ".. respmsg[5])
		res[1]=res[1].."Vddh"..gChannel..","..gVDD_Limit_OVP..",Vddl"..gChannel..","..gVDD_Limit_UVP..",Vdd"..gChannel..","..respmsg[4] ..",Iddh"..gChannel..","..gVDD_Limit_OCP*100000 ..",Iddl"..gChannel..","..gVDD_Limit_UCP*100000 ..",Idd"..gChannel..","..respmsg[5]..","
	end
	
	if flag & 0x04 == 0x04 then
		respmsg = {}
		nret,respmsg = PWR.GetPwrInfo(1, POWER_TYPE_VBL);
		if nret ~= 0 then
			ret = "NG"
			return ret,res
		end
		--table.insert(res,"VBL Vol= ".. respmsg[4] .." VBL Cur= ".. respmsg[5])
		res[1]=res[1].."Vblh"..gChannel..","..gVBL_Limit_OVP..",Vbll"..gChannel..","..gVBL_Limit_UVP..",Vbl"..gChannel..","..respmsg[4] ..",Iblh"..gChannel..","..gVBL_Limit_OCP*100000 ..",Ibll"..gChannel..","..gVBL_Limit_UCP*100000 ..",Ibl"..gChannel..","..respmsg[5]..","
	end
	
	if flag & 0x10 == 0x10 then
		respmsg = {}
		nret,respmsg = PWR.GetPwrInfo(1, POWER_TYPE_VDDIO);
		if nret ~= 0 then
			ret = "NG"
			return ret,res
		end
		--table.insert(res,"VDDIO Vol= ".. respmsg[4] .." VDDIO Cur= ".. respmsg[5])
		res[1]=res[1].."Vddioh"..gChannel..","..gVDDIO_Limit_OVP..",Vddiol"..gChannel..","..gVDDIO_Limit_UVP..",Vddio"..gChannel..","..respmsg[4] ..",Iddioh"..gChannel..","..gVDDIO_Limit_OCP*100000 ..",Iddiol"..gChannel..","..gVDDIO_Limit_UCP*100000 ..",Iddio"..gChannel..","..respmsg[5]..","
	end
	
	
	if flag & 0x02 == 0x02 then
		respmsg = {}
		nret,respmsg = PWR.GetPwrInfo(1, POWER_TYPE_ELVDD);
		if nret ~= 0 then
			ret = "NG"
			return ret,res
		end
		--table.insert(res,"ELVDD Vol= ".. respmsg[4] .." ELVDD Cur= ".. respmsg[5])
		res[1]=res[1].."Elvddh"..gChannel..","..gELVDD_Limit_OVP..",Elvddl"..gChannel..","..gELVDD_Limit_UVP..",Elvdd"..gChannel..","..respmsg[4] ..",IElvddh"..gChannel..","..gELVDD_Limit_OCP*100000 ..",IElvddl"..gChannel..","..gELVDD_Limit_UCP*100000 ..",IElvdd"..gChannel..","..respmsg[5]..","
	end
	
	if flag & 0x01 == 0x01 then
		respmsg = {}
		nret,respmsg = PWR.GetPwrInfo(1, POWER_TYPE_ELVSS);
		if nret ~= 0 then
			ret = "NG"
			return ret,res
		end
		--table.insert(res,"ELVSS Vol= ".. respmsg[4] .." ELVSS Cur= ".. respmsg[5])
		res[1]=res[1].."Elvssh"..gChannel..","..gELVSS_Limit_OVP..",Elvssl"..gChannel..","..gELVSS_Limit_UVP..",Elvss"..gChannel..","..respmsg[4] ..",IElvssh"..gChannel..","..gVDD_Limit_OCP*100000 ..",IElvssl"..gChannel..","..gVDD_Limit_UCP*100000 ..",IElvss"..gChannel..","..respmsg[5]..","
	end
	
	if flag & 0x08 == 0x08 then
		respmsg = {}
		nret,respmsg = PWR.GetPwrInfo(1, POWER_TYPE_VGH);
		if nret ~= 0 then
			ret = "NG"
			return ret,res
		end
		--table.insert(res,"VGH Vol= ".. respmsg[4] .." VGH Cur= ".. respmsg[5])
		res[1]=res[1].."Vghh"..gChannel..","..gVGH_Limit_OVP..",Vghl"..gChannel..","..gVGH_Limit_UVP..",Vgh"..gChannel..","..respmsg[4] ..",Ighh"..gChannel..","..gVGH_Limit_OCP*100000 ..",Ighl"..gChannel..","..gVGH_Limit_UCP*100000 ..",Igh"..gChannel..","..respmsg[5]..","
	end
	
	respmsg = {}
	nret,respmsg = PWR.GetPwrInfo(1, POWER_TYPE_VGL);
	if nret ~= 0 then
		ret = "NG"
		return ret,res
	end
	--table.insert(res,"ELVSS Vol= ".. respmsg[4] .." ELVSS Cur= ".. respmsg[5])
	res[1]=res[1].."Vglh"..gChannel..","..gVGL_Limit_OVP..",Vgll"..gChannel..","..gVGL_Limit_UVP..",Vgl"..gChannel..","..respmsg[4] ..",IVglh"..gChannel..","..gVGL_Limit_OCP*100000 ..",IVgll"..gChannel..","..gVGL_Limit_UCP*100000 ..",IVgl"..gChannel..","..respmsg[5]..","


	respmsg = {}
	nret,respmsg = PWR.GetPwrInfo(1, POWER_TYPE_TPVDD);
	if nret ~= 0 then
		ret = "NG"
		return ret,res
	end
	--table.insert(res,"ELVSS Vol= ".. respmsg[4] .." ELVSS Cur= ".. respmsg[5])
	res[1]=res[1].."Tpvddh"..gChannel..","..gTPVDD_Limit_OVP..",Tpvddl"..gChannel..","..gTPVDD_Limit_UVP..",Tpvdd"..gChannel..","..respmsg[4] ..",ITpvddh"..gChannel..","..gTPVDD_Limit_OCP*100000 ..",ITpvddl"..gChannel..","..gTPVDD_Limit_UCP*100000 ..",ITpvdd"..gChannel..","..respmsg[5]..","


	respmsg = {}
	nret,respmsg = PWR.GetPwrInfo(1, POWER_TYPE_TPVDDIO);
	if nret ~= 0 then
		ret = "NG"
		return ret,res
	end
	--table.insert(res,"ELVSS Vol= ".. respmsg[4] .." ELVSS Cur= ".. respmsg[5])
	res[1]=res[1].."Tpvddioh"..gChannel..","..gTPVDDIO_Limit_OVP..",Tpvddiol"..gChannel..","..gTPVDDIO_Limit_UVP..",Tpvddio"..gChannel..","..respmsg[4] ..",ITpvddioh"..gChannel..","..gTPVDDIO_Limit_OCP*100000 ..",ITpvddiol"..gChannel..","..gTPVDDIO_Limit_UCP*100000 ..",ITpvddio"..gChannel..","..respmsg[5]
	return ret,res
end


--[02]GPSI,C,,,1,1,1[03]
local function F_GPSI(thirdCfg)
    local ret = "OK"   
	local res = {}  
	local Recipe_Name = GetModuleName();
	local ARM_VERSION = SYS.GetArmVersion()
	local FPGA_VERSION = SYS.GetFPGAVersion()
	MSG.Println(ARM_VERSION)
	if Recipe_Name == "" or FPGA_VERSION == "" or Recipe_Name == nil or FPGA_VERSION == nil then
		ret = "NG"	
	end
	res = {Recipe_Name,ARM_VERSION,""}	
  
	return ret,res
end

--[02]APIC,C,,,1,1,1,1[03]
local function F_APIC(thirdCfg)
    local ret = "OK"   
	local res = {}   
	MSG.Println(thirdCfg.param[1])
	MSG.Println(thirdCfg.param[2])
	gSwitchALLPtn = tonumber(thirdCfg.param[2])
	return ret,res
end

--[02]APIER,C,,,1,1,1,PanelId[03]
local function F_APIER(thirdCfg)
    local ret = "OK"   
	local res = {} 
	MSG.Println(thirdCfg.param[2])
	if thirdCfg.param[2] == "0" then
		MSG.Println("APIER OK")
	else
		MSG.Warning("APIER NG")
	end
	return ret,res
end

--[02]ISC,C,,,1,1,1,PanelId,1,QRCode[03]
local function F_ISC(thirdCfg)
    local ret = "OK"   
	local res = {}    
	MSG.Println(thirdCfg.param[1])
	MSG.Println(thirdCfg.param[2])
	MSG.Println(thirdCfg.param[3])
	gPanelID = thirdCfg.param[2]
	gQRCode = thirdCfg.param[3]

	return ret,res
end

--[02]IEC,C,,,1,1,1,PanelId,1,QRCode[03]
local function F_IEC(thirdCfg)
    local ret = "OK"   
	local res = {}    
	MSG.Println(thirdCfg.param[1])
	MSG.Println(thirdCfg.param[2])
	MSG.Println(thirdCfg.param[3])
	
	return ret,res
end

--[02]SQCC,C,,,1,1,1,PanelId,1,QRCode[03]
local function F_SQCC(thirdCfg)
    local ret = "OK"   
	local res = {}
	if thirdCfg.param[2] == "0" then
		MSG.Println("SQCC OK")
	else
		MSG.Warning("SQCC NG")
	end
  
	return ret,res
end


ThirdPartyMap =
{
	["POWERFUNC"] = F_POWER_FUNC,
	["CONTACT"] =F_CONTACT,
	["UNCONTACT"] =F_UNCONTACT,
	["SWITCHPTNBYINDEX"] = F_SWITCH_PTN_BY_INDEX,
	["SWITCHPATTREN"] = F_SWITCH_PTN_BY_PTNNAME,
	["DEMURAFUNC"] = F_DEMURA_FUNC,
	["FUNCEX"] = F_FUNCEX,
	["WRITE_IIC"] = F_WRITE_IIC,
	["GP"] = F_GP,
	["F_NP"] = F_NP,
	["AGC"] = F_AGC,
	["AGR"] = F_AGR,
	["GPMVTID"] = F_GPMVTID,
	["PINF"] = F_PINF,
	["GET_DEV_INFO"] = F_GET_DEV_INFO,
	["CGMT"] = F_CGMT,
	["GCV"] = F_GET_VolCurInfo,
	["GPSI"] = F_GPSI,
	["APIC"] = F_APIC,
	["APIER"] = F_APIER,
	["ISC"] = F_ISC,
	["IEC"] = F_IEC,
	["SQCC"] = F_SQCC,
}

function F_THIRD_CMD_PROCESS(thirdCfg)
    
  local ret = "OK" -- "OK", "NG"
  local res = {} -- exp. {"test third func",2,7}
  local nRet = 0  --0 ==OK,1==NG
    
  MSG.Println("F_THIRD_CMD_PROCESS ... start")
	
	local ThirdFunc = nil
	ThirdFunc = ThirdPartyMap[thirdCfg.param[1]]
	if ThirdFunc == nil then
		MSG.Println("Unregistered!Unregistered!Unregistered!")
		ret = "NG"
		res = {"Unregistered"}
		return ret,res;
	end


if thirdCfg.param[1]  == "CONTACT" then
 for i= 1,2  do
		if i==1 then
			F_STEP_RESET()
			clearstepno()
		end 

		TIME.Delay(500);
		
		F_CONTACT(thirdCfg)

	   TIME.Delay(500);

    tRetResp =  poweron()

		g_StepNo = 1;
    
    local nRet =  F_JUDGE_VDD2();

	
	  if i == 2 and (tRetResp.strResult == "NG" or  nRet ==1) then
			 MSG.Println("CONTACT  NG");
			F_STEP_RESET()
		    clearstepno()
			-- res = {"CONTACT  NG"}
			TIME.Delay(500);
			F_UNCONTACT(thirdCfg)
			 ret = "NG"
			 return ret,res
	  elseif i== 1 and (tRetResp.strResult =="NG" or  nRet ==1)then
		    F_STEP_RESET()
		    clearstepno()
		    TIME.Delay(500);
			F_UNCONTACT(thirdCfg)
	  else
			ret = "OK"
			res = {"CONTACT OK"}
			break;
		end
 
	end
 
  elseif thirdCfg.param[1]  == "UNCONTACT" then

    F_STEP_RESET()
    clearstepno()

    TIME.Delay(500);
    F_UNCONTACT(thirdCfg)
    MSG.Println("UNCONTACT  OK")
	ret = "OK"
	res = {"UNCONTACT  OK"}
	
	else
         ret,res = ThirdFunc(thirdCfg)
	end
	
	--ret,res = ThirdFunc(thirdCfg)
	
	MSG.Println("F_THIRD_CMD_PROCESS ... end")

  -- res = {"Unregistered"}
  return ret, res
end

function F_THIRD_CMD_REPLY(k_cmd,Para,ret)
	local factoryTestInfo = {
        cmd             = "commonluafunc",
        pg              = {1},      -- PG ID, exp:[1,2,3];[255]all PG
		channel         = {1},
		position = -1,
		['3rdcmd'] = tostring(k_cmd),
		param = {},
		--result = tostring(rst),
    }
	for i = 1, #Para do
		factoryTestInfo.param[i] = Para[i]
	end
	
	if ret ~= nil then
		factoryTestInfo.result = ret
	end
	
    factoryTestInfo.pg[1] = GetPgId()

    ReportInfo(factoryTestInfo)
end
