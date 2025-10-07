--/******************** JC ***********************************************
--* File Name          : IC_GAMMA_START.lua
--* Author             : yinsjun
--* Version            : V1.0.0
--* Date               : 2020-04-03
--* Description        : GAMMA Tuning flow
--*********************************************************************/
require 'GammaSpec'
require 'gammaif'
require 'IC_B12_FUNC_DECLARE'

gTuningRecordContentHead = 0 -- GammaTuning调节记录标题
gTuningRecordContent = '' -- GammaTuning调节记录

function F_SWITCH_FREQ(Fre)
    local ret = 0;    
    MSG.Println("pg%d--switch %dHz",gPDID,Fre)
    if Fre == 60 then     
        ret = B12.I2C.F_I2C_WRITE({0x14,0x75,0x0F})
    elseif Fre == 90 then
        ret = B12.I2C.F_I2C_WRITE({0x14,0x75,0x1F})
    else
        MSG.Error("Please check fre = %d",Fre)
        return 1
    end
    return ret;
end

function F_ENTER_MODE(nbandindex)
    local ret = 0;
--    MSG.Println("pg%d--Enter gGam%d",gPDID,nbandindex)
    
    local DBVData = gGammaTarget[nbandindex][7]
    ret = B12.I2C.F_I2C_WRITE({0x1C,0x04,(DBVData>>8)&0x0f,DBVData&0xff}) --GPIO模拟IIC，底层不判断ACK，ret为写入的数据长度
--    local readData = B12.I2C.F_I2C_READ(2,0x1c04,2)
--    if ((readData[1] << 8 ) | (readData[2])) ~= DBVData then
--        MSG.Error("Read DBV = " .. ADDP.Array2Hexstr(readData) )
--        return 1
--    end
    TIME.Delay(300)
    return 0;
end

--******************************************************************************
--* Function Name  : F_EXIT_MODE
--* Description    : 设置退出模组IC的DBV状态
--* Input          : nbandindex(number) (调节band的索引号 1~30)
--* Return         : nil
--*******************************************************************************
function F_EXIT_MODE(nbandindex)
    F_ENTER_MODE(gGam2)
end


--******************************************************************************
--* Function Name  : F_WRITE_GAMMA_REG
--* Description    : 写入调节绑点的寄存器值
--* Input          : GrayColorIndex(number) (调节绑点的索引号)
--* Return         : ret(0 : OK, 1 : NG)
--*******************************************************************************
function F_WRITE_GAMMA_REG(GrayColorIndex)
    local ret = 0
    local bandindex = ((GrayColorIndex-1)//gMAX_BLIND_NUM) + 1
    local BandPos = GrayColorIndex - (bandindex-1)*gMAX_BLIND_NUM
    local R_Addr; 
    local G_Addr; 
    local B_Addr; 
    if G_ADJUST_MODE == 1 then
        R_Addr = gGammaTarget[bandindex][8] + 70 - 2*BandPos
        G_Addr = gGammaTarget[bandindex][8] + 140 - 2*BandPos
        B_Addr = gGammaTarget[bandindex][8] + 210 - 2*BandPos
    else
        R_Addr = gGammaTarget[bandindex][8]
        G_Addr = gGammaTarget[bandindex][8] + 0x46
        B_Addr = gGammaTarget[bandindex][8] + 0x8C
    end 
    --[[local ReadLVXY  = {nil}
    ReadLVXY = OPTICAL.GetLv(gDevId)
    MSG.PRINTLN("Lv = %.3f, x = %.4f, y = %.4f \n",ReadLVXY.Lv,ReadLVXY.x,ReadLVXY.y)
    --]]
    --MSG.PRINTLN("-----------------------")
    --MSG.setLogLevel(2)   
    B12.I2C.F_I2C_WRITE({0x00,0x01,0x08})
    --[[local ReadLVXY  = {nil}
    ReadLVXY = OPTICAL.GetLv(gDevId)
    MSG.PRINTLN("Lv = %.3f, x = %.4f, y = %.4f \n",ReadLVXY.Lv,ReadLVXY.x,ReadLVXY.y)
    --]]
    B12.I2C.F_I2C_WRITE({0x00,0x05,0x18})
    --[[local ReadLVXY  = {nil}
    ReadLVXY = OPTICAL.GetLv(gDevId)
    MSG.PRINTLN("Lv = %.3f, x = %.4f, y = %.4f \n",ReadLVXY.Lv,ReadLVXY.x,ReadLVXY.y)
    --]]
    B12.I2C.F_I2C_WRITE({0x14,0x75,((bandindex < 21) and {0x04} or {0x14})[1]})
    --[[
    local ReadLVXY  = {nil}
    ReadLVXY = OPTICAL.GetLv(gDevId)
    MSG.PRINTLN("Lv = %.3f, x = %.4f, y = %.4f \n",ReadLVXY.Lv,ReadLVXY.x,ReadLVXY.y)
    --]]
    ret = B12.I2C.F_I2C_WRITE({(R_Addr>>8)&0xff,R_Addr&0xff,(gGammaRed[GrayColorIndex] >> 8 ) & 0xff,gGammaRed[GrayColorIndex]  & 0xff})
    B12.I2C.F_I2C_WRITE({(G_Addr>>8)&0xff,G_Addr&0xff,(gGammaGreen[GrayColorIndex] >> 8 ) & 0xff,gGammaGreen[GrayColorIndex]  & 0xff})
    B12.I2C.F_I2C_WRITE({(B_Addr>>8)&0xff,B_Addr&0xff,(gGammaBlue[GrayColorIndex] >> 8 ) & 0xff,gGammaBlue[GrayColorIndex]  & 0xff})
    --MSG.Println("pg%d-- %04X =  %04X,  %04X =   %04X,  %04X =   %04X",gPDID,R_Addr,gGammaRed[GrayColorIndex], G_Addr,gGammaGreen[GrayColorIndex],G_Addr, gGammaBlue[GrayColorIndex])
    --]]
    --[[
    B12.I2C.F_I2C_WRITE({(R_Addr>>8)&0xff,R_Addr&0xff,(gGammaRed[GrayColorIndex] >> 8 ) & 0xff})
    B12.I2C.F_I2C_WRITE({(R_Addr>>8)&0xff,(R_Addr + 1)&0xff,gGammaRed[GrayColorIndex]  & 0xff})
    B12.I2C.F_I2C_WRITE({(G_Addr>>8)&0xff,G_Addr&0xff,(gGammaGreen[GrayColorIndex] >> 8 ) & 0xff})
    B12.I2C.F_I2C_WRITE({(G_Addr>>8)&0xff,(G_Addr + 1)&0xff,gGammaGreen[GrayColorIndex]  & 0xff})
    B12.I2C.F_I2C_WRITE({(B_Addr>>8)&0xff,B_Addr&0xff,(gGammaBlue[GrayColorIndex] >> 8 ) & 0xff})
    B12.I2C.F_I2C_WRITE({(B_Addr>>8)&0xff,(B_Addr + 1)&0xff,gGammaBlue[GrayColorIndex]  & 0xff})
    --]]
    
    --[[local ReadLVXY  = {nil}
    ReadLVXY = OPTICAL.GetLv(gDevId)
    MSG.PRINTLN("Lv = %.3f, x = %.4f, y = %.4f \n",ReadLVXY.Lv,ReadLVXY.x,ReadLVXY.y)
    --]]
    
    B12.I2C.F_I2C_WRITE({0x00,0x01,0x05})
    --[[local ReadLVXY  = {nil}
    ReadLVXY = OPTICAL.GetLv(gDevId)
    MSG.PRINTLN("Lv = %.3f, x = %.4f, y = %.4f \n",ReadLVXY.Lv,ReadLVXY.x,ReadLVXY.y)
    --]]
    
    B12.I2C.F_I2C_WRITE({0x00,0x05,0x05})
    --[[local ReadLVXY  = {nil}
    ReadLVXY = OPTICAL.GetLv(gDevId)
    MSG.PRINTLN("Lv = %.3f, x = %.4f, y = %.4f \n",ReadLVXY.Lv,ReadLVXY.x,ReadLVXY.y)
    --]]
    
    B12.I2C.F_I2C_WRITE({0x14,0x75,((bandindex < 21) and {0x0f} or {0x1f})[1]})
    TIME.DELAY(gDelayAfterGammaRegWrite)
    --[[
    local ReadLVXY  = {nil}
    ReadLVXY = OPTICAL.GetLv(gDevId)
    MSG.PRINTLN("Lv = %.3f, x = %.4f, y = %.4f \n",ReadLVXY.Lv,ReadLVXY.x,ReadLVXY.y)
    --]]    
    --MSG.PRINTLN("-----------------------")
    --MSG.setLogLevel(1)
    
    return ret
end

--******************************************************************************
--* Function Name  : F_OTP_READ
--* Description    : 写入调节绑点的寄存器值
--* Input          : GrayColorIndex(number) (调节绑点的索引号)
--* Return         : nCount(number) NT系列gamma烧录次数
--*******************************************************************************
function F_OTP_READ()
    -- do nothing
end

--******************************************************************************
--* Function Name  : F_OTP_WRITE
--* Description    : 模组OTP
--* Return         : ret(0 : OK, 1 : NG)
--*******************************************************************************
function F_OTP_WRITE()
    --do nothing
    local chn = 1
    local FlashData1 = {nil}
    --切到PMIC,发指令控制TCON的flash_en拉高，才能烧录
--    GPIO.SetGpioOutOnOff(chn,2, 0)
--    
--    GPIO.SetGpioOutOnOff(chn,3, 1)
--    TIME.DELAY(100)
--        
--    if G_IIC_SELECT == 1 then
--        ret = GPIO.I2CWrite(1, 0x23, 1, 0x0D, 1, 1, {0x7F})
--    else
--        ret = I2C.WriteI2C(2, 0x23, 1, 0x0D, 1, 1, {0x7F})
--    end
--    
--    
--    
    GPIO.SetGpioOutOnOff(chn,9, 0)
    TIME.DELAY(1000)
	
	B12.I2C.F_INIT_I2C()
	B12.I2C.F_I2C_WRITE({0x1F,0x11,0x01})
    B12.SPI.F_INIT_SPI()
    --只烧录60Hz
    --[[local FlashData2 = B12.SPI.F_READ_DATA_FROM_FLASH_TWO_TAB(0x1C400,0xC00)
    
    if  #FlashData2 == nil then
        MSG.Error("Read data filed")
        return 1
    end--]]
    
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
    
    --打开写保护
--    
--    local writeData = {0x06}
--    SPI.Write(1, writeData)
--    TIME.Delay(200)
--    local writeData = {0x01,0x02,0x02}
--    SPI.Write(1, writeData)
--    TIME.Delay(200)    
--    
    --60Hz Gamma 0x1B000(gGam20)~1C3FF(gGam1)    
    for bandindex = 20,1,-1 do
        
        --未调节的都给0.
        if gGammaBandTuningEnable[bandindex] == 0 then
            MSG.Println("band %d is all 0",bandindex)
            for i = 1,256 do
                G_GAMMA_DATA_TAB[bandindex][i] = 0
            end
        end
        table.insert(FlashData1,G_GAMMA_DATA_TAB[bandindex])        
    end
    
    for i = 1,28 do
        local data = {}
        for k = 1,256 do
            data[k] = 0
        end
        table.insert(FlashData1,data) 
    end
    
    MSG.Println("ddddddddd = " .. #FlashData1)    
    
    local CRCDATA = Calculate_crc(FlashData1) --计算CRC    
    
	FlashData1[#FlashData1][256] = CRCDATA
	
    --Erase
    local writeData = {0x06}
    SPI.Write(chn, writeData)
    MSG.Println("spi w = " .. ADDP.Array2Hexstr(writeData))
    TIME.Delay(5)

    SPI.Write(chn, {0x20,0x01,0xB0,0x00})
    MSG.Println("spi w = " .. ADDP.Array2Hexstr({0x20,0x01,0xB0,0x00}))
     
	if B12.SPI.F_WAIT_FLASH_STATUS(chn) ~= 0 then
		MSG.Error("check statua time out after Erase = 0x%06x !",0x1B000)
		return 1; 
	end
    
    writeData = {0x06}
    SPI.Write(chn, writeData)
    MSG.Println("spi w = " .. ADDP.Array2Hexstr(writeData))
    TIME.Delay(5)
    
    SPI.Write(chn, {0x20,0x01,0xC0,0x00})
    MSG.Println("spi w = " .. ADDP.Array2Hexstr({0x20,0x01,0xC0,0x00}))
    
    if B12.SPI.F_WAIT_FLASH_STATUS(chn) ~= 0 then
        MSG.Error("check statua time out after Erase = 0x%06x !",0x1C000)
        return 1; 
    end
	
    writeData = {0x06}
    SPI.Write(chn, writeData)
    MSG.Println("spi w = " .. ADDP.Array2Hexstr(writeData))
    TIME.Delay(5)
    
    SPI.Write(chn, {0x20,0x01,0xD0,0x00})
    MSG.Println("spi w = " .. ADDP.Array2Hexstr({0x20,0x01,0xD0,0x00}))
    
    if B12.SPI.F_WAIT_FLASH_STATUS(chn) ~= 0 then
        MSG.Error("check statua time out after Erase = 0x%06x !",0x1D000)
        return 1; 
    end
    --write falsh
    for startAddr = 0x1B000,0x1DFFF,0x100 do
        local writeData = {0x6}
        SPI.Write(chn, writeData)
        MSG.Println("spi w = " .. ADDP.Array2Hexstr(writeData))
        
        table.insert(FlashData1[(startAddr >> 8)-0x1B0 + 1],1,startAddr & 0xFF)
        table.insert(FlashData1[(startAddr >> 8)-0x1B0 + 1],1,(startAddr >> 8)& 0xFF)
        table.insert(FlashData1[(startAddr >> 8)-0x1B0 + 1],1,(startAddr >> 16)& 0xFF)
        table.insert(FlashData1[(startAddr >> 8)-0x1B0 + 1],1,0x02)
        
        SPI.Write(chn, FlashData1[(startAddr >> 8)-0x1B0 + 1])
        MSG.Println("spi w = " .. ADDP.Array2Hexstr(FlashData1[(startAddr >> 8)-0x1B0 + 1]))
        
        if B12.SPI.F_WAIT_FLASH_STATUS(chn) ~= 0 then
            MSG.Error("check statua time out after write startaddr = 0x%06x !",startAddr)
            return 1; 
        end
    end
--[[	
	local writeData = {0x06}
    SPI.Write(chn, writeData)
    MSG.Println("spi w = " .. ADDP.Array2Hexstr(writeData))
    TIME.Delay(5)
    
    SPI.Write(chn, {0x02,0x01,0xDF,0xFF,CRCDATA})
    MSG.Println("Checksum w = " .. ADDP.Array2Hexstr({0x20,0x01,0xDF,0xFF,CRCDATA}))
--]]

    --回读比对
    local FlashDataRead = B12.SPI.F_READ_DATA_FROM_FLASH_TWO_TAB(0x1B000,0x2000)
--    local FlashDataRead = B12.SPI.F_READ_DATA_FROM_FLASH_TWO_TAB(0x1B000,0x1E000)
    for i = 1,0x20 do
        table.remove(FlashData1[i],1)
        table.remove(FlashData1[i],1)
        table.remove(FlashData1[i],1)
        table.remove(FlashData1[i],1)
        if table.concat(FlashDataRead[i]) ~= table.concat(FlashData1[i]) then
           MSG.Error("Compare flash data NG ,startAddr = %06x,read = %s, write = %s",(0x1B0+i-1)<<8,ADDP.Array2Hexstr(FlashDataRead[i]),ADDP.Array2Hexstr(FlashData1[i])) 
           return 1;
        end       
    end
    F_POWER_OFF()
    TIME.DELAY(1000)
    F_POWER_ON()
    TIME.DELAY(1000)
    ret = Check_CRC()        --比对CRC
    if ret ~= 0 then
        return 1
    end
    return 0;
end

--******************************************************************************
--* Function Name  : F_READ_REG_ONE_BAND
--* Description    : 读取band gamma寄存器值
--* Input          : nbandindex(number) (调节band的索引号 1~30)
--* Return         : ret(0 : OK, 1 : NG)
--*******************************************************************************
function F_READ_REG_ONE_BAND(bandindex)
	B12.I2C.F_I2C_WRITE({0x00,0x05,0x18})
	B12.I2C.F_I2C_WRITE({0x14,0x75,0x04})
	local readData = B12.I2C.F_I2C_READ(2,gGammaTarget[bandindex],210)
	B12.I2C.F_I2C_WRITE({0x00,0x05,0x05})
	MSG.PRINTLN("0x%04x = %s",gGammaTarget[bandindex][8],ADDP.Array2Hexstr(readData))
end

--******************************************************************************
--* Function Name  : F_READ_REG_ONE_BAND
--* Description    : 读取band gamma寄存器值
--* Input          : nbandindex(number) (调节band的索引号 1~30)
--* Return         : ret(0 : OK, 1 : NG)
--*******************************************************************************
function F_READ_REG_ONE_BIND(GrayColorIndex)
	local bandindex = ((GrayColorIndex-1)//gMAX_BLIND_NUM) + 1
	local BandPos = GrayColorIndex - (bandindex-1)*gMAX_BLIND_NUM

	local R_Addr; 
	local G_Addr; 
	local B_Addr; 
    if G_ADJUST_MODE == 1 then
        R_Addr = gGammaTarget[bandindex][8] + 70 - 2*BandPos
        G_Addr = gGammaTarget[bandindex][8] + 140 - 2*BandPos
        B_Addr = gGammaTarget[bandindex][8] + 210 - 2*BandPos
    else
        R_Addr = gGammaTarget[bandindex][8]
        G_Addr = gGammaTarget[bandindex][8] + 0x46 
        B_Addr = gGammaTarget[bandindex][8] + 0x8C
    end 
    B12.I2C.F_I2C_WRITE({0x00,0x05,0x18})
    B12.I2C.F_I2C_WRITE({0x14,0x75,0x04})
    local readData1 = B12.I2C.F_I2C_READ(2,R_Addr,2)
    local readData2 = B12.I2C.F_I2C_READ(2,G_Addr,2)
    local readData3 = B12.I2C.F_I2C_READ(2,B_Addr,2)
    B12.I2C.F_I2C_WRITE({0x00,0x05,0x05})
	MSG.PRINTLN("Read 0x%04x = %s,0x%04x = %s,0x%04x = %s",R_Addr,ADDP.Array2Hexstr(readData1),G_Addr,ADDP.Array2Hexstr(readData2),B_Addr,ADDP.Array2Hexstr(readData3))
end

--******************************************************************************
--* Function Name  : F_WRITTE_REG_ONE_BAND
--* Description    : 更新整个gamma band寄存器
--* Input          : nbandindex(number) (调节band的索引号 1~30)
--* Return         : ret(0 : OK, 1 : NG)
--*******************************************************************************
local function F_WRITTE_REG_ONE_BAND(bandindex)
    -- do nothing
end

--******************************************************************************
--* Function Name  : F_UPDATA_REG_ONE_BAND
--* Description    : 更新整个gamma band寄存器
--* Input          : nbandindex(number) (调节band的索引号 1~30)
--* Return         : ret(0 : OK, 1 : NG)
--*******************************************************************************
function F_UPDATA_REG_ONE_BAND(bandindex)
    -- do nothing
end

-- 璁＄���﹀��杞�
local function F_CALCULATE_REG_REVERSE(bandIndex)
    local ret = 0
    local offset = (bandIndex - 1) * gMAX_BLIND_NUM
    local index = 0xFF

    for i = 1, gMAX_BLIND_NUM - 1 do
        index = i
        if gGammaRed[offset + i] < gGammaRed[offset + i + 1] then
            ret = 1
            MSG.Warning('bindIndex %d check RegValue Reverse NG ! Red index : %d', bandIndex, index)
            break
        end
        if gGammaGreen[offset + i] < gGammaGreen[offset + i + 1] then
            MSG.Warning('bindIndex %d check RegValue Reverse NG ! Green index : %d', bandIndex, index)
            ret = 1
            break
        end
        if gGammaBlue[offset + i] < gGammaBlue[offset + i + 1] then
            MSG.Warning('bindIndex %d check RegValue Reverse NG ! Blue index : %d', bandIndex, index)
            ret = 1
            break
        end
    end
    if ret ~= 0 then
        --MSG.Warning("bindIndex %d check NG ! index : %d", bandIndex, index)
    else
        MSG.Println('bindIndex %d check RegValue Reverse OK !', bandIndex)
    end
    return ret
end

local function F_CACULATE_REGValue(nBandindex)
    --[[-- 0 gray
    gGammaRed[nBandindex * gMAX_BLIND_NUM] = 0
    gGammaBlue[nBandindex * gMAX_BLIND_NUM] = 0
    gGammaGreen[nBandindex * gMAX_BLIND_NUM] = 0

    local GammaRed_Write_Bin = {}
    local GammaBlue_Write_Bin = {}
    local GammaGreen_Write_Bin = {}

    -- 10bit --> 12bit
    for i = 1, #GRAY_BUF do
        GammaRed_Write_Bin[GRAY_BUF[i] + 1] = gGammaRed[i + (nBandindex - 1) * gMAX_BLIND_NUM] * 4
        GammaBlue_Write_Bin[GRAY_BUF[i] + 1] = gGammaBlue[i + (nBandindex - 1) * gMAX_BLIND_NUM] * 4
        GammaGreen_Write_Bin[GRAY_BUF[i] + 1] = gGammaGreen[i + (nBandindex - 1) * gMAX_BLIND_NUM] * 4
    end

    -- Computational interpolatio
    local index_low = 1
    local index_high = 0
    for i = 1, 256 do
        if GammaRed_Write_Bin[i] == nil then
            for j = i, 256 do
                if GammaRed_Write_Bin[j] ~= nil then
                    index_high = j
                    break
                end
            end

            local step_red = (GammaRed_Write_Bin[index_high] - GammaRed_Write_Bin[index_low]) / (index_high - index_low)
            local step_Green =
                (GammaGreen_Write_Bin[index_high] - GammaGreen_Write_Bin[index_low]) / (index_high - index_low)
            local step_Blue =
                (GammaBlue_Write_Bin[index_high] - GammaBlue_Write_Bin[index_low]) / (index_high - index_low)

            for j = (index_low + 1), (index_high - 1) do
                --GammaRed_Write_Bin[j] = math.floor(GammaRed_Write_Bin[index_low] + step_red * (j - index_low))
                --GammaGreen_Write_Bin[j] = math.floor(GammaGreen_Write_Bin[index_low] + step_Green * (j - index_low))
                --GammaBlue_Write_Bin[j] = math.floor(GammaBlue_Write_Bin[index_low] +step_Blue * (j - index_low))

                GammaRed_Write_Bin[j] = math.ceil(GammaRed_Write_Bin[index_low] + step_red * (j - index_low) + 0.5)
                GammaGreen_Write_Bin[j] =
                    math.ceil(GammaGreen_Write_Bin[index_low] + step_Green * (j - index_low) + 0.5)
                GammaBlue_Write_Bin[j] = math.ceil(GammaBlue_Write_Bin[index_low] + step_Blue * (j - index_low) + 0.5)
            end
        else
            index_low = i
        end
    end

    -- Convert value to storage mode
    for i = 0, 255 do
        for j = 0, 3 do
            if i < 255 then
                GammaRed_Write_Bin_CSV[i * 4 + j + (nBandindex - 1) * 1024 + 1] =
                    math.floor(
                    GammaRed_Write_Bin[i + 1] + ((GammaRed_Write_Bin[i + 2] - GammaRed_Write_Bin[i + 1]) / 4) * j
                )
                GammaGreen_Write_Bin_CSV[i * 4 + j + (nBandindex - 1) * 1024 + 1] =
                    math.floor(
                    GammaGreen_Write_Bin[i + 1] + ((GammaGreen_Write_Bin[i + 2] - GammaRed_Write_Bin[i + 1]) / 4) * j
                )
                GammaBlue_Write_Bin_CSV[i * 4 + j + (nBandindex - 1) * 1024 + 1] =
                    math.floor(
                    GammaBlue_Write_Bin[i + 1] + ((GammaBlue_Write_Bin[i + 2] - GammaBlue_Write_Bin[i + 1]) / 4) * j
                )
            else
                if math.floor(GammaBlue_Write_Bin[i + 1] + (GammaBlue_Write_Bin[i + 1] - GammaBlue_Write_Bin[i])) > 4095 then
                    GammaRed_Write_Bin_CSV[i * 4 + j + (nBandindex - 1) * 1024 + 1] =
                        math.floor(GammaRed_Write_Bin[i + 1] + ((4095 - GammaRed_Write_Bin[i + 1]) / 4) * j)
                    GammaGreen_Write_Bin_CSV[i * 4 + j + (nBandindex - 1) * 1024 + 1] =
                        math.floor(GammaGreen_Write_Bin[i + 1] + ((4095 - GammaRed_Write_Bin[i + 1]) / 4) * j)
                    GammaBlue_Write_Bin_CSV[i * 4 + j + (nBandindex - 1) * 1024 + 1] =
                        math.floor(GammaBlue_Write_Bin[i + 1] + ((4095 - GammaBlue_Write_Bin[i + 1]) / 4) * j)
                else
                    GammaRed_Write_Bin_CSV[i * 4 + j + (nBandindex - 1) * 1024 + 1] =
                        math.floor(
                        GammaRed_Write_Bin[i + 1] + ((GammaRed_Write_Bin[i + 1] - GammaRed_Write_Bin[i]) / 4) * j
                    )
                    GammaGreen_Write_Bin_CSV[i * 4 + j + (nBandindex - 1) * 1024 + 1] =
                        math.floor(
                        GammaGreen_Write_Bin[i + 1] + ((GammaGreen_Write_Bin[i + 1] - GammaRed_Write_Bin[i]) / 4) * j
                    )
                    GammaBlue_Write_Bin_CSV[i * 4 + j + (nBandindex - 1) * 1024 + 1] =
                        math.floor(
                        GammaBlue_Write_Bin[i + 1] + ((GammaBlue_Write_Bin[i + 1] - GammaBlue_Write_Bin[i]) / 4) * j
                    )
                end
            end
        end

        Gammanomal_Write_Bin_reg_Red[i * 4 + (nBandindex - 1) * 1024 + 1] =
            ((GammaRed_Write_Bin_CSV[i * 4 + (nBandindex - 1) * 1024 + 1]) & 0xFF)
        Gammanomal_Write_Bin_reg_Red[i * 4 + 1 + (nBandindex - 1) * 1024 + 1] =
            ((GammaRed_Write_Bin_CSV[i * 4 + (nBandindex - 1) * 1024 + 1] >> 8) & 0x0F)
        Gammanomal_Write_Bin_reg_Red[i * 4 + 2 + (nBandindex - 1) * 1024 + 1] = 0x00
        Gammanomal_Write_Bin_reg_Red[i * 4 + 3 + (nBandindex - 1) * 1024 + 1] = 0x00

        Gammanomal_Write_Bin_reg_Green[i * 4 + (nBandindex - 1) * 1024 + 1] =
            ((GammaGreen_Write_Bin_CSV[i * 4 + (nBandindex - 1) * 1024 + 1]) & 0xFF)
        Gammanomal_Write_Bin_reg_Green[i * 4 + 1 + (nBandindex - 1) * 1024 + 1] =
            ((GammaGreen_Write_Bin_CSV[i * 4 + (nBandindex - 1) * 1024 + 1] >> 8) & 0x0F)
        Gammanomal_Write_Bin_reg_Green[i * 4 + 2 + (nBandindex - 1) * 1024 + 1] = 0x00
        Gammanomal_Write_Bin_reg_Green[i * 4 + 3 + (nBandindex - 1) * 1024 + 1] = 0x00

        Gammanomal_Write_Bin_reg_Blue[i * 4 + (nBandindex - 1) * 1024 + 1] =
            ((GammaBlue_Write_Bin_CSV[i * 4 + (nBandindex - 1) * 1024 + 1]) & 0xFF)
        Gammanomal_Write_Bin_reg_Blue[i * 4 + 1 + (nBandindex - 1) * 1024 + 1] =
            ((GammaBlue_Write_Bin_CSV[i * 4 + (nBandindex - 1) * 1024 + 1] >> 8) & 0x0F)
        Gammanomal_Write_Bin_reg_Blue[i * 4 + 2 + (nBandindex - 1) * 1024 + 1] = 0x00
        Gammanomal_Write_Bin_reg_Blue[i * 4 + 3 + (nBandindex - 1) * 1024 + 1] = 0x00
    end--]]
end

function F_CACULATE_TUNING_DISABLE_REG(nBandindex)
    local bandstart = 0
    local bandend = nBandindex * gMAX_BLIND_NUM
    local LowVPos = 0
    local HigVPos = 0
    if nBandindex == 1 then
        bandstart = 1
    else
        bandstart =  (nBandindex - 1) * gMAX_BLIND_NUM + 1
    end
    for i = bandstart, bandend - 1 do
        if gGammaTuningEnable[i] == 0 then
            for j = 1, gMAX_BLIND_NUM do
                if 1 == gGammaTuningEnable[i + j] then
                    LowVPos = i + j
                    break
                end
            end
            for j = 1, gMAX_BLIND_NUM do
                if 1 == gGammaTuningEnable[i - j] then
                    HigVPos = i - j
                    break
                end
            end
            gGammaRed[i] =
                math.ceil(
                gGammaRed[LowVPos] +
                    (gGammaRed[HigVPos] - gGammaRed[LowVPos]) * (gGammaGrayColor[i] - gGammaGrayColor[LowVPos]) /
                        (gGammaGrayColor[HigVPos] - gGammaGrayColor[LowVPos]) + 0.5
            )
            gGammaGreen[i] =
                math.ceil(
                gGammaGreen[LowVPos] +
                    (gGammaGreen[HigVPos] - gGammaGreen[LowVPos]) * (gGammaGrayColor[i] - gGammaGrayColor[LowVPos]) /
                        (gGammaGrayColor[HigVPos] - gGammaGrayColor[LowVPos]) + 0.5
            )
            gGammaBlue[i] =
                math.ceil(
                gGammaBlue[LowVPos] +
                    (gGammaBlue[HigVPos] - gGammaBlue[LowVPos]) * (gGammaGrayColor[i] - gGammaGrayColor[LowVPos]) /
                        (gGammaGrayColor[HigVPos] - gGammaGrayColor[LowVPos]) + 0.5
            )
        end
    end
    gGammaRed[bandend -1] =math.ceil( gGammaRed[bandend -2]*0.9)
    gGammaGreen[bandend -1] =math.ceil( gGammaGreen[bandend -2]*0.9)
    gGammaBlue[bandend -1] =math.ceil( gGammaBlue[bandend -2]*0.9)
	-----GRAY 3-------
--    
--    gGammaRed[bandend -2] =math.ceil( gGammaRed[bandend -3]*0.9)
--    gGammaGreen[bandend -2] =math.ceil( gGammaGreen[bandend -3]*0.9)
--    gGammaBlue[bandend -2] =math.ceil( gGammaBlue[bandend -3]*0.9)

--    gGammaRed[bandend -1] =math.ceil( gGammaRed[bandend -2]*0.9)
--    gGammaGreen[bandend -1] =math.ceil( gGammaGreen[bandend -2]*0.9)
--    gGammaBlue[bandend -1] =math.ceil( gGammaBlue[bandend -2]*0.9)
    
--    gGammaRed[bandend -3] =math.ceil( gGammaRed[bandend -4]*0.955)
--    gGammaGreen[bandend -3] =math.ceil( gGammaGreen[bandend -4]*0.955)
--    gGammaBlue[bandend -3] =math.ceil( gGammaBlue[bandend -4]*0.945)
end

--******************************************************************************
--* Function Name  : F_GAMMA_TUNING_ONE_BAND
--* Description    : TUNING ONE BAND
--* Input          : nbandindex(number) (调节band的索引号 1~30)
--* Return         : nil
--*******************************************************************************
function F_GAMMA_TUNING_ONE_BAND(bandindex)
    local chn = 1
    local gray = 0
    local tOutput = {}
    local tResult = {}
    local bandstart = (bandindex - 1) * gMAX_BLIND_NUM + 1
    local bandend = bandindex * gMAX_BLIND_NUM
    local adjRt = 0
    local adjCount = 0
    local tLastGrayInitValue = {0, 0, 0, 0} -- R,G,B,POS
    MSG.Println('>>>>>>>bandstart : %d, bandend : %d', bandstart, bandend)
    --调节结果初始化
    gRecordData.BindResult[bandindex] = 0
    gAdjustedBandCount = gAdjustedBandCount + 1
    -- 0 灰阶不调
    for i = bandstart, bandend - 1 do
        gray = gGammaGrayColor[i]
        if G_ADJUST_MODE == 1 then
            MSG.Println("ShowGray(%d,%d,%d)",gray,gray,gray)
            SYS.SwitchRGB(1,gray,gray,gray)
            TIME.DELAY(gDelayAfterGammaPtnShow)
        end
        if gray ~= 0 and gGammaTuningEnable[i] == 1 then
            if gray == 255 then
                tLastGrayInitValue[1] = gGammaRed[bandstart]
                tLastGrayInitValue[2] = gGammaGreen[bandstart]
                tLastGrayInitValue[3] = gGammaBlue[bandstart]
                tLastGrayInitValue[4] = bandstart -- pos
            else
                local tmpRGBREGValue = F_UPDATA_RGBREG_BY_OFFSET(i, tLastGrayInitValue)
                tLastGrayInitValue[1] = gGammaRed[i]
                tLastGrayInitValue[2] = gGammaGreen[i]
                tLastGrayInitValue[3] = gGammaBlue[i]
                tLastGrayInitValue[4] = i -- pos
                gGammaRed[i] = tmpRGBREGValue[1]
                gGammaGreen[i] = tmpRGBREGValue[2]
                gGammaBlue[i] = tmpRGBREGValue[3]
            end
            
              --tuning time change   230906    
              
        if (gGammaTarget_L[i] <= 3)  then      
            gDelayAfterGammaRegWrite = 120
        elseif (gGammaTarget_L[i] > 3)  then
            gDelayAfterGammaRegWrite = 50
        end
			B12.OPTICAL.F_SET_SYNC_MODE_LV(gDevId, gGammaTarget_L[i],bandindex)
            adjRt = GAMMA.TUNING(i)
            if adjRt ~= 0 then
                gRecordData['StopTuning'] = 1
                gRecordData.BindResult[bandindex] = 1 --band调节结果
                gRecordData.TuningResult = 1 --所有调节结果
                break
            end
            if SYS.GetResetKeyIsPressed() == 1 then
                MSG.Warning('Reset Key Is Pressed, stop to tunning Gamma.')
                gRecordData['StopTuning'] = 1
                F_Record_Tuning_Result(i)
                break
            end
        end
    end
end

function F_UPDATA_RGBREG_BY_OFFSET(nPos,tLastGrayInitValue)
    local tRGBValue = {}
    local lastPos = tLastGrayInitValue[4];
    tRGBValue[1] = gGammaRed[nPos] + gGammaRed[lastPos] - tLastGrayInitValue[1];
    tRGBValue[2] = gGammaGreen[nPos] + gGammaGreen[lastPos] - tLastGrayInitValue[2];
    tRGBValue[3] = gGammaBlue[nPos] + gGammaBlue[lastPos] - tLastGrayInitValue[3];

    if tRGBValue[1] < 0 then
        tRGBValue[1] = 0;
    elseif tRGBValue[1] > gGammaRed[lastPos] then
        tRGBValue[1] =  gGammaRed[lastPos];
    end

    if tRGBValue[2] < 0 then
        tRGBValue[2] = 0;
    elseif tRGBValue[2] > gGammaGreen[lastPos] then
        tRGBValue[2] =  gGammaGreen[lastPos];
    end

    if tRGBValue[3] < 0 then
        tRGBValue[3] = 0;
    elseif tRGBValue[3] > gGammaBlue[lastPos] then
        tRGBValue[3] = gGammaBlue[lastPos];
    end


    return tRGBValue;

end
--******************************************************************************
--* Function Name  : F_DO_GAMMA_ONE_BAND
--* Description    : DO GAMMA ONE BAND
--* Input          : nbandindex(number) (调节band的索引号 1~30)
--* Return         : nil
--*******************************************************************************
function F_DO_GAMMA_ONE_BAND(bandindex)
    if gGammaBandTuningEnable[bandindex] == 1 then
        --MSG.setLogLevel(1)
        if F_ENTER_MODE(bandindex) ~=0 then
            MSG.Error("F_ENTER_MODE NG")
            gRecordData["StopTuning"] = 1
        end
        --MSG.setLogLevel(2)
        if gRecordData["StopTuning"] == 0 then
            
            F_GAMMA_TUNING_ONE_BAND(bandindex)
        end
        if gRecordData["StopTuning"] == 0 then
            F_CACULATE_TUNING_DISABLE_REG(bandindex);
            
            B12.INFO.GAMMA_DATA_UPDATA_TABLE(bandindex)
        end
        if g_COLLECT_DATA_ENABLE == 1 and gRecordData["TuningResult"] == 0 and gRecordData["StopTuning"] == 0 then
            F_COLLECT_ONEBAND_new(bandindex);
        end
        --F_EXIT_MODE(bandindex);
    end
end

--******************************************************************************
--* Function Name  : F_DO_GAMMA
--* Description    : DO GAMMA ONE BAND
--* Input          : nbandindex(number) (调节band的索引号 1~30)
--* Return         : nil
--*******************************************************************************
function F_DO_GAMMA()
    MSG.Println('pg%d--***********F_DO_GAMMA',gPDID)
    --MSG.setLogLevel(1)
    --B12.GAMMA.F_SET_GAMMA_VOLTAGE()
    --DGA ON 0x1475 0x0f
    --B12.I2C.F_I2C_WRITE({0x14,0x75,0x0F})
    --B12.GAMMA.F_X_POINT_REGMAP()
    --B12.GAMMA.F_SET_DBV_BAND_TABLE()
    --B12.I2C.F_I2C_WRITE({0x1D,0x9F,0x02})
    local preband = 0;
    for i = gGam1,gGam20 do
        if gGammaBandTuningEnable[i] == 1 and  gRecordData["StopTuning"] == 0 then
            if i ~= gGam1 and preband ~= 0 then
                F_UPDATA_BandByPWMAndLikelyBand(i, preband, 0);
            end

            F_DO_GAMMA_ONE_BAND(i);

            preband = i;
        end
    end
    if gRecordData["StopTuning"] ~= 0 or gRecordData["TuningResult"] ~= 0 then
        MSG.Error("pg%d--StopTuning or TuningResult is not 0",gPDID)
        return 1;
    end
--[[------------------gamma Adj----------------90Hz    
    MSG.setLogLevel(1)

    F_SWITCH_FREQ(90)

    for i = gGam21,gGam40 do
        if gGammaBandTuningEnable[i] == 1 and  gRecordData["StopTuning"] == 0 then
            F_UPDATA_BandByPWMAndLikelyBand(i, i-20, 0);  -- 90hz, 参考60hz匹配
            F_DO_GAMMA_ONE_BAND(i);           
        end
    end--]]
    if gRecordData["StopTuning"] ~= 0 or gRecordData["TuningResult"] ~= 0 then
        MSG.Error("pg%d--StopTuning or TuningResult is not 0",gPDID)
        return 1;
    end
    return 0
end


function F_START_GAMMA()
    local chn = 1
    local gamma_start_time = string.format("%.3f",socket.gettime());
    local tuning_start_time;
    local tuning_end_time;
    local Otp_Times;
    local rust_ret = 1;
    gPDID = math.modf(SYS.GetPgId())
    gDevId = gPDID
    B12.I2C.F_INIT_I2C()
    --Data remapping OFF,Demura OFF
    B12.I2C.F_I2C_WRITE({0x15,0xEC,0xF5})
    for ii = 1,1 do
        --MSG.setLogLevel(2)
        --gLogLevel = 2 -- 2 : open (ERROR,WARNING,INFO) Log
        rust_ret = GAMMA.INIT()
        --[[if rust_ret ~= 0 or gRecordData["StopTuning"] ~= 0 or gRecordData["TuningResult"] ~= 0  then
            rust_ret = 1;
            gRecordData["StopTuning"] = 1
            MSG.Error("GAMMA.INIT NG")
            break
        end--]]
        B12.INFO.F_INFO_INIT()
        --gLogLevel = 1 -- 1 : open all Log (ERROR,WARNING,INFO,DEBUG)
        --MSG.setLogLevel(1)
        rust_ret = B12.OPTICAL.F_OPTICAL_INIT(gDevId)
        if rust_ret ~= 0 or gRecordData["StopTuning"] ~= 0 or gRecordData["TuningResult"] ~= 0  then
            rust_ret = 1;
            gRecordData["StopTuning"] = 1
            MSG.Error("F_OPTICAL_INIT NG")
            break
        end

		MSG.Println("222222222222")
        MSG.Println('pg%d--F_DO_GAMMA******',gPDID)
        if G_ADJUST_MODE == 0 then
            MSG.Println("ShowGray(0,0,0)")
            SYS.SwitchRGB(gChannel, 0, 0, 0)
            --SYS.SwitchPtn(chn,"W0.a1")
            TIME.Delay(gDelayAfterGammaPtnShow)
        end
        GAMMA.setMaxIteration(1200)
        --gLogLevel = 2 -- 2 : open (ERROR,WARNING,INFO) Log
        --MSG.setLogLevel(2)

		MSG.Println("333333333333333")
        --B12.GAMMA.F_SET_GAMMA_VOLTAGE()
        rust_ret = F_DO_GAMMA()
        if rust_ret ~= 0 or gRecordData["StopTuning"] ~= 0 or gRecordData["TuningResult"] ~= 0  then
            rust_ret = 1;
            gRecordData["StopTuning"] = 1
        end
        for i = 1,19 do
           B12.INFO.GAMMA_DATA_UPDATA_TABLE(i) 
        end
        --gLogLevel = 1 -- 1 : open all Log (ERROR,WARNING,INFO,DEBUG)
        --MSG.setLogLevel(1)
        F_ENTER_MODE(gGam2);
    end
    tuning_end_time=string.format("%.3f",socket.gettime());
    gTuning_Time = tuning_end_time - gamma_start_time
    MSG.Println("pg%d-->>>>>gamma tuning time :%f", gPDID,gTuning_Time)    
    if gOTPWriteEnable == 1 and gRecordData['TuningResult'] == 0 and gRecordData['StopTuning'] == 0 then
        tuning_start_time=string.format("%.3f",socket.gettime());
        --require('IC_SpiFlashCom')
        --F_EraseDBICode()
        --F_OTPWriteDBICode()
        --rust_ret = F_OTPWriteGamma()
        --WRITE_GAMMAORDEMURACOUNT(gChannel, 1)
        rust_ret = F_OTP_WRITE()
		--PWR.SetPwrOnOff(1, POWER_TYPE_TPVDD, OFF);
--        F_POWER_OFF()
        TIME.DELAY(100)
        tuning_end_time=string.format("%.3f",socket.gettime());
        Otp_Times = tuning_end_time - tuning_start_time
        MSG.Println("pg%d-->>>>>gamma tuning time :%f", gPDID,Otp_Times) 
    elseif gRecordData['TuningResult'] == 0 and gRecordData['StopTuning'] == 0 then
        MSG.Error("pg%d--GAMMA TUNING OK, BUT OTP IS NOT ENABLE",gPDID);
        rust_ret = 0;
    else
        rust_ret = 1;
    end
	GPIO.SetGpioOutOnOff(chn, 10, 0)
    
    local tuningEnd = socket.gettime()
    gTuning_Time = tuningEnd - gamma_start_time
    WriteTuning2Csv()  
    TIME.DELAY(4000)
--    F_POWER_OFF()
--    TIME.DELAY(200)    
--    F_POWER_ON()
--     TIME.DELAY(200)       
    if rust_ret ~= 0 or gRecordData["StopTuning"] ~= 0 or gRecordData["TuningResult"] ~= 0  then
        MSG.Error("pg%d--GAMMA NG", gPDID);   
        SYS.CloseRGB()
        SYS.SwitchPtn(gChannel, "GMNG.a1");
        rust_ret = 1;
    else
        MSG.Println("pg%d--GAMMA OK",gPDID);
        SYS.CloseRGB()
        SYS.SwitchPtn(gChannel, "GMOK.a1");
    end
     if rust_ret == 0  then
        F_UPDATA_REFERENCE_VALUE();     
        F_SAVE_INIT_REG();
        GAMMA.sendCSV2PC(string.format("CH%d_InitReg.csv", gPDID),"gamma/",nil,1) --1上传后保留，0 or nil上传后删除
    end
    local total_time =  (string.format("%.3f",socket.gettime() - gamma_start_time))
    MSG.Println("pg%d--total time:%f",gPDID,total_time)
    return rust_ret
end

function Calculate_crc(gammadata)
    local SumData = 0
    local writeData = {}
    local chn = 1
    local gammabuf = {}
    B12.SPI.F_INIT_SPI()
    --回读比对
--    local FlashDataRead = B12.SPI.F_READ_DATA_FROM_FLASH_TWO_TAB(0x1B000,0x2FFF)
    for i=1,#gammadata do
        for j=1,#gammadata[i] do
            gammabuf[(i-1)*256+j] = gammadata[i][j]
        end
    end
    MSG.Println("gammadata len = %d",#gammadata)
    MSG.Println("gammabuf len = %d",#gammabuf)
    for i=1,#gammabuf do
        SumData = SumData + gammabuf[i]
    end
    local CRCDATA = SumData & 0xff
    MSG.Println("SumData = 0x%X, Crc = 0x%02X",SumData,CRCDATA)
    return CRCDATA
end

--[[function Check_CRC()
    local readData = {}
    B12.I2C.F_INIT_I2C()    
    readData = B12.I2C.F_I2C_READ(2,0x4D10,1)
    if readData[1] == 0x10 then
        MSG.Error('0x4D10 = 0x%02X',readData[1])
        MSG.Error('Check CRC NG')
        return 1
    end
    MSG.Println('0x4D10 = 0x%02X',readData[1])
    MSG.Println('Check CRC OK')
    return 0
end]]--

function Check_CRC()
    local readData = {}
	local readData1
    B12.I2C.F_INIT_I2C()    
    readData = B12.I2C.F_I2C_READ(2,0x4D10,1)
	readData1 = readData[1] & 0x10
	if readData1 == 0x10 then
        MSG.Println('0x4D10 = 0x%02X',readData1)
        MSG.Println('Check CRC NG')
        return 1
    end
    MSG.Println('0x4D10 = 0x%02X',readData1)
    MSG.Println('Check CRC OK')
    return 0
end

function Gamma_test()
	local  bandindex = 1
	gPDID = 1
	local GrayColorIndex = 1
    B12.I2C.F_INIT_I2C()
    --MSG.setLogLevel(2)
    rust_ret = GAMMA.INIT()
    --MSG.setLogLevel(1)

    --DGA ON 0x1475 0x0f
    --B12.I2C.F_I2C_WRITE({0x14,0x75,0x0F})
    --B12.GAMMA.F_X_POINT_REGMAP()
    --B12.GAMMA.F_SET_DBV_BAND_TABLE()
    F_ENTER_MODE(bandindex)
    MSG.Println("ShowGray(255,255,255)")
    SYS.SwitchRGB(1,255,255,255)
    
    B12.I2C.F_I2C_WRITE({0x00,0x01,0x08})
    B12.I2C.F_I2C_WRITE({0x00,0x05,0x18})
    B12.I2C.F_I2C_WRITE({0x14,0x75,0x04})
    TIME.DELAY(100)
    
    local R_Addr; 
    local G_Addr; 
    local B_Addr; 
    local BandPos = 1
    if G_ADJUST_MODE == 1 then
        R_Addr = gGammaTarget[bandindex][8] + 70 - 2*BandPos
        G_Addr = gGammaTarget[bandindex][8] + 140 - 2*BandPos
        B_Addr = gGammaTarget[bandindex][8] + 210 - 2*BandPos
    else
        R_Addr = gGammaTarget[bandindex][8]
        G_Addr = gGammaTarget[bandindex][8] + 0x46
        B_Addr = gGammaTarget[bandindex][8] + 0x8C
    end 
    gGammaRed[1] = 0xFB0
    gGammaGreen[1] = 0xFB0
    gGammaBlue[1] = 0xEE0
    
    ret = B12.I2C.F_I2C_WRITE({(R_Addr>>8)&0xff,R_Addr&0xff,(gGammaRed[GrayColorIndex] >> 8 ) & 0xff,gGammaRed[GrayColorIndex]  & 0xff})
    B12.I2C.F_I2C_WRITE({(G_Addr>>8)&0xff,G_Addr&0xff,(gGammaGreen[GrayColorIndex] >> 8 ) & 0xff,gGammaGreen[GrayColorIndex]  & 0xff})
    B12.I2C.F_I2C_WRITE({(B_Addr>>8)&0xff,B_Addr&0xff,(gGammaBlue[GrayColorIndex] >> 8 ) & 0xff,gGammaBlue[GrayColorIndex]  & 0xff})
    MSG.Println("pg%d-- %04X =  %04X,  %04X =   %04X,  %04X =   %04X",gPDID,R_Addr,gGammaRed[GrayColorIndex], G_Addr,gGammaGreen[GrayColorIndex],G_Addr, gGammaBlue[GrayColorIndex])
        
    B12.I2C.F_I2C_WRITE({0x00,0x01,0x05})
    B12.I2C.F_I2C_WRITE({0x00,0x05,0x05})
    B12.I2C.F_I2C_WRITE({0x14,0x75,((bandindex < 21) and {0x0f} or {0x1f})[1]})
    TIME.DELAY(gDelayAfterGammaRegWrite)
    local ReadLVXY  = {nil}
    ReadLVXY = OPTICAL.GetLv(1)
    MSG.PRINTLN("Lv = %.3f, x = %.4f, y = %.4f \n",ReadLVXY.Lv,ReadLVXY.x,ReadLVXY.y)
end

function F_Save_colormatch_Data()

    local tLvXYValue = {nil};
    local ndatetime = os.date("%Y%m%d%H%M%S");
    --local FileName = string.format("%s_%s_%s%s_%s.%s","Get_RGB_L0-255_Lvxy",Gray,Fre,"Hz",ndatetime,"csv");
    local FileName = string.format("CM_TEST_%s.%s",ndatetime,"csv");
    local FilePath = string.format("%sCSV/%s",SYS.GetScriptPath(),FileName);
    local wBFValue ;
	local str = ""
	local filecontent = {
		{"R", "G","B","x","y","LV"}
	}
	str = table.concat(filecontent[1],",")
	OPTICAL.SendCmd(1, "SCS,5,100")

    --SYS.SwitchRGB(255,255,255);
    --TIME.DELAY(1000)
    --local ret, res = OPTICAL.SendCmd(gDevId, "MVS,90")
    --MSG.Println(res)
   -- WriteCsv(filename, tmpdata)

    -- show rgb
    SYS.SwitchRGB(chn, 127, 127, 127)
    TIME.DELAY(50)

    local CM_G = {0,32, 64, 96, 128, 160, 192, 224, 255}
    --CMD = {0x51, 0x54, 0x7F, 0x80, 0x82, 0x84, 0x37, 0x35, 0x71, 0x35}
	local RED = 0
	local GREEN = 0
	local BLUE = 0
  
	F_SWITCH_GAMMA(1)
	for B = 1, #CM_G do
		for G = 1, #CM_G do
			for R = 1, #CM_G do
				TIME.Delay(5)
				RED = CM_G[R]
				GREEN = CM_G[G]
				BLUE = CM_G[B]			
				SYS.SwitchRGB(chn, RED, GREEN, BLUE)
				TIME.Delay(50)
				if SYS.GetResetKeyIsPressed() == 1 then
						MSG.Warning('Reset Key Is Pressed, stop to tunning Gamma.')
				  break
				end
				TIME.Delay(5)
				local T_table={nil}
				tLvXYValue = OPTICAL.GetLv(1);
				table.insert(T_table,"R" .. tostring(RED));
				table.insert(T_table,"G" .. tostring(GREEN));
				table.insert(T_table,"B" .. tostring(BLUE));
				table.insert(T_table,tLvXYValue["x"]);
				table.insert(T_table,tLvXYValue["y"]);
				table.insert(T_table,tLvXYValue["Lv"]);
				str = str ..  "\n" .. table.concat(T_table,",");
			end  
		end
	end 
	ADDP.WriteFile(FilePath,str)
    GAMMA.sendCSV2PC(FileName,"gamma")
    os.remove(FilePath)
    SYS.CloseRGB(gChannel)
end

function VGMP_EN()
	B12.I2C.F_INIT_I2C()
	B12.I2C.F_I2C_WRITE({0x4B,0x16,0xA3}) 
	B12.I2C.F_I2C_WRITE({0x4B,0x17,0x7F}) 
	B12.I2C.F_I2C_WRITE({0x4B,0x2F,0xA3}) 
	B12.I2C.F_I2C_WRITE({0x4B,0x30,0x7F}) 
	B12.I2C.F_I2C_WRITE({0x4B,0x48,0xA3}) 
	B12.I2C.F_I2C_WRITE({0x4B,0x49,0x7F}) 
	B12.I2C.F_I2C_WRITE({0x4B,0x7A,0xA3})
	B12.I2C.F_I2C_WRITE({0x4B,0x7B,0x7F})
	B12.I2C.F_I2C_WRITE({0x4B,0x61,0xA3})
	B12.I2C.F_I2C_WRITE({0x4B,0x62,0x7F})
	B12.I2C.F_I2C_WRITE({0x4B,0x93,0xA3})
	B12.I2C.F_I2C_WRITE({0x4B,0x94,0x7F})
	B12.I2C.F_I2C_WRITE({0x4B,0xAC,0xA3})
	B12.I2C.F_I2C_WRITE({0x4B,0xAD,0x7F})
	B12.I2C.F_I2C_WRITE({0x4B,0xC5,0xA3})
	B12.I2C.F_I2C_WRITE({0x4B,0xC6,0x7F})
	B12.I2C.F_I2C_WRITE({0x4B,0xDE,0xA3})
	B12.I2C.F_I2C_WRITE({0x4B,0xDF,0x7F})
	B12.I2C.F_I2C_WRITE({0x4B,0xF7,0xA3})
	B12.I2C.F_I2C_WRITE({0x4B,0xF8,0x7F})
	B12.I2C.F_I2C_WRITE({0x4C,0x10,0xA3})
	B12.I2C.F_I2C_WRITE({0x4C,0x11,0x7F})
	B12.I2C.F_I2C_WRITE({0x4C,0x29,0xA3})
	B12.I2C.F_I2C_WRITE({0x4C,0x2A,0x7F})
	B12.I2C.F_I2C_WRITE({0x4C,0x42,0xA3})
	B12.I2C.F_I2C_WRITE({0x4C,0x43,0x7F})
	B12.I2C.F_I2C_WRITE({0x4C,0x5B,0xA3})
	B12.I2C.F_I2C_WRITE({0x4C,0x5C,0x7F})
	B12.I2C.F_I2C_WRITE({0x4C,0x74,0xA3})
	B12.I2C.F_I2C_WRITE({0x4C,0x75,0x7F})
	B12.I2C.F_I2C_WRITE({0x4C,0x8D,0xA3})
	B12.I2C.F_I2C_WRITE({0x4C,0x8E,0x7F})
	B12.I2C.F_I2C_WRITE({0x4C,0xA6,0xA3})
	B12.I2C.F_I2C_WRITE({0x4C,0xA7,0x7F})
	B12.I2C.F_I2C_WRITE({0x4C,0xBF,0xA3})
	B12.I2C.F_I2C_WRITE({0x4C,0xC0,0x7F})
	B12.I2C.F_I2C_WRITE({0x4C,0xD8,0xA3})
	B12.I2C.F_I2C_WRITE({0x4C,0xD9,0x7F})
	B12.I2C.F_I2C_WRITE({0x4C,0xF1,0xA3})
	B12.I2C.F_I2C_WRITE({0x4C,0xF2,0x7F})
end

function pluse_EN()
	B12.I2C.F_INIT_I2C()
	--B12.I2C.F_I2C_WRITE({0x1C,0xB8,0xA3}) 
	--B12.I2C.F_I2C_WRITE({0x1C,0x74,0x01}) 
	--B12.I2C.F_I2C_WRITE({0x1C,0x75,0x07})
	--B12.I2C.F_I2C_WRITE({0x1C,0x76,0x20})
	--B12.I2C.F_I2C_WRITE({0x1C,0x77,0x00})
	B12.I2C.F_I2C_WRITE({0x1C,0x78,0xF0}) 
	B12.I2C.F_I2C_WRITE({0x1C,0x79,0x06}) 
	B12.I2C.F_I2C_WRITE({0x1C,0x7A,0x20}) 
	B12.I2C.F_I2C_WRITE({0x1C,0x7B,0x00}) 
	B12.I2C.F_I2C_WRITE({0x1C,0x7C,0xED}) 
	B12.I2C.F_I2C_WRITE({0x1C,0x7D,0x04}) 
	B12.I2C.F_I2C_WRITE({0x1C,0x7E,0x23}) 
	B12.I2C.F_I2C_WRITE({0x1C,0x7F,0x02}) 
	B12.I2C.F_I2C_WRITE({0x1C,0x80,0xCA}) 
	B12.I2C.F_I2C_WRITE({0x1C,0x81,0x02}) 
	B12.I2C.F_I2C_WRITE({0x1C,0x82,0x46}) 
	B12.I2C.F_I2C_WRITE({0x1C,0x83,0x04}) 
	B12.I2C.F_I2C_WRITE({0x1C,0x84,0x5D}) 
	B12.I2C.F_I2C_WRITE({0x1C,0x85,0x01}) 
	B12.I2C.F_I2C_WRITE({0x1C,0x86,0xB3}) 
	B12.I2C.F_I2C_WRITE({0x1C,0x87,0x05})
end