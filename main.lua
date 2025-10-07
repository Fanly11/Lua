
-----------------------------
require 'PScript'
require 'PowerOn'
require 'IC_B12_FUNC_DECLARE'
require 'Signal'
--require 'qspiFlash'
require 'IC_GAMMA_START'
require 'IC_SpiFlashCom'
--require 'IC_ThirdPartyforPCIM'
require 'IC_ThirdPartyforHYC'
require 'IC_LX05600_CT_G7_DEMURA'
-------------- porch ---------------------------------
gActiveH = 720  ---
gActiveV = 1920 
gHBP = 40   
gHSW = 32   -- HSYNC
gHFP = 48   -- 
gVBP = 47    -- 
gVSW = 3    -- VSYNC
gVFP = 30    --  
gFrameRate = 60 --Vertical Freq(Hz)
--------------- ---------------------------------------
-------------- LVDS config-----------------------------
gSignalType = 0 -- [0:lvds, 1:ttl, 2:mipi, 3:dp]
gLinkOrder = {1} --link

-- Timing 
gVSyncPolarity  = 1   -- V sync Polarity
gHSyncPolarity  = 1   -- H sync Polarity
gDEPolarity     = 0   -- DE Polarity

gSignalFormat = 0  --0:vesa, 1:jeida
gLink = 1   --Link[1:1Link, 2:2Link, 4:4Link, 8:8Link]
gBit = 8	--Bit[6:6Bit, 8:8Bit, 10:10Bit, 12:12Bit]
PemEnable = 1 -- 
SigalEnable = 1 -- signal ---
--------------------------------------------------------

---------------Power------------------------------------
gVDD = 3300; 
gVDD_Limit_OVP = 6200;
gVDD_Limit_OCP = 3000;--2200;
gVDD_Limit_UVP = 0;
gVDD_Limit_UCP = 0;

gVDDIO = 0; -- 3100;
gVDDIO_Limit_OVP = 1980; -- 1800; -- 3410 -- 3800;
gVDDIO_Limit_OCP = 500; -- 1000 -- 100;
gVDDIO_Limit_UVP = 0;
gVDDIO_Limit_UCP = 0;

gELVDD = 4600; --  4600;
gELVDD_Limit_OVP = 6000; --  5060 -- 5160;
gELVDD_Limit_OCP = 3000 -- 800;
gELVDD_Limit_UVP = 0;
gELVDD_Limit_UCP = 0;

gELVSS = 8000; -- 3100;
gELVSS_Limit_OVP = 10000; -- 4200;
gELVSS_Limit_OCP = 3000;
gELVSS_Limit_UVP = 0;
gELVSS_Limit_UCP = 0;

gVBL = 0;
gVBL_Limit_OVP = 0;
gVBL_Limit_OCP = 0;
gVBL_Limit_UVP = 0;
gVBL_Limit_UCP = 0;

gVGH = 0;
gVGH_Limit_OVP = 1500;
gVGH_Limit_OCP = 500;
gVGH_Limit_UVP = 0;
gVGH_Limit_UCP = 0;

gVGL = 0;
gVGL_Limit_OVP = 1500;
gVGL_Limit_OCP = 500;
gVGL_Limit_UVP = 0;
gVGL_Limit_UCP = 0;

gVGL = 0;
gVGL_Limit_OVP = 1500;
gVGL_Limit_OCP = 500;
gVGL_Limit_UVP = 0;
gVGL_Limit_UCP = 0;

gTPVDD = 3300;
gTPVDD_Limit_OVP = 4000;
gTPVDD_Limit_OCP = 500;
gTPVDD_Limit_UVP = 0;
gTPVDD_Limit_UCP = 0;

gTPVDDIO = 0;
gTPVDDIO_Limit_OVP = 3700;
gTPVDDIO_Limit_OCP = 500;
gTPVDDIO_Limit_UVP = 0;
gTPVDDIO_Limit_UCP = 0;

------------------------------------
gCirMatchPtn = 0;--不允许连续切图
----PG
function PG_INIT()
    local chn = SYS.GetCh()

    SYS.SetSignalType(gSignalType);    --0-lvds, 1-ttl, 2-mipi, 3-dp
    SYS.InitMainCfg()
    
	LVDS.SetLinkNum(chn, gLink);
    LVDS.SetColorBitWide(chn, gBit);
    LVDS.SetSignalPolarity(chn, gVSyncPolarity, gHSyncPolarity, gDEPolarity)
    LVDS.LvdsSetLinkOrder(chn, gLinkOrder);
    LVDS.SetSignalFormat(chn, gSignalFormat);  --0:vesa, 1:jeida
    LVDS.SETTIMIING(chn, gActiveH, gActiveV, gHBP, gHSW, gHFP, gVBP, gVSW, gVFP);
    LVDS.RefrshRate(chn, gFrameRate);             --Hz
    LVDS.SetlvdsPem(chn, OFF);
    LVDS.LvdsSignalCtrl(chn, OFF);
	LVDS.SignalCtrl(chn, OFF);
	
    --LVDS.Init(chn);

    PWR.InitPower(chn);    
    SYS.InitFunDefault(chn); -- clear (show Font\show mark\show RGB ..)
end

function F_STEP_RESET()
    local chn = SYS.GetCh()

    SYS.ClearStepNo()

    F_POWER_OFF(chn);

    SYS.InitFunDefault(chn)
    return 0;
end


PatternTable = {
    "G255.bmp",		--1
    "R255.bmp",		--2
    "B255.bmp",		--3
    "W255-1.bmp",	--4
	"W127.bmp",		--5
    "Smileface.bmp",--6
    "3.bmp",		--7
	"GAMMA NG.bmp",	--8
	"GAMMA OK.bmp",	--9
	"W128.bmp",		--10
	"W225.bmp",		--11
    "DW.bmp"		--12
}

function F_STEP_01()
    local ret = 0;
    local chn = SYS.GetCh();
	--F_POWER_ON();
	

	--GPIO.SetGpioOutOnOff(chn, 10, 0)
    --GPIO.SetGpioOutOnOff(chn, 9, 0)
	
    SYS.SwitchPtn(chn, PatternTable[10]);

   	B12.I2C.F_INIT_I2C()
    B12.I2C.F_I2C_WRITE({0x1C,0x04,0x0F})
    B12.I2C.F_I2C_WRITE({0x1C,0x05,0xFF})
    --ReloadColor()
    -- DMR ON
    --DemuraOnExcute()
    --SYS.SwitchPtn(chn, PatternTable[12]);
    
	--B12.I2C.F_I2C_WRITE({0x15,0xEC,0xF5}) --关闭所有算法IP
   --F_OTPWriteInitCode()
--[[
	B12.I2C.F_INIT_I2C()
	B12.I2C.F_I2C_WRITE({0x1F,0x11,0x01})
    B12.SPI.F_INIT_SPI()
    local writeData = {0x9F}
    local dieID = SPI.Read(1, writeData, 1)
    MSG.Println("1---read dieID 0x9F : 0x%02X", dieID[1])
]]--
   --B12.I2C.F_I2C_READ(2, 0x1C04,1)
  
     -- GPIO.SetGpioOutOnOff(chn, 10, 1)
    --GPIO.SetGpioOutOnOff(chn, 9, 0)
  -- B12.I2C.F_INIT_I2C()
  --B12.I2C.F_I2C_WRITE({0x1C,0x04,0x0F})
   --B12.I2C.F_I2C_WRITE({0x1C,0x05,0xFF})
  --B12.I2C.F_I2C_READ(2, 0x1C04, 1)
   --GPIO.SetGpioOutOnOff(chn, 10, 0)
    --GPIO.SetGpioOutOnOff(chn, 9, 1)
   --B12.I2C.F_I2C_WRITE({0x15,0xEC,0xF5})
    return 0;
end



function F_STEP_02()
    local chn = SYS.GetCh();
	SYS.SwitchPtn(chn, PatternTable[5]);

    return 0;
end

function F_STEP_03()
 local chn = 1
    local ret = 0
    local ret_CRC = 0
    MSG.Println("GAMMA_CRC OK")
    --setGammaTuningI2C_ON()     --GAMMA璋?璇???锛???寮?I2C锛???SPI
    TIME.Delay(300)
    ret = F_START_GAMMA()	   --GAMMA 璋???

   --I2CandSPI_OFF()				--GAMMA璋?璇?瀹?????锛???I2C锛???SPI
    SYS.CloseRGB()
    TIME.Delay(300)

   if ret == 0 then
        TIME.Delay(300)
        --SPI_START()		
        MSG.Println("GAMMA Tuning OK,OTP Start....");
        ret_CRC = F_OTPWriteGamma()					--GAMMA ?у? otp
	     F_POWER_OFF(chn);
		 TIME.Delay(300)
		 F_POWER_ON(chn);
		 TIME.Delay(300)
        if ret_CRC == 0 then
           SYS.SwitchPtn(chn,"GAMMA OK.a1")
            MSG.Println("GAMMA_CRC OK")
           -- PwrClearAlarmStatus()
            --ManualPowerOFF()
        else
            SYS.SwitchPtn(chn,"GAMMA NG.a1")
            MSG.Println("CRC NG")
           -- PwrClearAlarmStatus()
           -- ManualPowerOFF()
        end
    else
       SYS.SwitchPtn(chn,"GAMMA NG.a1")
       MSG.Error("GAMMA Tuning NG", "RED");
       --PwrClearAlarmStatus()
	   --ManualPowerOFF()
    end

    MSG.Println("gamma end")

    MSG.Println("F_STEP_03 ... end")
	--[[
	if gPanelID == "" or gPanelID == nil then
	gPanelID = "123456"
	end
	F_THIRD_CMD_REPLY("APIER",{gPanelID})
	gPanelID = ""
	]]--
end

function F_STEP_04()
    local chn = SYS.GetCh();
	SYS.SwitchPtn(chn, PatternTable[4]);
   B12.I2C.F_I2C_READ(2, 0x1C04 , 1)
    return 0;
end


function F_STEP_05()
    local chn = SYS.GetCh();

    SYS.SwitchPtn(chn, PatternTable[5]);
    
    return 0;
end

function F_STEP_06()
    local chn =  SYS.GetCh();

    GPIO.SetGpioOutOnOff(chn, 10, 1)
    I2C.I2CPullupEn(chn, 1);
    I2C.SetI2CLevel(chn, 1)--0 1.8V 1 3.3V-----√
    I2C.I2CSPISwitch(chn, 1)  ---1:12c  0:spi
    
    I2C.SetI2CBps(chn, 2, 400)  --烧录速率控制
    SetWriteI2CDelay(500)  --烧录延时控制

    local IIC_CH = 3 ----------------20220916-√
    --CHANNEL
    -- E058A  1-mipi c-phy ;2-mipi d-phy 1.5G; 3-dp
    -- E059A  1-ttl ;2-d-phy 2.5G; 3-lvds;4-dp
    I2C.SetI2CChannel(IIC_CH)

    TIME.Delay(1000);

    local IIC_CH = 2
    local I2C_ADDR = 0x38
    local addr = 0x00
    local addrLen = 0
    local Write_data = {0x10,0x28,0x74}
    local WRITE_LEN = #Write_data
    local WRITE_UNIT = #Write_data
    
    I2C.WriteI2C(IIC_CH, I2C_ADDR, addrLen, addr, WRITE_LEN, WRITE_UNIT, Write_data)
    --MSG.Debug("W i2c:0x%02x,%s",I2C_ADDR,ADDP.Array2Hexstr(writeData))

    TIME.Delay(300);

    SYS.SwitchPtn(chn, PatternTable[3]);

    return 0;
end

function F_STEP_07()
    local chn =  SYS.GetCh();
    SYS.SwitchPtn(chn, PatternTable[3]);
    local I2C_ADDR = 0x38
    local IIC_CH = 2
    local addrLen = 2
    local addr = 0x13FA
    local READ_LEN = 1
    local READ_UNIT = 1
    local readData = {}
    readData = I2C.ReadI2C(IIC_CH, I2C_ADDR, addrLen, addr, READ_LEN, READ_UNIT)
    MSG.Debug("R i2c:0x%02x 0x%x = %s",I2C_ADDR,addr,ADDP.Array2Hexstr(readData))
    return 0;
end

function F_STEP_10() --Show W225 for DMR
    MSG.Debug("F_STEP_10: W225.a1")
    SYS.CloseRGB()
    SYS.SwitchPtn(gChannel, "W225.a1");
    return 0;
end
function F_STEP_12()
    return 0;
end
function F_STEP_11() --Show W253 for DMR
    MSG.Debug("F_STEP_11: W253.a1")
    SYS.CloseRGB()
    SYS.SwitchPtn(gChannel, "CTG7_4pts_cnstEvn_psEvdX200_psEvdY4_rd10_bg128.a1");
    return 0;
end
function F_STEP_13() --Show W128 for DMR
    MSG.Debug("F_STEP_13: W128.a1")
    SYS.CloseRGB()
    SYS.SwitchPtn(gChannel, "W128.a1");
    return 0;
end
function F_STEP_14()
    MSG.Debug("F_STEP_14: W31.a1")
    SYS.CloseRGB()
    SYS.SwitchPtn(gChannel, "W31.a1");
    return 0;
end

