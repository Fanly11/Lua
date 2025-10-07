
require("IC_B12_FUNC_DECLARE")
require("DemuraCode")
G_GAMMA_DATA_TAB = {}
G_PROBE_MODE = 0
G_IIC_SELECT = 0; --0:PG输出IIC， 1：GPIO模拟IIC

------------------------Enable Config------------------------
InitConfig = 1      -- 0：不烧录Init config Bin	    1：烧录Init config Bin
-- 0：不烧录Demura Bin
-- 1：烧录 Bin（DemuraFilePath指定绝对路径--精测自动化时的路径）
-- 2：烧录Mode2 Bin(Color bin保存在CSV文件夹，相对路径)
-- 3: 烧录Mode1 Bin(Mono bin保存在CSV文件夹，相对路径)
-- 【Demuramode】需要与【DemuramodeCode】配置一致，确保BOIS DE对Color&Mono参数匹配
Demuramode = 1
EraseALLArea = 1    -- 0: 按待写入数据量进行擦除     1：对BOIS DE区域（0xA9000-0x439000）进行全部擦除
-- 0：不下载Demura code
-- 1：下载M1 CODE(Color BOIS DE)
-- 2：下载M2 CODE(Mono BOIS DE)
-- 3: 不下载全部DemuraCode，仅使能，适用于Initial BIN中已经存在I2C CODE的情况（autoDemura，只能Mono或者Color之一）
DemuramodeCode = 1

----------------------Operation Config -----------------------------
EraseAll = 8192000      -- 8000 * 1024
Erase64K = 65536        -- 64 * 1024
Erase32K = 32768        -- 32 * 1024
Erase4K =  4096         -- 4 * 1024
CheckSumLen = 2         -- CheckSum长度
VersionNum = {0xB0}     -- 如果版本号长度超过1位，需要从最后一位依此填入
DemuraBinStartAddr = 0xA9000	-- DemuraBin起始地址
CheckSumReadAddr = 0x2FD00--0x403A	    -- Checksum校验结果寄存器地址
CheckSumAddr = 0x1E36		    -- Checksum校验值寄存器地址

InitConfig_Name = "opt//pcfg//CT-G7_12.3_Gamma_LXS_eDP_20240222_LVDS_DMR//CSV//CT_G7_LX05600_BOIS_DE_20240311.bin"
-- Mono Bin
DemuaraBin1_Name = "Test_bin_12bit_EXE_Local_Target_Mono.bin"
-- Color Bin
DemuaraBin2_Name = "Test_bin_12bit_EXE_Local_Target_color22.bin"
--DMR Bin文件的自动化路径
DemuraFilePath = "opt//program//demura//Demura_File_Pg_1.bin"


local function GetFileSize(filePath)
    local fread = io.open(filePath, "rb");
    local size = fread:seek("end");
    fread.close()
    return size;
end

local function ReadBinFileB12(binPath)
    local fread = io.open(binPath, "rb");
    local size = fread:seek("end");
    fread:seek("set");
    local readdata = fread:read(size);
    local filedata = {};
    for i = 1, size do
        filedata[i] = string.byte(string.sub(readdata, i, i))
        --table.insert(filedata, string.byte(string.sub(readdata,i,i)));
    end
    fread:close();
    return filedata
end

function F_Software_Reset()
    local chn = 1
    local writeData = {0x66}
    SPI.Write(chn, writeData)
    writeData = {0x99}
    SPI.Write(chn, writeData)
end


local function waitFlashStatus(chn)
    local ret = 1
    local data_05 = {}
    local data_35 = {}
    local count = 0
    while(count < 500)
    do
        data_05 = SPI.Read(chn, {0x05}, 2);
        data_35 = SPI.Read(chn, {0x35}, 2);

        if data_05[1] & 0x01 == 0x00 then
            ret = 0
            break
        end

        TIME.Delay(5)
        count = count +1 
    end
    
    if ret ~= 0 then
        MSG.Println("falsh status 05 : %s", ADDP.Array2Hexstr(data_05))
        MSG.Error("waitFlashStatus time out!")
    end
    return ret
end

-- 64KB Block Erase
function BlockErase64K(chn, addr)   
    local writeData = {0x06}

    SPI.Write(chn, writeData)
    TIME.Delay(5)
    
    writeData = {}
    writeData[1] = 0xD8
    writeData[2] = (addr >> 16)& 0xFF
    writeData[3] = (addr >> 8)& 0xFF
    writeData[4] = addr & 0xFF
    
    SPI.Write(chn, writeData)   
end

-- 32KB Block Erase
function BlockErase32K(chn, addr)   
    local writeData = {0x06}

    SPI.Write(chn, writeData)
    TIME.Delay(5)
    
    writeData = {}
    writeData[1] = 0x52
    writeData[2] = (addr >> 16)& 0xFF
    writeData[3] = (addr >> 8)& 0xFF
    writeData[4] = addr & 0xFF
    
    SPI.Write(chn, writeData)   
end

-- 4KB Block Erase
function BlockErase4K(chn, addr)   
    local writeData = {0x06}

    SPI.Write(chn, writeData)
    TIME.Delay(5)
    
    writeData = {}
    writeData[1] = 0x20
    writeData[2] = (addr >> 16)& 0xFF
    writeData[3] = (addr >> 8)& 0xFF
    writeData[4] = addr & 0xFF
    
    SPI.Write(chn, writeData)    
end

-- Chip Erase
function ChipErase(chn)   
    local writeData = {0x06}

    SPI.Write(chn, writeData)
    TIME.Delay(5)
    
    writeData = {0x60}
    SPI.Write(chn, writeData)
    TIME.Delay(5)   
end

function FlashRead(chn, addr, readLen)   
    local readData = {}
    
    MSG.Println("FlashRead ...")
    MSG.Println("addr : 0x%06X, readLen : %d, 0x%06X", addr, readLen, readLen)
 
    local readUnit = 128
    local Offset = 0
    while(Offset < readLen) do
  
        local readBufLen = 0
        local readBufAddr = addr + Offset
        local readBuf = {}
        
        if(readLen - Offset)> readUnit then
            readBufLen = readUnit
        else
            readBufLen = readLen - Offset
        end
        local writeData = {0x6}
        --SPI.Write(chn, writeData)

        --MSG.Println("----- readBufAddr : 0x%06X, readBufLen : %d, 0x%06X", readBufAddr, readBufLen, readBufLen)
        writeData = {0x03}
        writeData[2] = (readBufAddr >> 16)& 0xFF
        writeData[3] = (readBufAddr >> 8)& 0xFF
        writeData[4] = readBufAddr & 0xFF
        readBuf = SPI.Read(chn, writeData, readBufLen)
        --MSG.Println(ADDP.Array2Hexstr(readBuf))
        for i = 1, readBufLen do
            readData[Offset + i] = readBuf[i]
        end
        
        Offset = Offset + readBufLen
    end
    
    return readData
end

local function PageProgram(chn, addr, binData)   
    local binDataLen = #binData
    local writeUnit = 256
    local Offset = 0
    local addrCount=0
    MSG.Println("PageProgram ...")
    MSG.Println("addr : 0x%06X, binDataLen : %d, 0x%06X", addr, binDataLen, binDataLen)
  
    while(Offset < binDataLen) do
       
        local writeLen = 0
        local writeAddr = addr + Offset
        local writeBuf = {}

        if(binDataLen - Offset)> writeUnit then
            writeLen = writeUnit
        else
            writeLen = binDataLen - Offset
        end
        writeBuf = ADDP.CarveTb(binData, Offset + 1, writeLen)
        -- write enable
        local writeData = {0x06}
        SPI.Write(chn, writeData)
        TIME.DELAY(1)
        writeData = {0x02}
        writeData[2] = (writeAddr >> 16)& 0xFF
        writeData[3] = (writeAddr >> 8)& 0xFF
        writeData[4] = writeAddr & 0xFF
        for i = 1, writeLen do
            writeData[i + 4] = writeBuf[i]

        end
        SPI.Write(chn, writeData)		
        waitFlashStatus(chn)
		
		if(addrCount==256)then
			--MSG.Println("write OK Addr: 0x%06X", writeAddr)
			addrCount=0
		end
		addrCount=addrCount+1;	
			
        Offset = Offset + writeLen
		writeData = nil--释放防止尾部多余
    end   
end

function F_I2C_READ(addrLen, addr, readLen)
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

function F_I2C_WRITE(writeData)
    local ret = 0
    local I2C_ADDR = 0x38
    local IIC_CH = 2
    local addrLen = 0
    local addr = 0x00
    local WRITE_LEN = #writeData
    local WRITE_UNIT = #writeData
    MSG.Debug(ADDP.Array2Hexstr(writeData))

    if G_IIC_SELECT == 1 then
        ret = GPIO.I2CWrite(1, I2C_ADDR, addrLen, addr, WRITE_LEN, WRITE_UNIT, writeData)
    else
		ret = I2C.WriteI2C(IIC_CH, I2C_ADDR, addrLen, addr, WRITE_LEN, WRITE_UNIT, writeData)
    end

    return ret
end


--Calculated Size
--计算擦除区域尺寸，并返回checksum和versionNum使能状态
--tempsize为多余擦除尺寸，需要进行写0填充
function F_Calculated_Erase_Count(filesize, StartAddr)
    local EraseAllFlag = 0
    local Count64K = 0
    local Count32K = 0
    local Count4K = 0
    local tempCount4k = 0
    local tempsize = 0
    local CheckSumWriteEn = 0
    local VersionNumEn = 0
    local CheckDataLen = 0

    if filesize >= EraseAll then
        EraseAllFlag = 1
        MSG.PRINTLN("Chip Erase!")
    else
        --是否擦除Flash中全部BOIS DE区域
        if EraseALLArea == 1 then
			tempsize = 3735552 --0x4390000-xA9000
			MSG.PRINTLN("Erase ALL BOIS DE Area!")
		else
			tempsize = filesize
		end

        CheckDataLen = CheckSumLen + #VersionNum

        --BIN文件是否含有CheckDataLen（checksum和版本号）
        if (filesize % 256) == CheckDataLen  then
            MSG.PRINTLN("The bin file has CheckData !!!")
            tempsize =  tempsize - CheckDataLen
            if CheckSumLen > 0 then
                CheckSumWriteEn = 1
            end
            if #VersionNum > 0 then
                VersionNumEn = 1
            end
        end

		Count64K = math.floor(tempsize/Erase64K)
		tempsize = tempsize % Erase64K
		--MSG.PRINTLN(tempsize)

		Count32K = math.floor(tempsize/Erase32K)
		tempsize = tempsize % Erase32K
		--MSG.PRINTLN(tempsize)

		Count4K = math.floor(tempsize/Erase4K)
		tempsize = tempsize % Erase4K
		--MSG.PRINTLN(tempsize)

		--以64K(0x10000)为节点进行擦除，此项用于补偿第一块64K擦除不满64K的情况
		tempCount4k = math.ceil((StartAddr % Erase64K) / Erase4K)

		Count4K = Count4K + tempCount4k
		if tempsize > 0 then
			Count4K = Count4K + 1
		end
		MSG.PRINTLN("Count64K: %d, Count32K: %d, Count4K: %d",Count64K,Count32K,Count4K)
        MSG.PRINTLN("Extra erase area size 0x%06X",tempsize)
    end

    return EraseAllFlag, Count64K, Count32K, Count4K, tempsize, CheckSumWriteEn, VersionNumEn
end


function WriteBINFile(strFileName, tContent)
    local file 
	
	file = assert(io.open(strFileName, "a+b"));
    for i = 1, #tContent do 
        file:write(string.char(tContent[i]));
    end 
	MSG.PRINTLN("Write OK")
	file:close();
end

function EraseBin_Demura(BinPath, StartAddr) 
	local BinData = {}
    local filesize1 = 0x7000   --28K,使其擦至B0000
	local filesize2 = 0xD8D03--0x2C9000  --white demura bin size
    local Count64K = 0
    local Count32K = 0
    local Count4K = 0
    local chn = 1
    local ret = 0
    local EraseAllFlag = 0
    local CheckSumWriteEn = 0
    local ExtraEraseSize = 0
    local VersionNumEn = 0

	MSG.PRINTLN("Erase size:"..filesize2);

    -- read status
    local data_05 = SPI.Read(1, {0x05}, 1);
    MSG.Println("Flash status 05 : %s", ADDP.Array2Hexstr(data_05))
    TIME.Delay(5)

    --Calculated Size 
    --EraseAllFlag, Count64K, Count32K, Count4K, ExtraEraseSize, CheckSumWriteEn,VersionNumEn = F_Calculated_Erase_Count(filesize, StartAddr)
    --Erase
    MSG.Println("Erase start")
    local offsetAddr = 0x000000
	--[[
	
    if EraseAllFlag == 1 then
        MSG.Println("Chip Erase, eraseAddr : 0x%06X", StartAddr)
        ChipErase(chn)
        TIME.DELAY(14000)
        if waitFlashStatus(chn) ~= 0 then
            MSG.Error("Chip Erase NG")
            return 1
        end
    else
	
	
        -- Erase64K 
        MSG.PRINTLN("Count64K: %d, Count32K: %d, Count4K: %d",Count64K,Count32K,Count4K)
        for i = 1, Count64K do
            local eraseAddr = StartAddr + offsetAddr

            MSG.Println("64K Block Erase, eraseAddr : 0x%06X", eraseAddr)
            BlockErase64K(chn, eraseAddr)

            offsetAddr = offsetAddr + Erase64K
            offsetAddr = offsetAddr - (eraseAddr%Erase64K)
            TIME.DELAY(500)
            ret = ret + waitFlashStatus(chn)
        end

        -- Erase32K 
        for i = 1, Count32K do
            local eraseAddr = StartAddr + offsetAddr
            MSG.Println("32K Block Erase, eraseAddr : 0x%06X", eraseAddr)

            BlockErase32K(chn, eraseAddr)

            offsetAddr = offsetAddr + Erase32K
            --TIME.DELAY(500)
            ret = ret + waitFlashStatus(chn)
        end
--]]
        -- Erase4K 
		
		--[[
        for i = 1, Count4K do
            local eraseAddr = StartAddr + offsetAddr
            MSG.Println("4K Block Erase, eraseAddr : 0x%06X", eraseAddr)

            BlockErase4K(chn, eraseAddr)

            offsetAddr = offsetAddr + Erase4K
            --TIME.DELAY(1000)
            ret = ret + waitFlashStatus(chn)
        end
    end
	
	--]]
	
    -- 3 : erase
    MSG.Println("Erase ... start")
    local offsetAddr = 0x00000
    while(offsetAddr < filesize1) do
       -- local eraseAddr = InitCodeAddr + offsetAddr
        local eraseAddr = StartAddr + offsetAddr
        MSG.Println("CMD_BlockErase_4K, eraseAddr : 0x%06X", eraseAddr)
      --  BlockErase64K(chn, eraseAddr)
		BlockErase4K(chn, eraseAddr)

        --MSG.Println("read status ")
        if waitFlashStatus(chn) ~= 0 then
            break
        end
        offsetAddr = offsetAddr + 0x1000
		ret = ret + waitFlashStatus(chn)
    end

	while(offsetAddr < filesize2) do
       -- local eraseAddr = InitCodeAddr + offsetAddr
        local eraseAddr = StartAddr + offsetAddr
        MSG.Println("CMD_BlockErase_64K, eraseAddr : 0x%06X", eraseAddr)
        BlockErase64K(chn, eraseAddr)
	    --BlockErase4K(chn, eraseAddr)
        --MSG.Println("read status ")
        if waitFlashStatus(chn) ~= 0 then
            break
        end
        offsetAddr = offsetAddr + 0x10000
		ret = ret + waitFlashStatus(chn)
    end
    MSG.Println("Erase demura bin end")
	return ret
end

function WriteBin_Demura(BinPath, StartAddr) 
    local BinData = {}
    local filesize = 0
    local Count64K = 0
    local Count32K = 0
    local Count4K = 0
    local chn = 1
    local ret = 0
    local EraseAllFlag = 0
--    local CheckSumWriteEn = 0
    local ExtraEraseSize = 0
    local VersionNumEn = 0

    MSG.PRINTLN("BinPath:"..BinPath);

    --readbinfile
    BinData = ReadBinFileB12(BinPath)
    if #BinData <= 0 then
        MSG.Error("Read binfile NG")
        return 1
    else
        filesize = #BinData;
        MSG.PRINTLN("Binfile size:"..filesize);
    end
    MSG.Println("abcd")

    -- read status
    local data_05 = SPI.Read(1, {0x05}, 1);
    MSG.Println("Flash status 05 : %s", ADDP.Array2Hexstr(data_05))
    TIME.Delay(5)

    --Calculated Size 
    --EraseAllFlag, Count64K, Count32K, Count4K, ExtraEraseSize, CheckSumWriteEn,VersionNumEn = F_Calculated_Erase_Count(filesize, StartAddr)

    --去除版本号并并删除原Bin后的版本号，进行版本号校验
    if VersionNumEn == 1 and EraseAllFlag == 0 then
        local VersionNumLen = #VersionNum
        for i = 1, VersionNumLen do
            if BinData[#BinData] == VersionNum[i] then
                BinData[#BinData] = nil
            else
                MSG.Error("Check demura bin version bumber NG !")
                return 1
            end
        end
        MSG.PRINTLN("Check demura bin version bumber OK!")
    end


--    --取出Checksum数据并删除原Bin后的Checksum值
--    if CheckSumWriteEn == 1 and EraseAllFlag == 0 then
--        for i = 1, CheckSumLen do
--            table.insert(CheckSumData, BinData[#BinData])
--            BinData[#BinData] = nil
--        end
--        filesize = #BinData;
--        MSG.PRINTLN("After removing,the Binfile size:"..filesize);
--        if #CheckSumData ~= CheckSumLen then
--            MSG.Error("Check CheckSumData NG !!! DATALEN = "..#CheckSumData)
--            return 1
--        end
--    end

	filesize = #BinData;

    --擦除后Flash为0xFF，多余擦除部分写0x00填充
    if EraseALLArea == 1 then
        ExtraEraseSize = 3735552 - filesize
        MSG.PRINTLN("ExtraEraseSize111 : 0x%04X",ExtraEraseSize)
        for i = 1, ExtraEraseSize do
            table.insert(BinData, 0)
        end
    elseif EraseALLArea == 0 then
        if ExtraEraseSize > 0 then
            MSG.PRINTLN("ExtraEraseSize222 : 0x%04X",ExtraEraseSize)
            for i = 1, ExtraEraseSize do
                table.insert(BinData, 0)
            end
        end
    end
    filesize = #BinData
    MSG.PRINTLN("After filling,the Binfile size:"..filesize)
	
    -- writeData
	MSG.Println("Write Demura bin start.............")
    PageProgram(chn, StartAddr, BinData)
	MSG.Println("Write Demura bin end.............")
	return ret
end

function WriteBin_init(BinPath, StartAddr) 
	
	local BinData = {}
    local filesize = 0
    local Count64K = 0
    local Count32K = 0
    local Count4K = 0
    local chn = 1
    local ret = 0
    local EraseAllFlag = 0
    local CheckSumWriteEn = 0
    local ExtraEraseSize = 0
    local VersionNumEn = 0

    MSG.PRINTLN("BinPath:"..BinPath);

    --readbinfile
    BinData = ReadBinFileB12(BinPath)
    if #BinData <= 0 then
        MSG.Error("Read binfile NG")
        return 1
    else
        filesize = #BinData;
        MSG.PRINTLN("Binfile size:"..filesize);
    end

    -- read status
    local data_05 = SPI.Read(1, {0x05}, 1);
    MSG.Println("Flash status 05 : %s", ADDP.Array2Hexstr(data_05))
    TIME.Delay(5)

    --Calculated Size 
    EraseAllFlag, Count64K, Count32K, Count4K, ExtraEraseSize, CheckSumWriteEn,VersionNumEn = F_Calculated_Erase_Count(filesize, StartAddr)

    --去除版本号并并删除原Bin后的版本号，进行版本号校验
    if VersionNumEn == 1 and EraseAllFlag == 0 then
        local VersionNumLen = #VersionNum
        for i = 1, VersionNumLen do
            if BinData[#BinData] == VersionNum[i] then
                BinData[#BinData] = nil
            else
                MSG.Error("Check demura bin version bumber NG !")
                return 1
            end
        end
        MSG.PRINTLN("Check demura bin version bumber OK!")
    end


--    --取出Checksum数据并删除原Bin后的Checksum值
--    if CheckSumWriteEn == 1 and EraseAllFlag == 0 then
--        for i = 1, CheckSumLen do
--            table.insert(CheckSumData, BinData[#BinData])
--            BinData[#BinData] = nil
--        end
--        filesize = #BinData;
--        MSG.PRINTLN("After removing,the Binfile size:"..filesize);
--        if #CheckSumData ~= CheckSumLen then
--            MSG.Error("Check CheckSumData NG !!! DATALEN = "..#CheckSumData)
--            return 1
--        end
--    end

    --擦除后Flash为0xFF，多余擦除部分写0x00填充
    if EraseALLArea == 1 then
        ExtraEraseSize = 3735552 - filesize
        MSG.PRINTLN("ExtraEraseSize : 0x%04X",ExtraEraseSize)
        for i = 1, ExtraEraseSize do
            table.insert(BinData, 0)
        end
    elseif EraseALLArea == 0 then
        if ExtraEraseSize > 0 then
            MSG.PRINTLN("ExtraEraseSize : 0x%04X",ExtraEraseSize)
            for i = 1, ExtraEraseSize do
                table.insert(BinData, 0)
            end
        end
    end
    filesize = #BinData
    MSG.PRINTLN("After filling,the Binfile size:"..filesize)

    --Erase
    MSG.Println("Erase start")
    local offsetAddr = 0x000000
    if EraseAllFlag == 1 then
        MSG.Println("Chip Erase, eraseAddr : 0x%06X", StartAddr)
        ChipErase(chn)
        TIME.DELAY(14000)
        if waitFlashStatus(chn) ~= 0 then
            MSG.Error("Chip Erase NG")
            return 1
        end
    else
        -- Erase64K 
        MSG.PRINTLN("Count64K: %d, Count32K: %d, Count4K: %d",Count64K,Count32K,Count4K)
        for i = 1, Count64K do
            local eraseAddr = StartAddr + offsetAddr

            MSG.Println("64K Block Erase, eraseAddr : 0x%06X", eraseAddr)
            BlockErase64K(chn, eraseAddr)

            offsetAddr = offsetAddr + Erase64K
            offsetAddr = offsetAddr - (eraseAddr%Erase64K)
            TIME.DELAY(500)
            ret = ret + waitFlashStatus(chn)
        end

        -- Erase32K 
        for i = 1, Count32K do
            local eraseAddr = StartAddr + offsetAddr
            MSG.Println("32K Block Erase, eraseAddr : 0x%06X", eraseAddr)

            BlockErase32K(chn, eraseAddr)

            offsetAddr = offsetAddr + Erase32K
            --TIME.DELAY(500)
            ret = ret + waitFlashStatus(chn)
        end

        -- Erase4K 
        for i = 1, Count4K do
            local eraseAddr = StartAddr + offsetAddr
            MSG.Println("4K Block Erase, eraseAddr : 0x%06X", eraseAddr)

            BlockErase4K(chn, eraseAddr)

            offsetAddr = offsetAddr + Erase4K
            --TIME.DELAY(1000)
            ret = ret + waitFlashStatus(chn)
        end
    end
    MSG.Println("Erase end")

    -- writeData
    PageProgram(chn, StartAddr, BinData)
    MSG.Println("SPIFlashWriteByBIN ... end")
	MSG.Println("WriteBin_init end")
	return ret
	
   
end

--Demuira ON
function DemuraOnExcute()
    local tRetResp = {strResult = 'OK'}
	B12.I2C.F_INIT_I2C()
	TIME.Delay(100)
    B12.I2C.F_I2C_WRITE({0x15,0xec,0xe4})
    tRetResp.strResult = 'OK'
    return tRetResp
end

--Demura OFF
function DemuraOffExcute()
    local tRetResp = {strResult = 'OK'}
	B12.I2C.F_INIT_I2C()
	TIME.Delay(100)
    B12.I2C.F_I2C_WRITE({0x15,0xec,0xf4})
    tRetResp.strResult = 'OK'
    return tRetResp
end

function ReadInitCode()
	local chn = 1

	B12.SPI.F_INIT_SPI()
	
	local readLen = 0x439000
	local readaddr = 0x0
	local readBuf = FlashRead(chn, readaddr, readLen)
	
	MSG.Println("----------------------------")
	MSG.Println("FlashRead addr : 0x%06X ,readLen : 0x%06X",readaddr,readLen)
	MSG.PRINTLN(SYS.GetScriptPath())
	local strFileName = string.format("%sCSV/readbin%d.bin", SYS.GetScriptPath(), os.time())
	MSG.PRINTLN(strFileName)
	WriteBINFile(strFileName, readBuf)
end

function F_WriteInitBin()
	local chn = 1
    local BinPath = ""
    local I2CReadData = ""
    local StartAddr = 0x0
    local ret = 0
    local writeData = {}
    local dieID 
    CheckSumData = {}
	
	B12.SPI.F_INIT_SPI()
	
	--0x66/0x99
    F_Software_Reset()
	
	writeData = {0x9F}
    local readLen = 3
    local FlashID = SPI.Read(chn, writeData, readLen)
    MSG.Println("Flash ID : %s", ADDP.Array2Hexstr(FlashID))
	if FlashID[1] == 0 or FlashID[1] == 0xFF then
        MSG.Error("read FlashID NG !")
        return 1
    end
	
--	B12.I2C.F_INIT_I2C()
--	B12.I2C.F_I2C_WRITE({0x1F,0x11,0x01})
--	TIME.Delay(300)
--	MSG.PRINTLN("1F11 SET OK!!!")
	
	-- burn initconfig
    if InitConfig == 1 then    
        PWR.SetPwrOnOff(chn, POWER_TYPE_ELVDD, OFF)
        TIME.Delay(20)
        PWR.SetPwrOnOff(chn, POWER_TYPE_ELVSS, OFF)
        TIME.Delay(300)

        --BinPath = SYS.GetScriptPath() .. "CSV/" .. InitConfig_Name
        BinPath = InitConfig_Name
        StartAddr = 0x00
        ret = WriteBin_init(BinPath, StartAddr)
        if ret ~= 0 then
            MSG.Error("Write initconfig bin NG")
            return 1
        end 
    end
	--init烧录使用完毕，关闭SPI
	GPIO.SetGpioOutOnOff(chn, 4, OFF)
	return ret
end

function F_DemuraClearExcute()
	local chn = 1
    local BinPath = ""
    local I2CReadData = ""
    local StartAddr = 0x0
    local ret = 0
    local writeData = {}
    local dieID 
    CheckSumData = {}
	
--	F_INIT_SPI()

	B12.I2C.F_INIT_I2C()
	B12.I2C.F_I2C_WRITE({0x1F,0x11,0x01})
	B12.SPI.F_INIT_SPI()
	
	
	-- set die 0
    writeData = {0xF8}
    local dieID = SPI.Read(chn, writeData, 1)
    MSG.Println("1---read dieID 0xF8 : 0x%02X", dieID[1])
    writeData = {0xC2, 0x00}
    SPI.Write(chn, writeData)
    TIME.Delay(50)
    writeData = {0xF8}
    local dieID = SPI.Read(chn, writeData, 1)
    MSG.Println("2---read dieID 0xF8 : 0x%02X", dieID[1])
	
	--0x66/0x99
    F_Software_Reset()
	
	writeData = {0x9F}
    local readLen = 3
    local FlashID = SPI.Read(chn, writeData, readLen)
    MSG.Println("Flash ID : %s", ADDP.Array2Hexstr(FlashID))
	if FlashID[1] == 0 or FlashID[1] == 0xFF then
        MSG.Error("read FlashID NG !")
        return 1
    end
	
	-- Erase demura bin
    if Demuramode ~= 0 then 

        if Demuramode == 1 then 
            --BinPath = SYS.GetScriptPath() .. "CSV/".. DemuaraBin1_Name
			BinPath = DemuraFilePath
        elseif Demuramode == 2 then 
            BinPath = SYS.GetScriptPath() .. "CSV/".. DemuaraBin2_Name
        elseif Demuramode == 3 then 
            BinPath = SYS.GetScriptPath() .. "CSV/".. DemuaraBin1_Name 
        else
            MSG.Error("Judge Demuramode NG, Demuramode: "..Demuramode)
        end
        MSG.Println("BinPath000 = "..BinPath) 
        
        StartAddr = DemuraBinStartAddr
        
        PWR.SetPwrOnOff(chn, POWER_TYPE_ELVDD, OFF);
        TIME.Delay(20);
        PWR.SetPwrOnOff(chn, POWER_TYPE_ELVSS, OFF);
        TIME.Delay(300)
        ret = EraseBin_Demura(BinPath, StartAddr)
    else
        MSG.Error("don't Erase")
		ret = 1
    end 
	--Demura Erase 使用完毕，关闭SPI
	GPIO.SetGpioOutOnOff(chn, 4, OFF)
    MSG.Println("F_DemuraClearExcute===========1111") 
	--os.remove('//opt//program//demura//Demura_File_1.bin') --删除前一个bin文件，否则不会更新
    os.remove(DemuraFilePath);
    MSG.Println("F_DemuraClearExcute===========2222") 
	TIME.Delay(20)
	--MSG.PRINTLN("WRITE START OK !!!")
	
	return ret
end

function F_DemuraBurnExcute()
	local chn = 1
    local BinPath = ""
    local I2CReadData = ""
    local StartAddr = 0x0
    local ret = 0
    local writeData = {}
    local dieID 
    CheckSumData = {}

    MSG.Println("F_DemuraBurnExcute =========== Start")
	
	B12.I2C.F_INIT_I2C()
	B12.I2C.F_I2C_WRITE({0x1F,0x11,0x01})
	
	B12.SPI.F_INIT_SPI()

	--0x66/0x99
    F_Software_Reset()
	
	writeData = {0x9F}
    local readLen = 3
    local FlashID = SPI.Read(chn, writeData, readLen)
    MSG.Println("Flash ID : %s", ADDP.Array2Hexstr(FlashID))
	if FlashID[1] == 0 or FlashID[1] == 0xFF then
        MSG.Error("read FlashID NG !")
        return 1
    end
	
--	B12.I2C.F_INIT_I2C()
--	B12.I2C.F_I2C_WRITE({0x1F,0x11,0x01})
--	TIME.Delay(300)
--	MSG.PRINTLN("1F11 SET OK!!!")

	
	-- burn demura bin
    if Demuramode ~= 0 then 
        if Demuramode == 1 then 
            BinPath = DemuraFilePath
        elseif Demuramode == 2 then 
            BinPath = SYS.GetScriptPath() .. "CSV/".. DemuaraBin2_Name
        elseif Demuramode == 3 then 
            BinPath = SYS.GetScriptPath() .. "CSV/".. DemuaraBin1_Name 
        else
            MSG.Error("Judge Demuramode NG, Demuramode: "..Demuramode)
        end 
        MSG.PRINTLN("BinPath123:"..BinPath);
        
        StartAddr = DemuraBinStartAddr
        
        PWR.SetPwrOnOff(chn, POWER_TYPE_ELVDD, OFF);
        TIME.Delay(20);
        PWR.SetPwrOnOff(chn, POWER_TYPE_ELVSS, OFF);
        TIME.Delay(300)
        
        WriteBin_Demura(BinPath, StartAddr)
    else
        MSG.Error("don't write demura bin!!!")
    end 
    
    if InitConfig ~= 0 or Demuramode ~= 0 then
        F_STEP_RESET()
        TIME.Delay(500)
        --F_PWR_ON()并没有开启TPVDD,相当于TPVDD保持拉低，重新开电时TCON会载入Flash数据
        F_POWER_ON()
        TIME.Delay(500)
        --B12.I2C.F_INIT_I2C()
	    --B12.I2C.F_I2C_WRITE({0x1F,0x11,0x01})
        B12.SPI.F_INIT_SPI()
        F_Software_Reset()
    end
	
    -- write demura Check code
    TIME.DELAY(3000)
    B12.I2C.F_INIT_I2C()
    --F_FLASH_EN_H()
    local readaddrlen = 2
    local readlen = 1
    local readbuf = {}

    --[[
    for i = 0, CheckSumLen-1 do
        local writedata = {}
        local tempaddr = CheckSumAddr + i
        while( (tempaddr&0xff) > 0) do
            table.insert( writedata, 1, tempaddr&0xff )
            tempaddr = tempaddr >> 8
        end
        table.insert( writedata, CheckSumData[i + 1] )
        F_I2C_WRITE(writedata)
    end
    TIME.DELAY(3000)
    ]]--
    --CheckSumReadAddr = 0xA9000
    readbuf = F_I2C_READ(readaddrlen, CheckSumReadAddr, readlen)    -- CheckSumReadAddr = 0x403A，Checksum校验结果寄存器地址
    MSG.PRINTLN("STRING111 = "..tostring(readbuf))
    MSG.PRINTLN("STRING222 = "..tostring(readbuf[1]))
    MSG.PRINTLN("STRING>>3 = "..tostring(readbuf[1]>>3))
    if ((readbuf[1] >> 3)&0x1) ~= 0 then 
        MSG.Error("checkSum comparison NG !!!")
        return 1
    else
        MSG.PRINTLN("checkSum comparison OK !!!")
    end
    if DemuramodeCode > 0 then
        if DemuramodeCode == 1 then     
            MSG.PRINTLN("Demura code M1")
            for i = 1, #DEMURAMODE1CODE do 
                F_I2C_WRITE(DEMURAMODE1CODE[i])
            end
            MSG.PRINTLN("Demura code M1 OK")   
        elseif DemuramodeCode == 2 then     
            MSG.PRINTLN("Demura code M2")
            for i = 1, #DEMURAMODE2CODE do 
                F_I2C_WRITE(DEMURAMODE2CODE[i])
            end 
            MSG.PRINTLN("Demura code M2 OK")
		elseif DemuramodeCode == 3 then
            MSG.PRINTLN("Demura code Enable")
            F_I2C_WRITE({0x15,0xEC,0xC4})
            MSG.PRINTLN("Demura code Enable OK")
        else
            MSG.Error("don't down demura code")
        end 
    end
    
	--Demura烧录使用完毕，关闭SPI
	GPIO.SetGpioOutOnOff(chn, 4, OFF)
	--Checksum使用完毕，关闭I2C
	GPIO.SetGpioOutOnOff(chn, 2, OFF)
	GPIO.SetGpioOutOnOff(chn, 3, OFF)
    --[[
    --Demura烧录使用完毕，关闭SPI
	GPIO.SetGpioOutOnOff(chn, 10, OFF)
	--Checksum使用完毕，关闭I2C
	GPIO.SetGpioOutOnOff(chn, 9, OFF)
	--GPIO.SetGpioOutOnOff(chn, 3, OFF)
	]]--
	MSG.PRINTLN("Demura burn OK")
		
	return ret
end

function F_all()
	
	--F_WriteInitBin()
	TIME.Delay(100)
	F_DemuraClearExcute()
	TIME.Delay(100)
	F_DemuraBurnExcute()
end

function Reload()
	B12.I2C.F_INIT_I2C()
	TIME.Delay(100)
	for i = 1, #DEMURAMODE1CODE do  
		B12.I2C.F_I2C_WRITE(DEMURAMODE1CODE[i])
		TIME.Delay(10)
	end
	MSG.PRINTLN("Demura code  OK")   
end

function ReloadColor()
	B12.I2C.F_INIT_I2C()
	TIME.Delay(100)
	for i = 1, #DEMURAMODE1CODE do  
		B12.I2C.F_I2C_WRITE(DEMURAMODE1CODE[i])
		TIME.Delay(10)
	end
	MSG.PRINTLN("Demura Color Code  OK")   
end

function ReloadMono()
	B12.I2C.F_INIT_I2C()
	TIME.Delay(100)
	for i = 1, #DEMURAMODE2CODE do  
		B12.I2C.F_I2C_WRITE(DEMURAMODE2CODE[i])
		TIME.Delay(10)
	end
	MSG.PRINTLN("Demura Mono Code  OK")   
end
