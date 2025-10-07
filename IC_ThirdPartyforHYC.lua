-----------------------------
--Model : 
--LSI :
--TYPE :
--VERSION : 
--DATE : 
-----------------------------

tRetResp = {strResult ="OK"}
g_RUNNINGSTATE = 0


--[02][02]0015Ch,1,PTRN,PAINT,255,0,255[03]
--[02][02]0015Ch,1,PTRN,3[03]
local function F_Third_SHOWPTN(thirdCfg)
    local ret = "OK" 
    local res = {}
    local chn = 1
    if thirdCfg.param[2] == "PAINT" then
        local R = tonumber(thirdCfg.param[3])
        local G = tonumber(thirdCfg.param[4])
        local B = tonumber(thirdCfg.param[5])
        MSG.Debug("SHOWRGB")
        SYS.SwitchRGB(chn, R, G, B)
    else
        MSG.Debug("Show ptn by index")
        MSG.Debug("param[1]: %s", thirdCfg.param[1])
        MSG.Debug("param[2]: %s", thirdCfg.param[2])
        MSG.Debug("param[3]: %s", thirdCfg.param[3])
        MSG.Debug("param[4]: %s", thirdCfg.param[4])
        MSG.Debug("param[5]: %s", thirdCfg.param[5])
        local step = tonumber(thirdCfg.param[2]);
        local funname = string.format("F_STEP_%.2d", step)
        local fun =_G[funname]

        if(step == 0) then
            funname = string.format("F_STEP_%.2d", (step + 10))
        elseif(step == 1) then
            funname = string.format("F_STEP_%.2d", (step + 10))
        elseif(step == 3) then
            funname = string.format("F_STEP_%.2d", (step + 10))
        elseif(step == 4) then
            funname = string.format("F_STEP_%.2d", (step + 10))
        else
            MSG.Debug("Show ptn by index111")
        end
        fun =_G[funname]
        if fun then
            ret = fun()
            --ret = 0
        else
            ret = 1
        end
        if ret == "OK" or ret == 0 then
           ret = "OK"
           SYS.SetCurrentStepNo(step)
        else
           ret = "NG" 
        end
    end
    return ret,res;
end


--[02][02]0009Ch,1,TURNON[03]
local function F_Third_POWER_ON(thirdCfg)
    local ret = "OK" 
    local res = {}
    local nret = 0
    local PanelID = ""
    local chn = 1;

    gPanelID = SYS.GetPanelId(chn)
    --MSG.PRINTLN("-------"..gPanelID)
    MSG.Debug("F_Third_POWER_ON")
    local pwrStatus = PWR.GetPowerStatus()
    if pwrStatus ~= "on" then
        --if SYS.GetLockStepStatus() ==1 then  --lock on current step
      --[[
            gLastPowerOffPtnName = SYS.GetPatternName()
            ret = PWR_POWERON();
            if ret ~= 0 then
                F_POWER_OFF()                
            else
                SYS.SwitchPtn(chn,gLastPowerOffPtnName)
            end
            res[1] = gPanelID
        else
            --]]
            g_StepNo = 1;
			ret = PWR_POWERON()
           --ret = F_STEP_00()
            if ret ~= 0 then
                F_POWER_OFF();
            else
                local fun = _G["F_STEP_01"]
                ret = fun()
            end
            --check gPanelID
            --[[
            if gPanelID == "" or gPanelID == nil then
                ret = "NG"
                PanelID = "12345"
                MSG.Error("please check gPanelID !")
            else
                PanelID = gPanelID
            end
            ]]--
            if ret == 0 then
                SYS.SetCurrentStepNo(g_StepNo)
            end
        --end
    else
        MSG.Warning("Please don't repeat Power ON! ")
        ret = 1;
    end
    if ret == 0 then
        ret = "OK"
    else
        ret = "NG"
    end
    res[1] = PanelID
    MSG.Debug("F_Third_POWER_ON：ret = %s, res = %s", ret, string.format("%s", res))
    return ret,res
end

--[02][02]0009Ch,1,TURNOFF[03]
local function F_Third_POWER_OFF(thirdCfg)
    local ret = "OK" 
    local res = {}
    local chn = 1
    --gPanelID = SYS.GetPanelId(chn)
    MSG.Debug("F_Third_POWER_OFF")
    --[[    
    if SYS.GetLockStepStatus() == 0 then
        if F_STEP_RESET() == 0 then
            ret = "OK"
        else
            ret = "NG"
        end
        -- check gPanelID
        local PanelID = ""
        if gPanelID == "" or gPanelID == nil then
            ret = "NG"
            res[1] = 1
            PanelID = "12345"
            MSG.Error("please check gPanelID !")
        else
            PanelID = gPanelID
        end
        res[1] = PanelID
    else
        --]]
        if F_POWER_OFF() == 0 then
            ret = "OK"
        else
            ret = "NG"
        end
        res[1] = gPanelID
    --end
    g_RUNNINGSTATE = 3
    MSG.Debug("F_Third_POWER_OFF：ret = %s, res = %s", ret, string.format("%s", res))
    return ret,res
end

--[02][02]0009Ch,1,KEY,NEXT[03]
local function F_Third_NEXT(thirdCfg)
    
    local ret = "OK" 
    local res = {}
    local nRet = 0
    local chn = SYS.GetCh()
    
    gPanelID = SYS.GetPanelId(chn)
        
    if  (SYS.GetLockStepStatus() == 1)  then
        ret = "NG"
        res = {"Lock status,Please wait"}
        MSG.Error("Lock status,Please wait!")
        return ret,res
    end
    
    MSG.Debug("F_Third_NEXT")
    
    g_StepNo = SYS.GetCurrentStepNo()
    
    if g_StepNo == 0 then
        
       nRet = PWR_POWERON()
        
    end
    
    g_StepNo = g_StepNo + 1
    
        
    if nRet == 0 then

        local funname = string.format("F_STEP_%.2d", g_StepNo)
        local fun =_G[funname]
        if fun then
            
            nRet = fun()
            
        else
            
            local tab = {}
            local PgId= {SYS.GetPgId()}
            
            tab = {
                cmd = "allpatterncutcomplete",
                pg = PgId,
                result = "0",
                }
            SYS.SendAsyncInfoToThird(tab)
            
            MSG.Error("Has been to the last picture")
            
            g_StepNo = g_StepNo - 1
            SYS.SetCurrentStepNo(g_StepNo)
            
            nRet = 1
        end
           
    end
    
    if nRet ~= 0 then
        ret = "NG"
        res[1] = 1
    else
        ret = "OK"
        res[1] = 0
        
        SYS.SetCurrentStepNo(g_StepNo)
    end
    
    local PanelID = ""
    -- check gPanelID
    if gPanelID == "" or gPanelID == nil then
        ret = "NG"
        res[1] = 1
        PanelID = "12345"
        MSG.Error("please check gPanelID !")
    
    else
        PanelID = gPanelID
    end
    res[2] = PanelID

    return ret, res;

end

--[02][02]0009Ch,1,KEY,BACK[03]
local function F_Third_BACK(thirdCfg)
    
    local ret = "OK" 
    local res = {}
    local nRet = 0
    local chn = SYS.GetCh()
    
    gPanelID = SYS.GetPanelId(chn)
    
    if  (SYS.GetLockStepStatus() == 1)  then
        ret = "NG"
        res[1] = 1
        MSG.Error("Lock status,Please wait!")
        return ret,res
    end
    
    MSG.Debug("F_Third_BACK")
    
    g_StepNo = SYS.GetCurrentStepNo()
    
    g_StepNo = g_StepNo - 1
    
    
    local funname = string.format("F_STEP_%.2d", g_StepNo)
    local fun =_G[funname]
    if fun then
        nRet = fun()
    else
        g_StepNo = 1
        SYS.SetCurrentStepNo(g_StepNo)
        nRet = 1
    end
    
    if nRet ~= 0 then
        ret = "NG"
        res[1] = 1
    else
        ret = "OK"
        res[1] = 0
        
        SYS.SetCurrentStepNo(g_StepNo)
    end


    local PanelID = ""
    -- check gPanelID
    if gPanelID == "" or gPanelID == nil then
        ret = "NG"
        res[1] = 1
        PanelID = "12345"
        MSG.Error("please check gPanelID !")
    
    else
        PanelID = gPanelID
    end
    res[2] = PanelID
    
    return ret, res;

end

--[02][02]0009Ch,1,KEY,RESET[03]
local function F_Third_RESET(thirdCfg)
    
    local ret = "OK" 
    local res = {}
    local nRet = 0
    local chn = 1

    
    MSG.Debug("F_Third_RESET")
    nRet = F_STEP_RESET()
    
    if nRet == 0 then 
        F_Third_UNCONTACT(thirdCfg)
    end 
    g_RUNNINGSTATE = 3
    
    if nRet ~= 0 then
        ret = "NG"
        --res[1] = 1
    else
        ret = "OK"
        --res[1] = 0
    end
    
    return ret, res;

end


--[02][02]0009Ch,1,CONTACT[03]
function F_Third_CONTACT(thirdCfg)
    local ret = "OK" 
    local res = {""}
    local chn = 1
    MSG.Println("CONTACT")

    --GPIO.SetGpioOutOnOff(chn, 23, 0);---压接
    --TIME.Delay(1000);
    --GPIO.SetGpioOutOnOff(chn, 24, 0);
    
    g_RUNNINGSTATE = 1
    ret = "OK"
    
    return ret,res
end

--[02][02]0009Ch,1,UNCONTACT[03]
function F_Third_UNCONTACT(thirdCfg)
    local ret = "OK" 
    local res = {}
    local chn = 1
    MSG.Println("UNCONTACT")
    
    --GPIO.SetGpioOutOnOff(chn, 24, 1);
    --TIME.Delay(1000);
    --GPIO.SetGpioOutOnOff(chn, 23, 1);---退压接;
    
    g_RUNNINGSTATE = 0
    
    return ret,res
end

--[02][02]0009Ch,1,FLASHERASE[03]
local function F_Third_FLASHERASE(thirdCfg)
    local ret = "OK" 
    local res = {}
    MSG.Debug("F_Third_FLASHERASE")
    MSG.Println("FLASHERASE")
    F_DemuraClearExcute()
    if tRetResp.strResult ~= 'OK' then
        ret= 'OK' 
        res[1] = 1
    else
        ret= 'OK' 
        res[1] = 0
    end
    
    return ret,res;

end

local function GetFileSize (file)
  local current = file:seek();
  local size = file:seek("end");
  file:seek("set", current);
  return size;
end
--[02][02]0009Ch,1,ROMWRITE[03]
--[02][02]0009Ch,1,ROMWRITE[03]
local function F_Third_ROMWRITE(thirdCfg)
    local ret = "OK"
    local res = {}
    MSG.Debug("F_Third_ROMWRITE")
    MSG.Println("ROMWRITE=====111111")

    local tRetResp = {strResult = "NG"}
    F_DemuraBurnExcute()
    MSG.Println("ROMWRITE=====22222")
    if tRetResp.strResult ~= "OK" then
        ret= 'NG' 
        res[1] = 1
    else
        ret= 'OK' 
        res[1] = 0
    end
    return ret,res;

end

--[02][02]0009Ch,1,DEMURAON[03]
local function F_Third_DEMURAON(thirdCfg)
    
    local ret = "OK" 
    local res = {0}
    MSG.Println("DEMURAON")
    DemuraOnExcute()
    MSG.Debug("F_Third_DEMURAON")
    return ret, res;

end

--[02][02]0009Ch,1,DEMURAOFF[03]
local function F_Third_DEMURAOFF(thirdCfg)
    local ret = "OK" 
    local res = {0}
    MSG.Println("DEMURAOFF")
    DemuraOffExcute()
    MSG.Debug("F_Third_DEMURAOFF")
    --ret = "NG" 
    return ret, res;

end

--[02][02]0009Ch,1,DEMURA_TE[03]
local function F_Third_DEMURATE(thirdCfg)
    local ret = "OK" 
    local res = {}
    local PanelTe = 0
    --PanelTe = GPIO.GetGpioHz(1, 7)
    MSG.Println("Panel TE : ".. PanelTe)
    --ret = "NG" 
    res[1] = string.format("%.3f",PanelTe)
    return ret,res;

end


--[02][02]0009Ch,1,GAMMA,START[03]
local function F_Third_GAMMASTART(thirdCfg)
    
    local ret = "OK" 
    local tuningret = "GOOD"
    local res = {}
    local PanelID = 12345
    local chn = 1
    
    --gPanelID = SYS.GetPanelId(chn)    
    
    MSG.Println("GAMMASTART")
    for ii = 1, 1 do
        
        -- check power on/off status
        local pwrStatus = PWR.GetPowerStatus()
        if pwrStatus ~= "on" then
            ret = "NG"
            MSG.Error("please check power ON status !")
            break
        end
        
        -- check gPanelID
        if gPanelID == "" or gPanelID == nil then
            ret = "NG"
            PanelID = "12345"
            MSG.Error("please check gPanelID !")
            break
        else
            PanelID = gPanelID
        end
        
        -- run gamma tunning and OTP
        local result = F_START_GAMMA(gChannel)
        print("------")
        if result ~= 0 then
            ret = "NG"
            MSG.Error("F_START_GAMMA NG !")
            break
        end
        
    end

    res = {}
    if ret ~= "OK" then
        res[1] = "NG,NG"
    else
        res[1] = "GOOD"
    end
    
    return ret, res;

end


--[02][02]0009Ch,1,POWER_STATE[03]
local function F_Third_POWER_STATE(thirdCfg)
    local ret = "OK" 
    local res = {}
    local status= PWR.GetPowerStatus()

    MSG.Println("POWER_STATE")
    if status == "off" then
        ret = "NG" 
        res[1] = 0
    else
        ret = "OK" 
        res[1] = 1
    end
    --ret = "NG" 
    return ret,res;
    
    

end


--[02][02]0009Ch,1,TP[03]
local function F_Third_TP(thirdCfg)
    
    local ret = "OK" 
    local res = {}
    local Ret = 0
    local PanelID = 12345
    
    MSG.Println("TPTEST")
    for ii = 1, 1 do
        
        -- check power on/off status
        local pwrStatus = PWR.GetPowerStatus()
        if pwrStatus ~= "on" then
            ret = "NG"
            MSG.Error("please check power ON status !")
            break
        end
        
        -- check gPanelID
        if gPanelID == "" or gPanelID == nil then
            ret = "NG"
            PanelID = "12345"
            MSG.Error("please check gPanelID !")
            break
        else
            PanelID = gPanelID
        end
        
        -- TP test
        Ret = 1--F_TP_TEST()
        if Ret ~= 0 then
            ret = "NG"
            MSG.Error("F_TP_TEST NG !")
        end
        
    end
    
    if ret ~= "OK" then
        res[1] = "NG"
    else
        res[1] = "GOOD"
    end

    res[2] = PanelID
    
    return ret, res;

end


--[02][02]0009Ch,1,TPREST[03]
local function F_Third_TPREST(thirdCfg)
    local ret = "OK" 
    local res = {}
    MSG.Println("TPREST")
    
    --ret = "NG" 
    return ret,res;

end

--[02][02]0009Ch,1,DEMURACHECK[03]
local function F_Third_DEMURACHECK(thirdCfg)
    
    local ret = "OK" 
    local res = {}
    local PanelID = ""
    
    MSG.Println("DEMURACHECK")
    for ii = 1, 1 do
        
        -- check power on/off status
        local pwrStatus = PWR.GetPowerStatus()
        if pwrStatus ~= "on" then
            ret = "NG"
            MSG.Error("please check power ON status !")
            break
        end
        
        -- check gPanelID
        if gPanelID == "" or gPanelID == nil then
            ret = "NG"
            PanelID = "12345"
            MSG.Error("please check gPanelID !")
            break
        else
            PanelID = gPanelID
        end
        
        -- TP test
        local Ret = F_DemuraCheck()
        if Ret ~= 0 then
            ret = "NG"
            MSG.Error("F_DemuraCheck NG !")
        end
        
    end
    res[1] = PanelID

    return ret, res;

end
--[[
--[02][02]0009Ch,1,PCD[03]
local function F_Third_PCD(thirdCfg)
    
    local Ret = 0
    local ret = "OK" 
    local res = {}
    local PCD_val = 0
    MSG.Println("F_Third_PCD ... Start")
    
    Ret, PCD_val = Check_Panel_PCD()
   
    if Ret ~= 0 then
        ret = "NG"
        res[1] = 1
    else
        ret = "OK"
        res[1] = 0
    end    
    res[2] = PCD_val
    return ret, res;
end
--]]
--[02][02]0009Ch,1,PCD[03]
local function F_Third_PCDCHECK(thirdCfg)
    
    local ret = "OK" 
    local res = {}
    local Ret = 0
    local PCD_val = 0
    local PanelID = ""
    
    MSG.Println("PCDCHECK")
    for ii = 1, 1 do
        
        -- check power on/off status
        local pwrStatus = PWR.GetPowerStatus()
        if pwrStatus ~= "on" then
            ret = "NG"
            MSG.Error("please check power ON status !")
            break
        end
        
        -- check gPanelID
        if gPanelID == "" or gPanelID == nil then
            ret = "NG"
            PanelID = "12345"
            MSG.Error("please check gPanelID !")
            break
        else
            PanelID = gPanelID
        end
        
        -- TP test
        Ret, PCD_val = Check_Panel_PCD()
        if Ret ~= 0 then
            ret = "NG"
            MSG.Error("Check_Panel_PCD NG !")
        end
        
    end
    
    if ret ~= "OK" then
        res[1] = 1
    else
        res[1] = 0
    end    
    res[2] = PCD_val
    res[3] = PanelID
    
    return ret, res;

end


--[02][02]0009Ch,1,SETPANELID,PANELID[03]
local function F_Third_SETPANELID(thirdCfg)
    local ret = "OK" 
    local res = {}
    MSG.Debug("F_Third_SETPANELID")
    gPanelID = ""
    gPanelID = thirdCfg.param[2]
    if gPanelID == nil or gPanelID == "" then
        ret = "NG" 
        --res[1] = 1
    else
        ret = "OK" 
        --res[1] = gPanelID
    end
    MSG.Debug(gPanelID)
    --ret = "NG" 
    return ret,res;

end


--[02][02]0009Ch,1,OPTIC_TEST[03]
local function F_Third_OPTICTEST(thirdCfg)
    
    local ret = "OK" 
    local res = {}
    local nRet = 0
    local PanelID = ""
    
    MSG.Println("OPTICTEST")
    for ii = 1, 1 do
        
        -- check power on/off status
        local pwrStatus = PWR.GetPowerStatus()
        if pwrStatus ~= "on" then
            ret = "NG"
            MSG.Error("please check power ON status !")
            break
        end
        
        -- check gPanelID
        if gPanelID == "" or gPanelID == nil then
            ret = "NG"
            PanelID = "12345"
            MSG.Error("please check gPanelID !")
            break
        else
            PanelID = gPanelID
        end
        
        -- F_OPTICTEST test
        nRet = F_OPTICTEST()
        if nRet ~= 0 then
            ret = "NG"
            MSG.Error("F_OPTICTEST NG !")
        end
        
    end
    
    if ret ~= "OK" then
        res[1] = "NG"
    else
        res[1] = "GOOD"
    end
    res[2] = PanelID
    return ret, res;

end

--[02][02]0009Ch,1,ABI_DATA[03]
local function F_Third_GETABIDATA(thirdCfg)
    local ret = "OK" 
    local res = {}
    MSG.Println("ABIDATA")
    res[1] = 0
    --ret = "NG" 
    return ret, res;

end


--[02][02]0009Ch,1,GAMMASTATE[03]
local function F_Third_GETGAMMASTATE(thirdCfg)
    
    local ret = "OK" 
    local res = {}
    local nRet = 0
    MSG.Println("GAMMASTATE")
    
    --nRet = F_OPTICTEST()
    
    if nRet ~= 0 then
        ret = "NG"
        res[1] = 1
    else
        ret = "OK"
        res[1] = 0
    end

    return ret, res;

end


--[02][02]0009Ch,1,GAMMA_DATA[03]
-- send file(.pnl) to dfs server 
local function F_Third_GAMMADATA(thirdCfg)
    
    local ret = "OK" 
    local res = {}
    local nRet = 0
    
    MSG.Println("GAMMADATA")
    
    if nRet ~= 0 then
        ret = "NG"
        res[1] = 1
    else
        ret = "OK"
        res[1] = 0
    end

    return ret, res;

end


--[02][02]0009Ch,1,DEMURA_DATA[03]
local function F_Third_DEMURADATA(thirdCfg)
    local ret = "OK" 
    local res = {}
    MSG.Println("DEMURADATA")
    
    --ret = "NG" 
    return ret,res;

end

--[02][02]0009Ch,1,HDT[03]
local function F_Third_HDT(thirdCfg)
    local ret = "OK" 
    local res = {}
    MSG.Println("HDT")
    
    SYS.SwitchPtn(gChannel, thirdCfg.param[2])
    
    --ret = "NG" 
    return ret,res;

end

--[02][02]0009Ch,1,GET_RECIPE[03]
local function F_Third_GETRECIPE(thirdCfg)
    local ret = "OK" 
    local res = {}
    local moduleName, moduleExist = GetModuleName();
    MSG.Debug("F_Third_GET_RECIPE")
    res = {moduleName}
    --ret = "NG" 
    return ret,res;

end

--[02][02]0009Ch,1,DFS[03]
local function F_Third_DFS(thirdCfg)
    local ret = "OK" 
    local res = {"VBAT1","436","VDDI","37.3","VCI","6.2","PROGRAMVERSION","S2-3"}
    MSG.Println("DFS")
    --ret = "NG" 
    return ret,res;

end


--[02][02]0009Ch,1,SETCARRIERID,CARRIERID[03]
local function F_Third_SETCARRIERID(thirdCfg)

    local ret = "OK" 
    local res = {}
    MSG.Debug("F_Third_SETCARRIERID")
    
    gCarrierID = thirdCfg.param[2]
    if gCarrierID == nil or gCarrierID == "" then
        ret = "NG" 
    end
    MSG.Debug(gCarrierID)
    --ret = "NG" 

    return ret,res;


end
--[02][02]0009Ch,1,PGVERSION,GET[03]
local function F_Third_PGVERSION(thirdCfg)
    local ret = "OK" 
    local res = {}
    local retTable = {}
    MSG.Debug("F_Third_GETPGVERSION")
    retTable["arm"] = GetArmVersion()
    --retTable["monitor"] = GetMonitorVersion()
    retTable["qtgui"] = GetQtGuiVersion()
    retTable["fpga"] = GetFPGAVersion();
    retTable["kernel"] = GetKernelVersion()
    retTable["kernelmodule"] = GetKernelModuleVersion()
    retTable["power"] = GetDevicePowerVersion()
    if retTable["power"] ~= nil and retTable["fpga"] ~= nil then
        res = {"POWER",retTable["power"],"FPGA",retTable["fpga"]}
    else
        res = {"POWER","","FPGA",""}
        ret = "NG"
    end
    return ret,res;
end

--[02][02]0009Ch,1,PTN_PWRINFO[03]
local function F_Third_PTNPOWINFO(thirdCfg)
    local ret = "OK" 
    local res = {}
    local retTable = {}
    MSG.Debug("PTN_PWRINFO")
    local ret1, pwrVDD = PWR.GetPwrInfo(1, POWER_TYPE_VDD)
    local ret2, pwrVDDIO = PWR.GetPwrInfo(1, POWER_TYPE_VDDIO)
    local ret3, pwrVGH = PWR.GetPwrInfo(1, POWER_TYPE_VGH)
    local ret4, pwrVBL = PWR.GetPwrInfo(1, POWER_TYPE_VBL)
    local ret5, pwrELVDD = PWR.GetPwrInfo(1, POWER_TYPE_ELVDD)
    local ret6, pwrELVSS = PWR.GetPwrInfo(1, POWER_TYPE_ELVSS)
    local ret7, pwrTPVDD = PWR.GetPwrInfo(1, POWER_TYPE_TPVDD)
    local ret8, pwrTPVDDIO = PWR.GetPwrInfo(1, POWER_TYPE_TPVDDIO)
    
    local power = tonumber(string.format("%.3f",pwrVDD[4]/1000 * pwrVDD[5]/100000000 + pwrVDDIO[4]/1000 * pwrVDDIO[5]/100000000 + pwrVGH[4]/1000 * pwrVGH[5]/100000000 + pwrVBL[4]/1000 * pwrVBL[5]/100000000 + pwrELVDD[4]/1000 * pwrELVDD[5]/100000000 + pwrELVSS[4]/1000 * pwrELVSS[5]/100000000 + pwrTPVDD[4]/1000 * pwrTPVDD[5]/100000000 + pwrTPVDDIO[4]/1000 * pwrTPVDDIO[5]/100000000))

    local VDD            = string.format("%.3f",pwrVDD[4]/1000)
    local IVDD           = string.format("%.3f",pwrVDD[5]/100000)
    local VDDIO          = string.format("%.3f",pwrVDDIO[4]/1000)
    local IVDDIO         = string.format("%.3f",pwrVDDIO[5]/100000)
    local VGH            = string.format("%.3f",pwrVGH[4]/1000)
    local IVGH           = string.format("%.3f",pwrVGH[5]/100000)
    local VBL            = string.format("%.3f",pwrVBL[4]/1000)
    local IVBL           = string.format("%.3f",pwrVBL[5]/100000)
    local ELVDD          = string.format("%.3f",pwrELVDD[4]/1000)
    local IELVDD         = string.format("%.3f",pwrELVDD[5]/100000)
    local ELVSS          = string.format("%.3f",pwrELVSS[4]/1000)
    local IELVSS         = string.format("%.3f",pwrELVSS[5]/100000)
    local TPVDD          = string.format("%.3f",pwrTPVDD[4]/1000)
    local ITPVDD         = string.format("%.3f",pwrTPVDD[5]/100000)
    local TPVDDIO        = string.format("%.3f",pwrTPVDDIO[4]/1000)
    local ITPVDDIO       = string.format("%.3f",pwrTPVDDIO[5]/100000)
    
    table.insert(res,ELVDD)
    table.insert(res,IELVDD)
    
    table.insert(res,ELVSS)
    table.insert(res,IELVSS)
    
    table.insert(res,VDD)
    table.insert(res,IVDD)
    
    table.insert(res,VDDIO)
    table.insert(res,IVDDIO)
    
    table.insert(res,VBL)
    table.insert(res,IVBL)
    
    table.insert(res,VGH)
    table.insert(res,IVGH)
    
    table.insert(res,TPVDD)
    table.insert(res,ITPVDD)
    
    table.insert(res,TPVDDIO)
    table.insert(res,ITPVDDIO)
    
    table.insert(res,power)
    return ret,res;
end



--[02][02]0009Ch,1,GETCA410[03]
local function F_Third_GETCA410(thirdCfg)
    local ret = "OK" 
    local res = {}
    MSG.Debug("F_Third_GETPGVERSION")
    res = {"85003979","2","","0.314500","0.6849","0.2483","0.1346","0.331400","0.3145","0.7166","0.0495","649.833313","163.2","458.7333","41.56"}
    return ret,res;
end


--[02][02]0009Ch,1,SETCA410[03]
local function F_Third_SETCA410(thirdCfg)
    local ret = "OK" 
    local res = {}
    MSG.Debug("F_Third_SETCA410")
    for i = 1, #thirdCfg.param do
        MSG.Debug(thirdCfg.param[i])
    end
    return ret,res;
end

--[02][02]0009Ch,1,PROBESTATE[03]
local function F_Third_PROBESTATE(thirdCfg)
    local ret = "OK" 
    local res = {}
    MSG.Debug("F_Third_PROBESTATE")
    local ret1,ret2 = OPTICAL.SendCmd(1, "MES")
    if ret1 ~= 0 then
        ret = "NG"
    end
    return ret,res;
end


--[02][02]0009Ch,1,DEMURAOTP[03]
local function F_Third_DEMURAOTP(thirdCfg)
    local ret = "OK" 
    local res = {}
    MSG.Debug("F_Third_DEMURAOTP")
    MSG.Debug(thirdCfg.param[2])
    return ret,res;
end


--[02][02]0009Ch,1,RUNING,STATE[03]
local function F_Third_RUNINGSTATE(thirdCfg)
    local ret = "OK" 
    local res = {}
    MSG.Debug("F_Third_RUNINGSTATE")
    res = {g_RUNNINGSTATE}
    return ret,res;
end


--[02][02]0009Ch,1,ENTER_NORMAL1[03]
local function F_Third_ENTER_NORMAL1(thirdCfg)
    local ret = "OK" 
    local res = {}
    F_ENTER_GAMMA1()
    return ret,res;
end

--[02][02]0009Ch,1,ENTER_NORMAL2[03]
local function F_Third_ENTER_NORMAL2(thirdCfg)
    local ret = "OK" 
    local res = {}
    F_ENTER_GAMMA2()
    return ret,res;
end


--[02][02]0009Ch,1,ENTER_NORMAL3[03]
local function F_Third_ENTER_NORMAL3(thirdCfg)
    local ret = "OK" 
    local res = {}
    F_ENTER_GAMMA3()
    return ret,res;
end

--[02][02]0009Ch,1,ENTER_NORMAL4[03]
local function F_Third_ENTER_NORMAL4(thirdCfg)
    local ret = "OK" 
    local res = {}
    F_ENTER_GAMMA4()
    return ret,res;
end

--[02][02]0009Ch,1,ENTER_NORMAL5[03]
local function F_Third_ENTER_NORMAL5(thirdCfg)
    local ret = "OK" 
    local res = {}
    F_ENTER_GAMMA5()
    return ret,res;
end

--[02][02]0009Ch,1,ENTER_NORMAL6[03]
local function F_Third_ENTER_NORMAL6(thirdCfg)
    local ret = "OK" 
    local res = {}
    F_ENTER_GAMMA6()
    return ret,res;
end

--[02][02]0009Ch,1,ENTER_NORMAL7[03]
local function F_Third_ENTER_NORMAL7(thirdCfg)
    local ret = "OK" 
    local res = {}
    F_ENTER_GAMMA7()
    return ret,res;
end

--[02][02]0009Ch,1,ENTER_NORMAL8[03]
local function F_Third_ENTER_NORMAL8(thirdCfg)
    local ret = "OK" 
    local res = {}
    F_ENTER_GAMMA8()
    return ret,res;
end

--[02][02]0009Ch,1,ENTER_NORMAL9[03]
local function F_Third_ENTER_NORMAL9(thirdCfg)
    local ret = "OK" 
    local res = {}
    F_ENTER_GAMMA9()
    return ret,res;
end

--[02][02]0009Ch,1,ENTER_NORMAL10[03]
local function F_Third_ENTER_NORMAL10(thirdCfg)
    local ret = "OK" 
    local res = {}
    F_ENTER_GAMMA10()
    return ret,res;
end

--[02][02]0009Ch,1,ENTER_HBM[03]
local function F_Third_ENTER_HBM(thirdCfg)
    local ret = "OK" 
    local res = {}
    F_ENTER_GAMMA1()
    return ret,res;
end

local function F_JUDGE_VDD2()
  local respmsg = {}
  local nRet = 1;
  TIME.Delay(100);
  ret,respmsg = PWR.GetPwrInfo(1, POWER_TYPE_VDD);
  local nMinCurrent = 100;  
  local nMaxCurrent = 1000000;--- 35000  nA
  MSG.Debug ( "START VDD");
  MSG.Debug ( "VDD1 respmsg[5]:".. respmsg[5]);
  -- ELVSS   VGH  VDDIO VDD  VBL
  if tonumber(respmsg[5]) > nMaxCurrent or tonumber(respmsg[5]) < nMinCurrent then
   return 1;
  end
  return 0;
end


--针对华星T4和TP测试盒环境，单幅脚本发命令触发TP开始，TP测试盒结束测试后回包反馈结果。
--[02][02]Ch,Number,TPRESULT,TPNO,0[03]
local function F_Third_TP_RESULT(thirdCfg)
    local ret = "OK" 
    local res = {}
    
    if thirdCfg.param[3] == "0" then
        MSG.Println("TP 测试OK")
        
        SYS.UnLockStep()--解除锁定状态
        
        g_StepNo = SYS.GetCurrentStepNo()
        
        g_StepNo = g_StepNo + 1
        

        local funname = string.format("F_STEP_%.2d", g_StepNo)
        local fun =_G[funname]
        if fun then
            ret = fun()
        else
            MSG.Error("No F_Step_%d",g_StepNo)
            ret = 1;
        end
                
        if ret ~= 0 then
            ret = "NG"
            res[1] = 1
            MSG.Error("POWER ON NG")
            MSG.Popup("TP_OK,POWER_ON_NG", "RED")
            
            SYS.SwitchPtn(1, "Red_L255.a1")
            
            SYS.LockStep()
        else
            ret = "OK"
            res[1] = 0
            SYS.SetCurrentStepNo(g_StepNo)
        end

    else
        MSG.Error("TP 测试 NG")
        MSG.Popup("TP_NG", "RED")
        ret = "NG"
        res[1] = 1
        
        SYS.SwitchPtn(1, "Red_L255.a1")
        
    end
    
    return ret,res;
end

ThirdPartyMap = 
{    
    ["NEXT"] = F_Third_NEXT,
    ["BACK"] = F_Third_BACK,
    ["RESET"] = F_Third_RESET,
    ["CONTACT"] = F_Third_CONTACT,
    ["UNCONTACT"] = F_Third_UNCONTACT,
    ["TURNON"] = F_Third_POWER_ON,
    ["TURNOFF"] = F_Third_POWER_OFF,
    ["FLASHERASE"] = F_Third_FLASHERASE,
    ["ROMWRITE"] = F_Third_ROMWRITE,
    ["DEMURAON"] = F_Third_DEMURAON,
    ["DEMURAOFF"] = F_Third_DEMURAOFF,
    ["PTRN"] = F_Third_SHOWPTN,
    ["GAMMA"] = F_Third_GAMMASTART,
    ["POWER_STATE"] = F_Third_POWER_STATE,
    ["TP"] = F_Third_TP,
    ["TPREST"] = F_Third_TPREST,
    ["SETPANELID"] = F_Third_SETPANELID,
    ["DEMURACHECK"] = F_Third_DEMURACHECK,
    ["PCD"] =  F_Third_PCDCHECK,
    ["OPTIC_TEST"] = F_Third_OPTICTEST,
    ["ABI_DATA"] = F_Third_GETABIDATA,
    ["GAMMA_STATE"] = F_Third_GETGAMMASTATE,
    ["GAMMA_DATA"] = F_Third_GAMMADATA,
    ["DEMURA_DATA"] = F_Third_DEMURADATA,
    ["HDT"] = F_Third_HDT,
    ["GET_RECIPE"] = F_Third_GETRECIPE,
    ["DFS"] = F_Third_DFS,
    ["SETCARRIERID"] = F_Third_SETCARRIERID,
    ["PGVERSION"] = F_Third_PGVERSION,
    ["GETCA410"] =  F_Third_GETCA410,
    ["SETCA410"] =  F_Third_SETCA410,
    ["PROBESTATE"] = F_Third_PROBESTATE,
    ["DEMURAOTP"] = F_Third_DEMURAOTP,
    ["RUNING"] = F_Third_RUNINGSTATE,
    ["DEMURA_TE"] = F_Third_DEMURATE,
    ["PTN_PWRINFO"] = F_Third_PTNPOWINFO,
    
    ["ENTER_NORMAL1"] = F_Third_ENTER_NORMAL1,
    ["ENTER_NORMAL2"] = F_Third_ENTER_NORMAL2,
    ["ENTER_NORMAL3"] = F_Third_ENTER_NORMAL3,
    ["ENTER_NORMAL4"] = F_Third_ENTER_NORMAL4,
    ["ENTER_NORMAL5"] = F_Third_ENTER_NORMAL5,
    ["ENTER_NORMAL6"] = F_Third_ENTER_NORMAL6,
    ["ENTER_NORMAL7"] = F_Third_ENTER_NORMAL7,
    ["ENTER_NORMAL8"] = F_Third_ENTER_NORMAL8,
    ["ENTER_NORMAL9"] = F_Third_ENTER_NORMAL9,
    ["ENTER_NORMAL10"] = F_Third_ENTER_NORMAL10,
    ["ENTER_HBM"] = F_Third_ENTER_HBM,
    ["TPRESULT"] = F_Third_TP_RESULT,
    ["WRITECODE_MIPI"] = F_Third_WRITE_CODE_MIPI,
    ["GETPOWERINFO"]=F_Third_GET_POWERINFO,

}

function F_THIRD_CMD_PROCESS(thirdCfg)

    local ret = "OK" -- "OK", "NG"
    local res = {} -- exp. {"test third func",2,7}
    local nRet = 0  --0 ==OK,1==NG
    local    nret = 0

    --MSG.Debug("F_THIRD_CMD_PROCESS ... start")

    local ThirdFunc = nil
    MSG.PRINTLN("thirdCfg.param[1]"..thirdCfg.param[1])
    ThirdFunc = ThirdPartyMap[thirdCfg.param[1]]
    if ThirdFunc == nil then
        MSG.Error("Unregistered!Unregistered!Unregistered!")
        ret = "NG"
        res = {"Unregistered"}
        return ret,res;
    end
--local begintimes = socket.gettime();

    if thirdCfg.param[1]  == "CONTACT" then
        
        for i= 1,2  do
            res = {}
            F_Third_CONTACT(thirdCfg)
            TIME.Delay(500);

            local fun = _G["F_STEP_01"]
            nret = fun()   
            g_RUNNINGSTATE = 2

            TIME.Delay(100);

            if nret == 0 then

                ret = "OK"
                g_StepNo = 1
                break
            else
                if i == 1 then

                    F_STEP_RESET()
                    TIME.Delay(500)
                    F_Third_UNCONTACT(thirdCfg)
                else
                    
                    MSG.Error("CONTACT  NG");
                    F_STEP_RESET()
                    F_Third_UNCONTACT(thirdCfg)
                    ret = "NG"
                    return ret,res
                end 

            end
        end

    elseif thirdCfg.param[1]  == "UNCONTACT" then

        F_STEP_RESET()
        SYS.ClearStepNo(gChannel)

        --TIME.Delay(500);
        F_Third_UNCONTACT(thirdCfg)
        MSG.Println("UNCONTACT  OK")
        ret = "OK"
        --res = {"UNCONTACT  OK"}
    else
        ret,res = ThirdFunc(thirdCfg)
    end

    --ret,res = ThirdFunc(thirdCfg)

    --MSG.Debug("F_THIRD_CMD_PROCESS ... end")
--local endtimes = socket.gettime();
--local costtimes = string.format('%.2f',(endtimes - begintimes));
    --MSG.Println("costtimes:%f",costtimes)
    -- res = {"Unregistered"}
    return ret, res
end




function F_THIRD_CMD_REPLY(Para)
    local factoryTestInfo = {
        cmd             = "commonluafunc",
        pg              = {1},      -- PG ID, exp:[1,2,3];[255]all PG
        channel         = {1},
        position = -1,
        param = {"TURNON"},
        result = "OK",
    }

    factoryTestInfo.pg[1] = GetPgId()

    ReportInfo(factoryTestInfo)
end