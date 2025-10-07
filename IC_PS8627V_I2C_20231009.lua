
-- For PS8627V Flash 
local socket = require("socket")

local SIZE_256K = 0x40000
local SIZE_64K = 0x10000
local SIZE_4K = 0x1000
local SIZE_256 = 0x100
local SIZE_128 = 0x80
-- PS8627V Definition.
-- local PS8627V_I2C_BURST_SIZE = 32
-- local PS8627V_POLLING_MAX_SPI = 20


local PS8627V_INDEX_OF_BANK0 = 0
local PS8627V_INDEX_OF_BANK1 = 1
local PS8627V_INDEX_OF_BANK2 = 2
local PS8627V_INDEX_OF_BANK3 = 3

local PS8627V_SPI_ROM_SIZE  = SIZE_256K
local PS8627V_SPI_BANK_SIZE  = SIZE_64K
local PS8627V_SPI_SECTOR_SIZE = SIZE_4K

local PS8627V_SPI_READ_BURST_SIZE = SIZE_256
local PS8627V_SPI_WRITE_BURST_SIZE = 12--8

local PS8627V_SPI_ADDRESS_BANK0  = 0x00000000
local PS8627V_SPI_ADDRESS_BANK1  = 0x00010000
local PS8627V_SPI_ADDRESS_BANK2  = 0x00020000
local PS8627V_SPI_ADDRESS_BANK3  = 0x00030000

local PS8627V_SPI_ADDRESS_SPI_REGISTER_BLOCK = 0x00008000
local PS8627V_SPI_ADDRESS_BOOT_DATA          = 0x0000F000

local PS8627V_SPI_COMMAND_SECTOR_ERASE = 0x20
local PS8627V_SPI_COMMAND_WRITE_ENABLE = 0x06
local PS8627V_SPI_COMMAND_WRITE = 0x02
local PS8627V_SPI_COMMAND_WRITE_STATUS_REGISTER_ENABLE = 0x01 

-- local PS8627V_SPI_BURST_SIZE = 16
local PS8627V_WAIT_SPI_ROM_POLLING_MAX = 1024

local PS8627V_MAX_SIZE_OF_EDID = SIZE_128

-- I2c Slave Address.
-- PS8627V_I2C_SLAVE_ADDRESS ( 0x10 )
local DevAddr = 0x08
--SPI parameter for bank.
local PS8627V_SPI_BANK_INDEX_BOOTDATA     = PS8627V_INDEX_OF_BANK0
local PS8627V_SPI_SIZE_BOOTDATA     = PS8627V_SPI_BANK_SIZE

local PS8627V_SPI_BANK_INDEX_FIRMWARE  = PS8627V_INDEX_OF_BANK0
local PS8627V_SPI_SIZE_FIRMWARE        = PS8627V_SPI_BANK_SIZE 

--设置0xFF的数量，Check写入如下数量的0xFF值后停止继续写入。
local ENDCHAR_MAX = 64

local function usrLog(formatstring, ...)
    --MSG.Println(formatstring, ...)
    --print(string.format(formatstring, ...))
    --print(string.format("[%.3f]", socket.gettime())..string.format(formatstring, ...))  --串口打印
end



local function ReadBinFile(binPath)

    local fread = io.open(binPath, "rb");
    local size = fread:seek("end");
    fread:seek("set");
    local readdata = fread:read(size);
    fread:close();

    local filedata = {};

    filedata = {string.byte(readdata, 1, size)}
    return filedata, size
end



local function DWORD_GET_BYTE(word, b)
    return (word >> (b * 8)) & 0xFF
end

local function BIT_SET(DATA, BIT) 
    return DATA | (1 << BIT) 
end

local function BIT_CLEAR(DATA, BIT) 
    return DATA & ~( 1 << BIT ) 
end


local function PS8627V_Write(Page, Offset, writeData, DataBufferSize)

    local ret = true
    local wOffset = Page * SIZE_256 + Offset -- WORD
    local IIC_CH = 2
    local addrLen = 2
    local WRITE_LEN = #writeData
    local WRITE_UNIT = #writeData

    --local nret = GPIO.I2CWrite(IIC_CH, DevAddr, addrLen, wOffset, WRITE_LEN, WRITE_UNIT, writeData)
    local nret = I2C.WriteI2C(IIC_CH, DevAddr, addrLen, wOffset, WRITE_LEN, WRITE_UNIT, writeData)

    if nret ~= 0 then
        MSG.Error("flase Write I2C")
        MSG.Error(nret)
        --ret = false
        ret = true
    end


    --usrLog("Write Addr 0x%04X ==> %s, size : %d", wOffset, ADDP.Array2Hexstr(writeData), DataBufferSize)
    return ret
end

local function PS8627V_Read(Page, Offset, readLen)

    local wOffset = Page * SIZE_256 + Offset
    local ret = true
    local IIC_CH = 2
    local READ_LEN = readLen
    local READ_UNIT = readLen
    local readData = {}
    local addrLen = 2
    --readData = GPIO.I2CReadNoStop(IIC_CH, DevAddr, addrLen, wOffset, READ_LEN, READ_UNIT)
    readData = I2C.ReadI2C(IIC_CH, DevAddr, addrLen, wOffset, READ_LEN, READ_UNIT)
    
--    for i = 1, readLen do
--        readData[i] = 0x00
--    end

    MSG.Println("Read Addr 0x%04X ==> %s, size : %d", wOffset, ADDP.Array2Hexstr(readData), readLen)
    return ret, readData
end


local function PS8627V_WriteByte(Page, Offset, Data)
    local writeData = {}
    writeData[1] = Data
    return PS8627V_Write(Page, Offset, writeData, 1)

end

local function PS8627V_ReadByte(Page, Offset)
    local data = 0xFF
    local ret, readData = PS8627V_Read(Page, Offset, 1)
    if #readData > 0 then
        data = readData[1]
    end
    return ret, data
end

local function PS8627V_SPIResetInterface()

    local bStatus;
    for cnt = 1, 1 do
        bStatus = PS8627V_WriteByte(2, 0x15, 0x80);
        if not bStatus then
            break
        end
        bStatus = PS8627V_WriteByte(2, 0x15, 0x00);
        if not bStatus then
            break
        end
        bStatus = PS8627V_WriteByte(2, 0x2F, 0x80);
        if not bStatus then
            break
        end
    end
    return bStatus;
end

local function PS8627V_EnableMPU()

    local bStatus;

    bStatus = PS8627V_WriteByte(2, 0xBC, 0x00);

    return bStatus;
end

local function PS8627V_DisableMPU()

    local bStatus = true

    bStatus = PS8627V_WriteByte(2, 0x15, 0xA0);
    bStatus = PS8627V_WriteByte(2, 0x15, 0x00);
    bStatus = PS8627V_SPIResetInterface();
    return bStatus;
end


local function PS8627V_ResetI2cSpi()

    local bStatus = true

    bStatus = PS8627V_WriteByte(2, 0x03, 0x80);
    bStatus = PS8627V_WriteByte(2, 0x03, 0x00);

    return bStatus;
end


local function PS8627V_SPIWriteCommand(SpiCommand, DataBufferSpiCommandParameter, DataBufferSizeSpiCommandParameter)

    local bStatus = true
    local index = 0
    local count = 0
    --usrLog("PS8627V_SPIWriteCommand ... start")
    for cnt = 1, 1 do
        bStatus = PS8627V_WriteByte(2, 0x2F, 0x00 );
        if not bStatus then
            break
        end

        bStatus = PS8627V_WriteByte(2, 0x28, SpiCommand);
        if not bStatus then
            break
        end

        for index = 1, DataBufferSizeSpiCommandParameter do
            bStatus = PS8627V_WriteByte(2, 0x28, DataBufferSpiCommandParameter[index]);
            if not bStatus then
                break
            end  
        end
        if not bStatus then
            break
        end
        bStatus = PS8627V_WriteByte(2, 0x2F, 0x00);
        if not bStatus then
            break
        end   

        count = ( DataBufferSizeSpiCommandParameter + 1 ) / 4;

        if ( ( DataBufferSizeSpiCommandParameter + 1 ) % 4 > 0 ) then

            count = count +1
        end

        if ( count > 16 ) then
            count = 16;
        end
        for index = 1, count do
            bStatus = PS8627V_WriteByte(2, 0x29, 0x00);
            if not bStatus then
                break
            end    
        end
        if not bStatus then
            break
        end 
        bStatus = PS8627V_WriteByte(2, 0x2D, DataBufferSizeSpiCommandParameter);
        if not bStatus then
            break
        end 

        bStatus = PS8627V_WriteByte(2, 0x2E, 0x01 ); -- Write
        if not bStatus then
            break
        end 

        bStatus = PS8627V_WriteByte(2, 0x2C, 0x15 );
        if not bStatus then
            break
        end   

    end

    return bStatus;

end

local function PS8627V_SPIReadCommand(SpiCommand, DataBufferSpiCommandParameter, DataBufferSizeSpiCommandParameter, DataBufferSizeRead)

    local bStatus = true
    local index = 0
    local count = 0
    local byteData = 0x00
    local dataBufferTemp = {}
    local DataBufferRead = {}
--    MSG.Println("PS8627V_SPIReadCommand ... start")
    for cnt = 1, 1 do
        bStatus = PS8627V_WriteByte(2, 0x2F, 00);
        if not bStatus then
            break
        end

        bStatus = PS8627V_WriteByte(2, 0x28, SpiCommand);
        if not bStatus then
            break
        end
        for index = 1, DataBufferSizeSpiCommandParameter do
            bStatus = PS8627V_WriteByte(2, 0x28, DataBufferSpiCommandParameter[index]);
            if not bStatus then
                break
            end   
        end

        bStatus = PS8627V_WriteByte(2, 0x2F, 0x00);
        if not bStatus then
            break
        end     

        count = (DataBufferSizeSpiCommandParameter + 1) / 4;
        if ((DataBufferSizeSpiCommandParameter + 1 ) % 4 > 0) then
            count = count + 1
        end
        if (count > 16) then
            count = 16;
        end

        for index = 1, count do
            bStatus = PS8627V_WriteByte(2, 0x29, 0x00);
            if not bStatus then
                break
            end 
        end
        if not bStatus then
            break
        end 

        bStatus = PS8627V_WriteByte(2, 0x2A, 0x00);
        if not bStatus then
            break
        end 

        bStatus = PS8627V_WriteByte(2, 0x2D, DataBufferSizeSpiCommandParameter + ((DataBufferSizeRead - 1 ) << 4)); -- Length.
        if not bStatus then
            break
        end 

        bStatus = PS8627V_WriteByte(2, 0x2C,  0x01);
        if not bStatus then
            break
        end  

        bStatus, byteData = PS8627V_ReadByte(2, 0x2C);
        local timeout = 1
        while(byteData & 0x01 == 0x01) do
            bStatus, byteData = PS8627V_ReadByte(2, 0x2C);
            timeout = timeout + 1
            if timeout > PS8627V_WAIT_SPI_ROM_POLLING_MAX then
                bStatus = false
                break
            end
        end
        if not bStatus then
            break
        end 
        -- Read Data.
        --dataBufferTemp = DataBufferRead;
        for index = 1, DataBufferSizeRead do
            bStatus, DataBufferRead[index] = PS8627V_ReadByte(2, 0x2B);
            if not bStatus then
                break
            end  
            --dataBufferTemp = dataBufferTemp + 1
        end  
    end

    return bStatus, DataBufferRead
end

local function PS8627V_WaitSpiRomReady()

    local bStatus = true
    local byteData = 0x00
    local pollingCount1 = 0 
    local pollingCount2 = 0 
    local pollingCount3 = 0     

    for cnt = 1, 1 do
        bStatus, byteData = PS8627V_ReadByte(2, 0x2C);
        if not bStatus then
            break
        end

        pollingCount1 = 0;
        while (byteData & 0x01 == 0x01) do
            bStatus, byteData = PS8627V_ReadByte(2, 0x2C);
--            bStatus, byteData = PS8627V_ReadByte(2, 0x2B);
            if not bStatus then
                break
            end

            pollingCount1 = pollingCount1 + 1
            if ( pollingCount1 > PS8627V_WAIT_SPI_ROM_POLLING_MAX ) then
                bStatus = false;
                break
            end
        end
        if not bStatus then
            break
        end

        byteData = 0x01;
        pollingCount2 = 0;
        while (byteData & 0x01 == 0x01) do
            bStatus = PS8627V_WriteByte(2, 0x28, 0x05);
            if not bStatus then
                break
            end

            bStatus = PS8627V_WriteByte(2, 0x2D, 0x00);
            if not bStatus then
                break
            end

            bStatus = PS8627V_WriteByte(2,  0x2C, 0x01 );
            if not bStatus then
                break
            end

            bStatus, byteData = PS8627V_ReadByte(2,  0x2C);
            if not bStatus then
                break
            end

            pollingCount3 = 0;
            while (byteData & 0x01 == 0x01) do

                bStatus, byteData = PS8627V_ReadByte(2, 0x2C);
                if not bStatus then
                    break
                end
                pollingCount3 = pollingCount3 + 1
                if ( pollingCount3 > PS8627V_WAIT_SPI_ROM_POLLING_MAX ) then
                    bStatus = false;
                    break
                end
                bStatus, byteData = PS8627V_ReadByte(2, 0x2B);
                if not bStatus then
                    break
                end
                pollingCount2 = pollingCount2 + 1
                if ( pollingCount2 > PS8627V_WAIT_SPI_ROM_POLLING_MAX ) then
                    bStatus = false;
                    break
                end      
            end
            if not bStatus then
                break
            end
        end
        if not bStatus then
            break
        end
    end


    return bStatus;
end

local function PS8627V_SPIWriteEnable()
    local bStatus = false

    bStatus = PS8627V_SPIWriteCommand(PS8627V_SPI_COMMAND_WRITE_ENABLE, nil, 0);

    return bStatus;   
end

local function PS8627V_SPISectorErase(Addr24, Addr16)

    local bStatus = false
    local dataBuffer = {} --3
    
    MSG.Println("PS8627V_SPISectorErase ... start")
    for cnt = 1, 1 do
        bStatus = PS8627V_SPIWriteEnable();
        if not bStatus then
            break
        end

    MSG.Println("PS8627V_start")

        dataBuffer[1] = Addr24;
        dataBuffer[2] = Addr16;    
        dataBuffer[3] = 0;    
        bStatus = PS8627V_SPIWriteCommand(PS8627V_SPI_COMMAND_SECTOR_ERASE, dataBuffer, 3);
        if not bStatus then
            break
        end
        TIME.Delay(10)
        bStatus = PS8627V_WaitSpiRomReady();
        if not bStatus then
            break
        end
    end

    return bStatus;
end

local function PS8627V_SPIWriteStatusRegister(StatusRegister)
    local bStatus = 0
    MSG.Println("PS8627V_SPIWriteStatusRegister ... start")
    MSG.Println("StatusRegister : 0x%02X", StatusRegister)
    bStatus = PS8627V_SPIWriteCommand( PS8627V_SPI_COMMAND_WRITE_STATUS_REGISTER_ENABLE, {StatusRegister}, 1);

    return bStatus;
end

local function PS8627V_SPIReadStatusRegister()

    local bStatus = true
    local readData = {}
    local StatusRegister = 0
    
    MSG.Println("PS8627V_SPIReadStatusRegister ... start")
    for cnt = 1, 1 do
        bStatus, readData = PS8627V_SPIReadCommand(PS8627V_SPI_COMMAND_WRITE_STATUS_REGISTER_ENABLE, nil, 0, 1);
        if not bStatus then
            break
        end
        StatusRegister = readData[1];  -- ???
    end

    return bStatus, StatusRegister
end

local function PS8627V_DataProgram(SpiAddress, DataBuffer, DataBufferSize, EndCharNum)

    local bStatus = false
    local index = 0
    local count = 0
    local dataBuffer0xFF = {}

    --usrLog("PS8627V_DataProgram ... start")
    for i = 1, DataBufferSize do
        dataBuffer0xFF[i] = 0xFF
    end

    for cnt = 1, 1 do
        bStatus = PS8627V_SPIWriteEnable();
        if not bStatus then
            break
        end
        bStatus = PS8627V_WriteByte(2, 0x2F, 0x00);
        if not bStatus then
            break
        end
        -- Single Mode.
        bStatus = PS8627V_WriteByte(2, 0x28, 0x02 );
        if not bStatus then
            break
        end
        -- Address.
        bStatus = PS8627V_WriteByte(2, 0x28, DWORD_GET_BYTE(SpiAddress, 2));
        if not bStatus then
            break
        end
        bStatus = PS8627V_WriteByte(2, 0x28, DWORD_GET_BYTE(SpiAddress, 1));
        if not bStatus then
            break
        end
        bStatus = PS8627V_WriteByte(2, 0x28, DWORD_GET_BYTE(SpiAddress, 0));
        if not bStatus then
            break
        end   
        for index = 1, DataBufferSize do
            --MSG.Debug("DataBufferSize:"..DataBufferSize[index])
            if DataBuffer[index] == 0xFF then
                EndCharNum = EndCharNum + 1
            else
                EndCharNum = 0
            end
            bStatus = PS8627V_WriteByte(2, 0x28, DataBuffer[index]);
            if not bStatus then
                break
            end  
        end
        
        if (( DataBufferSize % 4 ) > 0) then
            count = ( DataBufferSize // 4 ) + 1;
        else
            count = ( DataBufferSize / 4 );
        end
        if ( count > 16 ) then
            count = 16;
        end
        bStatus = PS8627V_WriteByte(2, 0x2F, 0x00);
        if not bStatus then
            break
        end 
        bStatus = PS8627V_WriteByte(2, 0x29, 0x00);
        if not bStatus then
            break
        end
        
        for index = 1, count do
            bStatus = PS8627V_WriteByte(2, 0x29, 0x00)
            if not bStatus then
                break
            end
        end
        if not bStatus then
            break
        end
        bStatus = PS8627V_WriteByte(2, 0x2D, (4 + DataBufferSize - 1));
        if not bStatus then
            break
        end
        bStatus = PS8627V_WriteByte(2, 0x2E, 0x01);
        if not bStatus then
            break
        end
        bStatus = PS8627V_WriteByte(2, 0x2C, 0x15);
        if not bStatus then
            break
        end
        bStatus = PS8627V_WaitSpiRomReady();
        if not bStatus then
            break
        end
    end

    return bStatus, EndCharNum;
end

local function PS8627V_EnableWrite(IndexOfBank)

    local bStatus = false
    local spiRomStatusRegister = 0x00
    local message = ""
    
    MSG.Println("PS8627V_EnableWrite ... start")
    MSG.Println("IndexOfBank : %d", IndexOfBank)
    for cnt = 1, 1 do
        bStatus = PS8627V_DisableMPU();
        if not bStatus then
            break
        end

        bStatus = PS8627V_SPIWriteEnable();
        if not bStatus then
            break
        end

        bStatus, spiRomStatusRegister = PS8627V_SPIReadStatusRegister();
        if not bStatus then
            break
        end
        MSG.Println("spiRomStatusRegister :0x%02X", spiRomStatusRegister)
        -- W25Q20CL - Status Register.
        --
        -- 7    6    5   4   3   2   1   0
        -- SRP0 SEC  TB  BP2 BP1 BP0 WEL BUSY
        --
        spiRomStatusRegister = BIT_CLEAR(spiRomStatusRegister, 7);  -- SRP0 = 0
        spiRomStatusRegister = BIT_CLEAR(spiRomStatusRegister, 6);  -- SECP = 0
        spiRomStatusRegister = BIT_CLEAR(spiRomStatusRegister, 5);  -- TB = 0
        spiRomStatusRegister = BIT_CLEAR(spiRomStatusRegister, 4);  -- BP2 = 0
        spiRomStatusRegister = BIT_CLEAR(spiRomStatusRegister, 3);  -- BP1 = 0
        spiRomStatusRegister = BIT_CLEAR(spiRomStatusRegister, 2);  -- BP0 = 0

        bStatus = PS8627V_SPIWriteStatusRegister(spiRomStatusRegister);
        if not bStatus then
            break
        end
        -- Wait until SPI module ready
        bStatus = PS8627V_WaitSpiRomReady();
        if not bStatus then
            break
        end
        bStatus = true;
    end

    return bStatus;

end

local function PS8627V_DisableWrite(Addr24, Addr16)

    local bStatus = false
    local spiRomStatusRegister = 0x00
    local message;   
    
    MSG.Println("PS8627V_DisableWrite ... start")
    for cnt = 1, 1 do
        bStatus = PS8627V_DisableMPU();
        if not bStatus then
            break
        end

        bStatus = PS8627V_SPIWriteEnable();
        if not bStatus then
            break
        end

        bStatus = PS8627V_SPIReadStatusRegister();
        if not bStatus then
            break
        end

        -- Protect   Bank0, 1, 2, 3.
        --
        -- W25Q20CL - Status Register 1
        --
        -- 7    6    5   4   3   2   1   0
        -- SRP0 SEC  TB  BP2 BP1 BP0 WEL BUSY
        --
        spiRomStatusRegister = BIT_SET(spiRomStatusRegister, 7);    -- SRP0 = 1
        spiRomStatusRegister = BIT_SET(spiRomStatusRegister, 6);    -- SECP = 1
        spiRomStatusRegister = BIT_CLEAR(spiRomStatusRegister, 5);  -- TB = 0
        spiRomStatusRegister = BIT_CLEAR(spiRomStatusRegister, 4);  -- BP2 = 0
        spiRomStatusRegister = BIT_SET(spiRomStatusRegister, 3);    -- BP1  = 1
        spiRomStatusRegister = BIT_SET(spiRomStatusRegister, 2);    -- BP0  = 1

        bStatus = PS8627V_SPIWriteStatusRegister( spiRomStatusRegister );
        if not bStatus then
            break
        end

        -- Wait until SPI module ready.
        --
        bStatus = PS8627V_WaitSpiRomReady();
        if not bStatus then
            break
        end
    end
    return bStatus;
end

local function PS8627V_SetSpiAddress(SpiAddress)

    local bStatus = false;
    
    MSG.Println("PS8627V_SetSpiAddress ... start")
    for cnt = 1, 1 do
        -- SpiAddress 24
        bStatus = PS8627V_WriteByte(2, 0x0C, DWORD_GET_BYTE(SpiAddress, 2));
        if not bStatus then
            break
        end
        -- SpiAddress 16
        bStatus = PS8627V_WriteByte(2, 0x0B, DWORD_GET_BYTE(SpiAddress, 1));
        if not bStatus then
            break
        end
    end

    return bStatus;
end

local function PS8627V_SpiEraseBySector(SpiAddress, Size)

    local bStatus = false
    local spiAddressAlignment = 0x00000000 -- DWORD
    local sizeAlignment = 0
    local numberOfSectors = 0
    local indexOfSector = 0
    local spiAddressTemp = 0x00000000
    
    MSG.Println("PS8627V_SpiEraseBySector ... start")
 
    if (SpiAddress % PS8627V_SPI_SECTOR_SIZE) == 0 then
    
        MSG.Println("PS8627V_SpiEraseBySector ... mid")
        spiAddressAlignment = SpiAddress - (SpiAddress % PS8627V_SPI_SECTOR_SIZE)
    else
        spiAddressAlignment = SpiAddress
    end
    
    MSG.Println("PS8627V_SpiEraseBySector ... mid")
    
    if (Size % PS8627V_SPI_SECTOR_SIZE) == 0 then
        sizeAlignment = Size + (PS8627V_SPI_SECTOR_SIZE - (Size % PS8627V_SPI_SECTOR_SIZE))
    else
        sizeAlignment = Size
    end

    numberOfSectors = sizeAlignment / PS8627V_SPI_SECTOR_SIZE;

    spiAddressTemp = spiAddressAlignment;
    for indexOfSector = 1, numberOfSectors - 1 do
        MSG.Println("SectorErase addr : 0x%06X", spiAddressTemp)
        bStatus = PS8627V_SPISectorErase(DWORD_GET_BYTE( spiAddressTemp, 2), DWORD_GET_BYTE( spiAddressTemp, 1));
        if not bStatus then
            break
        end
        TIME.Delay(60)
        spiAddressTemp = spiAddressTemp + PS8627V_SPI_SECTOR_SIZE;
    end

    return bStatus;
end

local function PS8627V_SpiWriteCommand(SpiCommand)
    local bStatus = true
--    MSG.Println("PS8627V_SpiWriteCommand ... start")
    for cnt = 1,1 do
        bStatus = PS8627V_WriteByte(2,0x2F,00)
        if not bStatus then
            break
        end

        bStatus = PS8627V_WriteByte(2,0x28,SpiCommand)
        if not bStatus then
            break
        end

        bStatus = PS8627V_WriteByte(2,0x2D,0x80)
        if not bStatus then
            break
        end

        bStatus = PS8627V_WriteByte(2,0x2C,0x15)
        if not bStatus then
            break
        end

        bStatus = PS8627V_WriteByte(2,0x2E,0x01) --Write
        if not bStatus then
            break
        end
    end
--    MSG.Println("PS8627V_SpiWriteCommand ... end")
    return bStatus
end

local function PS8627V_SpiWriteAddress(SpiCommand,SpiAddress4,DataBuffer4,DataBufferSize)

    local bStatus = true
    local index = 0
    local dataSize = {}
--    MSG.Println("PS8627V_SpiWriteAddress ... start")
    for cnt = 1,1 do
        --SPI Write Command.
        bStatus = PS8627V_WriteByte(2,0x28,SpiCommand);
        if not bStatus then
            break
        end

        --Address.
        bStatus = PS8627V_WriteByte(2,0x28,DWORD_GET_BYTE(SpiAddress4,2));
        if not bStatus then
            break
        end
        bStatus = PS8627V_WriteByte(2,0x28,DWORD_GET_BYTE(SpiAddress4,1));
        if not bStatus then
            break
        end
        bStatus = PS8627V_WriteByte(2,0x28,DWORD_GET_BYTE(SpiAddress4,0));
        if not bStatus then
            break
        end 

        --Data.
        for index = 1, DataBufferSize do
            if DataBuffer4[index] == 0xFF then
                --MSG.Debug("DataBuffer4[index]:0x%02X",DataBuffer4[index])
                EndCharNum = EndCharNum + 1
            else
                EndCharNum = 0
            end
            bStatus = PS8627V_WriteByte(2, 0x28, DataBuffer4[index]);
            if not bStatus then
                break
            end
        end

        dataSize = 0x80;
        dataSize = dataSize | ( 4 + DataBufferSize - 1 )
        bStatus = PS8627V_WriteByte(2,0x2D,dataSize)
        if not bStatus then
            break
        end
        bStatus = PS8627V_WriteByte(2,0x2C,0x15)
        if not bStatus then
            break
        end
        bStatus = PS8627V_WriteByte(2,0x2E,0x01)
        if not bStatus then
            break
        end
        bStatus = PS8627V_WaitSpiRomReady()
        if not bStatus then
            break
        end
    end
--    MSG.Println("PS8627V_SpiWriteAddress ... end")
    return bStatus,EndCharNum
end

local function PS8627V_SpiWrite(SpiAddress3,DataBuffer3,DataBufferSize)

    local bStatus = false
    local dataBuffer0xFF = {}
    local EndCharNum = 0

--    MSG.Println("PS8627V_SpiWrite ... start")

--    MSG.Println("SpiAddress:"..SpiAddress3)
    for cnt = 1,1 do
        --Write Enable.
        bStatus = PS8627V_SpiWriteCommand(PS8627V_SPI_COMMAND_WRITE_ENABLE);
        if not bStatus then
            break
        end

        --Write.
        bStatus,EndCharNum = PS8627V_SpiWriteAddress(PS8627V_SPI_COMMAND_WRITE,SpiAddress3,DataBuffer3,DataBufferSize);
        if not bStatus then
            break
        end
    end
--    MSG.Println("PS8627V_SpiWrite ... end")
    return bStatus,EndCharNum
end


local function PS8627V_SpiWriteBurst(SpiAddress2,DataBuffer2,DataBufferSize)

    local bStatus = false
    local spiAddressTemp2 = 0
    local dataBufferTemp2 = {}
    local numberOfBursts = 0
    local remainder = 0
    local indexOfBurst = 0
    local BUFFERTemp2 = {}
    

    MSG.Println("PS8627V_SpiWriteBurst ... start")
    numberOfBursts = DataBufferSize / PS8627V_SPI_WRITE_BURST_SIZE;
    MSG.Println("numberOfBursts2:"..numberOfBursts)
    remainder = DataBufferSize % PS8627V_SPI_WRITE_BURST_SIZE;
    MSG.Println("remainder2:"..remainder)

    spiAddressTemp2 = SpiAddress2;
    BUFFERTemp2 = DataBuffer2;

    for i = 1,PS8627V_SPI_WRITE_BURST_SIZE do
        dataBufferTemp2[i] = BUFFERTemp2[i]
    end

    MSG.Println("spiAddressTemp:"..spiAddressTemp2)
    --向下取整烧录整数数据，余出部分用remainder流程去烧录
    --Update Firmware.
    for cnt = 1,1 do
        for indexOfBurst = 1, numberOfBursts do
            bStatus,EndCharNum = PS8627V_SpiWrite(spiAddressTemp2,dataBufferTemp2,PS8627V_SPI_WRITE_BURST_SIZE);

            --MSG.Println("EndCharNumBBB:"..EndCharNum)
            --判断EndCharNum大于N个0xFF卡控后停止烧录
            if EndCharNum >= ENDCHAR_MAX then
                --MSG.Println("EndCharNumBBB:"..EndCharNum)
                SIZE_12tems = SIZE_256 - (indexOfBurst * PS8627V_SPI_WRITE_BURST_SIZE)
                --MSG.Debug("SIZE_12tems:"..SIZE_12tems)
                break
            end

            if not bStatus then
                break
            end

            spiAddressTemp2 = spiAddressTemp2 + PS8627V_SPI_WRITE_BURST_SIZE;
            dataBufferTemp2 = {}

            for k = 1,PS8627V_SPI_WRITE_BURST_SIZE do
                dataBufferTemp2[k] = BUFFERTemp2[(PS8627V_SPI_WRITE_BURST_SIZE * indexOfBurst) + 1 + (k - 1)]
            end
        end

        if remainder ~= 0 and EndCharNum < ENDCHAR_MAX then
            --MSG.Println("remainder2----i:"..remainder)
            for y = (#DataBuffer2 - remainder + 1),#DataBuffer2 do
                --MSG.Println("#yyyyyyyyyyy----i:"..y)
                --MSG.Println("#DataBuffer2----i:"..#DataBuffer2)
                dataBufferTemp2[y] = BUFFERTemp2[y]
            end

            bStatus,EndCharNum = PS8627V_SpiWrite(spiAddressTemp2,dataBufferTemp2,remainder);
            if not bStatus then
                break
            end
        end
    end

    --MSG.Println("EndCharNumCCC:"..EndCharNum)
    MSG.Println("PS8627V_SpiWriteBurst ... end")
    return bStatus,EndCharNum,SIZE_12tems
end

local function PS8627V_SpiWriteBlock(SpiAddress1,DataBuffer1,DataBufferSize)
    
    local bStatus = false
    local dataBufferTemp1 = {}
    local spiAddressTemp1 = 0
    local indexOfPage = 0
    local numberOfBlocks = 0
    local remainder = 0
    local BUFFERTemp = {}

    MSG.Println("PS8627V_SpiWriteBlock ... start")
    numberOfBlocks = DataBufferSize / SIZE_256;
    MSG.Println("numberOfBlocks1:"..numberOfBlocks)
    remainder = DataBufferSize % SIZE_256;
    MSG.Println("remainder1:"..remainder)

    --Update Firmware.
    spiAddressTemp1 = SpiAddress1;
    BUFFERTemp = DataBuffer1;
    --usrLog("BUFFERTemp:"..#BUFFERTemp)
    for i = 1,SIZE_256 do
        dataBufferTemp1[i] = BUFFERTemp[i]
    end

    MSG.Println("spiAddressTemp:"..spiAddressTemp1)
    --向下取整烧录整数数据，余出部分用remainder流程去烧录
    for indexOfPage = 1,numberOfBlocks do
        --MSG.Println("dataBufferTemp1:"..#dataBufferTemp1)
        bStatus,EndCharNum,SIZE_12tems = PS8627V_SpiWriteBurst(spiAddressTemp1,dataBufferTemp1,SIZE_256);

        spiAddressTemp1 = spiAddressTemp1 + SIZE_256;
        dataBufferTemp1 = {}
        --MSG.Println("KKKKKKK:"..(SIZE_256 * indexOfPage) + 1)
        --MSG.Println("EEEEEEE:"..SIZE_256 * (indexOfPage + 1))

        for k = 1,SIZE_256 do
            dataBufferTemp1[k] = BUFFERTemp[(SIZE_256 * indexOfPage) + 1 + (k - 1)]
        end

        --MSG.Println("EndCharNumAAA:"..EndCharNum)
        --判断EndCharNum大于N个0xFF卡控后停止烧录
        if EndCharNum >= ENDCHAR_MAX then
            --MSG.Println("EndCharNumAAA:"..EndCharNum)
            SpiRomSize = (indexOfPage * SIZE_256) - SIZE_12tems
            break
        end

        if not bStatus then
            break
        end
    end

    if remainder ~= 0 then
        bStatus,EndCharNum = PS8627V_SpiWriteBurst(spiAddressTemp,dataBufferTemp,remainder);
    end

    MSG.Println("PS8627V_SpiWriteBlock ... end")
    return bStatus,SpiRomSize
end


function PS8627V_FirmwareGetVersion()

    local bStatus = 0
    local versionChipID = {} --size:2
    local versionRGLD = "" 
    local versionBootRom = ""
    local versionBootLoader = ""
    local versionFirmware = {} --size:4
    local versionString = ""
    
    B12.I2C.F_INIT_I2C1()
    
    MSG.Println("PS8627V_FirmwareGetVersion ... start")
--    bStatus, versionChipID = PS8627V_Read(4, 0xF2, 2)
--    bStatus, versionRGLD = PS8627V_Read(2, 0x25, 3)
--    bStatus, versionFirmware = PS8627V_Read(3, 0x8C, 4)
    
    bStatus, versionChipID = PS8627V_Read(4, 0xF2, 2)
    bStatus, versionRGLD = PS8627V_Read(38, 0x11, 1)
    bStatus, versionBootRom = PS8627V_Read(38, 0x12, 1)
    bStatus, versionBootLoader = PS8627V_Read(38, 0x13, 1)
    bStatus, versionFirmware = PS8627V_Read(38, 0x14, 4)


    versionString = string.format("CHIP-0x%02X%02X-RGLD-0x%02X.0x%02X.0x%02X-FW-%d.%d.%d.%d", 
        versionChipID[2],
        versionChipID[1],
        versionRGLD[1],
        versionBootRom[1],
        versionBootLoader[1],
        versionFirmware[ 4 ],
        versionFirmware[ 3 ],
        versionFirmware[ 2 ],
        versionFirmware[ 1 ] )
    MSG.Println(versionString)
    return versionString
end


local function PS8627V_FlsDump(spiAddress, DataSize)

    local bStatus = false
    local numberOfPages = 0
    local indexOfPage = 0
    local dataBufferTemp = {}
    local spiAddressTemp = 0
    local readData = {}
    local DataBuffer = {}
    
    MSG.Println("PS8627V_FlsDump ... start")
    MSG.Println("read fls addr : 0x%08X, size : %d", spiAddress, DataSize)
    for cnt = 1, 1 do
        numberOfPages = DataSize / SIZE_256;
        bStatus = PS8627V_DisableMPU();
        if not bStatus then
            break
        end
        bStatus = PS8627V_ResetI2cSpi();
        if not bStatus then
            break
        end   
        spiAddressTemp = spiAddress;
        --dataBufferTemp = DataBuffer;
        for indexOfPage = 1, numberOfPages do
            readData = {}
            bStatus = PS8627V_SetSpiAddress(spiAddressTemp);
            if not bStatus then
                break
            end   
            bStatus, readData = PS8627V_Read(36, spiAddressTemp, PS8627V_SPI_READ_BURST_SIZE);
            MSG.Println("Read %d --- %d, addr:0x%08X, size:%d", numberOfPages, indexOfPage, spiAddressTemp, PS8627V_SPI_READ_BURST_SIZE)
            MSG.Println(ADDP.Array2Hexstr(readData))
            if not bStatus then
                break
            end 
            ADDP.ConcatTb(DataBuffer, readData)
            --dataBufferTemp = dataBufferTemp + PS8627V_SPI_READ_BURST_SIZE
            spiAddressTemp = spiAddressTemp + PS8627V_SPI_READ_BURST_SIZE;
        end
        bStatus = PS8627V_EnableMPU();
        if not bStatus then
            break
        end 
    end
    return bStatus, DataBuffer
end


local function PS8627V_SpiRomDump(IndexOfBank, DataBuffer, DataBufferSize)

    local bStatus = false
    local numberOfPages = 0
    local indexOfPage = 0
    local dataBufferTemp = {}
    local spiAddressTemp = 0
    local readData = {}
    
    MSG.Println("PS8627V_SpiRomDump ... start")
    for cnt = 1, 1 do
        numberOfPages = DataBufferSize / SIZE_256
        bStatus = PS8627V_DisableMPU();
        if not bStatus then
            break
        end
        bStatus = PS8627V_ResetI2cSpi();
        if not bStatus then
            break
        end   
        spiAddressTemp = PS8627V_SPI_BANK_SIZE*IndexOfBank;
        --dataBufferTemp = DataBuffer;
        for indexOfPage = 1, numberOfPages do
            readData = {}
            bStatus = PS8627V_SetSpiAddress(spiAddressTemp);
            if not bStatus then
                break
            end

            bStatus, readData = PS8627V_Read(36, spiAddressTemp&0xFF, PS8627V_SPI_READ_BURST_SIZE);
            MSG.Println("Read %d --- %d, addr:0x%08X, size:%d", numberOfPages, indexOfPage, spiAddressTemp, PS8627V_SPI_READ_BURST_SIZE)
            MSG.Println(ADDP.Array2Hexstr(readData))
            if not bStatus then
                break
            end  
            ADDP.ConcatTb(DataBuffer, readData)
            --dataBufferTemp = dataBufferTemp + PS8627V_SPI_READ_BURST_SIZE
            spiAddressTemp = spiAddressTemp + PS8627V_SPI_READ_BURST_SIZE;
        end
        bStatus = PS8627V_EnableMPU();
        if not bStatus then
            break
        end 
    end

end


function PS8627V_SpiRomUpdate(IndexOfBank, DataBuffer, DataBufferSize)

    local bStatus  = false

    MSG.Println("PS8627V_SpiRomUpdate ... start")
    for cnt = 1, 1 do

        bStatus = PS8627V_EnableWrite(IndexOfBank);
        if not bStatus then
            break
        end 
        bStatus = PS8627V_WaitSpiRomReady();
        if not bStatus then
            break
        end 
        -- Erase Firmware.
        bStatus = PS8627V_SpiEraseBySector( PS8627V_SPI_BANK_SIZE*IndexOfBank, DataBufferSize );
        if not bStatus then
            break
        end

        --Update Firmware.
        MSG.Println("spiAddress:"..PS8627V_SPI_BANK_INDEX_BOOTDATA)
        bStatus,SpiRomSize = PS8627V_SpiWriteBlock(PS8627V_SPI_BANK_SIZE*IndexOfBank, DataBuffer, DataBufferSize)
        if not bStatus then
            break
        end

        bStatus = PS8627V_DisableWrite();
        if not bStatus then
            break
        end 
        bStatus = PS8627V_EnableMPU();
        if not bStatus then
            break
        end 
        
    end

    return bStatus,SpiRomSize
end

function PS8627V_SpiRomErase(IndexOfBank, Size)

    local bStatus = false;
    
    MSG.Println("PS8627V_SpiErase ... start")
    for cnt = 1, 1 do
        bStatus = PS8627V_DisableMPU();
        if not bStatus then
            break
        end 
        bStatus = PS8627V_EnableWrite( IndexOfBank );
        if not bStatus then
            break
        end 
        bStatus = PS8627V_SpiEraseBySector( PS8627V_SPI_BANK_SIZE*IndexOfBank, PS8627V_SPI_SIZE_FIRMWARE );
        if not bStatus then
            break
        end 
        bStatus = PS8627V_DisableWrite();
        if not bStatus then
            break
        end 
        bStatus = PS8627V_EnableMPU();
        if not bStatus then
            break
        end 
    end

    return bStatus;
end

local function PS8627V_UpdateBootData(DataBuffer, DataBufferSize)

    local bStatus = false;
    
    if DataBufferSize > PS8627V_SPI_SIZE_BOOTDATA then
        
        
        
    end
    
    bStatus,SpiRomSize = PS8627V_SpiRomUpdate( PS8627V_SPI_BANK_INDEX_BOOTDATA, DataBuffer, DataBufferSize )

    return bStatus,SpiRomSize;

end


local function PS8627V_UpdateFirmware(DataBuffer, DataBufferSize)

    local bStatus = false;
    if DataBufferSize > PS8627V_SPI_SIZE_FIRMWARE then
    
       return bStatus
    
    end
    
    bStatus,SpiRomSize = PS8627V_SpiRomUpdate( PS8627V_SPI_BANK_INDEX_FIRMWARE, DataBuffer, DataBufferSize )

    return bStatus,SpiRomSize;

end

local function PS8627V_Update256KB(DataBuffer, DataBufferSize)

    local bStatus = false;
    
    if ( DataBufferSize ~= PS8627V_SPI_ROM_SIZE ) then
    
        
    
    end
    
    bStatus,SpiRomSize = PS8627V_SpiRomUpdate( PS8627V_INDEX_OF_BANK0, DataBuffer, DataBufferSize );
    
    return bStatus,SpiRomSize;

end

function F_ParseBinFile(fName)
    --local sPath = "E:\\ProjectDev\\PG361\\project\\B12_GD-G9_PS8627V\\GD-G9_15.05_Gamma_eDP_20230531\\"
    local sPath = SYS.GetScriptPath()
    local fPath = sPath .. "CSV/" .. fName
    MSG.Println(fPath)
    local fileData, fileSize = ReadBinFile(fPath)

    return fileData, fileSize
end
--fName = "PS8627V_Boot_V1.0.0.4_2023_0220_1126_64KB_IMAGE.bin"
--F_ParseBinFile(fName)
function PS8627V_UpdateCode()

    local ret = true
    local Ver_Read = ""
    local stime = 0
    local etime = 0
    local fileData = {}
    local fileSize = 0
    local FwSize = 6348
    
    local fName = "BFA010_PS8627V_2880x1800_V01_231009.bin"

--    local VER_Target = "CHIP-0x8627-RGLD-0x00.0x00.0x00-FW-0.0.0.0"
    
    stime = socket.gettime()
    MSG.Println("PS8627V_UpdateCode start")
    for cnt = 1, 1 do
        
        -- 0 .init i2c
        B12.I2C.F_INIT_I2C1()
        
        -- 1 check ver first
--        Ver_Read = PS8627V_FirmwareGetVersion()
--        if Ver_Read == VER_Target then
--            ret = true
--            MSG.Println("ver : %s,  No need to FW updata!", Ver_Read)
--            break
--        else
--            MSG.Println("1. read ver : %s", Ver_Read)
--        end
        
        -- 2 read bin file
        fileData, fileSize = F_ParseBinFile(fName)
        MSG.Println("bin fileSize:"..fileSize)
        
        -- 3. fw updata
        ret, FwSize = PS8627V_UpdateFirmware(fileData, fileSize)
        if not ret then
            break
        end
        
        -- 4. check ver second
--        Ver_Read = PS8627V_FirmwareGetVersion()
--        MSG.Println("4. read ver : %s", Ver_Read)
--        if Ver_Read ~= VER_Target then
--            ret = false
--            MSG.Error("Check version NG !")
--            break
--        end
        
    end
    etime = socket.gettime()
    MSG.Println("time ---> %.4f", etime - stime)
    MSG.Println("PS8627V_UpdateCode end")
    return ret
end

function PS8627V_IIC_INIT()
    
    local ret = true
    
    B12.I2C.F_INIT_I2C1()
    
    return ret

end

function PS8627V_Write_Code(Page, Offset, Data)

    local ret
    
    PS8627V_WriteByte(Page, Offset, Data)
    
    return true

end

function PS8627V_Read_Code(Page, Offset)
    local data = 0xFF
    
    local ret, data = PS8627V_ReadByte(Page, Offset)
    
    return data
end


function PS8627V_CheckVersion()

    local ret = 0
    local versionRGLD
    local bStatus
    
    --F_InitI2C_bin()
	B12.I2C.F_INIT_I2C1()
    
    MSG.Println("PS8627V_FirmwareGetVersion ... start")

	bStatus, versionRGLD = PS8627V_Read(38, 0x11, 1)
			
	MSG.Println(versionRGLD[1])
	MSG.Println("Version : %02x",versionRGLD[1])
	
	if bStatus and (versionRGLD[1] == 0x01) then
		MSG.Println("Check UXC Version: OK, Version : %02x",versionRGLD[1])
	else
		ret = 1
		MSG.Println("Check UXC Version: NG, Version : %02x",versionRGLD[1])
	end

    return ret
end

function PS8627V_UpdateVersion()

    local ret = 0
    local versionJudge = PS8627V_CheckVersion()

    if versionJudge == 1 then
		MSG.PRINTLN('桥接IC code烧录中 ...')
		PS8627V_UpdateCode()
		MSG.PRINTLN('桥接IC code烧录完成')
		TIME.Delay(500)
		F_POWER_OFF()
		TIME.Delay(500)
		F_POWER_ON()
	else
		MSG.PRINTLN('桥接IC code无需烧录')
	end
	
	TIME.Delay(200)
	return 0

end