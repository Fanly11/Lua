B12 = {
    INFO = {nil},
    I2C = {nil},
    OPTICAL = {nil},
    GAMMA = {nil},
	SPI = {nil}
    }

G_GAMMA_DATA_TAB = {}

G_PROBE_MODE = 0

G_IIC_SELECT = 0; --0:PG输出IIC， 1：GPIO模拟IIC

G_ADJUST_MODE = 0; --0:0灰阶。1：绑点对应地址

function B12.INFO.F_INFO_INIT()
    
    for i = 1,#gGammaTarget do
        G_GAMMA_DATA_TAB[i] = {nil}
    end
    
    G_PROBE_MODE = 0
end

function B12.INFO.GAMMA_DATA_UPDATA_TABLE(bandindex)
   
   --拆解数据
   for i = 1,gMAX_BLIND_NUM do
       
       G_GAMMA_DATA_TAB[bandindex][70 - 2*i + 1] =  (gGammaRed[(bandindex-1)*gMAX_BLIND_NUM + i] >> 8 ) & 0xff
       G_GAMMA_DATA_TAB[bandindex][70 - 2*i + 2] =  gGammaRed[(bandindex-1)*gMAX_BLIND_NUM + i]  & 0xff
       
       G_GAMMA_DATA_TAB[bandindex][140 - 2*i + 1] =  (gGammaGreen[(bandindex-1)*gMAX_BLIND_NUM + i] >> 8 ) & 0xff
       G_GAMMA_DATA_TAB[bandindex][140 - 2*i + 2] = gGammaGreen[(bandindex-1)*gMAX_BLIND_NUM + i]  & 0xff
       
       G_GAMMA_DATA_TAB[bandindex][210 - 2*i + 1] = (gGammaBlue[(bandindex-1)*gMAX_BLIND_NUM + i] >> 8 ) & 0xff   
       G_GAMMA_DATA_TAB[bandindex][210 - 2*i + 2] =  gGammaBlue[(bandindex-1)*gMAX_BLIND_NUM + i]  & 0xff
       
   end
   
   for i = 211,256 do
       G_GAMMA_DATA_TAB[bandindex][i] = 0
   end
   
end

--GPIO IIC

function B12.I2C.F_INIT_I2C()
    local chn = 1
    local GPIOVol = 0     --[0:1.8V, 1:3.3V]
    
    if G_IIC_SELECT == 1 then
        MSG.PRINTLN("GPIO IIC EN ")
        local clkGpioPin = 6
        local sdaGpioPin = 7
        local delayCount = 10
        
        SPI.SPIPullupEn(chn, 0)

        GPIO.SetGpioOutVol(chn, 10, GPIOVol)
        --print("F_STEP_00 SetGpioOutVol out");
        GPIO.SetGpioOutOnOff(chn, 2, 1)
        GPIO.SetGpioOutOnOff(chn, 3, 1)
        TIME.Delay(200)
        GPIO.SetGpioOutOnOff(chn, clkGpioPin, 1)
        GPIO.SetGpioOutOnOff(chn, sdaGpioPin, 1)

        I2C.SetI2CChannel(1)
        GPIO.I2cInit(clkGpioPin, sdaGpioPin, delayCount)
        
    else
        MSG.PRINTLN("PG IIC EN ")
        
        GPIO.SetGpioOutVol(chn, 3, 1)
		
		GPIO.SetGpioOutOnOff(chn, 1, 0)
        
        GPIO.SetGpioOutOnOff(chn, 2, 0)
        GPIO.SetGpioOutOnOff(chn, 10, 0)
        TIME.Delay(300);
        
        GPIO.SetGpioOutOnOff(chn, 9, 1)
        TIME.Delay(200)
        
        GPIO.SetGpioOutOnOff(chn, 4, 0)      
        
        I2C.I2CPullupEn(chn, 1);
        I2C.SetI2CLevel(chn, 1)--0 1.8V 1 3.3V-----√
        I2C.I2CSPISwitch(chn, 1)  ---1:12c  0:spi
        
        --I2C.SetI2CBps(chn, 2, 100000)

        local IIC_CH = 3 ----------------20220916-√
        --CHANNEL
        -- E058A  1-mipi c-phy ;2-mipi d-phy 1.5G; 3-dp
        -- E059A  1-ttl ;2-d-phy 2.5G; 3-lvds;4-dp
        I2C.SetI2CChannel(IIC_CH)
        
        TIME.Delay(3)         
    end
    
end

function B12.I2C.F_INIT_I2C1()
    local chn = 1
    local GPIOVol = 0     --[0:1.8V, 1:3.3V]
    
    if G_IIC_SELECT == 1 then
        MSG.PRINTLN("GPIO IIC EN ")
        local clkGpioPin = 6
        local sdaGpioPin = 7
        local delayCount = 10
        
        SPI.SPIPullupEn(chn, 0)

        GPIO.SetGpioOutVol(chn, 3, GPIOVol)
        --print("F_STEP_00 SetGpioOutVol out");
        GPIO.SetGpioOutOnOff(chn, 2, 1)
        GPIO.SetGpioOutOnOff(chn, 3, 0)
        TIME.Delay(200)
        GPIO.SetGpioOutOnOff(chn, clkGpioPin, 1)
        GPIO.SetGpioOutOnOff(chn, sdaGpioPin, 1)

        I2C.SetI2CChannel(1)
        GPIO.I2cInit(clkGpioPin, sdaGpioPin, delayCount)
        
    else
        MSG.PRINTLN("PG IIC EN ")
        
        GPIO.SetGpioOutVol(chn, 3, 1)
		
		GPIO.SetGpioOutOnOff(chn, 1, 1)
        
        GPIO.SetGpioOutOnOff(chn, 2, 0)
        
        GPIO.SetGpioOutOnOff(chn, 3, 0)
        TIME.Delay(200)
        
        GPIO.SetGpioOutOnOff(chn, 4, 0)        
        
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
        
        TIME.Delay(3)         
    end
    
end

function B12.I2C.F_INIT_I2C2()
    local chn = 1
    local GPIOVol = 0     --[0:1.8V, 1:3.3V]
    
    if G_IIC_SELECT == 1 then
        MSG.PRINTLN("GPIO IIC EN ")
        local clkGpioPin = 6
        local sdaGpioPin = 7
        local delayCount = 10
        
        SPI.SPIPullupEn(chn, 0)

        GPIO.SetGpioOutVol(chn, 3, GPIOVol)
        --print("F_STEP_00 SetGpioOutVol out");
        GPIO.SetGpioOutOnOff(chn, 2, 1)
        GPIO.SetGpioOutOnOff(chn, 3, 0)
        TIME.Delay(200)
        GPIO.SetGpioOutOnOff(chn, clkGpioPin, 1)
        GPIO.SetGpioOutOnOff(chn, sdaGpioPin, 1)

        I2C.SetI2CChannel(1)
        GPIO.I2cInit(clkGpioPin, sdaGpioPin, delayCount)
        
    else
        MSG.PRINTLN("PG IIC EN ")
        GPIO.SetGpioOutVol(chn, 3, 1)
		
		GPIO.SetGpioOutOnOff(chn,1, 0)
        GPIO.SetGpioOutOnOff(chn,2, 0)
        GPIO.SetGpioOutOnOff(chn, 3, 1)
        GPIO.SetGpioOutOnOff(chn, 4, 0)        
        
        I2C.I2CPullupEn(chn, 1);
        I2C.SetI2CLevel(chn, 1)--0 1.8V 1 3.3V-----¡Ì
        I2C.I2CSPISwitch(chn, 1)  ---1:12c  0:spi
        
        --I2C.SetI2CBps(chn, 2, 400) 
        --SetWriteI2CDelay(500)  
        local IIC_CH = 3 ----------------20220916-¡Ì
        --CHANNEL
        -- E058A  1-mipi c-phy ;2-mipi d-phy 1.5G; 3-dp
        -- E059A  1-ttl ;2-d-phy 2.5G; 3-lvds;4-dp
        I2C.SetI2CChannel(IIC_CH)
        
        TIME.Delay(3)         
    end
    
end


function B12.I2C.F_I2C_WRITE(writeData)
    local ret = 0
    local I2C_ADDR = 0x38
    local IIC_CH = 2
    local addrLen = 0
    local addr = 0x00
    local WRITE_LEN = #writeData
    local WRITE_UNIT = #writeData

    --require 'socket'
    --local time1 = socket.gettime()
    if G_IIC_SELECT == 1 then
        ret = GPIO.I2CWrite(IIC_CH, I2C_ADDR, addrLen, addr, WRITE_LEN, WRITE_UNIT, writeData)
    else
         ret = I2C.WriteI2C(IIC_CH, I2C_ADDR, addrLen, addr, WRITE_LEN, WRITE_UNIT, writeData)
    end
   
    MSG.Debug("W i2c:0x%02x,%s",I2C_ADDR,ADDP.Array2Hexstr(writeData))
   
    return ret
end

function B12.I2C.F_I2C_WRITE1(writeData)
    local ret = 0
    local I2C_ADDR = 0x43
    local IIC_CH = 2
    local addrLen = 0
    local addr = 0x00
    local WRITE_LEN = #writeData
    local WRITE_UNIT = #writeData

    --require 'socket'
    --local time1 = socket.gettime()
    if G_IIC_SECLECT == 1 then
        ret = GPIO.I2CWrite(IIC_CH, I2C_ADDR, addrLen, addr, WRITE_LEN, WRITE_UNIT, writeData)
    else
         ret = I2C.WriteI2C(IIC_CH, I2C_ADDR, addrLen, addr, WRITE_LEN, WRITE_UNIT, writeData)
    end
   
    --MSG.Debug("W i2c:0x%02x,%s",I2C_ADDR,ADDP.Array2Hexstr(writeData))
   
    return ret
end

function B12.I2C.F_I2C_READ(addrLen, addr, readLen)
    local ret = 0
    local I2C_ADDR = 0x38
    local IIC_CH = 2
    --local addrLen = 0
    --local addr = 0x00
    local READ_LEN = readLen
    local READ_UNIT = readLen
    local readData = {}
    
    if G_IIC_SELECT == 1 then
        readData = I2CUseGpioReadNoStop(1, I2C_ADDR, addrLen, addr, READ_LEN, READ_UNIT)
    else
        readData = I2C.ReadI2C(IIC_CH, I2C_ADDR, addrLen, addr, READ_LEN, READ_UNIT)

    end
	
	MSG.Debug("R i2c:0x%02x 0x%x = %s",I2C_ADDR,addr,ADDP.Array2Hexstr(readData))
    
	return readData
end

function B12.I2C.F_I2C_READ1(addrLen, addr, readLen)
    local ret = 0
    local I2C_ADDR = 0x43
    local IIC_CH = 2
    --local addrLen = 0
    --local addr = 0x00
    local READ_LEN = readLen
    local READ_UNIT = readLen
    local readData = {}
    
    if G_IIC_SECLECT == 1 then
        readData = I2CUseGpioReadNoStop(IIC_CH, I2C_ADDR, addrLen, addr, READ_LEN, READ_UNIT)
    else
        readData = I2C.ReadI2C(IIC_CH, I2C_ADDR, addrLen, addr, READ_LEN, READ_UNIT)

    end
    
    MSG.Debug("R i2c:0x%02x 0x%x = %s",I2C_ADDR,addr,ADDP.Array2Hexstr(readData))
    
    return readData
end

function B12.OPTICAL.F_OPTICAL_INIT(DevId)
    
    local ret = 0;
    
    OPTICAL.SetProbePath(gOPTICALPath)
    
    --Set calibration channel
    local rec;
    for i = 1,3 do
        ret, rec = OPTICAL.SendCmd(DevId, "STR,3")
       
        if ret == 0 then
            local recBuf = ADDP.Split(rec, ',')
            if tonumber(recBuf[2]) ~= gMemoryChanne then        
                ret = OPTICAL.SendCmd(DevId, string.format("MCH,%d", gMemoryChanne))
                if ret ~= 0 and i == 3 then
                    MSG.Error("Set calibration channel NG,MCH,%d",gMemoryChanne)
                    --return ret
                end
            else
                break;
            end
        else
            if i == 3 then
                MSG.Error('optical1 Connect Fail!') --探头掉线重连失败
                return 1
            end
            
            gLogLevel = 2
            -- 2 : open (ERROR,WARNING,INFO) Log
            MSG.PRINTLN("OPTICAL.ReConnect()")
            OPTICAL.ReConnect()
            gLogLevel = 1 -- 1 : open all Log (ERROR,WARNING,INFO,DEBUG)
            TIME.DELAY(2000)
            MSG.Debug('optical Connect times: ' .. i)
        end
    end
        
    --Set Measurement Speed    
    for i = 1,3 do
        ret, rec = OPTICAL.SendCmd(DevId, "STR,7")
        if ret == 0 then
            local recBuf = ADDP.Split(rec, ',')
            if tonumber(recBuf[2]) ~= gMesMode then        
                ret = OPTICAL.SendCmd(DevId, string.format("FSC,%d", gMesMode))
                if ret ~= 0 and i == 3 then
                    MSG.Error("Set measurement speed  NG,FSC,%d",gMesMode)
                    return ret
                end
            else
                break;
            end
        else
            MSG.Error("Optical Communication failed.STR,7 NG")
            return 1;
        end
    end
        
    --Sets the display mode    
    for i = 1,3 do
        ret, rec = OPTICAL.SendCmd(DevId, "STR,0")
        if ret == 0 then
            local recBuf = ADDP.Split(rec, ',')
            if tonumber(recBuf[2]) ~= gDisplayMode then        
                ret = OPTICAL.SendCmd(DevId, string.format("MDS,%d", gDisplayMode))
                if ret ~= 0 and i == 3 then
                    MSG.Error("Set the display mode NG,MDS,%d",gDisplayMode)
                    return ret
                end
            else
                break;
            end
        else
            MSG.Error("Optical Communication failed.STR,0 NG")
            return 1;
        end
    end
    
    --"SNF,1"
    OPTICAL.SetEffectiveData(DevId)
    
    --客户衡量是否需要
    
    SYS.SwitchRGB(1, 127, 127, 127)
    TIME.Delay(50)
    
    local ReadLVXY  = {nil}
    ReadLVXY = OPTICAL.GetLv(DevId)
	MSG.PRINTLN(ReadLVXY.Lv)
	MSG.PRINTLN(ReadLVXY.x)
	MSG.PRINTLN(ReadLVXY.y)
    SYS.CloseRGB()
    --二次L/X/Y判断，防止误判情况发生
    if ((math.abs(ReadLVXY.Lv) <= 0.00001 or math.abs(ReadLVXY.x) <= 0.00001 or math.abs(ReadLVXY.y) <= 0.00001) or
                (ReadLVXY.Lv == nil or ReadLVXY.x == nil or ReadLVXY.y == nil) or
                (ReadLVXY.X == 0))
     then
        ret = 1
        MSG.Error('optical2 Connect Fail!Lv = %0.3f',ReadLVXY.Lv) --探头掉线重连失败
        --return ret
    end
    
    
    MSG.Println('pg%d--F_OPTICAL_INIT done',gPDID)
    return ret   
end

-- channelno :探头通道; 
function B12.OPTICAL.F_SET_SYNC_MODE_LV(DevId, Lv,bandindex)
    
    local tmpMode = 0;
    local preCmd_ = "SCS,5,";
    local sCmd = "";
    local MiltipCoe = 2;
    local mode;
    
    if bandindex < 21 then
       mode = 1
   else
       mode = 2
   end
    
    if mode == 1 then  --自由配置
        if Lv < 0.03 then
            MiltipCoe = 4;
        elseif (0.03 <= Lv) and (Lv < 0.3) then
            MiltipCoe = 2;
        else
            MiltipCoe = 1;
        end
    else
        if Lv < 0.03 then
            MiltipCoe = 3;
        elseif (0.03 <= Lv) and (Lv < 0.3) then
            MiltipCoe = 2;
        else
            MiltipCoe = 1;
        end
    end
    
         
    tmpMode =  (mode<<4) + MiltipCoe;

    local measureTime = 0;

    if G_PROBE_MODE ~= tmpMode then

        if mode == 1 then
            measureTime = MiltipCoe * 1000/ 60 ;
            sCmd = preCmd_ .. string.format("%.1f", measureTime);
        elseif mode == 2 then
            measureTime = MiltipCoe * 1000/ 90 ;
            sCmd = preCmd_ .. string.format("%.1f", measureTime);
        end
        MSG.Println(sCmd .. " MiltipCoe = " .. MiltipCoe .. " mode = " .. mode)
        OPTICAL.SendCmd(DevId,sCmd);
        G_PROBE_MODE = tmpMode

    end

end

function B12.GAMMA.F_X_POINT_REGMAP()
    
	--[[local GammaTap = {
	0x00,0x00,0x00,
	0x44,0x44,0x44,
	0x55,0x55,0x55,
	0x55,0x55,0x55,
	0x55,0x55,0x55,
	0x57,0x57,0x57,
	0x78,0x78,0x44,
	0x44,0x44,0x55,
	0x55,0x55,0x55,
	0x55,0x55,0x55,
	0x55,0x55,0x57,
	0x57,0x57,0x78,
	0x78,0x44,0x44,
	0x44,0x55,0x55,
	0x55,0x55,0x55,
	0x55,0x55,0x55,
	0x55,0x57,0x57,
	0x57,0x78,0x78}--]]
	local GammaTap = {nil}
	for i = 1,34,2 do
		local Gray = gGammaGrayColor[36-i]
		local GrayN = gGammaGrayColor[35-i]
		local GrayNN = gGammaGrayColor[34-i]
		local _,Step =  math.frexp((GrayN - Gray)*16)
		local _,StepN = math.frexp((GrayNN - GrayN)*16)
        
        if Step ~= 0 then
            Step = Step -1
        end
        
        if StepN ~= 0 then
            StepN = StepN -1
        end
        
		GammaTap[(i+1)//2] = (Step<<4)|StepN
		GammaTap[((i+1)//2)+17] = GammaTap[(i+1)//2]
		GammaTap[((i+1)//2)+34] = GammaTap[(i+1)//2]
	end
	
	table.insert(GammaTap,1,0xf)
	table.insert(GammaTap,1,0xf)
	table.insert(GammaTap,1,0xf)
    
    table.insert(GammaTap,1,0x76)
    table.insert(GammaTap,1,0x14)
    
    B12.I2C.F_I2C_WRITE(GammaTap)
end


function B12.GAMMA.F_SET_DBV_BAND_TABLE()
    
	local DbvBandTab = {0xDF,0x8A,0x46,0x13,0x00,0x00,0x00,0x00,0x00,0x00,0xFF,0x55,0x9A,0x55,0x5D,0xB2,0x2E,0x84,0x01,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00}
    table.insert(DbvBandTab,1,0x28)
    table.insert(DbvBandTab,1,0x1C)
    
    B12.I2C.F_I2C_WRITE(DbvBandTab)
    
	--set Number of band
    B12.I2C.F_I2C_WRITE({0x1C,0x26,20}) 
end

function B12.GAMMA.F_SET_GAMMA_VOLTAGE()
    	
	B12.I2C.F_I2C_WRITE({0x4B,0xE1,0x00,0x00,0x02,0x00,0x00,0x00,0x20,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x93,0x75,0x90,0x00,0x00,0x02,0x00,0x00,0x00,0x20,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x93,0x75,0x90,0x00,0x00,0x02,0x00,0x00,0x00,0x20,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x93,0x75,0x90})
    
    B12.I2C.F_I2C_WRITE({0x12,0xDE,0x00,0x11,0x00,0x8C,0x01,0x09,0x01,0x86,0x02,0x03,0x02,0x80,0x02,0xFB,0x03,0x78,0x03,0xF5})

   
end
function B12.SPI.F_INIT_SPI()
    local chn = 1
	
	--给TCON板上供1.8V才能通过TCON写flash
	PWR.SetPwrOnOff(1, POWER_TYPE_TPVDD, ON);
	TIME.DELAY(300)
    
    --导通PG和模组之间的spi
    GPIO.SetGpioOutOnOff(chn, 9, 0)
    TIME.Delay(300);
    GPIO.SetGpioOutOnOff(chn, 10, ON)
    TIME.Delay(300);
    
    -------------- SPI init config --------------
    --SPI enable
    local gSPIEN = 1
    --CS
    local gSPICS = 1
    
    --Read-write data bit width
    local gSPIBits = 8
    
    --SPI clock(Hz)
    local gSPIClock = 5000000 --5M
 
    --SPI IP output channel(1:not 2832, 2:2832A, 4:2832B)
    local gIPChnSel = 1
    
    --not 2832 data channel setting(E058A and E059A have different definitions)0~3
    -- E058A  1-mipi c-phy ;2-mipi d-phy 1.5G; 3-dp, 4-flash E059A  1-ttl flash ;2-d-phy 2.5G; 3-lvds;4-dp
    local gDataChnSel = 3
    
    --serial bus setting, "4-wire" or "3-wire"
    local gWireMode = 0
    
    -- SPI Four working modes of SPI bus (SP0, SP1, SP2, SP3)
    -- Mode 0: CPOL=0, CPHA=0
    -- Mode 1: CPOL=0, CPHA=1
    -- Mode 2: CPOL=1, CPHA=0
    -- Mode 2: CPOL=1, CPHA=0
    -- Mode 3: CPOL=1, CPHA=1
    local gFourWireSubMode = 0
    
    --SPI IP 3-wire Signal transmission direction(0:3-wire in, 1:3-wire out)
    local gThreeWireMode = 0
    
	--Switch I2C/SPI (1 : i2c, 0 : spi)
	SPI.I2CSPISwitch(chn, 0);
    
	-- E058A  1-mipi c-phy ;2-mipi d-phy 1.5G; 3-dp, 4-flash E059A  1-ttl flash ;2-d-phy 2.5G; 3-lvds;4-dp
	SPI.SetSPIChannel(chn, gDataChnSel)
	MSG.Println("SetSPIChannel : %d", gDataChnSel)
    
	--  0:1.8 or 1:3.3v
	SPI.SetSPILevel(chn, 0)
	SPI.SetI2cPullUp(chn, 0)
    
	SPI.SpiConfig(chn, gSPIEN, gSPICS, gSPIBits, gSPIClock, gIPChnSel, gDataChnSel, gWireMode, gFourWireSubMode, gThreeWireMode)
    
	-- set CS Mode 0  --CS H
	SPI.SpiSetCsMode(chn, 0)
    
end
function B12.SPI.F_READ_DATA_FROM_FLASH_TWO_TAB(startAddr,Len)
    local chn = 1;
    
    -- set die 0
    local writeData = {0xF8}
    local dieID = SPI.Read(chn, writeData, 1)
    MSG.Println("1---read dieID 0xF8 : 0x%02X", dieID[1])
    
    writeData = {0xC2, 0x00}
    SPI.Write(chn, writeData)
    TIME.Delay(50)
    
    writeData = {0xF8}
    dieID = SPI.Read(chn, writeData, 1)
    MSG.Println("2---read dieID 0xF8 : 0x%02X", dieID[1])
    
    -- software Reset
    writeData = {0x66}
    SPI.Write(chn, writeData)
    writeData = {0x99}
    SPI.Write(chn, writeData)
 
    -- 1: read Flash ID 0x9F
    writeData = {0x9F}
    local FlashID = SPI.Read(chn, writeData, 3)
    MSG.Println("Flash ID : %s", ADDP.Array2Hexstr(FlashID))
    if FlashID[1] == 0 or FlashID[1] == 0xFF then
        MSG.Error("read FlashID NG !")
        return {}
    end
    
    -- 2 : read status
    local data_05 = SPI.Read(1, {0x05}, 1);
    local data_35 = SPI.Read(1, {0x35}, 1);
    local data_15 = SPI.Read(1, {0x15}, 1);
    MSG.Println("falsh status 05 : %s", ADDP.Array2Hexstr(data_05))
    MSG.Println("falsh status 35 : %s", ADDP.Array2Hexstr(data_35))
    MSG.Println("falsh status 15 : %s", ADDP.Array2Hexstr(data_15))
    TIME.Delay(5)
    
    local readData = {}
    
    local readUnit = 256
    local Offset = 0
    while(Offset < Len) do
        local readBufLen = 0
        local readBufAddr = startAddr + Offset
        local readBuf = {}
        
        if(Len - Offset)> readUnit then
            readBufLen = readUnit
        else
            readBufLen = Len - Offset
        end
        local writeData = {0x6}
        SPI.Write(chn, writeData) 
        MSG.Println("----- readBufAddr : 0x%06X, readBufLen : %d, 0x%06X", readBufAddr, readBufLen, readBufLen)
        writeData = {0x03}
        writeData[2] = (readBufAddr >> 16)& 0xFF
        writeData[3] = (readBufAddr >> 8)& 0xFF
        writeData[4] = readBufAddr & 0xFF
        readBuf = SPI.Read(chn, writeData, readBufLen)
        MSG.Println(ADDP.Array2Hexstr(readBuf))
        --[[for i = 1, readBufLen do
            readData[Offset + i] = readBuf[i]
        end--]]
        table.insert(readData,readBuf)
                        
        Offset = Offset + readBufLen
    end
    
    return readData
end

function B12.SPI.F_WAIT_FLASH_STATUS()

    local chn = 1
    local ret = 1
    local data_05 = {}
    local data_35 = {}

    for i = 1, 100 do

        data_05 = SPI.Read(chn, {0x05}, 2);
        data_35 = SPI.Read(chn, {0x35}, 2);

        if data_05[1] & 0x01 == 0x00 then
            MSG.Println("falsh status 05 : %s", ADDP.Array2Hexstr(data_05))
            --MSG.Println("falsh status 35 : %s", ADDP.Array2Hexstr(data_35))
            ret = 0
            break
        end

        TIME.Delay(10)
    end
    
    if ret ~= 0 then
        MSG.Error("waitFlashStatus time out!")
    end
    return ret
end


function F_GAMMA_COLLECT()

	for i = 1,9 do
        
        if SYS.GetResetKeyIsPressed() == 1 then
            MSG.Warning('Reset Key Is Pressed, stop the func')
            return 1
        end
        
        B12.GAMMA.F_GET_GAMMA_INFO(i)
    end


end


function B12.GAMMA.F_GET_GAMMA_INFO(band)
	
    local tLvXYValue = {nil};
    local ndatetime = os.date("%Y%m%d%H%M%S");
    --local FileName = string.format("%s_%s_%s%s_%s.%s","Get_RGB_L0-255_Lvxy",Gray,Fre,"Hz",ndatetime,"csv");
	local FileName = string.format("Get_Band%d_L0-255_Lvxy_%s.%s",band,ndatetime,"csv");
    local FilePath = string.format("%sCSV/%s",SYS.GetScriptPath(),FileName);
    local wBFValue ;

    local str = ""
    local filecontent = {
        {"L", "x","y","LV"}
    }
    str = table.concat(filecontent[1],",")
	
--	OPTICAL.SendCmd(1, "SCS,5,100")
    
	OPTICAL.SetSpeed(1, 0)
    OPTICAL.SendCmd(1, "SCS,4,30")
	
    gPDID = 1
    
    B12.I2C.F_INIT_I2C()
    
    --B12.I2C.F_I2C_WRITE({0x14,0x75,0x0F})
    
    MSG.setLogLevel(2)
    GAMMA.INIT()
    MSG.setLogLevel(1)
    
    --B12.GAMMA.F_X_POINT_REGMAP()
			
    --B12.GAMMA.F_SET_DBV_BAND_TABLE()
    
    F_ENTER_MODE(band)
    TIME.Delay(100);
    
    gChannel = 1
   	
    for n = 0,255,1 do
        
        if SYS.GetResetKeyIsPressed() == 1 then
            MSG.Warning('Reset Key Is Pressed, stop the func')
            return 1
        end
        
	SYS.SwitchRGB(gChannel,n,n,n);
	TIME.Delay(100);

        local T_table={nil}
		tLvXYValue = OPTICAL.GetLv(1);
        table.insert(T_table, tostring(n));
        table.insert(T_table,tLvXYValue["x"]);
        table.insert(T_table,tLvXYValue["y"]);
        table.insert(T_table,tLvXYValue["Lv"]);
        str = str ..  "\n" .. table.concat(T_table,",");
        MSG.PRINTLN("band-%d W%d",band,n);
    end
    MSG.PRINTLN("W_TEST END");

    ADDP.WriteFile(FilePath,str)
    GAMMA.sendCSV2PC(FileName,"gamma")
    os.remove(FilePath)
	SYS.CloseRGB(gChannel)
		
end


function F_DBV_COLLECT()
	local chn = 1
	B12.GAMMA.F_CHECK_DBV4096(chn)

end

function B12.GAMMA.F_CHECK_DBV4096(chn)

    local tLvXYValue = {nil};
    local ndatetime = os.date("%Y%m%d%H%M%S");
	local FileName = string.format("%s_%s.%s","Get_DBV4096_Lvxy",ndatetime,"csv");
    local FilePath = string.format("%sCSV/%s",SYS.GetScriptPath(),FileName);
    local wBFValue ;

    local str = ""
    local filecontent = {
        {"L", "x","y","LV"}
    }
    str = table.concat(filecontent[1],",")
	
	OPTICAL.SendCmd(1, "SCS,5,100")
    
	B12.I2C.F_INIT_I2C()
    
    --B12.I2C.F_I2C_WRITE({0x14,0x75,0x0F})
    
    MSG.setLogLevel(2)
    GAMMA.INIT()
    MSG.setLogLevel(1)
    
    --B12.GAMMA.F_X_POINT_REGMAP()
			
    --B12.GAMMA.F_SET_DBV_BAND_TABLE()

   SYS.SwitchRGB(gChannel,255, 255, 255)
--   SYS.SwitchRGB(gChannel,31, 31, 31)
   F_SWITCH_GAMMA(9)
   TIME.Delay(500);

   for i = 0,4095 do
       
        if SYS.GetResetKeyIsPressed() == 1 then
            MSG.Warning('Reset Key Is Pressed, stop the func')
            return 1
        end
   
        MSG.PRINTLN("DBV = %d",i)

        B12.I2C.F_I2C_WRITE({0x1C,0x04,(i>>8)&0x0f,i&0xff})
		TIME.DELAY(100)
		
		local T_table={nil}
		tLvXYValue = OPTICAL.GetLv(1);
        table.insert(T_table,"DBV" .. tostring(i));
        table.insert(T_table,tLvXYValue["x"]);
        table.insert(T_table,tLvXYValue["y"]);
        table.insert(T_table,tLvXYValue["Lv"]);
        str = str ..  "\n" .. table.concat(T_table,",");

    end
	
	ADDP.WriteFile(FilePath,str)
    GAMMA.sendCSV2PC(FileName,"gamma")
    os.remove(FilePath)
	SYS.CloseRGB(gChannel)
	
	MSG.PRINTLN("DBV_TEST END");
	
	
end



function F_ENTER_DBV(chn)
	
	B12.I2C.F_INIT_I2C()
	MSG.PRINTLN("DBV = %d",chn)
	
	B12.I2C.F_I2C_WRITE({0x1C,0x04,(chn>>8)&0x0f,chn&0xff})
	TIME.DELAY(50)
	
end



function B12.GAMMA.F_GET_GAMMA_INFO1(band)
	
    local tLvXYValue = {nil};
    local ndatetime = os.date("%Y%m%d%H%M%S");
    --local FileName = string.format("%s_%s_%s%s_%s.%s","Get_RGB_L0-255_Lvxy",Gray,Fre,"Hz",ndatetime,"csv");
	local FileName = string.format("Get_Band%d_L0-255_Lvxy_%s.%s",band,ndatetime,"csv");
    local FilePath = string.format("%sCSV/%s",SYS.GetScriptPath(),FileName);
    local wBFValue ;

    local str = ""
    local filecontent = {
        {"L", "x","y","LV"}
    }
    str = table.concat(filecontent[1],",")
	
--	OPTICAL.SendCmd(1, "SCS,5,100")

	colorgray = {0,16,32,48,64,80,96,112,128,144,160,176,192,208,224,240,255}
    
	OPTICAL.SetSpeed(1, 0)
    OPTICAL.SendCmd(1, "SCS,4,30")
	
    gPDID = 1
    
    B12.I2C.F_INIT_I2C()
    
    --B12.I2C.F_I2C_WRITE({0x14,0x75,0x0F})
    
    MSG.setLogLevel(2)
    GAMMA.INIT()
    MSG.setLogLevel(1)
    
    --B12.GAMMA.F_X_POINT_REGMAP()
			
    --B12.GAMMA.F_SET_DBV_BAND_TABLE()
    
    F_ENTER_MODE(band)
    TIME.Delay(100);
    
    gChannel = 1
   	
    for n = 1,#colorgray,1 do
        
        if SYS.GetResetKeyIsPressed() == 1 then
            MSG.Warning('Reset Key Is Pressed, stop the func')
            return 1
        end
        
	SYS.SwitchRGB(gChannel,colorgray[n],colorgray[n],colorgray[n]);
	TIME.Delay(100);

        local T_table={nil}
		tLvXYValue = OPTICAL.GetLv(1);
        table.insert(T_table,"W" .. tostring(colorgray[n]));
        table.insert(T_table,tLvXYValue["x"]);
        table.insert(T_table,tLvXYValue["y"]);
        table.insert(T_table,tLvXYValue["Lv"]);
        str = str ..  "\n" .. table.concat(T_table,",");
        MSG.PRINTLN("band-%d W%d",band,colorgray[n]);
    end
    MSG.PRINTLN("W_TEST END");
	
	for n = 1,#colorgray,1 do
        
		if SYS.GetResetKeyIsPressed() == 1 then
			MSG.Warning('Reset Key Is Pressed, stop the func')
			return 1
		end
        
	SYS.SwitchRGB(gChannel,colorgray[n],0,0);
	TIME.Delay(100);

        local T_table={nil}
		tLvXYValue = OPTICAL.GetLv(1);
        table.insert(T_table,"R" .. tostring(colorgray[n]));
        table.insert(T_table,tLvXYValue["x"]);
        table.insert(T_table,tLvXYValue["y"]);
        table.insert(T_table,tLvXYValue["Lv"]);
        str = str ..  "\n" .. table.concat(T_table,",");
        MSG.PRINTLN("band-%d R%d",band,colorgray[n]);
    end
    MSG.PRINTLN("R_TEST END");
	
	
	for n = 1,#colorgray,1 do
        
		if SYS.GetResetKeyIsPressed() == 1 then
			MSG.Warning('Reset Key Is Pressed, stop the func')
			return 1
		end
        
	SYS.SwitchRGB(gChannel,0,colorgray[n],0);
	TIME.Delay(100);

        local T_table={nil}
		tLvXYValue = OPTICAL.GetLv(1);
        table.insert(T_table,"G" .. tostring(colorgray[n]));
        table.insert(T_table,tLvXYValue["x"]);
        table.insert(T_table,tLvXYValue["y"]);
        table.insert(T_table,tLvXYValue["Lv"]);
        str = str ..  "\n" .. table.concat(T_table,",");
        MSG.PRINTLN("band-%d G%d",band,colorgray[n]);
    end
    MSG.PRINTLN("G_TEST END");
	
	
	for n = 1,#colorgray,1 do
        
		if SYS.GetResetKeyIsPressed() == 1 then
			MSG.Warning('Reset Key Is Pressed, stop the func')
			return 1
		end
        
	SYS.SwitchRGB(gChannel,0,0,colorgray[n]);
	TIME.Delay(100);

        local T_table={nil}
		tLvXYValue = OPTICAL.GetLv(1);
        table.insert(T_table,"B" .. tostring(colorgray[n]));
        table.insert(T_table,tLvXYValue["x"]);
        table.insert(T_table,tLvXYValue["y"]);
        table.insert(T_table,tLvXYValue["Lv"]);
        str = str ..  "\n" .. table.concat(T_table,",");
        MSG.PRINTLN("band-%d B%d",band,colorgray[n]);
    end
    MSG.PRINTLN("B_TEST END");

    ADDP.WriteFile(FilePath,str)
    GAMMA.sendCSV2PC(FileName,"gamma")
    os.remove(FilePath)
	SYS.CloseRGB(gChannel)
		
end

function  F_ELVSS_MARGIN_ON_all(START,END)

			F_ELVSS_MARGIN_ON(START,END)
			TIME.Delay(2000);

			F_ELVSS_MARGIN_ONR(START,END)
			TIME.Delay(2000);
			
			F_ELVSS_MARGIN_ONG(START,END)
			TIME.Delay(2000);
			
			F_ELVSS_MARGIN_ONB(START,END)
			TIME.Delay(2000);


end



function  F_PowerOnOFF()

		for n = 1,30,1 do
			MSG.PRINTLN("n：%d",n);
			F_STEP_RESET()
			TIME.Delay(2000)
			F_POWER_ON()
			TIME.Delay(2000)
		end


end


function  F_Check_All_IC()

		local ret = 0
		--check TCON Version
		local tocnVersion = F_OTPReadInitCode_Version()
		TIME.Delay(200)
		--check PMIC
		local PMICVersion = F_I2C_Read_Power_IC_ALL()
		TIME.Delay(200)
		--check brigeICVersion
		local brigeICVersion =PS8627V_CheckVersion()
		TIME.Delay(200)
		
		if tocnVersion == 0 and PMICVersion == 0 and brigeICVersion == 0 then
			MSG.PRINTLN("Check all IC code is OK");
		else
		    MSG.PRINTLN("Check all IC code is NG");
			ret = 1
		end
		
		return ret
end

function  F_Check_TCON_Safety()

		local ret = 0
		B12.I2C.F_INIT_I2C()
		
		local readData1 = B12.I2C.F_I2C_READ(2, 0x49FF, 1)
		local readData2 = B12.I2C.F_I2C_READ(2, 0x4A00, 1)
		local readData3 = B12.I2C.F_I2C_READ(2, 0x4D10, 1)
		local readData4 = B12.I2C.F_I2C_READ(2, 0x4D12, 1)
		local readData5 = B12.I2C.F_I2C_READ(2, 0x4D00, 1)
		local readData6 = B12.I2C.F_I2C_READ(2, 0x4D01, 1)
		local readData7 = B12.I2C.F_I2C_READ(2, 0x4D02, 1)
		local readData8 = B12.I2C.F_I2C_READ(2, 0x4D03, 1)
		local readData9 = B12.I2C.F_I2C_READ(2, 0x4D04, 1)
		local readData10 = B12.I2C.F_I2C_READ(2, 0x4D05, 1)
		local readData11 = B12.I2C.F_I2C_READ(2, 0x4D06, 1)
		local readData12 = B12.I2C.F_I2C_READ(2, 0x4D07, 1)
		local readData13 = B12.I2C.F_I2C_READ(2, 0x4D08, 1)
		local readData14 = B12.I2C.F_I2C_READ(2, 0x4D09, 1)
		
		if (readData1[1] == 0x00) and (readData2[1] == 0x00) and (readData3[1] == 0x00) and (readData4[1] == 0x00) and (readData5[1] == 0x00) and (readData6[1] == 0x00) and (readData7[1] == 0x00) and (readData8[1] == 0x00) and (readData9[1] == 0x00) and (readData10[1] == 0x00) and (readData11[1] == 0x00) and (readData12[1] == 0x00) and (readData13[1] == 0x00) and (readData14[1] == 0x00)  then
			MSG.PRINTLN("Check TCON Safety is OK");
		else
		    MSG.ERROR("Check TCON Safety is NG");
			ret = 1
		end
		
		return ret
end

function F_SWITCH_GAMMA(bandIndex)

	gChannel = 1
	
	gPDID = 1
	
	B12.I2C.F_INIT_I2C()
    
    --B12.I2C.F_I2C_WRITE({0x14,0x75,0x0F})
    
    MSG.setLogLevel(2)
    GAMMA.INIT()
    MSG.setLogLevel(1)
    
    --B12.GAMMA.F_X_POINT_REGMAP()
			
    --B12.GAMMA.F_SET_DBV_BAND_TABLE()
    	
	--SYS.SwitchRGB(gChannel,255,255,255);

	--SYS.SwitchPtn(gChannel, "1.a1");

	TIME.Delay(100);
		
	F_ENTER_MODE(bandIndex)
	
	TIME.Delay(100);
	
--	SYS.SwitchPtn(gChannel, "W255.a1");
--	TIME.Delay(1000);

--	local T_table={nil}
--	tLvXYValue = OPTICAL.GetLv(1);
--	MSG.Println("band = %d,Lv = %f,x = %f,y = %f",bandIndex,tLvXYValue["Lv"],tLvXYValue["x"],tLvXYValue["y"])
	
--	TIME.Delay(100);
--	
--	SYS.SwitchPtn(gChannel, "R255.a1");
--	TIME.Delay(1000);

--	local T_table={nil}
--	tLvXYValue = OPTICAL.GetLv(1);
--	MSG.Println("Rband = %d,Lv = %f,x = %f,y = %f",bandIndex,tLvXYValue["Lv"],tLvXYValue["x"],tLvXYValue["y"])

--	TIME.Delay(100);
--	
--	SYS.SwitchPtn(gChannel, "G255.a1");
--	TIME.Delay(1000);

--	local T_table={nil}
--	tLvXYValue = OPTICAL.GetLv(1);
--	MSG.Println("Gband = %d,Lv = %f,x = %f,y = %f",bandIndex,tLvXYValue["Lv"],tLvXYValue["x"],tLvXYValue["y"])
--	
--	TIME.Delay(100);
--	
--	SYS.SwitchPtn(gChannel, "B255.a1");
--	TIME.Delay(1000);

--	local T_table={nil}
--	tLvXYValue = OPTICAL.GetLv(1);
--	MSG.Println("Bband = %d,Lv = %f,x = %f,y = %f",bandIndex,tLvXYValue["Lv"],tLvXYValue["x"],tLvXYValue["y"])
end





