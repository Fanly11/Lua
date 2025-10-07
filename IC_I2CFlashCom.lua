-----------------------------
-----------------------------
--Model :  B12 15.6 LX05600 eDP
--LSI :
--TYPE :
--VERSION : V0.2
--TIME DATE : 2022-06-30
--I2C Write initcode data ---

require "IC_B12_FUNC_DECLARE"
-----------------------------
-----------------------------


local function ReadBinFile(binPath)

    local fread = io.open(binPath, "rb");
    local size = fread:seek("end")
    fread:seek("set")
    local readdata = fread:read(size);

    local filedata = {};
    for i = 1, size do
        filedata[i] = string.byte(string.sub(readdata, i, i))
    end
    fread:close();

    return filedata
end

local function F_ReadBinFile(binPath, staraddr, endaddr)
    local fread = io.open(binPath, "rb")
    local size = fread:seek("end")
    fread:seek("set")
    local readdata = fread:read(size);

    local filedata = {}
    for i = staraddr + 1, endaddr + 1 do
        if readdata[i] == nil then
            table.insert(filedata,string.byte(string.sub(readdata, i, i)))
        end
    end
    fread:close()
    return filedata
end


local function I2C_Enter_test_mode()
    local IIC_CH = 2
    local I2C_ADDR = 0x23
    local addr = 0xF0
    Write_data = {0x5A,0xA5,0x62,0x86,0x68,0x26,0x5A,0xA5}
    local WRITE_LEN = #Write_data
    local WRITE_UNIT = #Write_data
    
    I2C.WriteI2C(IIC_CH, I2C_ADDR, 1, addr, WRITE_LEN, WRITE_UNIT, Write_data)
end

local function I2C_Exit_test_mode()
    local IIC_CH = 2
    local I2C_ADDR = 0x23
    local addr = 0xF0
    Write_data = {0x5A,0xA5,0x62,0x86,0x68,0x26,0x5A,0x11}
    local WRITE_LEN = #Write_data
    local WRITE_UNIT = #Write_data
    
    I2C.WriteI2C(IIC_CH, I2C_ADDR, 1, addr, WRITE_LEN, WRITE_UNIT, Write_data)
end

local function ISP_DEBUG_ENTER_MODE()
    local I2C_ADDR = 0x4A;
    local IIC_CH = 2;
    MSG.Println("ENTER ISP Mode ... start")
    I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x24});
    TIME.DELAY(10);
    I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 5, 5, {0x4D,0x53,0x54,0x41,0x52});
    MSG.Println("ENTER ISP Mode ... end")
    return SUCCESS
end

-- Disable Write Protect 把禁用写保护功能打开
function F_I2C_Disable_write_protect()
    local ret = 0
    local CmdWrite = 0x10
    local CmdRead = 0x11
    local IIC_CH = 2
    local I2C_ADDR = 0x4A
    local readData = nil

    MSG.Println("F_I2C_Disable_write_protect ... start")
    --Write Enable Command
    I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 2, 2, {CmdWrite,0x06})
    I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 3, 3, {CmdWrite,0x01,0x00})
    I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 2, 2, {CmdWrite,0x04})
    I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    for i = 1,5 do
        TIME.Delay(300)
        I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 2, 2, {CmdWrite,0x05})
        readData = I2C.ReadI2C(IIC_CH, I2C_ADDR, 1, CmdRead , 1, 1)
        if readData[1] == 0x00 then
            MSG.Debug(string.format("0x%02X",readData[1]))
            break
        end
    end
    
    I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    MSG.Println("F_I2C_Disable_write_protect ... end")
    if readData[1] == 0x00 then
        MSG.Println("Check OK")
        return 0
    else
        MSG.Error("Check NG")
        --F_POWER_OFF()
        return 1
    end
end

function F_WriteFlash64K(staraddr)
    local ret = 0
    local CmdWrite = 0x10
    local CmdRead = 0x11
    local IIC_CH = 2
    local I2C_ADDR = 0x4A
    local Writedata = {}
    
    local fileName = "BOE1505_2560X1600_20211014flash27G.bin"
    local InitCodeAddr = 0x000000
    local luaPath = GetLuaFolderName()
    local filePath = string.format("%sCSV/%s", luaPath, fileName)

    MSG.Println("Read Binary File ...")

    Writedata = F_ReadBinFile(filePath, staraddr, staraddr + (64 * 1024) - 1)

    local fileSize = #Writedata
    MSG.Println("--------------------------------")
    MSG.Println("fileSize : %d, 0x%X", fileSize, fileSize)
    MSG.Println("--------------------------------")

    MSG.Println("F I2C Write while ......")
    local writetab = {}

    for i = 1, #Writedata, 256 do
        table.insert(writetab,{})
        for j = 0, 255 do
            table.insert(writetab[#writetab], Writedata[i + j])
        end
    end
    
    local startaddr = staraddr
    for i = 1, #writetab do
        local tmp = {}
        tmp[1] = CmdWrite
        tmp[2] = 0x02
        tmp[3] = (startaddr >> 16) & 0xFF
        tmp[4] = (startaddr >> 8) & 0xFF
        tmp[5] = (startaddr) & 0xFF

        for j = 1, #writetab[i] do
            table.insert(tmp, writetab[i][j])
        end
        I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
        I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 2, 2, {CmdWrite,0x06})
        I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
        I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, #tmp, #tmp, tmp)
        I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
        for j = 1, 100 do
            TIME.Delay(3)
            I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 2, 2, {CmdWrite,0x05})
            local readData = I2C.ReadI2C(IIC_CH, I2C_ADDR, 1, CmdRead , 1, 1)
            if readData[1] == 0x00 then
                --MSG.Debug(string.format("0x%02X",readData[1]))
                break
            end
            if j == 100 then
                MSG.Error("Read Flash NG!")
                return 1
            end
        end
        startaddr = startaddr + 256
        I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    end
    
    I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    
    -- Read Check
    local readdata = F_I2C_Read64K(staraddr)
    for i = 1 ,#Writedata do
        if readdata[i] ~= Writedata[i] then
            MSG.Error("Check data NG")
            MSG.Println("Readdata[%d]:0x%02X,Writedata[%d]:0x%02X",i,readdata[i],i,Writedata[i])
            return 1
        end
    end
    MSG.Println("F I2C Write while ...... end")
    return 0
end

--Erase Flash Address 0x000000~0x00FFFF        擦除65535
function F_I2C_Erase_Flash64K(startaddr)
    local ret = 0
    local CmdWrite = 0x10
    local CmdRead = 0x11
    local IIC_CH = 2
    local I2C_ADDR = 0x4A
    local readData = nil


    MSG.Println("F_I2C_Erase_Flash ... start")
    --Write Enable Command
    I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 2, 2, {CmdWrite,0x06})
    I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    
    --Erase Command 64Kbyte
    local tmp = {}
    tmp[1] = CmdWrite
    tmp[2] = 0xD8
    tmp[3] = (startaddr >> 16) & 0xFF
    tmp[4] = (startaddr >> 8) & 0xFF
    tmp[5] = startaddr & 0xFF

    I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, #tmp, #tmp, tmp)
    MSG.Debug(string.format("ADDR:0x%02X",tmp[2]))
    MSG.Debug(string.format("ADDR:0x%02X",tmp[3]))
    MSG.Debug(string.format("ADDR:0x%02X",tmp[4]))
    MSG.Debug(string.format("ADDR:0x%02X",tmp[5]))
    I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    
    --Read Status Registers
    for i = 1,5 do
        TIME.Delay(300)
        I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 2, 2, {CmdWrite,0x05})
        readData = I2C.ReadI2C(IIC_CH, I2C_ADDR, 1, CmdRead , 1, 1)
        if readData[1] == 0x00 then
            --MSG.Debug(string.format("0x%02X",readData[1]))
            break
        end
    end

    I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    MSG.Println("F_I2C_Erase_Flash ... end")
    if readData[1] == 0x00 then
        return 0
    else
        return 1
    end
end


function F_I2C_Read64K(srataddr)
    local IIC_CH = 2
    local I2C_ADDR = 0x4A
    local CmdWrite = 0x10
    local CmdRead = 0x11
    local READDATA = {}
    local sraaddr = srataddr

    for i = 1, (64 * 1024)/1 do

        local writedata = {}
        writedata[1] = CmdWrite
        writedata[2] = 0x03
        writedata[3] = (sraaddr >> 16) & 0xFF
        writedata[4] = (sraaddr >> 8) & 0xFF
        writedata[5] = sraaddr & 0xFF
        I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, #writedata, #writedata, writedata)
        local readData = I2C.ReadI2C(IIC_CH, I2C_ADDR, 1, CmdRead , 1, 1)
        sraaddr = sraaddr + 1
        for j = 1, #readData do
            table.insert(READDATA,readData[j])
        end
        I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    end
    return READDATA
end


--Write Data to Flash Address 0x000000~0x00FFFF    写入65535
function F_I2C_Write_Flash()
    local ret = 0
    local CmdWrite = 0x10
    local CmdRead = 0x11
    local IIC_CH = 2
    local I2C_ADDR = 0x4A
    local Writedata = {}
    
    B12.I2C.F_INIT_I2C()
    ISP_DEBUG_ENTER_MODE()
    
    local Srataddr = 0x000000
    local Endaddr = 0xB0000
    
    MSG.Println("F_I2C_Write_Flash ... start")
    local startTime = socket.gettime()
    
    F_I2C_Disable_write_protect()
    
    local readdata = {}
    for i = Srataddr,Endaddr,0x10000 do
        if  i ~= 0x20000 then
            ret = ret + F_I2C_Erase_Flash64K(i)
            ret = ret + F_WriteFlash64K(i)
            if ret == 0 then
                MSG.Println("ADDR 0x%02X Write OK",i)
            else
                MSG.Error("ADDR 0x%02X Write NG",i)
                break
            end
        end
    end
    
    I2C.WriteI2C(IIC_CH, I2C_ADDR, 0, 0, 1, 1, {0x12})
    
    if ret == 0 then
        MSG.Println("Write Flash OK")
    else
        MSG.Error("Write Flash NG")
    end
    
    local endTime = socket.gettime()
    MSG.Println("F_I2C_Write_Flash ... end, runtime : %.2f", endTime - startTime)
end

-- 写入Power IC Code  43/C4  45/E5
function F_I2C_Write_Power_IC()
    local ret = 0
    local IIC_CH = 2
    write_Power_data = 0x45
    write_Power_data2 = 0xE5
    
    MSG.Println("I2C Write Power IC start!")
    -- I2C config MSDA/MSCL
    B12.I2C.F_INIT_I2C2()
    
    -- Enter test mode
    I2C_Enter_test_mode()
    
    -- I2C Write config data
    I2C.WriteI2C(IIC_CH, 0x68, 1, 0x31, 2, 2, {write_Power_data})
    TIME.Delay(5)
    I2C.WriteI2C(IIC_CH, 0x68, 1, 0x41, 2, 2, {write_Power_data2})
    TIME.Delay(5)
    I2C.WriteI2C(IIC_CH, 0x68, 1, 0xDA, 2, 2, {0x01})
    TIME.Delay(5)
    
    -- Exit test mode
    I2C_Exit_test_mode()
    
    -- 关闭I2C通道MSDA/MSCL，以免与其他I2C通道使用冲突
    TIME.Delay(1000)
    GPIO.SetGpioOutOnOff(chn, 3, 0)
    MSG.Println("I2C Write Power IC end!")
end

-- Power IC read check 回读Power IC Code
function F_I2C_Read_Power_IC()
    local ret = 0
    local IIC_CH = 2
    local Power_data1 = {}
    local Power_data2 = {}
    
    MSG.Println("I2C Read Power IC start!")
    -- I2C config MSDA/MSCL
    B12.I2C.F_INIT_I2C2()
    
    -- Enter test mode
    I2C_Enter_test_mode()
    
    -- I2C Read config data
    Power_data1 = I2C.ReadI2C(IIC_CH, 0x68, 1, 0x31, 1, 1)
    TIME.Delay(5)
    Power_data2 = I2C.ReadI2C(IIC_CH, 0x68, 1, 0x41, 1, 1)
    TIME.Delay(5)
    
    if (Power_data1[1] == write_Power_data) and (Power_data2[1] == write_Power_data2) then
        MSG.Println("check Power IC OK!!")
        MSG.Debug("Power_data1:0x%02X",Power_data1[1])
        MSG.Debug("Power_data2:0x%02X",Power_data2[1])
        ret = 0
    else
        MSG.Error("check Power IC NG!!")
        MSG.Debug("Power_data1:0x%02X",Power_data1[1])
        MSG.Debug("Power_data2:0x%02X",Power_data2[1])
        ret = 1
    end
    
    -- Exit test mode
    I2C_Exit_test_mode()
    
    -- 关闭I2C通道MSDA/MSCL，以免与其他I2C通道使用冲突
    TIME.Delay(1000)
    GPIO.SetGpioOutOnOff(chn, 3, 0)
    
    MSG.Println("I2C Read Power IC end!")
    return ret
end



function I2C_write_TCON_P(Slave, addr, data)

    --local DevAddr = 0x75
    local ret
    local IIC_CH = 2  
    local WRITE_DATA = {nil}
    local buf = {}
    local RegLen = 0

    WRITE_LEN = 2
    writeunit = 2
    --WRITE_DATA[2] = ((0x3FFF & data) | 0x8000) >> 8
    WRITE_DATA[1] = addr
    WRITE_DATA[2] = data
    

    ret = I2C.WriteI2C(IIC_CH, Slave, RegLen, 0xFFFF, WRITE_LEN, writeunit, WRITE_DATA)
    
end




function F_I2C_Write_Power_IC_ALL()
    local ret = 0
    local IIC_CH = 2
    write_Power_data = 0x45
    write_Power_data2 = 0xE5
    
    MSG.Println("I2C Write Power IC start!")
    -- I2C config MSDA/MSCL
    B12.I2C.F_INIT_I2C2()

    -- Enter test mode
    I2C_Enter_test_mode()
    
	
	-- 0x1B=7.2V step 0.1V 0x1D=7.4V 0x1F=7.6V    
    I2C_write_TCON_P(0x23, 0x00, 0x1D)            ---AVDD 7.4V

	-- 0x06=1.1V step 0.05V     
    I2C_write_TCON_P(0x23, 0x01, 0x02)            ---VCORE 0.9V 

	-- 0x10=1.8V step 0.05V     
    I2C_write_TCON_P(0x23, 0x02, 0x10) 	          --VIO 1.8V
      
	-- 0x0A=-9V step 0.2V 0x05=-10V 0x00=-11V 0x12=-7.4V
    I2C_write_TCON_P(0x23, 0x04, 0x03)            ---VGL -10.4V
    
    -- 0x0A=7V step 0.2V 0x0F=8V
    I2C_write_TCON_P(0x23, 0x03, 0x0F)            ---VGH 8V  

	-- 0x02=2.2V step 0.2V 0x0F=8V
    I2C_write_TCON_P(0x23, 0x05, 0x02)            ---RESET 2.2V 	
   
    -- 0x28=-3V step 0.1V 0x1E=-4V
    I2C_write_TCON_P(0x23, 0x06, 0x28)            ---VINT1 -3.0V
	
	-- VGMP  
    I2C_write_TCON_P(0x23, 0x07, 0x12) 
	
	-- VGSP  
    I2C_write_TCON_P(0x23, 0x08, 0x14) 
	
	I2C_write_TCON_P(0x23, 0x09, 0x28)
	
	--DLY1
	I2C_write_TCON_P(0x23, 0x0A, 0x31)
    
	-- DLY2
    I2C_write_TCON_P(0x23, 0x0B, 0x70)

	-- Frequency
    I2C_write_TCON_P(0x23, 0x0C, 0x7B)	
	
	-- Enable
    I2C_write_TCON_P(0x23, 0x0D, 0x7F)
	
    I2C_write_TCON_P(0x23, 0xFF, 0x80)            ---MTP
    

    -- 关闭I2C通道MSDA/MSCL，以免与其他I2C通道使用冲突
	
	-- Exit test mode
    I2C_Exit_test_mode()
    TIME.Delay(1000)
    GPIO.SetGpioOutOnOff(chn, 3, 0)
    MSG.Println("I2C Write Power IC end!")
end


function F_I2C_Write_Power_IC_frequency()
    local ret = 0
    local IIC_CH = 2
    write_Power_data = 0x45
    write_Power_data2 = 0xE5
    
    MSG.Println("I2C Write Power IC start!")
    -- I2C config MSDA/MSCL
    B12.I2C.F_INIT_I2C2()
    

    -- Enter test mode
    I2C_Enter_test_mode()
    
	-- 0x00=0.2V,step 0.05v    0x14=1.2V  
    I2C_write_TCON_P(0x23, 0x0C, 0x7B)            ---frequency 1.2M
	
    
    I2C_write_TCON_P(0x23, 0xFF, 0x80)            ---MTP
    

    -- 关闭I2C通道MSDA/MSCL，以免与其他I2C通道使用冲突
	
	-- Exit test mode
    I2C_Exit_test_mode()
    TIME.Delay(1000)
    GPIO.SetGpioOutOnOff(chn, 3, 0)
    MSG.Println("I2C Write Power IC end!")
end



-- 写入Power IC Code OCP 0x20=0x88
function F_I2C_Write_Power_IC_OCP()
    local ret = 0
    local IIC_CH = 2
    write_Power_data = 0x80
    
    MSG.Println("I2C Write Power IC 0.9V OCP start!")
    -- I2C config MSDA/MSCL
    B12.I2C.F_INIT_I2C2()
    
    -- Enter test mode
    I2C_Enter_test_mode()
    
    -- I2C Write config data
    I2C.WriteI2C(IIC_CH, 0x68, 1, 0x20, 2, 2, {0x80})
    TIME.Delay(5)
    I2C.WriteI2C(IIC_CH, 0x68, 1, 0x28, 2, 2, {0x80})
    TIME.Delay(5)
    I2C.WriteI2C(IIC_CH, 0x68, 1, 0x31, 2, 2, {0x05})
    TIME.Delay(5)
    I2C.WriteI2C(IIC_CH, 0x68, 1, 0x57, 2, 2, {0x42})
    TIME.Delay(5)    
    I2C.WriteI2C(IIC_CH, 0x68, 1, 0xDA, 2, 2, {0x01})
    TIME.Delay(5)
    
--    I2C.WriteI2C(IIC_CH, 0x68, 1, 0x20, 2, 2, {0x88})
--    TIME.Delay(5)
--    I2C.WriteI2C(IIC_CH, 0x68, 1, 0x28, 2, 2, {0x88})
--    TIME.Delay(5)
--    I2C.WriteI2C(IIC_CH, 0x68, 1, 0x31, 2, 2, {0x45})
--    TIME.Delay(5)
--    I2C.WriteI2C(IIC_CH, 0x68, 1, 0x3B, 2, 2, {0x4F})
--    TIME.Delay(5)
--    I2C.WriteI2C(IIC_CH, 0x68, 1, 0x57, 2, 2, {0x46})
--    TIME.Delay(5)    
--    I2C.WriteI2C(IIC_CH, 0x68, 1, 0xDA, 2, 2, {0x01})
--    TIME.Delay(5)
    
    -- Exit test mode
    I2C_Exit_test_mode()
    
    -- 关闭I2C通道MSDA/MSCL，以免与其他I2C通道使用冲突
    TIME.Delay(1000)
    GPIO.SetGpioOutOnOff(chn, 3, 0)
    MSG.Println("I2C Write Power IC OCP end!")
end


-- 写入Power IC Code 3Bbuguan
--default 88/88/45/4F/46   15.05 88/88/43/4D/46
--close 80/80/05/4E/42
function F_I2C_Read_Power_IC_OCP()
    local ret = 0
    local IIC_CH = 2
    local Power_data1 = {}
    local Power_data2 = {}
    local Power_data3 = {}
    local Power_data5 = {}    
    MSG.Println("I2C Read Power IC OCP start!")
    -- I2C config MSDA/MSCL
--   B12.I2C.F_INIT_I2C2()
    B12.I2C.F_INIT_I2C2()
    
    -- Enter test mode
    I2C_Enter_test_mode()
    
    -- I2C Read config data
    Power_data1 = I2C.ReadI2C(IIC_CH, 0x68, 1, 0x20, 1, 1)
    TIME.Delay(5)
    Power_data2 = I2C.ReadI2C(IIC_CH, 0x68, 1, 0x28, 1, 1)
    TIME.Delay(5)
    Power_data3 = I2C.ReadI2C(IIC_CH, 0x68, 1, 0x31, 1, 1)
    TIME.Delay(5)
    Power_data5 = I2C.ReadI2C(IIC_CH, 0x68, 1, 0x57, 1, 1)
    TIME.Delay(5)    
    
    if (Power_data1[1] == 0x80)  and (Power_data2[1] == 0x80) and (Power_data3[1] == 0x05)  and (Power_data5[1] == 0x42) then
        MSG.Println("check Power IC OCP OK!!")
        MSG.Debug("Power_data1:0x%02X",Power_data1[1])
        MSG.Debug("Power_data2:0x%02X",Power_data2[1])
        MSG.Debug("Power_data3:0x%02X",Power_data3[1])
        MSG.Debug("Power_data5:0x%02X",Power_data5[1])       
        ret = 0
    else
        MSG.Error("check Power IC OCP NG!!")
        MSG.Debug("Power_data1:0x%02X",Power_data1[1])
        MSG.Debug("Power_data2:0x%02X",Power_data2[1])
        MSG.Debug("Power_data3:0x%02X",Power_data3[1])
        MSG.Debug("Power_data5:0x%02X",Power_data5[1])  
--		  MSG.Debug(Power_data1[1])
--        MSG.Debug(Power_data2[1])
--        MSG.Debug(Power_data3[1])
--        MSG.Debug(Power_data5[1]) 	
        ret = 1
    end
    
    -- Exit test mode
    --I2C_Exit_test_mode()
    
    -- 关闭I2C通道MSDA/MSCL，以免与其他I2C通道使用冲突
    TIME.Delay(1000)
    GPIO.SetGpioOutOnOff(chn, 3, 0)
    
    MSG.Println("I2C Read Power IC end!")
    return ret
end


function F_I2C_Write_Power_IC_RESET_ON()
    local ret = 0
    local IIC_CH = 2
    write_Power_data = 0x80
    
    MSG.Println("I2C Write Power IC RESET ON start!")
    -- I2C config MSDA/MSCL
--    B12.I2C.F_INIT_I2C2()
	B12.I2C.F_INIT_I2C2()
    
    -- Enter test mode
    I2C_Enter_test_mode()
    
    -- I2C Write RESET ON
	I2C_write_TCON_P(0x23, 0x0D, 0x7F)
	TIME.Delay(5)
	-- I2C Write RESET delay 5ms=0X70, Setp 5ms
	I2C_write_TCON_P(0x23, 0x0B, 0x70)
    TIME.Delay(5)

	I2C_write_TCON_P(0x23, 0xFF, 0x80)            ---MTP
    
    -- Exit test mode
    I2C_Exit_test_mode()
    
    -- 关闭I2C通道MSDA/MSCL，以免与其他I2C通道使用冲突
    TIME.Delay(1000)
    GPIO.SetGpioOutOnOff(chn, 3, 0)
    MSG.Println("I2C Write Power RESET ON end!")
end



function F_I2C_Read_Power_IC_RESET()
    local ret = 0
    local IIC_CH = 2
    local Power_data1 = {}
    local Power_data2 = {}
    local Power_data3 = {}
    local Power_data5 = {}    
    MSG.Println("I2C Read Power IC RESET start!")
    -- I2C config MSDA/MSCL
--   B12.I2C.F_INIT_I2C2()
    B12.I2C.F_INIT_I2C2()
    
    -- Enter test mode
    I2C_Enter_test_mode()
    
    -- I2C Read config data
    Power_data1 = I2C.ReadI2C(IIC_CH, 0x23, 1, 0x0D, 1, 1)
    TIME.Delay(5)
    Power_data2 = I2C.ReadI2C(IIC_CH, 0x23, 1, 0x0B, 1, 1)
    TIME.Delay(5)
--    Power_data3 = I2C.ReadI2C(IIC_CH, 0x68, 1, 0x31, 1, 1)
--    TIME.Delay(5)
--    Power_data5 = I2C.ReadI2C(IIC_CH, 0x68, 1, 0x57, 1, 1)
--    TIME.Delay(5) 
--	MSG.Debug("Power_data1:0x%02X",Power_data1[1])
    
    if (Power_data1[1] == 0x7F) and (Power_data2[1] == 0x70) then
        MSG.Println("check Power IC Reset ON OK!!")
        MSG.Debug("Power_data1:0x%02X",Power_data1[1])
		MSG.Debug("Power_data1:0x%02X",Power_data2[1])
        ret = 0
    else
        MSG.Error("check Power IC Reset ON NG!!")
        MSG.Debug("Power_data1:0x%02X",Power_data1[1])
		MSG.Debug("Power_data1:0x%02X",Power_data2[1])
        ret = 1
    end
    
	--Exit test mode
	I2C_Exit_test_mode()
    
    -- 关闭I2C通道MSDA/MSCL，以免与其他I2C通道使用冲突
    TIME.Delay(1000)
    GPIO.SetGpioOutOnOff(chn, 3, 0)
    
    MSG.Println("I2C Read Power IC RESET end!")
    return ret
end



function F_I2C_Write_Power_IC_1V1_OFF()
    local ret = 0
    local IIC_CH = 2
    write_Power_data = 0x80
    
    MSG.Println("I2C Write Power IC 1.1V OFF start!")
    -- I2C config MSDA/MSCL
--    B12.I2C.F_INIT_I2C2()
	B12.I2C.F_INIT_I2C2()
    
    -- Enter test mode
    I2C_Enter_test_mode()
    
    -- I2C Write 1.1V OFF
	I2C_write_TCON_P(0x23, 0x0D, 0x7D)
    TIME.Delay(5)

--	I2C_write_TCON_P(0x23, 0xFF, 0x80)            ---MTP
    
    -- Exit test mode
    I2C_Exit_test_mode()
    
    -- 关闭I2C通道MSDA/MSCL，以免与其他I2C通道使用冲突
    TIME.Delay(1000)
    GPIO.SetGpioOutOnOff(chn, 3, 0)
    MSG.Println("I2C Write Power 1.1V OFF end!")
end

function F_I2C_Write_Power_IC_1V1_ON()
    local ret = 0
    local IIC_CH = 2
    write_Power_data = 0x80
    
    MSG.Println("I2C Write Power IC 1.1V ON start!")
    -- I2C config MSDA/MSCL
--    B12.I2C.F_INIT_I2C2()
	B12.I2C.F_INIT_I2C2()
    
    -- Enter test mode
    I2C_Enter_test_mode()
    
    -- I2C Write 1.1V ON
	I2C_write_TCON_P(0x23, 0x10, 0x5F)
    TIME.Delay(5)

	I2C_write_TCON_P(0x23, 0xFF, 0x80)            ---MTP
    
    -- Exit test mode
    I2C_Exit_test_mode()
    
    -- 关闭I2C通道MSDA/MSCL，以免与其他I2C通道使用冲突
    TIME.Delay(1000)
    GPIO.SetGpioOutOnOff(chn, 3, 0)
    MSG.Println("I2C Write Power IC 1.1V ON end!")
end



function F_I2C_Write_Power_IC_VGH_FD()
    local ret = 0
    local IIC_CH = 2
    write_Power_data = 0x80
    
    MSG.Println("I2C Write Power IC VGH_FD disable ON start!")
    -- I2C config MSDA/MSCL
--    B12.I2C.F_INIT_I2C2()
	B12.I2C.F_INIT_I2C2()
    
    -- Enter test mode
    I2C_Enter_test_mode()
    
    -- I2C Write VGH_FD disable ON
	I2C_write_TCON_P(0x23, 0x10, 0x5F)
	-- I2C Write VGH_FD disable OFF
--	I2C_write_TCON_P(0x23, 0x10, 0x57)
    TIME.Delay(5)

	I2C_write_TCON_P(0x23, 0xFF, 0x80)            ---MTP
    
    -- Exit test mode
    I2C_Exit_test_mode()
    
    -- 关闭I2C通道MSDA/MSCL，以免与其他I2C通道使用冲突
    TIME.Delay(1000)
    GPIO.SetGpioOutOnOff(chn, 3, 0)
    MSG.Println("I2C Write Power IC VGH_FD disable end!")
end

function F_I2C_Read_Power_IC_ALL()
    local ret = 0
    local IIC_CH = 2
    local Power_data1 = {}
    local Power_data2 = {}
    local Power_data3 = {}
	local Power_data4 = {}
	local Power_data5 = {}
	local Power_data6 = {}
    local Power_data7 = {} 
	local Power_data8 = {}
	local Power_data9 = {}
	local Power_data10 = {}
	local Power_data11 = {}
	local Power_data12 = {}
	local Power_data13 = {}
	local Power_data14 = {}
	local Power_data15 = {}
	local Power_data16 = {}
	local Power_data17 = {}
	local Power_data18 = {}
    MSG.Println("I2C Read Power IC ALL start!")
    -- I2C config MSDA/MSCL
--   B12.I2C.F_INIT_I2C2()
    B12.I2C.F_INIT_I2C2()
	
    
    -- Enter test mode
    I2C_Enter_test_mode()
    
    -- I2C Read config data
	--AVDD 7.4V 1D
    Power_data1 = I2C.ReadI2C(IIC_CH, 0x23, 1, 0x00, 1, 1)
    TIME.Delay(5)
	--VCORE 1.1V 06
    Power_data2 = I2C.ReadI2C(IIC_CH, 0x23, 1, 0x01, 1, 1)
    TIME.Delay(5)
	--VIO 1.8V   10
    Power_data3 = I2C.ReadI2C(IIC_CH, 0x23, 1, 0x02, 1, 1)    
    TIME.Delay(5)
   --VGH 7V  0A
    Power_data4 = I2C.ReadI2C(IIC_CH, 0x23, 1, 0x03, 1, 1)
    TIME.Delay(5)   
   --VGL -9V  0A
    Power_data5 = I2C.ReadI2C(IIC_CH, 0x23, 1, 0x04, 1, 1)
    TIME.Delay(5)    
   --Reset 2.2V  02
    Power_data6 = I2C.ReadI2C(IIC_CH, 0x23, 1, 0x05, 1, 1)
    TIME.Delay(5)
   --VINT1 -3V   28
    Power_data7 = I2C.ReadI2C(IIC_CH, 0x23, 1, 0x06, 1, 1)
    TIME.Delay(5)   
   --GAM1 6.4V  12
    Power_data8 = I2C.ReadI2C(IIC_CH, 0x23, 1, 0x07, 1, 1)
    TIME.Delay(5)  
   --GAM2 1.2V  14
    Power_data9 = I2C.ReadI2C(IIC_CH, 0x23, 1, 0x08, 1, 1)
    TIME.Delay(5)
	--28
	Power_data10 = I2C.ReadI2C(IIC_CH, 0x23, 1, 0x09, 1, 1)
    TIME.Delay(5)
	--DLY1 31
	Power_data11 = I2C.ReadI2C(IIC_CH, 0x23, 1, 0x0A, 1, 1)
    TIME.Delay(5)
	--DLY2 70
	Power_data12 = I2C.ReadI2C(IIC_CH, 0x23, 1, 0x0B, 1, 1)
    TIME.Delay(5)
	--Switching Frequency 1200MHZ 7B
	Power_data13 = I2C.ReadI2C(IIC_CH, 0x23, 1, 0x0C, 1, 1)
    TIME.Delay(5)
	--Enable 7F
	Power_data14 = I2C.ReadI2C(IIC_CH, 0x23, 1, 0x0D, 1, 1)
    TIME.Delay(5)
	
	--OCP
	Power_data15 = I2C.ReadI2C(IIC_CH, 0x68, 1, 0x20, 1, 1)
    TIME.Delay(5)
    Power_data16 = I2C.ReadI2C(IIC_CH, 0x68, 1, 0x28, 1, 1)
    TIME.Delay(5)
    Power_data17 = I2C.ReadI2C(IIC_CH, 0x68, 1, 0x31, 1, 1)
    TIME.Delay(5)
    Power_data18 = I2C.ReadI2C(IIC_CH, 0x68, 1, 0x57, 1, 1)
    TIME.Delay(5)
	
    
    if (Power_data1[1] == 0x1D) and (Power_data2[1] == 0x02) and (Power_data3[1] == 0x10) and (Power_data4[1] == 0x0F) and (Power_data5[1] == 0x03) and (Power_data6[1] == 0x02) and (Power_data7[1] == 0x28) and (Power_data8[1] == 0x12) and (Power_data9[1] == 0x14) and (Power_data10[1] == 0x28) and (Power_data11[1] == 0x31) and (Power_data12[1] == 0x70) and (Power_data13[1] == 0x7B) and (Power_data14[1] == 0x7F) and (Power_data15[1] == 0x80)  and (Power_data16[1] == 0x80) and (Power_data17[1] == 0x05)  and (Power_data18[1] == 0x42) then
        MSG.Debug("Power_data1:0x%02X",Power_data1[1])
		MSG.Debug("Power_data2:0x%02X",Power_data2[1])
		MSG.Debug("Power_data3:0x%02X",Power_data3[1])
		MSG.Debug("Power_data4:0x%02X",Power_data4[1])
		MSG.Debug("Power_data5:0x%02X",Power_data5[1])
		MSG.Debug("Power_data6:0x%02X",Power_data6[1])
		MSG.Debug("Power_data7:0x%02X",Power_data7[1])
		MSG.Debug("Power_data8:0x%02X",Power_data8[1])
		MSG.Debug("Power_data9:0x%02X",Power_data9[1])
		MSG.Debug("Power_data10:0x%02X",Power_data10[1])
		MSG.Debug("Power_data11:0x%02X",Power_data11[1])
		MSG.Debug("Power_data12:0x%02X",Power_data12[1])
		MSG.Debug("Power_data13:0x%02X",Power_data13[1])
		MSG.Debug("Power_data14:0x%02X",Power_data14[1])
		MSG.Debug("Power_data15:0x%02X",Power_data15[1])
		MSG.Debug("Power_data16:0x%02X",Power_data16[1])
		MSG.Debug("Power_data17:0x%02X",Power_data17[1])
		MSG.Debug("Power_data18:0x%02X",Power_data18[1])
		MSG.Println("check Power IC ALL  OK!!")
        ret = 0
    else
        MSG.Debug("Power_data1:0x%02X",Power_data1[1])
		MSG.Debug("Power_data2:0x%02X",Power_data2[1])
		MSG.Debug("Power_data3:0x%02X",Power_data3[1])
		MSG.Debug("Power_data4:0x%02X",Power_data4[1])
		MSG.Debug("Power_data5:0x%02X",Power_data5[1])
		MSG.Debug("Power_data6:0x%02X",Power_data6[1])
		MSG.Debug("Power_data7:0x%02X",Power_data7[1])
		MSG.Debug("Power_data8:0x%02X",Power_data8[1])
		MSG.Debug("Power_data9:0x%02X",Power_data9[1])
		MSG.Debug("Power_data10:0x%02X",Power_data10[1])
		MSG.Debug("Power_data11:0x%02X",Power_data11[1])
		MSG.Debug("Power_data12:0x%02X",Power_data12[1])
		MSG.Debug("Power_data13:0x%02X",Power_data13[1])
		MSG.Debug("Power_data14:0x%02X",Power_data14[1])
		MSG.Debug("Power_data15:0x%02X",Power_data15[1])
		MSG.Debug("Power_data16:0x%02X",Power_data16[1])
		MSG.Debug("Power_data17:0x%02X",Power_data17[1])
		MSG.Debug("Power_data18:0x%02X",Power_data18[1])
		MSG.Println("check Power IC ALL NG!!")
        ret = 1
    end
    
	--Exit test mode
	I2C_Exit_test_mode()
    
    -- 关闭I2C通道MSDA/MSCL，以免与其他I2C通道使用冲突
    TIME.Delay(1000)
    GPIO.SetGpioOutOnOff(chn, 3, 0)
    
    MSG.Println("I2C Read Power IC ALL end!")
	
	return ret
end

