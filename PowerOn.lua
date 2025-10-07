
local function F_OPEN_LVDS_SIGNAL(chn)
    LVDS.SetlvdsPem(chn, 1);
    LVDS.LvdsSignalCtrl(chn, 1);

end

local function F_CLOSE_LVDS_SIGNAL(chn)
    LVDS.SetlvdsPem(chn, 0);
    LVDS.LvdsSignalCtrl(chn, OFF);

end

function  F_POWER_ON(chn)

    PWR.ClearAlarmStatus(chn);
    if chn == nil then
        chn = SYS.GetCh()
    end

    

    F_OPEN_LVDS_SIGNAL(chn)
    
    PWR.SetPwrOnOff(chn, POWER_TYPE_VDD, 1);
    TIME.Delay(2000);
	PWR.SetPwrOnOff(chn, POWER_TYPE_TPVDD, 1);
    TIME.Delay(20);
    PWR.SetPwrOnOff(chn, POWER_TYPE_ELVDD, 1);
    TIME.Delay(10);
    PWR.SetPwrOnOff(chn, POWER_TYPE_ELVSS, 1);

    TIME.Delay(400);
   
    
    return 0;
end


function  F_POWER_OFF(chn)

    if chn == nil then
        chn = SYS.GetCh()
    end
	--GPIO.SetGpioOutOnOff(chn, 10, 0)
    --GPIO.SetGpioOutOnOff(chn, 9, 0)
    TIME.Delay(300)
    PWR.SetPwrOnOff(chn, POWER_TYPE_ELVSS, 0);
    TIME.Delay(10);
    PWR.SetPwrOnOff(chn, POWER_TYPE_ELVDD, 0);
	TIME.Delay(20);
	PWR.SetPwrOnOff(chn, POWER_TYPE_TPVDD, 0);
    TIME.Delay(20);
    PWR.SetPwrOnOff(chn, POWER_TYPE_VDD, 0);

    F_CLOSE_LVDS_SIGNAL(chn)	

    return 0;
end

function PWR_POWERON()

    MSG.PRINTLN("Pwr_powerOn")
    local ret = 0;
    local chn = SYS.GetCh()

    local pwrStatus = PWR.GetPowerStatus()
    MSG.PRINTLN("pwrStatus = " .. pwrStatus)
    if pwrStatus ~= "on" then
        if 0 ~= F_POWER_ON(chn) then                 --开电并卡可控  带通道号
            F_STEP_RESET()                     
            return 1;
        end

    else
        MSG.Warning("Please don't repeat Power ON! ")

    end


    return 0;
end

