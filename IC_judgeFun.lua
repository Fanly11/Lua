function version()
	local readData=0x00
	local readData1=0x00
	B12.I2C.F_INIT_I2C()
	local readData = B12.I2C.F_I2C_READ(2, 0x1F06, 1)
	MSG.PRINTLN("0x00 = %02x",readData[1])
	local readData1 = B12.I2C.F_I2C_READ(2, 0x1F07, 1)
	MSG.PRINTLN("0x00 = %02x",readData1[1])    -- CheckSumReadAddr = 0x403A，Checksum校验结果寄存器地址
	if ((readData[1] == 0x03) and (readData1[1]==0x00) ) then 
		MSG.PRINTLN("版本OK !!!")
	else
		MSG.PRINTLN("版本NG,'RED' !!!")
		--return 1
		F_POWER_OFF()
	end
end

function ISP_DEBUG_ENTER_MODE()
    local I2C_ADDR = 0x4A
    local IIC_CH = 2
    local CMD = {0x24}
    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x24})
    TIME.DELAY(10)
    --GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 5, 5, {0x53,0x45,0x52,0x44,0x42});
    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 5, 5, {0x4D, 0x53, 0x54, 0x41, 0x52})
    return SUCCESS
end
function F_Read_Initail()
    local CmdWrite = 0x10
    local CmdRead = 0x11
    local readData = nil
    local IIC_CH = 2
    local I2C_ADDR = 0x4A
    B12.I2C.F_INIT_I2C()
    ISP_DEBUG_ENTER_MODE()
    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 5, 5, {CmdWrite, 0x03, 0x00, 0x00, 0x10})
    readData = I2CUseGpioReadNoStop(IIC_CH, I2C_ADDR, 1, CmdRead, 1, 1)
    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    MSG.Debug(string.format('%x', readData[1]))
    if readData[1] == 0x08 then
        MSG.Println('版本OK')
        return true
    else
        MSG.Popup('版本NG','RED')
        return false
    end
end

function GAMMACHECK()
    local CmdWrite = 0x10
    local CmdRead = 0x11
    local readData = nil
    local IIC_CH = 2
    local I2C_ADDR = 0x4A
    B12.I2C.F_INIT_I2C()
    ISP_DEBUG_ENTER_MODE()
    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 5, 5, {CmdWrite, 0x03, 0x02, 0x00, 0x18})
    readData = I2CUseGpioReadNoStop(IIC_CH, I2C_ADDR, 1, CmdRead, 1, 1)
    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    MSG.Debug(string.format('%x', readData[1]))
    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 5, 5, {CmdWrite, 0x03, 0x02, 0x00, 0x19})
    readData2 = I2CUseGpioReadNoStop(IIC_CH, I2C_ADDR, 1, CmdRead, 1, 1)
    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    MSG.Debug(string.format('%x', readData2[1]))
    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 5, 5, {CmdWrite, 0x03, 0x02, 0x00, 0x1A})
    readData3 = I2CUseGpioReadNoStop(IIC_CH, I2C_ADDR, 1, CmdRead, 1, 1)
    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    MSG.Debug(string.format('%x', readData3[1]))

    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 5, 5, {CmdWrite, 0x03, 0x02, 0x00, 0x15})
    readData4 = I2CUseGpioReadNoStop(IIC_CH, I2C_ADDR, 1, CmdRead, 1, 1)
    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    MSG.Debug(string.format('%x', readData4[1]))

    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 5, 5, {CmdWrite, 0x03, 0x02, 0x00, 0x16})
    readData5 = I2CUseGpioReadNoStop(IIC_CH, I2C_ADDR, 1, CmdRead, 1, 1)
    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    MSG.Debug(string.format('%x', readData5[1]))

    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 5, 5, {CmdWrite, 0x03, 0x02, 0x00, 0x17})
    readData6 = I2CUseGpioReadNoStop(IIC_CH, I2C_ADDR, 1, CmdRead, 1, 1)
    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    MSG.Debug(string.format('%x', readData6[1]))

    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 5, 5, {CmdWrite, 0x03, 0x02, 0x00, 0x12})
    readData7 = I2CUseGpioReadNoStop(IIC_CH, I2C_ADDR, 1, CmdRead, 1, 1)
    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    MSG.Debug(string.format('%x', readData7[1]))

    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 5, 5, {CmdWrite, 0x03, 0x02, 0x00, 0x13})
    readData8 = I2CUseGpioReadNoStop(IIC_CH, I2C_ADDR, 1, CmdRead, 1, 1)
    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    MSG.Debug(string.format('%x', readData8[1]))

    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 5, 5, {CmdWrite, 0x03, 0x02, 0x00, 0x14})
    readData9 = I2CUseGpioReadNoStop(IIC_CH, I2C_ADDR, 1, CmdRead, 1, 1)
    GPIO.I2CWrite(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    MSG.Debug(string.format('%x', readData9[1]))

    if (readData[1] == 0x2f) and (readData2[1] == 0xf7) and (readData3[1] == 0x72) and (readData4[1] == 0x36) and (readData5[1] == 0xc) and (readData6[1] == 0x23) and (readData7[1] == 0x3c) and (readData8[1] == 0xae) and (readData9[1] == 0x13) then
        MSG.Popup('未烧录Gamma','RED')
        F_POWER_OFF()
        return false
    else
        MSG.Debug('已烧录Gamma')
        return true
    end
end
local function F_SaveCSV2PC(filename, fold) --文件名，文件夹，子目录
    local PcIP = GetPcIp()
    local ftpPath = string.format('ftp://%s//%s//', PcIP, fold)
     --"ftp://192.168.10.111/"

    local filepath = GetLuaFolderName()

    local FTP = require('JC_FTP')
    --通用路径
    filepath = filepath .. 'CSV/'
    --TP路径
    --filepath = filepath .. "tpdata/"
    --MSG.Println(filepath)
    FTP.SendFile2UIS(ftpPath, filename, filepath)
end

local function WriteCsv(strFileName, tContent)
    local file = ''
    local line = ''

    for i = 1, #tContent do
        for j = 1, #tContent[i] do
            if string.find(tContent[i][j], '[,"]') then
                tContent[i][j] = '"' .. string.gsub(tContent[i][j], '"', '""') .. '"'
            end
            line = line .. tContent[i][j] .. ','
        end
        line = line .. '\n'
    end

    file = assert(io.open(strFileName, 'a+b')) --??????
    file:write(line)
    file:close()
end
function Power_Record(pattern, nbandindex, Freq)
    local FolderName = GetLuaFolderName()
    local filename = string.format('BFA002_Power_%s_%s_%s_%s_%s.CSV', gPanelID, pattern, nbandindex, Freq, os.date('%Y%m%d%H%M%S'))
    local tContent = {
        {
            'PTN',
            'band',
            'Freq',
            'ELVDD/mV',
            'ELVDD/uA',
            'ELVSS/mV',
            'ELVSS/uA',
            'VBL/mV',
            'VBL/uA',
            'VDD/mV',
            'VDD/uA',
            'VDDIO/mV',
            'VDDIO/uA',
            'VGH/mV',
            'VGH/uA',
            'ID',
        }
    }
    SYS.SwitchPtn(gChannel,pattern .. '.a1')
    F_ENTER_MODE(nbandindex)
    -- F_SWITCH_Fre(Freq)
    TIME.Delay(500)
    local tTemp = {}
    table.insert(tTemp, pattern)
    table.insert(tTemp, nbandindex)
    table.insert(tTemp, Freq)
    local tPower = {
        POWER_TYPE_ELVDD,
        POWER_TYPE_ELVSS,
        POWER_TYPE_VBL,
        POWER_TYPE_VDD,
        POWER_TYPE_VDDIO,
        POWER_TYPE_VGH
    }
    for i = 1, #tPower do
        ret, pwrVal = PWR.GetPwrInfo(gChannel, tPower[i])
        if ret == 0 then
            table.insert(tTemp, pwrVal[4])
            table.insert(tTemp, pwrVal[5] / 100)
        end
    end
    table.insert(tTemp, gPanelID)
    table.insert(tContent, tTemp)
    WriteCsv(FolderName .. 'CSV//' .. filename, tContent)
    F_SaveCSV2PC(filename,"POWER")
end