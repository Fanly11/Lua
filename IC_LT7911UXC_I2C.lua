--[[
************************************************************************
[版 本] V1.0
[修改原因]  初稿
[修改内容]
[厂商项目] 
[组件版本] 
[修改人 ] 
[日 期] 
************************************************************************
--]]


SUCCESS    = 0;
FAILED    = 1;


local FW_FileName = "LT_SSC2.5%30K_10B_20231012_V0x42.bin";

RT_FALSE = false
RT_TRUE  = true
LT7911UXC_FW_AREA_SIZE = 64 * 1024


function Set_DataResolution(tb, startpos, length)

    local tb2 = {nil}
    if #tb >= (startpos + length -1) then
        for i = 1, length do
            tb2[i] = tb[i + startpos - 1]
        end
    else
        -- log("length error")
    end

    return tb2

end


function Memcpy(tb1, tb2, size)

    if #tb1 < size or #tb2 < size then
        MSG.Println("******data length error !")
        return false
    end
    for i = 1,size do
        if(tb1[i] ~= tb2[i]) then
            MSG.Println("******data memcpy error !")
            return FAILED
        end
    end
    MSG.Println("******data memcpy OK !")
    return SUCCESS

end


function print_tb(i,tb)

    local strLog = i .. ":"
    for i=1,#tb do
        strLog = strLog .. string.format("%02x,",tb[i])
    end

    MSG.Println(strLog)
end



function ReadBinaryFile(filename)

    local f
    local block = 8
    local BinaryFileTb = {nil}

    local luaPath = SYS.GetScriptPath()
    local filePath = string.format("%sCSV/%s", luaPath, filename); 
    f = assert(io.open(filePath, "rb"))

    while true do
        local bytes = f:read(block)

        if not bytes then
            break
        end

        for b in string.gmatch(bytes, ".") do
            local str = string.format("%02X ", string.byte(b))
            table.insert(BinaryFileTb,tonumber(str,16))
        end

    end
    f:close()

    return BinaryFileTb, #BinaryFileTb

end



function BitsReverse(inVal, bits)

    local outVal = 0

    for i=1,bits do

        if (inVal & (1<<(i-1)))== (1<<(i-1)) then
            outVal = outVal | (1<<(bits-i))
        end

    end

    return outVal

end



function GetCRC(typeS, buf, bufLen)

    local width = typeS.Width
    local poly  = typeS.Poly
    local crc   = typeS.CrcInit
    local xorout = typeS.XorOut
    local refin = typeS.RefIn
    local refout = typeS.RefOut

    local n
    local bits
    local data
    local i

    if width < 8 then
        n    = 0
        crc  =  crc << (8 - width)
        bits = 0x80
        poly = poly << (8 - width)
    else
        n    = width - 8
        crc  = crc 
        bits = 1 << (width - 1)
        poly = poly
    end

    for i=1,#buf do

        data = buf[i]
        if refin == RT_TRUE then
            data = BitsReverse(data,8)
        end
        crc = (crc~(data<<n))&0xffffffff

        for j=1,8 do
            if (crc & bits) == bits then
                crc = (crc << 1)~poly
            else
                crc = crc << 1
            end
        end
    end

    if width < 8 then
        crc = crc >> (8-width)
    end

    if refout == RT_TRUE then
        crc = BitsReverse(crc, width)
    end
    crc = crc ~ xorout

    return (crc & ((2<<(width-1))-1))

end


function lt7911uxc_get_crc(upgradeData, length)

    local typeS = {
        Width = 8,
        Poly  = 0x31,
        CrcInit = 0,
        XorOut = 0,
        RefIn = RT_FALSE,
        RefOut = RT_FALSE,
    }

    local crc_size = LT7911UXC_FW_AREA_SIZE - 1

    local default_val = {0xFF}

    typeS.CrcInit = GetCRC(typeS, upgradeData, length)
    crc_size = crc_size - length

    for i = crc_size,1,-1 do
        typeS.CrcInit = GetCRC(typeS, default_val, 1)
    end

    return typeS.CrcInit
end



function Configure_Para()

    B12.I2C.F_I2C_WRITE1({0xff, 0xe0})
    B12.I2C.F_I2C_WRITE1({0xee, 0x01})
    B12.I2C.F_I2C_WRITE1({0x5e, 0xc1})
    B12.I2C.F_I2C_WRITE1({0x58, 0x00})
    B12.I2C.F_I2C_WRITE1({0x59, 0x50})
    B12.I2C.F_I2C_WRITE1({0x5a, 0x10})
    B12.I2C.F_I2C_WRITE1({0x5a, 0x00})
    B12.I2C.F_I2C_WRITE1({0x58, 0x21})

end


function Block_Erase(addr)

    --0x000000 ~ 0x00FFFF 64K
    --0x000000
    B12.I2C.F_I2C_WRITE1({0x5a, 0x04})
    B12.I2C.F_I2C_WRITE1({0x5a, 0x00})
    B12.I2C.F_I2C_WRITE1({0x5b, 0x00})
    B12.I2C.F_I2C_WRITE1({0x5c, 0x00})
    B12.I2C.F_I2C_WRITE1({0x5d, 0x00})
    B12.I2C.F_I2C_WRITE1({0x5a, 0x01})
    B12.I2C.F_I2C_WRITE1({0x5a, 0x00})
    TIME.Delay(600)

    --0x008000
    B12.I2C.F_I2C_WRITE1({0x5a, 0x04})
    B12.I2C.F_I2C_WRITE1({0x5a, 0x00})
    B12.I2C.F_I2C_WRITE1({0x5b, 0x00})
    B12.I2C.F_I2C_WRITE1({0x5c, 0x80})
    B12.I2C.F_I2C_WRITE1({0x5d, 0x00})
    B12.I2C.F_I2C_WRITE1({0x5a, 0x01})
    B12.I2C.F_I2C_WRITE1({0x5a, 0x00})
    TIME.Delay(600)

end


function WREN()

    B12.I2C.F_I2C_WRITE1({0xff, 0xe1})
    B12.I2C.F_I2C_WRITE1({0x03, 0x2e})
    B12.I2C.F_I2C_WRITE1({0x03, 0xee})
    B12.I2C.F_I2C_WRITE1({0xff, 0xe0})
    B12.I2C.F_I2C_WRITE1({0x5a, 0x04})
    B12.I2C.F_I2C_WRITE1({0x5a, 0x00})

end


function I2C_to_FIFO(cmd, data)

    B12.I2C.F_I2C_WRITE1({0x5e, cmd })   --0xdf/0xC0
    B12.I2C.F_I2C_WRITE1({0x5a, 0x20})
    B12.I2C.F_I2C_WRITE1({0x5a, 0x00})
    B12.I2C.F_I2C_WRITE1({0x58, 0x21})

    --for i=1,#data do
    --    B12.I2C.F_I2C_WRITE1({0x59, data[i]})
    --end
    B12.I2C.F_I2C_WRITE1({0x59, table.unpack(data)})

end


function FIFO_to_Flash(addr)

    B12.I2C.F_I2C_WRITE1({0x5b, (addr>>16)&0xff})
    B12.I2C.F_I2C_WRITE1({0x5c, (addr>>8 )&0xff})
    B12.I2C.F_I2C_WRITE1({0x5d, addr&0xff})
    B12.I2C.F_I2C_WRITE1({0x5a, 0x10})
    B12.I2C.F_I2C_WRITE1({0x5a, 0x00})

end


function Flash_to_FIFO(addr)

    B12.I2C.F_I2C_WRITE1({0x5e, 0x5f})
    B12.I2C.F_I2C_WRITE1({0x5a, 0x20})
    B12.I2C.F_I2C_WRITE1({0x5a, 0x00})

    B12.I2C.F_I2C_WRITE1({0x5b, (addr>>16)&0xff})
    B12.I2C.F_I2C_WRITE1({0x5c, (addr>>8 )&0xff})
    B12.I2C.F_I2C_WRITE1({0x5d, addr&0xff})
    B12.I2C.F_I2C_WRITE1({0x5a, 0x10})
    B12.I2C.F_I2C_WRITE1({0x5a, 0x00})


end

function FIFO_to_I2C(readlen)

    local buf ={}
    B12.I2C.F_I2C_WRITE1({0x58, 0x21})
    buf = B12.I2C.F_I2C_READ1(1, 0x5f, readlen)
    return buf
end

function WRDI()

    B12.I2C.F_I2C_WRITE1({0x5a, 0x08})
    B12.I2C.F_I2C_WRITE1({0x5a, 0x00})

end


function write_pramboot(bin, length)

    local addr = 0
    local writemaxlen = 32
    local writedata = {}
    local writelen = 0
    local writetimes = 1
    local data_pos = 1
    local addtb = {}

    MSG.Println("write_pramboot Start")

    while length > 0 do
        if length <= writemaxlen then
            writelen = length
        else
            writelen = writemaxlen
        end
        MSG.Println("write times: %d, addr : 0x%04X, writelen : %d", writetimes, addr, writelen)

        writedata = {}
        writedata = Set_DataResolution(bin, data_pos, writelen)


		if #writedata ~= writemaxlen then   --写入的数据不够32，补0下FF
        
            for i = (#writedata) + 1, writemaxlen do
                writedata[i] = 0xFF
            end
        end



        WREN()
        I2C_to_FIFO(0xdf, writedata)
        FIFO_to_Flash(addr)


        length = length - writelen
        addr = addr + writelen
        writetimes = writetimes + 1
        data_pos = data_pos + writelen
    end

end


function Write_CRC()

    local bin, length = ReadBinaryFile(FW_FileName)
    local crc = lt7911uxc_get_crc(bin, length)

    Configure_Para()
    Block_Erase()

    WREN()
    I2C_to_FIFO(0xc0,{crc})
    FIFO_to_Flash(0x00FFFF)

    WRDI()
end

function Read_FW(length)

    local addr = 0
    local readmaxlen = 32
    local readdata = {}
    local readlen = 0
    local readtimes = 1
    local data_pos = 1
    local addtb = {}

    B12.I2C.F_INIT_I2C1()

    Configure_Para()

    while length > 0 do
        if length <= readmaxlen then
            readlen = length
        else
            readlen = readmaxlen
        end
        MSG.Println("read times: %d, addr : 0x%04X, readlen : %d", readtimes, addr, readlen)

        readdata = {}

        Flash_to_FIFO(addr)
        readdata = FIFO_to_I2C(32)

        print_tb(readtimes,readdata)

        length = length - readlen
        addr = addr + readlen
        readtimes = readtimes + 1

    end

    WRDI()

end

function Read_CRC()

    B12.I2C.F_INIT_I2C1()
    Configure_Para()
    Flash_to_FIFO(0x00ffff)
    local buf = FIFO_to_I2C(1)
    MSG.Println("len = " .. #buf)
    MSG.Println("read crc = 0x%02x ", buf[1])
    WRDI()

end

function Read_FW1()

    local addr = 0
    local readmaxlen = 32
    local readdata = {}
    local readlen = 0
    local readtimes = 1
    local data_pos = 1
    local addtb = {}
    
    local binPath = string.format("%sCSV/%s", SYS.GetScriptPath(), FW_FileName)
    
    local fread = io.open(binPath, "rb");
    local length = fread:seek("end");
    fread:seek("set");
    fread:close();
    
    local ReadfilePath = string.gsub(binPath,"%.bin",string.format("-%s-read.bin",os.date("%m_%d-%H_%M_%S")))
    MSG.Println("ReadFilePath = " .. ReadfilePath)
		
	local freadRead = io.open(ReadfilePath, "wb");
	
    
    local str = "";
    
    B12.I2C.F_INIT_I2C1()

    Configure_Para()

    while length > 0 do
        if length <= readmaxlen then
            readlen = length
        else
            readlen = readmaxlen
        end
        --MSG.Println("read times: %d, addr : 0x%04X, readlen : %d", readtimes, addr, readlen)

        readdata = {}
		
        Flash_to_FIFO(addr)
        readdata = FIFO_to_I2C(32)
        
        for i = 1,#readdata do
           
            if readdata[i] == 0 then
                str = str .. "\00"
            else
                str = str .. string.char(readdata[i]) 
            end
           
        end
        
		if readtimes == 1 then
			print_tb(readtimes,readdata)
			MSG.Println(str)
		end
			

        length = length - readlen
        addr = addr + readlen
        readtimes = readtimes + 1

    end

    WRDI()

    
	MSG.Println("str length = " .. #str)
	
    freadRead:write(str)
    freadRead:close()
	
	TIME.Delay(1000)
	MSG.Println("Read_FW1 bin end..")
end

function Read_FW2()

    local addr = 0
    local readmaxlen = 32
    local readdata = {}
    local readlen = 0
    local readtimes = 1
    local data_pos = 1
    local addtb = {}
    
    local binPath = string.format("%sCSV/%s", SYS.GetScriptPath(), FW_FileName)
    
    local fread = io.open(binPath, "rb");
    local length = fread:seek("end");
    fread:seek("set");
    fread:close();
    
    local ReadfilePath = string.gsub(binPath,"%.",string.format("_%s_read.",os.date("%m-%d-%H-%M-%S")))
    local freadRead = io.open(ReadfilePath, "wb");
    
    local str = "";
    
    B12.I2C.F_INIT_I2C1()

    Configure_Para()

    while length > 0 do
        if length <= readmaxlen then
            readlen = length
        else
            readlen = readmaxlen
        end
        MSG.Println("read times: %d, addr : 0x%04X, readlen : %d", readtimes, addr, readlen)

        readdata = {}

        Flash_to_FIFO(addr)
        readdata = FIFO_to_I2C(32)
        
        for i = 1,#readdata do
           
            if readdata[i] == 0 then
                str = str .. "\00"
            else
                str = str .. string.char(readdata[i]) 
            end
           
        end
        

        print_tb(readtimes,readdata)

        length = length - readlen
        addr = addr + readlen
        readtimes = readtimes + 1

    end

    WRDI()
    
    
    freadRead:write(str)
    freadRead:close()
end


-- 更新UXC code
function Update_UXC_Firmware()   

    MSG.Println("write bin start..")

    local ret = 0
    local bin, length = ReadBinaryFile(FW_FileName)
	local startTime = socket.gettime()

    if length <= 0 then
        MSG.Error("bin len = 0")
        return 1
    end

    local crc = lt7911uxc_get_crc(bin, length)

    B12.I2C.F_INIT_I2C1()

    Configure_Para()

    Block_Erase()

    write_pramboot(bin, length)


    MSG.Println("write crc = 0x%02x", crc)
    WREN()
    I2C_to_FIFO(0xc0,{crc})
    FIFO_to_Flash(0x00FFFF)

    WRDI()
	
    
    --get time and version
    B12.I2C.F_I2C_WRITE1({0x58, 0x21})
    local buf = B12.I2C.F_I2C_READ1(1, 0x80, 5)
    MSG.Println("Data : %x%x.%x.%x",buf[1],buf[2],buf[3],buf[4])
    MSG.Println("Version : %02x",buf[5])
    
    local endTime = socket.gettime()
	MSG.Println("Update_UXC_Firmware... end, runtime : %.2f", endTime - startTime)

    MSG.Println("write bin end..")
    return ret

end

function Read_UXC_Version()
	
    B12.I2C.F_INIT_I2C1()
	
    B12.I2C.F_I2C_WRITE1({0x58, 0x21})
	
    local buf = B12.I2C.F_I2C_READ1(1, 0x80, 5)
	MSG.Println("3333")
--    MSG.Println("Data : %x%x.%x.%x",buf[1],buf[2],buf[3],buf[4])
--    MSG.Println("UXC Version : %x",buf[5])
	MSG.Println("UXC Version : %02x",buf[4])
	
	if (buf[4] == 0x01) then
        
            --ret = 1
            MSG.Println("Check UXC Version: OK, Version : %02x",buf[4])
            else
            MSG.Error("Check UXC Version: NG, Version : %02x",buf[4])

        
	end

end