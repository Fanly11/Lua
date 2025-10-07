
tRetResp = {strResult ="OK"}


local function QSPIWriteFlash(chn, addr, data)
    
    local totalLen = #data
    local maxWriteLen = 0x100
    local writeLen = 0
    local writeData = {}
    local offset = 0
    local addrLen = 3
    

    --local writeData = {}
    --QspiFlashWrite(1, 0x32, 4, 0x20000, 4, writeData);
    while offset < totalLen do
        
        if totalLen - offset > maxWriteLen then
            writeLen = maxWriteLen
        else
            writeLen = totalLen - offset
        end
        -- write enable
        writeData = {0x06}
        SPI.Write(chn, writeData)
        writeData = ADDP.CarveTb(data, offset + 1, writeLen)
        --QspiFlashWrite(1, 0x32, addrLen, addr + offset, writeLen, writeData);
        MSG.Println("addr : 0x%05X, offset : 0x%05X, writeLen : %d", addr, offset, writeLen)
        SPI.QuadInputPageProgram(chn, 0x32, addr + offset, addrLen, writeData)
       
        --MSG.Println("writeData : %s", ADDP.Array2Hexstr(writeData))
        --addr = addr + writeLen
        offset = offset + writeLen
        TIME.Delay(5)
    end
    
end

--[02][02]0009Ch,1,TURNON[03]
local function F_Third_POWER_ON(thirdCfg)
    local ret = "OK" 
    local res = {}
    local chn = 1

    MSG.Debug("F_Third_POWER_ON")
	F_POWER_ON();
    --F_ON_SQ_BEFORE_MTP();
--    F_STEP_01()
    g_StepNo = 1;

    TIME.Delay(2000);
    GPIO.SetGpioOutOnOff(chn, 6, ON)
    GPIO.SetGpioOutOnOff(chn, 7, ON)

--    testI2cWriteTcomCGpio();

--    testI2cWriteTcomReg6000CGpioOff();

    --testI2cReadTcomCGpio();
--    testI2cCheckQspiFlashCrcOne4937_11();

    return ret,res
end

--[02][02]0009Ch,1,TURNOFF[03]
local function F_Third_POWER_OFF(thirdCfg)
    local ret = "OK" 
    local res = {}
    MSG.Debug("F_Third_POWER_OFF")

    F_STEP_RESET()
    clearstepno()

    --GetGeneralGpioStatusAsInPut(6);
    --GetGeneralGpioStatusAsInPut(7);

    return ret,res
end

--[02][02]0009Ch,1,FLASHERASE[03]
local function F_Third_FLASHERASE(thirdCfg)
    local ret = "OK" 
	local res = {}
	local time1 = socket.gettime()
	MSG.Println("FLASHERASE")

	local result = F_DemuraClearExcute()
	if result ~= 0 then
		ret = "NG"
	end	
	local time2 = socket.gettime()
	MSG.Debug("FLASHERASE_time=%f ",time2 - time1);
	
	return ret,res;
end

--[02][02]0009Ch,1,ROMWRITE[03]
local function F_Third_ROMWRITE(thirdCfg)
    local ret = "OK" 
	local res = {}
	local time1 = socket.gettime()
	MSG.Println("ROMWRITE")
	local result = F_DemuraBurnExcute()
	if result ~= 0 then
		ret = "NG"
	end	
	local time2 = socket.gettime()
	MSG.Debug("ROMWRITE_time=%f ",time2 - time1);
	return ret,res;
end

--[02][02]0009Ch,1,DEMURAON[03]
local function F_Third_DEMURAON(thirdCfg)
    local ret = "OK" 
    local res = {}
	
    DemuraOnExcute()
    MSG.Debug("F_Third_DEMURAON")
	
    return ret,res;
end

--[02][02]0009Ch,1,DEMURAOFF[03]
local function F_Third_DEMURAOFF(thirdCfg)
    local ret = "OK" 
    local res = {}
	
    DemuraOffExcute()
    MSG.Debug("F_Third_DEMURAOFF")
	
    return ret,res;

end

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
		
        if R == 253 and G == 253 and B == 253 then
			SYS.CloseRGB()
			SYS.SwitchPtn(chn,"Locate.a1")
		elseif R == 254 and G == 254 and B == 254 then
			SYS.CloseRGB()
			SYS.SwitchPtn(chn,"Focus.a1")
		else
			SYS.SwitchRGB(chn, R, G, B)
		end

    else
        MSG.Debug("Show ptn by index")
        --MSG.Debug("11111 = " .. PatternTable[tonumber(thirdCfg.param[2],16)])
        if PatternTable[tonumber(thirdCfg.param[2],16)] == nil then
            ret = "NG"
            res = {"No Pattern"}
            MSG.Debug(ret)
            return ret,res;
        end
        SYS.CloseRGB()
        SYS.SwitchPtn(chn, PatternTable[tonumber(thirdCfg.param[2],16)])
    end

    return ret,res;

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
	end
	MSG.Debug(gPanelID)
	--ret = "NG" 
	return ret,res;

end

ThirdPartyMap = 
{
    ["TURNON"] = F_Third_POWER_ON,
    ["TURNOFF"] = F_Third_POWER_OFF,
    ["FLASHERASE"] = F_Third_FLASHERASE,
    ["ROMWRITE"] = F_Third_ROMWRITE,
    ["DEMURAON"] = F_Third_DEMURAON,
    ["DEMURAOFF"] = F_Third_DEMURAOFF,
    ["PTRN"] = F_Third_SHOWPTN,
	["GET_RECIPE"] = F_Third_GETRECIPE,
	["SETPANELID"] = F_Third_SETPANELID,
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


    ret,res = ThirdFunc(thirdCfg)


    MSG.Println("F_THIRD_CMD_PROCESS ... end")

    -- res = {"Unregistered"}
    return ret, res
end