--/******************** JC ***********************************************
--* File Name          : gammaif.lua
--* Author             : yinsjun
--* Version            : V1.0.0
--* Date               : 2020-04-03
--* Description        : Gamma public function
--*********************************************************************/

--require "GammaSpec"
package.cpath = package.cpath ..";//opt//program//lib//?.so";
package.cpath = package.cpath ..";//usr//lib//?.so";

local OCAlg = nil

local MaxIteration = gMaxIteration

local function setMaxIteration(maxTimes)
    if maxTimes then
        MaxIteration = maxTimes
    end
    
    return MaxIteration
end

local function getMaxIteration()
    return MaxIteration
end


function GetGammaOCAlgRule(pathFile)
    
    local ret = 0
    local logStr = "Gamma OCAlg"
    local OCAlgFile = "//usr//lib//OCAlg.so"

    if pathFile then
        OCAlgFile = pathFile
        logStr = pathFile
    end
    
    local res = file_exists(OCAlgFile)
    
    if res then
        if logStr ~= "Gamma OCAlg" then
            Info(logStr)
            Info("%s : Normal using !", logStr)
        end
    else
        Warning("%s : Missing files or insufficient permissions !", logStr)
        ret = 1
    end
    
    return ret
    
end


if GetGammaOCAlgRule() == 0 then
    OCAlg =  require "OCAlg" -- Gamma tuning Algorithm library
end


--******************************************************************************
--* Function Name  : Print2UIS
--* Description    : Print to UIS 
--* Input          : str(string) 
--* Input          : level(0:info, 1:warning, 2 : error,) default "info", Can default
--* Input          : popupEn(1:popup, not 1:not popup), Can default
--* Input          : color
--* Return         : nil
--*******************************************************************************
function Print2UIS(str, level, popupEn, color)

    local slevel = "info" 
    local scolor = "black"
    local popup = "no"
    local showLog = "yes"

    if str then
        if level == 0 then --info
            slevel = "info"
            scolor = "black"
        elseif level == 1 then --warning
            slevel = "warning"
            scolor = "blue"
        elseif level == 2 then --error
            slevel = "error"
            scolor = "red"
        elseif level == 3 then --error
            slevel = "debug"
            scolor = "DarkSlateBlue"
        else
            slevel = "info"
            scolor = "black"
        end

        if color then
            scolor = color
        end

        if popupEn == 1 then
            popup = "yes"
        end

        --MSG.ShowLog(slevel, scolor, popup, showLog, str)
        MSG.Println(showLog)
    end

end


--******************************************************************************
--* Function Name  : GammaTuningOnePointPrint2UIS
--* Description    : 打印一个绑点的调节记录到上层
--* Input          : str(string) (需要打印的字符串)
--* Input          : level （0：info, 1 : warning, 2 : error,) 默认info，可以缺省
--* Input          : popupEn(1:弹窗打印, 其他：不弹窗打印)，可以缺省
--* Input          : color(支持英文代码和颜色)可以缺省
--* Return         : nil
--*******************************************************************************
function GammaTuningOnePointPrint2UIS(GrayColorIndex)

    --Print to UIS
    local tPonitRecord = gRecordData.BandRecord[GrayColorIndex]

    local pstr = ""
    local TuningResult = "NG"
    local pColor = "red"
    if UISTitleTimeGamma == 0 then
        MSG.Println("BnadIndex, PonitIndex, Gray, RegValueRed, RegValueGreen, RegValueBlue, Mesure_Lv, Mesure_x, Mesure_y, SpecLMax, SpecLMin, SpecXMax, SpecXMin, SpecYMax, SpecYMin, nCount, PointTuningResult")
        UISTitleTimeGamma = 1
    end
    
    pstr = string.format("%2d, %3d, %8.4f, %8.4f ~ %8.4f, %.4f, %.4f ~ %.4f, %.4f, %.4f ~ %.4f, %3d", tPonitRecord.BnadIndex, tPonitRecord.Gray, tPonitRecord.Mesure_Lv, tPonitRecord.SpecLMax, tPonitRecord.SpecLMin, tPonitRecord.Mesure_x, tPonitRecord.SpecXMax, tPonitRecord.SpecXMin,tPonitRecord.Mesure_y, tPonitRecord.SpecYMax, tPonitRecord.SpecYMin, tPonitRecord.tuningCount)
    
    if tPonitRecord.PointTuningResult ~= 0 then
        TuningResult = "NG"
        --pColor = "red"
        MSG.Error("%s, %s", pstr, TuningResult)
    else
        TuningResult = "OK"
        --pColor = "green"
        MSG.Println("%s, %s", pstr, TuningResult)

    end

end


local function F_SaveCSV2PC(filename, ...)
	local PathInfo = {...}
    
    local PcIP = GetPcIp()
	local ftpPath = ""
	
	--check upload path; nil use default path
	if PathInfo[1] == nil or PathInfo[1] == "" then
		ftpPath = string.format("ftp://%s/", PcIP)
	else
		ftpPath = string.format("ftp://%s//%s//", PcIP, PathInfo[1])
	end
 
    local filepath = GetLuaFolderName()

    local FTP = require("JC_FTP")
	
	--check file path; nil use defult path
	if PathInfo[2] == nil or PathInfo[2] == "" then
		filepath = filepath .. "CSV/"
	else
		filepath = filepath .. PathInfo[2] .."/"
	end
    --MSG.Println(filepath)
    FTP.SendFile2UIS(ftpPath, filename, filepath)
    
end

--******************************************************************************
--* Function Name  : WriteTuning2Csv
--* Description    : save data to CSV file
--* Return         : none
--*******************************************************************************
function WriteTuning2Csv(...)
    local FileInfo = {...}
    MSG.Debug("WriteTuning2Csv ... start")
    local FolderName = GetLuaFolderName()
    local filePath = string.format("%sCSV//", FolderName)
    --local filename = string.format("%sCSV//%s.CSV", FolderName, os.date("%Y%m%d%H%M%S"))
    local PGID = GetPgId()
    if not PGID then
        PGID = 1
    end
    
    local PanelID = ""
    if gPanelID == "" or gPanelID == nil then
        PanelID = "0"
    else
        PanelID = gPanelID
    end
	local filename = ""
	--check customer filename; nil use default name
	if FileInfo[1] == nil or FileInfo[1] == "" then
	    filename = string.format("PG%d_%s_%s.CSV", PGID, PanelID, os.date("%Y%m%d%H%M%S"))
	else
		filename = string.format("%s.CSV",FileInfo[1])
	end
	
    local fullFileName = string.format("%s%s", filePath, filename)
    local Content = ""
	local ContentResult = ""
	local filenameresult = ""
    local fullFileNameresult = ""
	if gRecordData["TuningResult"] == 0 and gRecordData["StopTuning"] == 0 then
		fullFileNameresult = string.format("%s%s_OK.csv", filePath, filename)
        filenameresult = string.format("%s_OK.csv", filename)
	else
		fullFileNameresult = string.format("%s%s_NG.csv", filePath, filename)
        filenameresult = string.format("%s_NG.csv", filename)
	end
    MSG.Debug("filenameresult : %s", filenameresult)
    --MSG.Debug("gTuningRecordContentHead : %d", gTuningRecordContentHead)
    if gTuningRecordContentHead == 1 then
		Content =  "Tuning Time \n"..tostring(gTuning_Time).."\nbandindex,GRAY,GrayColorIndex,nCount,REGR,REGG,REGB,Mesure_L,Mesure_x,Mesure_y,SpecLMax,SpecLMin,SpecXMax,SpecXMin,SpecYMax,SpecYMin,LSpecIn,XSpecIn,YSpecIn,TuningTime,AlgTime,WriteTime,ReadTime \n" .. gTuningRecordContent
        if gTuningResultContent == nil then
            gTuningResultContent = ""
        end
        ContentResult = "Tuning Time \n"..tostring(gTuning_Time).."\nbandindex,GRAY,GrayColorIndex,nCount,REGR,REGG,REGB,Mesure_L,Mesure_x,Mesure_y,SpecLMax,SpecLMin,SpecXMax,SpecXMin,SpecYMax,SpecYMin,LSpecIn,XSpecIn,YSpecIn,TuningOneRegTime,AlgAllTime,WriteAllTime,ReadAllTime \n" .. gTuningResultContent
        gTuningRecordContentHead = 0
    else
        --Content = gTuningRecordContentHead
		--ContentResult = gTuningRecordContentHead
        Content = gTuningRecordContent
        ContentResult = gTuningResultContent
    end
    --MSG.Debug("gTuningRecordContentHead : %d", #gTuningRecordContent)
    local file = assert(io.open(fullFileName, "a+b"));
    file:write(Content);
    file:close();
	
	
	file = assert(io.open(fullFileNameresult, "a+b"));
    file:write(ContentResult);
    file:close();
    
    -- send to UIS/file server by ftp
    F_SaveCSV2PC(filename, "gamma")
    F_SaveCSV2PC(filenameresult, "gamma")
    
	gTuningRecordContent = ""
	gTuningResultContent = ""
    MSG.Debug("WriteTuning2Csv ... end")
end

--******************************************************************************
--* Function Name  : PrintTuningRecord2CRT
--* Description    : print tuning result to CRT
--* Return         : none
--*******************************************************************************
function PrintTuningRecord2CRT()

    local bRe = {}
    local bandIndex = 0
    -- print tuning result to CRT
    MSG.Debug("BnadIndex, PonitIndex, Gray, RegValueRed, RegValueGreen, RegValueBlue, Mesure_Lv, Mesure_x, Mesure_y, SpecLMax, SpecLMin, SpecXMax, SpecXMin, SpecYMax, SpecYMin, nCount, PointTuningResult ")
    for i = 1, #(gRecordData.BandRecord) do
        bRe = gRecordData.BandRecord[i] 
        bandIndex = bRe.BnadIndex
        if gGammaBandTuningEnable[bandIndex] == 1 and gGammaTuningEnable[i] == 1 then
            if bRe.PointTuningResult == 0 then
               MSG.Debug("%2d, %3d, %3d, %4X, %4X, %4X, %8.4f, %.4f, %.4f, %8.4f, %8.4f, %.4f, %.4f, %.4f, %.4f, %3d, OK", bRe.BnadIndex, bRe.PonitIndex, bRe.Gray, bRe.RegValueRed, bRe.RegValueGreen, bRe.RegValueBlue, bRe.Mesure_Lv, bRe.Mesure_x, bRe.Mesure_y, bRe.SpecLMax, bRe.SpecLMin, bRe.SpecXMax, bRe.SpecXMin, bRe.SpecYMax, bRe.SpecYMin, bRe.tuningCount) 
            else
                MSG.Debug("%2d, %3d, %3d, %4X, %4X, %4X, %8.4f, %.4f, %.4f, %8.4f, %8.4f, %.4f, %.4f, %.4f, %.4f, %3d, NG", bRe.BnadIndex, bRe.PonitIndex, bRe.Gray, bRe.RegValueRed, bRe.RegValueGreen, bRe.RegValueBlue, bRe.Mesure_Lv, bRe.Mesure_x, bRe.Mesure_y, bRe.SpecLMax, bRe.SpecLMin, bRe.SpecXMax, bRe.SpecXMin, bRe.SpecYMax, bRe.SpecYMin, bRe.tuningCount)
            end
        end
    end

-- print band tuning result
    for i = 1, gRecordData.BandNum do
        if gGammaBandTuningEnable[i] == 1 then
            if gRecordData.BindResult[i] == 0 then
                MSG.Debug(">>>>bandid : %2d, TuningEnable: %d, BindResult : OK", i, gGammaBandTuningEnable[i])
            else
                MSG.Debug(">>>>bandid : %2d, TuningEnable: %d, BindResult : NG", i, gGammaBandTuningEnable[i])
            end  
        end
    end
    -- print last result 
    if gRecordData.TuningResult == 0 then
        MSG.Debug(">>>AdjustedBandCount : %d, TuningResult : OK", gAdjustedBandCount)  
    else
        MSG.Debug(">>>AdjustedBandCount : %d, TuningResult : NG", gAdjustedBandCount)
    end

end


function READXYLV()
    
    local xyLv = {ret = 1}
    local n = 1
    MSG.Debug("READXYLV ....")
    while(n <= 10) do
        xyLv = OPTICAL.GetLv(gDevId)
        --[[
		local ret, rec = SetOptics(gDevId, "MES")
		local res= string.find(rec,"OK")
		if res and (#rec > 10) then
			local head, tail = string.find(rec,"P")
			rec = string.sub(rec, tail +3,#(rec))
			ret, xyLv = CA410_ParseMesRec(rec)

			xyLv.ret = 0
      if ret == 1 then
        xyLv.ret = 1
      end
		else
			xyLv.ret = 1
		end
        --]]
        --Info("ret : %d, Lv : %8.4f, x : %8.4f, y : %8.4f", xyLv.ret, xyLv.Lv, xyLv.x, xyLv.y)
        if xyLv.ret == 0 then
            break
        end

        L_MsSleep(10)
        n = n + 1
		if xyLv.ret ~= 0 and gOPTICALPath == 0 then
			Prob_Rcconnect()
			TIME.DELAY(6000)
			OPTICAL.Init(gDevId)
		end
    end
    
    
    return xyLv

end

--******************************************************************************
--* Function Name  : F_SET_DEFAULT_VALUE_NEXT
--* Description    : Add value to the end of table
--* Input          : gammadata(table)
--* Input          : value(string,number)
--* Return         : none
--*******************************************************************************
function F_SET_DEFAULT_VALUE_NEXT(gammadata, value)

    local num = #gammadata;
    gammadata[num + 1] = value;

end

--******************************************************************************
--* Function Name  : F_SET_WHOLE_BAND_PARA
--* Description    : Copy the value of the previous band and save it later
--* Input          : pre_band_data(table)
--* Return         : none
--*******************************************************************************
function F_SET_WHOLE_BAND_PARA(pre_band_data)
    local num = #pre_band_data;

    for i = 1, gMAX_BLIND_NUM do
        pre_band_data[num + i] = pre_band_data[i];
    end
end

--******************************************************************************
--* Function Name  : F_SET_TUNING_LXY_SPEC
--* Description    : (gGammaTuningLimit_x, gGammaTuningLimit_y, gGammaTuningLimit_L) assignment
--* Input          : x(number)
--* Input          : y(number)
--* Input          : lv(number)
--* Return         : none
--*******************************************************************************
function F_SET_TUNING_LXY_SPEC(x, y, lv)

    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningLimit_x, x);
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningLimit_y, y);
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningLimit_L, lv);
end

--******************************************************************************
--* Function Name  : F_SET_TUNING_LXY_TARGET
--* Description    : gGammaTarget_x,gGammaTarget_y,gGammaTarget_L
--* Input          : x(number)
--* Input          : y(number)
--* Input          : lv(number)
--* Return         : none
--*******************************************************************************
function F_SET_TUNING_LXY_TARGET(x, y, lv)
    F_SET_DEFAULT_VALUE_NEXT(gGammaTarget_x, x);
    F_SET_DEFAULT_VALUE_NEXT(gGammaTarget_y, y);
    F_SET_DEFAULT_VALUE_NEXT(gGammaTarget_L, lv);
end

--******************************************************************************
--* Function Name  : F_CAL_TUNING_LV_TARGET
--* Description    : Update gGammaTarget_L value for calculation gGammaTarget
--* Return         : none
--*******************************************************************************
function F_CAL_TUNING_LV_TARGET()

    local benchmarkmin = 0.01 
    local benchmarkGray = 255
    local benchmarkLv = 0
    local bandstart = 0 
    local bandend = gMAX_BLIND_NUM
    local gammaCurve = 2.2

    for bandindex = 1, #gGammaTarget do
        local lastbandindex = bandindex - 1;
        bandstart     = (bandindex - 1) * gMAX_BLIND_NUM + 1
        bandend       = bandindex * gMAX_BLIND_NUM
        gammaCurve    = gGammaTarget[bandindex][3]
        benchmarkLv   = gGammaTarget[bandindex][4]
        benchmarkmin  = gGammaTarget[bandindex][5]
        benchmarkGray = gGammaTarget[bandindex][6]

        for i = (bandstart + 1), (bandend - 1) do
            if gGammaGrayColor[i] < benchmarkGray then
				if gGammaCurve[i] ~= nil then
					gGammaTarget_L[i] = (benchmarkLv  - benchmarkmin) * ((gGammaGrayColor[i]  / benchmarkGray) ^ gGammaCurve[i]) + benchmarkmin;
				else
					gGammaTarget_L[i] = (benchmarkLv  - benchmarkmin) * ((gGammaGrayColor[i]  / benchmarkGray) ^ gammaCurve) + benchmarkmin;
				end
            end
        end
    end

end

--******************************************************************************
--* Function Name  : F_SET_GAMMA_ADDR_DIGIT
--* Description    : Update gGammaRedAddrDigit, gGammaGreenAddrDigit,gGammaBlueAddrDigit,gGammaValueBit
--* Return         : none
--*******************************************************************************
--[[
function F_SET_GAMMA_ADDR_DIGIT()

    for i = 1, #gGammaRedAddr do
        gGammaRedAddrDigit[i]   = REGADDR_STRING_TO_MAKE_VALUE(gGammaRedAddr[i]);
        gGammaGreenAddrDigit[i] = REGADDR_STRING_TO_MAKE_VALUE(gGammaGreenAddr[i]);
        gGammaBlueAddrDigit[i]  = REGADDR_STRING_TO_MAKE_VALUE(gGammaBlueAddr[i]);
        gGammaValueBit[i] = ((gGammaRedAddrDigit[i] >> 24) & 0xFF) + ((gGammaRedAddrDigit[i] >> 8) & 0xFF)  --04000834
    end

end
--]]

--*******************************************************************************
--* Function Name  : F_GET_OnePoint_MaxMinLvxy
--* Description    : cal spec for every gamma node
--* Input          : GrayColorIndex(tb)
--* Return         : SpecLMax,SpecLMin,SpecXMax,SpecXMin,SpecYMax,SpecYMin
--*******************************************************************************
function F_GET_OnePoint_MaxMinLvxy(GrayColorIndex)

    local lverrorleft   = 0;
    local lverrorright  = 0;
    local xerrorleft    = 0;
    local xerrorright   = 0;
    local yerrorleft    = 0;
    local yerrorright   = 0;
    local SpecLMax, SpecLMin, SpecXMax, SpecXMin, SpecYMax, SpecYMin;

    if gGammaTuningLimit_L_N[GrayColorIndex] == nil then -- +-
        lverrorleft = gGammaTarget_L[GrayColorIndex] * gGammaTuningLimit_L[GrayColorIndex]/100;
        lverrorright = lverrorleft;

    else
        lverrorleft = gGammaTarget_L[GrayColorIndex] * gGammaTuningLimit_L_N[GrayColorIndex]/100;
        lverrorright = gGammaTarget_L[GrayColorIndex] * gGammaTuningLimit_L[GrayColorIndex]/100;

    end

    if gGammaTuningLimit_x_N[GrayColorIndex] == nil then -- +-
        xerrorleft = gGammaTarget_x[GrayColorIndex] * gGammaTuningLimit_x[GrayColorIndex]/100;
        xerrorright = xerrorleft;
    else
        xerrorleft = gGammaTarget_x[GrayColorIndex] * gGammaTuningLimit_x_N[GrayColorIndex]/100;
        xerrorright = gGammaTarget_x[GrayColorIndex] * gGammaTuningLimit_x[GrayColorIndex]/100;
    end

    if gGammaTuningLimit_y_N[GrayColorIndex] == nil then -- +-
        yerrorleft = gGammaTarget_y[GrayColorIndex] * gGammaTuningLimit_y[GrayColorIndex]/100;
        yerrorright = yerrorleft;
    else
        yerrorleft = gGammaTarget_y[GrayColorIndex] * gGammaTuningLimit_y_N[GrayColorIndex]/100;
        yerrorright = gGammaTarget_y[GrayColorIndex] * gGammaTuningLimit_y[GrayColorIndex]/100;
    end


    SpecLMin = gGammaTarget_L[GrayColorIndex] - lverrorleft;
    SpecLMax = gGammaTarget_L[GrayColorIndex] + lverrorright;
    SpecXMin = gGammaTarget_x[GrayColorIndex] - xerrorleft;
    SpecXMax = gGammaTarget_x[GrayColorIndex] + xerrorright;
    SpecYMin = gGammaTarget_y[GrayColorIndex] - yerrorleft;
    SpecYMax = gGammaTarget_y[GrayColorIndex] + yerrorright;

    if SpecLMin < 0 then
        SpecLMin = 0
    end

    if SpecXMin < 0 then
        SpecXMin = 0
    end
    if SpecYMin < 0 then
        SpecYMin = 0
    end

    return SpecLMax,SpecLMin,SpecXMax,SpecXMin,SpecYMax,SpecYMin;

end


--******************************************************************************
--* Function Name  : F_CAL_TUNING_LXY_SPEC
--* Description    : Assign a value to gGammaTuningSpecLvXY 
--* Return         : none
--*******************************************************************************
function F_CAL_TUNING_LXY_SPEC()

    local SpecLMax,SpecLMin,SpecXMax,SpecXMin,SpecYMax,SpecYMin
    local SpecLvXY = {}

    for i = 1, #gGammaGrayColor do
        SpecLvXY = {}
        SpecLMax,SpecLMin,SpecXMax,SpecXMin,SpecYMax,SpecYMin = F_GET_OnePoint_MaxMinLvxy(i)
        SpecLvXY["LvMax"] = SpecLMax
        SpecLvXY["LvMin"] = SpecLMin
        SpecLvXY["XMax"]  = SpecXMax
        SpecLvXY["XMin"]  = SpecXMin
        SpecLvXY["YMax"]  = SpecYMax
        SpecLvXY["YMin"]  = SpecYMin
		gGammaTuningSpecLvXY[i] = SpecLvXY
        --table.insert(gGammaTuningSpecLvXY, SpecLvXY) 

    end

end

--******************************************************************************
--* Function Name  : F_SET_RECORD_RESULT_INIT_VALUE
--* Description    : init gRecordData
--* Return         : none
--*******************************************************************************
function F_SET_RECORD_RESULT_INIT_VALUE()

    local bandNum = math.ceil(#gGammaGrayColor / gMAX_BLIND_NUM)
    local bandRecord = {}
    gRecordData = {
        BandNum = bandNum,
        TuningResult = 0, --all tuning Result(0:OK,1:NG)
        StopTuning = 0, 
        BindResult = {}, -- every band tuning Result
        BandRecord = {},
    }; 
    --print(gRecordData.BandNum)

    for i = 1, bandNum do
        gRecordData.BindResult[i] = 0xFF
    end

    for i = 1, #gGammaGrayColor do

        bandRecord = {
            BnadIndex         = math.ceil(i / gMAX_BLIND_NUM), --band index
            PonitIndex        = i,  -- ponint index
            Gray              = gGammaGrayColor[i], 
            RegValueRed       = 0,
            RegValueGreen     = 0,
            RegValueBlue      = 0,
            Mesure_Lv         = 0,
            Mesure_x          = 0,
            Mesure_y          = 0,
            SpecLMax          = 0,
            SpecLMin          = 0,
            SpecXMax          = 0,
            SpecXMin          = 0,
            SpecYMax          = 0,
            SpecYMin          = 0,
            tuningCount       = 0,        -- Node tuning count
            PointTuningResult = 0xFF,     -- Node tuning result
            TuningRecord      = {},       -- Node tuning Record
        }
        table.insert(gRecordData.BandRecord, bandRecord)
    end

end

--*******************************************************************************
--* Function Name  : REGADDR_STRING_TO_MAKE_VALUE
--* Description    : prase  Digit data
--* Input          : sRegAddr
--* Output         : PST_TP_DEV p_tp_dev
--* Return         : none
--*******************************************************************************
--[[
function REGADDR_STRING_TO_MAKE_VALUE(sRegAddr)

    local nResult = 0;
    if string.len(sRegAddr) > 0 then

        local tab = STRING_SPLIT_TO_TABLE(sRegAddr, ',');
        nResult = TAB_INVERT_TO_MAKE_VALUE(tab);
    end

    return nResult;

end
--]]

--*******************************************************************************
--* Function Name  : STRING_SPLIT_TO_TABLE
--* Description    : Split string to table
--* Input          : str(string)
--* Input          : split()
--* Return         : tab(table)
--*******************************************************************************
--[[
function STRING_SPLIT_TO_TABLE(str, split)

    local tab = {}
    local b = 0
    local s, e

    while true do
        s, e= string.find(str, split, b)
        if s then
            local temp = string.sub(str, b, s-1)
            table.insert(tab, temp)
            b = s + string.len(split)
        else
            local temp = string.sub(str, b, -1)
            if temp ~= "" then
                table.insert(tab, temp)
            end
            break
        end
    end

    return tab

end
--]]
--*******************************************************************************
--* Function Name  : TAB_INVERT_TO_MAKE_VALUE
--* Description    : prase string to unit32 number,exp:{"34","08","00","04"}->0x04000834
--* Input          : intab(tb)
--* Return         : nResult(number)
--*******************************************************************************
--[[
function TAB_INVERT_TO_MAKE_VALUE(intab)
    local n = #intab;
    local nResult = 0;
    local str = '';
    for i = 1, n  do
        str = str .. tostring(intab[n - i + 1]) ;
    end
    --print('str :  ' .. str)
    if string.len(str) > 0 then
        nResult = tonumber(str, 16);
    else
        nResult = 0
    end

    return nResult;

end
--]]
--*******************************************************************************
--* Function Name  : LoadRegValueFromFile
--* Description    : 
--* Input          : 
--* Return         : 
--*******************************************************************************
--[[
local function LoadRegValueFromFile(tPathInfo)

    local filename = tPathInfo.source;
    local bandindex = 0
    filename = string.sub(filename, 2);

    local temp = string.reverse(filename);
    local head, tail;
    head, tail = string.find(temp, '/'); 
    tail = string.len(temp) - tail + 1;
    filename = string.sub(filename, 1, tail);
    filename = filename..'optimizedregvalue.lua';

    local file, err = io.open(filename); 
    local regindex = '';

    if file then
        file.close();
        dofile(filename);

        for graycolorindex, gray in ipairs(gGammaGrayColor) do
            bandindex = GetBandIndex(graycolorindex);
            regindex = string.format('%d,%d,%d', bandindex-1, 0, gray);
            GammaRed[graycolorindex] = gOPTIMIZEDREGVALUE[regindex];

            regindex = string.format('%d,%d,%d', bandindex-1, 1, gray);
            GammaGreen[graycolorindex] = gOPTIMIZEDREGVALUE[regindex];

            regindex = string.format('%d,%d,%d', bandindex-1, 2, gray);
            GammaBlue[graycolorindex] = gOPTIMIZEDREGVALUE[regindex];
        end
    end
end
--]]




--*******************************************************************************
--* Function Name  : F_GammaIvpPredInit
--* Description    : Algorithm library init gamma-node value
--* Input          : GrayColorIndex
--* Return         : nil
--*******************************************************************************
function F_GammaIvpPredInit(GrayColorIndex)

    local bandindex = math.ceil(GrayColorIndex / gMAX_BLIND_NUM)
    local t_ivpConfig = {}
    local t_ivpOutput = {};

    if gALG_TYPE == 3  then

        t_ivpConfig["BANDNO"] = tostring(bandindex - 1);
        t_ivpConfig["GRAY"] = tostring(gGammaGrayColor[GrayColorIndex])

        if gGammaGrayColor[GrayColorIndex] == 255 then
            t_ivpConfig["Lv"] = tostring(gAdjustedBandCount);
            --elseif gGammaGrayColor[GrayColorIndex] >= 1 then --0309
        elseif gGammaGrayColor[GrayColorIndex] >= 1 then --0310
            local scale = 2 ^ (10 + #gGammaTarget - gAdjustedBandCount);
            t_ivpConfig["Lv"] = tostring(scale - gGammaGrayColor[GrayColorIndex]);
        else
            local scale = 2 ^ (10 + #gGammaTarget + 1);
            t_ivpConfig["Lv"] = tostring((gGammaGrayColor[GrayColorIndex] + 1) * scale + gGammaTarget_L[GrayColorIndex]);
        end

        t_ivpOutput = OCAlg.ivpPredInitialRGB(g_PG_CHNO, t_ivpConfig);
        --[[
        MSG.Debug("***************OCAlg.ivpPredInitialRGB****************end")
        MSG.Debug("t_ivpConfig***")
        for k, v in pairs(t_ivpConfig) do
            MSG.Debug(k .. " : " .. v)
        end
        MSG.Debug("t_ivpOutput***")
        for k, v in pairs(t_ivpOutput) do
            MSG.Debug(k .. " : " .. v)
        end
        MSG.Debug("***************tConfig****************end222")
    --]]
        gGammaRed[GrayColorIndex] = tonumber(t_ivpOutput["REGR"]);   --word to Number (dec)
        gGammaGreen[GrayColorIndex] = tonumber(t_ivpOutput["REGG"]);
        gGammaBlue[GrayColorIndex] = tonumber(t_ivpOutput["REGB"]);
    end

end

--*******************************************************************************
--* Function Name  : F_GammaIvpFeed
--* Description    : gamma-node tunging OK, passed the value to algorithm
--* Input          : GrayColorIndex
--* Return         : nil
--*******************************************************************************
function F_GammaIvpFeed(GrayColorIndex)

    local bandindex = math.ceil(GrayColorIndex / gMAX_BLIND_NUM)
    local t_ivpConfig = {}

    if gINIT_VALUE_TYPE == 1 then
        t_ivpConfig["BANDNO"] = tostring(bandindex - 1);
        t_ivpConfig["GRAY"]   = tostring(gGammaGrayColor[GrayColorIndex])
        t_ivpConfig["Lv"]     = tostring(1)--??
        t_ivpConfig["REGR"]   = tostring(gGammaRed[GrayColorIndex]);
        t_ivpConfig["REGG"]   = tostring(gGammaGreen[GrayColorIndex]);
        t_ivpConfig["REGB"]   = tostring(gGammaBlue[GrayColorIndex]);

        --MSG.Debug("***************OCAlg.ivpFeedOptimalRGB****************end")
        --for k, v in pairs(t_ivpConfig) do
        --    MSG.Debug(k .. " : " .. v)
        --end
        --MSG.Debug("***************tConfig****************end222")
        OCAlg.ivpFeedOptimalRGB(g_PG_CHNO, t_ivpConfig);

    end

end



function F_GammaTuningAlgoInit()

    local bandstart = 0
    local bandend = 0
    local tConfig = {};
    local bandindexx = 0
    local GammaRegValMin = 0      
    local GammaRegValMax = 0xFFF  

    tConfig["maxgray"] = "255";
    tConfig["balanceregulateenable"] = "1";
    tConfig["balanceregulatemode"] = tostring(gGammaBalanceTuningMode);
    tConfig["delayafterwritereg"] = tostring(gDelayAfterGammaRegWrite);
    tConfig["rgbw_count"] = tostring(#gGammaGrayColor); -- bind max num
    --for test
    tConfig["maxregstep"] = tostring(gMAX_GAMMA_REG_STEP); -- 
    --tConfig["gKeepAllLog"] = "1"
    
    MSG.Debug("maxgray : %s", tConfig["maxgray"])
    MSG.Debug("balanceregulateenable : %s", tConfig["balanceregulateenable"])
    MSG.Debug("balanceregulatemode : %s", tConfig["balanceregulatemode"])
    MSG.Debug("delayafterwritereg : %s", tConfig["delayafterwritereg"])
    MSG.Debug("rgbw_count : %s", tConfig["rgbw_count"])
    MSG.Debug("maxregstep : %s", tConfig["maxregstep"])

    for i = 1, #gGammaGrayColor do

        local strBindIndex = tostring(i)
        --local graycolorindex = i;

        --strBindIndex = tostring(graycolorindex);
        bandindexx = math.ceil(i / gMAX_BLIND_NUM)
        tConfig["Band_Index_" .. strBindIndex]  = tostring(bandindexx); -- bandno
        tConfig["W_Gray_"..strBindIndex]        = tostring(gGammaGrayColor[i]);
        tConfig["W_x_"..strBindIndex]           = tostring(gGammaTarget_x[i]);
        tConfig["W_y_"..strBindIndex]           = tostring(gGammaTarget_y[i]);
        tConfig["W_lv_"..strBindIndex]          = tostring(gGammaTarget_L[i]);

        tConfig["R_Gray_"..strBindIndex]        = tostring(gGammaGrayColor[i]);
        tConfig["R_FirstValue_"..strBindIndex]  = tostring(gGammaRed[i])

        tConfig["G_Gray_"..strBindIndex]        = tostring(gGammaGrayColor[i]);
        tConfig["G_FirstValue_"..strBindIndex]  = tostring(gGammaGreen[i]);

        tConfig["B_Gray_"..strBindIndex]        = tostring(gGammaGrayColor[i]);
        tConfig["B_FirstValue_"..strBindIndex]  = tostring(gGammaBlue[i]);

        --For test

        GammaRegValMin = 0
        tConfig["R_MinValue_"..strBindIndex] = tostring(GammaRegValMin);
        tConfig["R_MaxValue_"..strBindIndex] = tostring(gGammaRedValueMax[i]);
        tConfig["G_MinValue_"..strBindIndex] = tostring(GammaRegValMin);
        tConfig["G_MaxValue_"..strBindIndex] = tostring(gGammaGreenValueMax[i])
        tConfig["B_MinValue_"..strBindIndex] = tostring(GammaRegValMin);
        tConfig["B_MaxValue_"..strBindIndex] = tostring(gGammaBlueValueMax[i])

        tConfig["W_lvErrorLeft_"..strBindIndex]   = tostring(gGammaTarget_L[i] - gGammaTuningSpecLvXY[i]["LvMin"])
        tConfig["W_lvErrorRight_"..strBindIndex]  = tostring(gGammaTuningSpecLvXY[i]["LvMax"] - gGammaTarget_L[i])
        tConfig["W_xErrorLeft_"..strBindIndex]    = tostring(gGammaTarget_x[i] - gGammaTuningSpecLvXY[i]["XMin"])
        tConfig["W_xErrorRight_"..strBindIndex]   = tostring(gGammaTuningSpecLvXY[i]["XMax"] - gGammaTarget_x[i])
        tConfig["W_yErrorLeft_"..strBindIndex]    = tostring(gGammaTarget_y[i] - gGammaTuningSpecLvXY[i]["YMin"])
        tConfig["W_yErrorRight_"..strBindIndex]   = tostring(gGammaTuningSpecLvXY[i]["YMax"]- gGammaTarget_y[i])
    end

--[[
    MSG.Debug("*****OCAlg.gammaInit*************tConfig")
    for k, v in pairs(tConfig) do
        MSG.Debug("%s : %s", k, v)
    end

    MSG.Debug("***************tConfig****************end")
--]]

    return OCAlg.gammaInit(g_PG_CHNO, tConfig); 
end

--*******************************************************************************
--* Function Name  : F_GammaTuningAlgoInit
--* Description    : Gamma Algorithm library init SetPara
--* Return         : nil
--*******************************************************************************
function F_GammaTuningAlgoSetPara()

    local t_config = {};
    t_config["specStep"]          = tostring(0);  --不同的lvxy差值对应不同步长的设置使能
    t_config["specStepLvDif_1"]   = tostring(0);	--lv差值 
    t_config["specStepLv_1"]      = tostring(0);	--对应step 成对设置 
    t_config["specStepRxDif_1"]   = tostring(0);
    t_config["specStepRx_1"]      = tostring(0);
    t_config["specStepByDif_1"]   = tostring(0);
    t_config["specStepBy_1"]      = tostring(0);
    t_config["specStepBxDif_1"]   = tostring(0);
    t_config["specStepBx_1"]      = tostring(0);
    t_config["diffGrayMaxStep"]   = tostring(1);	--不同灰阶对应不同最大步长的设置使能
    t_config["highGray"]          = tostring(180);	--高灰阶分界点 
    t_config["lowGray"]           = tostring(120);	--低灰阶分界点
    t_config["highGrayMaxStep"]   = tostring(64);	--高灰阶最大步长值 
    t_config["midGrayMaxStep"]    = tostring(32);
    t_config["lowGrayMaxStep"]    = tostring(16);
    t_config["specGrayRegOrder"]  = tostring(1);	--寄存器值按灰阶顺序排列设置使能
    t_config["algNewtonAdjTime"]  = tostring(4);

    if gALG_TYPE == 3 then
		t_config["filename"] = gScriptFolderPath .. "CSV/Amat.dat";
		MSG.Debug(">>>>>>> : " .. t_config["filename"])
	end
    t_config["encrypted"] = "1";
    t_config["volRelied"] = "0";
    t_config["matUpdate"] = "0";
    
    MSG.Debug("***************OCAlg.gammaSetPara****************end")
    for k, v in pairs(t_config) do
        MSG.Debug("%s : %s", k, v)
    end
    MSG.Debug("***************tConfig****************end222")
    
    return OCAlg.gammaSetPara(g_PG_CHNO, t_config);  
end

--*******************************************************************************
--* Function Name  : F_GammaTuningIVPInit
--* Description    : Gamma Algorithm library init IVPInit
--* Return         : nil
--*******************************************************************************
function F_GammaTuningIVPInit()

   if gALG_TYPE == 3 then

		local t_config = {};

		t_config["filename"] = gScriptFolderPath  .. "CSV/xxx.csv";
		--t_config["scnUpdate"] = tostring();
		--t_config["capacity"] = tostring();
		return OCAlg.ivpInit(g_PG_CHNO, t_config);

	end

end


--*******************************************************************************
--* Function Name  : F_GAMMASPEC_CHECK
--* Description    : check gamma spec data
--* Input          : ckTb(table)
--* Input          : tbName(string)
--* Return         : ret(0:OK,1:NG)
--*******************************************************************************
local function F_GammaSpecCheck()

    local bandNum = #gGammaTarget
    local allBlindNum = gMAX_BLIND_NUM * bandNum
    local ret = 0

    MSG.Println("bandNum : %d, allBlindNum : %d", bandNum, allBlindNum)
    if #gGammaGrayColor ~= allBlindNum then
        MSG.Error("gGammaGrayColor check NG! gGammaGrayColor: %d", #gGammaGrayColor)
        ret = 1
    end
--[[
    if #gGammaRedAddr ~= allBlindNum then
        MSG.Error("gGammaRedAddr check NG! gGammaRedAddr: %d", #gGammaRedAddr)
        ret = 1
    end

    if #gGammaGreenAddr ~= allBlindNum then
        MSG.Error("gGammaGreenAddr check NG! gGammaGreenAddr: %d", #gGammaGreenAddr)
        ret = 1
    end

    if #gGammaBlueAddr ~= allBlindNum then
        MSG.Error("gGammaBlueAddr check NG! gGammaBlueAddr: %d", #gGammaBlueAddr)
        ret = 1
    end
	--]]
    if #gGammaRedValueMax ~= allBlindNum then
        MSG.Error("gGammaRedValueMax check NG! gGammaRedValueMax: %d", #gGammaRedValueMax)
        ret = 1
    end

    if #gGammaGreenValueMax ~= allBlindNum then
       MSG.Error("gGammaGreenValueMax check NG! gGammaGreenValueMax: %d", #gGammaGreenValueMax)
        ret = 1
    end
    if #gGammaBlueValueMax ~= allBlindNum then
        MSG.Error("gGammaBlueValueMax check NG! gGammaBlueValueMax: %d", #gGammaBlueValueMax)
        ret = 1
    end

    if #gGammaRed ~= allBlindNum then
        MSG.Error("gGammaRed check NG! gGammaRed: %d", #gGammaRed)
        ret = 1
    end
    if #gGammaGreen ~= allBlindNum then
        MSG.Error("gGammaGrayColor check NG! gGammaGreen: %d", #gGammaGreen)
        ret = 1
    end

    if #gGammaBlue ~= allBlindNum then
        MSG.Error("gGammaBlue check NG! gGammaBlue: %d", #gGammaBlue)
        ret = 1
    end

    if #gGammaRed ~= allBlindNum then
        MSG.Error("gGammaRed check NG! gGammaRed: %d", #gGammaRed)
        ret = 1
    end
    if #gGammaGreen ~= allBlindNum then
        MSG.Error("gGammaGrayColor check NG! gGammaGreen: %d", #gGammaGreen)
        ret = 1
    end

    if #gGammaBlue ~= allBlindNum then
        MSG.Error("gGammaBlue check NG! gGammaBlue: %d", #gGammaBlue)
        ret = 1
    end

    if #gGammaTuningLimit_x ~= allBlindNum then
        MSG.Error("gGammaTuningLimit_x check NG! gGammaTuningLimit_x: %d", #gGammaTuningLimit_x)
        ret = 1
    end
    if #gGammaTuningLimit_y ~= allBlindNum then
        MSG.Error("gGammaTuningLimit_y check NG! gGammaTuningLimit_y: %d", #gGammaTuningLimit_y)
        ret = 1
    end

    if #gGammaTuningLimit_L ~= allBlindNum then
        MSG.Error("gGammaTuningLimit_L check NG! gGammaTuningLimit_L: %d", #gGammaTuningLimit_L)
        ret = 1
    end

    if #gGammaTarget_x ~= allBlindNum then
        MSG.Error("gGammaTarget_x check NG! gGammaTarget_x: %d", #gGammaTarget_x)
        ret = 1
    end
    if #gGammaTarget_y ~= allBlindNum then
        MSG.Error("gGammaTarget_y check NG! gGammaTarget_y: %d", #gGammaTarget_y)
        ret = 1
    end

    if #gGammaTarget_L ~= allBlindNum then
        MSG.Error("gGammaTarget_L check NG! gGammaTarget_L: %d", #gGammaTarget_L)
        ret = 1
    end
	
	if #gGammaCurve ~= allBlindNum then
        MSG.Error("gGammaCurve check NG! gGammaCurve: %d", #gGammaCurve)
        ret = 1
    end


    if ret ~= 0 then
        MSG.Error("Gamma Spec Check NG!")
        return ret
    end
    --gGammaRedAddr[i], gGammaGreen[i], gGammaBlueAddr[i]  
    MSG.Println("Gamma Spec Check OK!")
    return ret
end


function F_GammaSpecPrint2CRT()

    local bandNum = #gGammaTarget
    local allBlindNum = gMAX_BLIND_NUM * bandNum
    local bandid = 0

    --MSG.Println("F_GammaSpecPrint2CRT ...")
    --MSG.Println("bandNum : %d", bandNum)
    --MSG.Println("allBlindNum : %d", allBlindNum)
    --MSG.Println("gMAX_BLIND_NUM : %d", gMAX_BLIND_NUM)
    --MSG.Println(#gGammaGrayColor)
    --MSG.Println(#gGammaRed)
    --MSG.Println(#gGammaRedValueMax)
    --MSG.Println(#gGammaGreen)
    --MSG.Println(#gGammaGreenValueMax)
    --MSG.Println(#gGammaBlue)
    --MSG.Println(#gGammaBlueValueMax)
    --MSG.Println(#gGammaTarget_x)
    --MSG.Println(#gGammaTarget_L)
    --MSG.Println(#gGammaTuningLimit_x)
    --MSG.Println(#gGammaTuningLimit_y)
    --MSG.Println(#gGammaTuningLimit_L)
    --MSG.Println(#gGammaTuningSpecLvXY)

    
    MSG.Debug("iD, Band, Gray, RedValue, RedValueMax, GreenValue, GreenValueMax, BlueValue, BlueValueMax, Target_x, Target_y, Target_L, Limit_x, Limit_y, Limit_L, SpecLvMax, SpecLvMin, SpecXMax, SpecXMin, SpecYMax, SpecYMin,")
    for i = 1, allBlindNum do
        bandid = math.ceil(i / gMAX_BLIND_NUM)
        MSG.Debug("%4d, %2d, %3d, %4X, %d, %4X, %d, %4X, %d, %.4f, %.4f, %8.4f, %6.1f, %6.1f, %6.1f, %8.4f, %8.4f, %.4f, %.4f, %.4f, %.4f, ", i, bandid, gGammaGrayColor[i], gGammaRed[i], gGammaRedValueMax[i], gGammaGreen[i], gGammaGreenValueMax[i], gGammaBlue[i], gGammaBlueValueMax[i], gGammaTarget_x[i], gGammaTarget_y[i], gGammaTarget_L[i], gGammaTuningLimit_x[i], gGammaTuningLimit_y[i], gGammaTuningLimit_L[i], gGammaTuningSpecLvXY[i]["LvMax"], gGammaTuningSpecLvXY[i]["LvMin"], gGammaTuningSpecLvXY[i]["XMax"], gGammaTuningSpecLvXY[i]["XMin"], gGammaTuningSpecLvXY[i]["YMax"], gGammaTuningSpecLvXY[i]["YMin"])
    end
end

--*******************************************************************************
--* Function Name  : F_GammaTuningInit
--* Description    : Gamma Tuning data Init
--* Return         : nil
--*******************************************************************************
local function F_GammaTuningInit()

    local ret = 0
    MSG.Println(">>>Gamma.Init ...")
    
    --OCAlg = nil
    --OCAlg = require ("OCAlg")

    MSG.Println("OCAlg Version : %s", OCAlg.getAlgVersion())
    -------------------Global variable initialization---------------------------------------------------
    gTuningRecordContentHead = 1
	
	gTuningRecordContent = ""
	gTuningResultContent = ""
    
    gGammaGrayColor     = {};
    gGammaTuningEnable  = {};

    gGammaTarget_L = {};  
    gGammaTarget_x = {};          
    gGammaTarget_y = {}; 

    gGammaTuningLimit_L = {}; 
    gGammaTuningLimit_x = {};   
    gGammaTuningLimit_y = {};   

    gGammaTuningLimit_L_N = {};  
    gGammaTuningLimit_x_N = {};  
    gGammaTuningLimit_y_N = {};  

    gGammaTuningSpecLvXY = {} 

    gGammaRed = {};          
    gGammaRedAddr = {};      
    gGammaGreen = {};        
    gGammaGreenAddr = {};    
    gGammaBlue = {};         
    gGammaBlueAddr = {};     

    gGammaRedValueMax   = {}
    gGammaGreenValueMax = {}
    gGammaBlueValueMax  = {}
	
	gGammaCurve = {}

    gRecordData = {
        TuningResult = 0, --all tuning Result
        StopTuning = 0, 
        BindResult = {}, -- every band tuning Result
        BandRecord = {},

    }; 

    UISTitleTimeGamma = 0 
    -------------------Global variable initialization end---------------------------------------------------
    --GammaSpec setting
    F_SET_GAMMA_GRAY_COLOR();
    F_SET_GAMMA_DEFUALT_VALUE();
    F_SET_GAMMA_GRAY_ADDR()
    --F_SET_GAMMA_GRAY_VALBIT()
    F_SET_GAMMA_GRAY_VALMAX()
    F_SET_GAMMA_TUNING_SPEC();
    F_SET_GAMMA_TUNING_ENABLE();
    F_SET_GAMMA_GRAY_TARGET()
	F_SET_GAMMA_CURVE()
    ret = F_GammaSpecCheck()
    if ret ~= 0 then
        return ret
    end
    -- calculation Gamma-Node lv Target
    F_CAL_TUNING_LV_TARGET()
    -- calculation Gamma-Node lv,X,Y spec
    F_CAL_TUNING_LXY_SPEC()
    F_SET_RECORD_RESULT_INIT_VALUE();
    -- print Gamma spec config to CRT
    F_GammaSpecPrint2CRT()

    -- Get Lua Folder Path
    gScriptFolderPath = GetLuaFolderName()

    -- Extract optimization initial value for CSV file
    if gReadInitReg == 1 then
        F_READ_INIT_REG();
    end

    MSG.Debug("F_GammaTuningAlgoInit******")
    ret = F_GammaTuningAlgoInit();

    MSG.Debug("F_GammaTuningAlgoSetPara******")
    F_GammaTuningAlgoSetPara();
    MSG.Debug("F_GammaTuningIVPInit******")
    F_GammaTuningIVPInit();

    MSG.Println(">>>Gamma.Init ... end")
end


--*******************************************************************************
--* Function Name  : F_GammaTuningOnePoint
--* Description    : Gamma Tuning One Point
--* Input          : GrayColorIndex
--* Return         : nil
--*******************************************************************************
local function F_GammaTuningOnePoint(GrayColorIndex)

    local bandindex = 0;
    local nRet = 1;
    local TuningSpecIn = -1;
    local SpecLMax,SpecLMin,SpecXMax,SpecXMin,SpecYMax,SpecYMin;
    local tCount = 1;
    local tuning_start_time;
    local tuning_end_time;
    local tunning_time;
    local t_ivpConfig = {};
    local xyLv = {}
    local LSpecIn = -1;
    local XSpecIn = -1;
    local YSpecIn = -1;
    local tInput = {};
    --local tOutput = {};
    local tCalOutput = {}
    local OnceStartTime = 0
    local OnceEndTime = 0
    local OnceTuningTime = 0
    local AlgTime = 0
    local AlgStartTime = 0
    local AlgEndTime = 0
    local WriteTime = 0
    local WriteStartTime = 0
    local WriteEndTime = 0
    local ReadTime = 0
    local ReadStartTime = 0
    local ReadEndTime = 0
    local tuningRecord = {}
	local TuningOneRegTime = 0
	local AlgAllTime = 0
	local WtitrAllTime = 0
	local ReadAlltime = 0
    local chn = g_PG_CHNO

    bandindex = math.ceil(GrayColorIndex / gMAX_BLIND_NUM)

    tInput["BANDNO"] = tostring(bandindex);
    tInput["GRAY"] = tostring(gGammaGrayColor[GrayColorIndex]);
    tInput["GRAYINDEX"] = tostring(GrayColorIndex);
	if gALG_TYPE == 3 then
		tInput["ALGMODE"] = tostring(1);
	else
		tInput["ALGMODE"] = tostring(0);
    end

    --SpecLMax,SpecLMin,SpecXMax,SpecXMin,SpecYMax,SpecYMin  = F_GET_OnePoint_MaxMinLvxy(GrayColorIndex);
    SpecLMax = gGammaTuningSpecLvXY[GrayColorIndex]["LvMax"]
    SpecLMin = gGammaTuningSpecLvXY[GrayColorIndex]["LvMin"]
    SpecXMax = gGammaTuningSpecLvXY[GrayColorIndex]["XMax"]
    SpecXMin = gGammaTuningSpecLvXY[GrayColorIndex]["XMin"]
    SpecYMax = gGammaTuningSpecLvXY[GrayColorIndex]["YMax"]
    SpecYMin = gGammaTuningSpecLvXY[GrayColorIndex]["YMin"]
    MSG.Debug("Gray = "..gGammaGrayColor[GrayColorIndex]);
	
	if gGammaGrayColor[GrayColorIndex] ~= 255 then 
		tInput["lvTarget"] = tostring(gGammaTarget_L[GrayColorIndex]);
		tInput["lvLeftErr"] = tostring(gGammaTarget_L[GrayColorIndex] - gGammaTuningSpecLvXY[GrayColorIndex]["LvMin"]);
		tInput["lvRightErr"] = tostring(gGammaTuningSpecLvXY[GrayColorIndex]["LvMax"] - gGammaTarget_L[GrayColorIndex]);
	end
	

    --ivp start
    --F_GammaIvpPredInit(GrayColorIndex)
	tuning_start_time = socket.gettime()
    OnceStartTime = socket.gettime()
	local onegraytuningtimestart = socket.gettime()
    for nCount = 1, MaxIteration do
	
		gRecordData.BandRecord[GrayColorIndex].tuningCount    = nCount
		
        -- Reset Key Is Pressed ?
        if GetGammaStopFlag then
            if GetResetKeyIsPressed() == 1 or GetGammaStopFlag() == 1 then
                MSG.Warning("Reset Key Is Pressed, stop to tunning Gamma.")
				--clear stopflag
				--SetGammaStatus(0);
                return 1
            end
        else
            if GetResetKeyIsPressed() == 1 then
                MSG.Warning("Reset Key Is Pressed, stop to tunning Gamma.")
                return 1
            end
        end
        
        -- 闃叉鍙嶈浆
        if gGammaGrayColor[GrayColorIndex] ~=  255  then
            for j = GrayColorIndex - 1, GrayColorIndex - gMAX_BLIND_NUM, -1 do
                if gGammaTuningEnable[j] == 1 then
                    lastadjustindex = j
                    break
                end
            end
            if gGammaRed[GrayColorIndex] > gGammaRed[lastadjustindex] then
                gGammaRed[GrayColorIndex] = gGammaRed[lastadjustindex];
            end
            
            if gGammaGreen[GrayColorIndex] > gGammaGreen[lastadjustindex] then
                gGammaGreen[GrayColorIndex] = gGammaGreen[lastadjustindex];
            end
            if gGammaBlue[GrayColorIndex] > gGammaBlue[lastadjustindex] then
                gGammaBlue[GrayColorIndex] = gGammaBlue[lastadjustindex];
            end
        end
        
        
        -- Write Gamma Regs
        WriteStartTime = socket.gettime()
        F_WRITE_GAMMA_REG(GrayColorIndex);
        WriteEndTime = socket.gettime()
        WriteTime = WriteEndTime - WriteStartTime
		WtitrAllTime = WtitrAllTime + WriteTime
        --MSG.Debug(">>>>>>>>>" .. tostring(gDelayAfterGammaRegWrite))
        --TIME.Delay(gDelayAfterGammaRegWrite);
        -- READ X,Y,LV
        ReadStartTime = socket.gettime()
        xyLv = READXYLV()
        if xyLv.ret ~= 0 then
            MSG.Error("READXYLV NG ")
			--临时方案,三方通信加NGcode，此变量区分是否为探头掉线
			gprobErrorFlag = 1
            return 1
        end
        
         --ret,rec = SetOptics(gDevId, string.format("STR,%d", 15))
 --MSG.Println("tempe  %s",rec)
        
        ReadEndTime = socket.gettime()
        ReadTime = ReadEndTime - ReadStartTime
		ReadAlltime = ReadAlltime + ReadTime
        -- Judge whether LV, x, y are in the card control range
        LSpecIn = -1;
        XSpecIn = -1;
        YSpecIn = -1;
        if xyLv["Lv"] <= SpecLMax and xyLv["Lv"] >= SpecLMin  then    --judge CIE xyY in spec or not
            LSpecIn = 1;
        end

        if xyLv["x"] <= SpecXMax and xyLv["x"] >= SpecXMin then
            XSpecIn = 1;
        end

        if xyLv["y"] <= SpecYMax and xyLv["y"] >= SpecYMin then
            YSpecIn = 1;
        end

        tInput["COUNT"] = nCount
        tInput["Lv"] = tostring(xyLv["Lv"]);
        tInput["x"] = tostring(xyLv["x"]);
        tInput["y"] = tostring(xyLv["y"]);
        tInput["REGR"] = gGammaRed[GrayColorIndex];
        tInput["REGG"] = gGammaGreen[GrayColorIndex];
        tInput["REGB"] = gGammaBlue[GrayColorIndex];
		tInput["VOLR"] = "1";
        tInput["VOLG"] = "2";
        tInput["VOLB"] = "3";
        --[[
        MSG.Debug(string.format("bandindex : %2d, tOutput.REG,R : %04X, G : %04X, B : %04X, COUNT : %d", bandindex, tInput["REGR"], tInput["REGG"], tInput["REGB"], nCount))

        MSG.Debug(string.format("Mesure_L : %.3f, SpecLMax : %.3f, SpecLMin : %.3f", xyLv["Lv"], SpecLMax, SpecLMin))
        MSG.Debug(string.format("Mesure_x : %.3f, SpecXMax : %.3f, SpecXMin : %.3f", xyLv["x"], SpecXMax, SpecXMin))
        MSG.Debug(string.format("Mesure_y : %.3f, SpecYMax : %.3f, SpecYMin : %.3f", xyLv["y"], SpecYMax, SpecYMin))
        MSG.Debug(string.format("LSpecIn : %d, XSpecIn : %d, YSpecIn : %d, GrayColorIndex : %d, gGammaGrayColor[GrayColorIndex] : %d", LSpecIn, XSpecIn, YSpecIn, GrayColorIndex, gGammaGrayColor[GrayColorIndex]))
        --]]
        OnceEndTime = socket.gettime()
        OnceTuningTime = OnceEndTime - OnceStartTime
        TuningOneRegTime = TuningOneRegTime + OnceTuningTime
		if gTuningRecordContent == "" or gTuningRecordContent == nil then
			gTuningRecordContent = string.format("%2d,%3d,%3d,%3d,%4d,%4d,%4d,%8.4f,%.4f,%.4f,%8.4f,%8.4f,%.4f,%.4f,%.4f,%.4f,%2d,%2d,%2d,%6.4f,%6.4f,%6.4f,%6.4f\n", bandindex, tInput["GRAY"], GrayColorIndex, nCount, tInput["REGR"], tInput["REGG"], tInput["REGB"],xyLv["Lv"], xyLv["x"], xyLv["y"],SpecLMax,SpecLMin,SpecXMax,SpecXMin,SpecYMax,SpecYMin,LSpecIn, XSpecIn, YSpecIn, OnceTuningTime, AlgTime, WriteTime, ReadTime)
        else
			gTuningRecordContent = string.format("%s%2d,%3d,%3d,%3d,%4d,%4d,%4d,%8.4f,%.4f,%.4f,%8.4f,%8.4f,%.4f,%.4f,%.4f,%.4f,%2d,%2d,%2d,%6.4f,%6.4f,%6.4f,%6.4f\n", gTuningRecordContent, bandindex, tInput["GRAY"], GrayColorIndex, nCount, tInput["REGR"], tInput["REGG"], tInput["REGB"],xyLv["Lv"], xyLv["x"], xyLv["y"],SpecLMax,SpecLMin,SpecXMax,SpecXMin,SpecYMax,SpecYMin,LSpecIn, XSpecIn, YSpecIn, OnceTuningTime, AlgTime, WriteTime, ReadTime)
		end
		--MSG.Debug("****OCAlg.gammaOneStepCalc(G_PG_CHNO, tInput)")
		local ret1, pwrVDD = PWR.GetPwrInfo(1, POWER_TYPE_VDD)
		local ret2, pwrVDDIO = PWR.GetPwrInfo(1, POWER_TYPE_VDDIO)
		local ret3, pwrVGH = PWR.GetPwrInfo(1, POWER_TYPE_VGH)
		local ret4, pwrVBL = PWR.GetPwrInfo(1, POWER_TYPE_VBL)
		local ret5, pwrELVDD = PWR.GetPwrInfo(1, POWER_TYPE_ELVDD)
		local ret6, pwrELVSS = PWR.GetPwrInfo(1, POWER_TYPE_ELVSS)
		local ret7, pwrTPVDD = PWR.GetPwrInfo(1, POWER_TYPE_TPVDD)
		local ret8, pwrTPVDDIO = PWR.GetPwrInfo(1, POWER_TYPE_TPVDDIO)
        -- set gRecordData
        gRecordData.BandRecord[GrayColorIndex].RegValueRed    = gGammaRed[GrayColorIndex]
        gRecordData.BandRecord[GrayColorIndex].RegValueGreen  = gGammaGreen[GrayColorIndex]
        gRecordData.BandRecord[GrayColorIndex].RegValueBlue   = gGammaBlue[GrayColorIndex]
        gRecordData.BandRecord[GrayColorIndex].Mesure_Lv      = xyLv["Lv"]
        gRecordData.BandRecord[GrayColorIndex].Mesure_x       = xyLv["x"]
        gRecordData.BandRecord[GrayColorIndex].Mesure_y       = xyLv["y"]
        gRecordData.BandRecord[GrayColorIndex].SpecLMax       = SpecLMax
        gRecordData.BandRecord[GrayColorIndex].SpecLMin       = SpecLMin
        gRecordData.BandRecord[GrayColorIndex].SpecXMax       = SpecXMax
        gRecordData.BandRecord[GrayColorIndex].SpecXMin       = SpecXMin
        gRecordData.BandRecord[GrayColorIndex].SpecYMax       = SpecYMax
        gRecordData.BandRecord[GrayColorIndex].SpecYMin       = SpecYMin
		gRecordData.BandRecord[GrayColorIndex].VDD       	  = pwrVDD[4]/1000
		gRecordData.BandRecord[GrayColorIndex].IVDD           = pwrVDD[5]/100000
		gRecordData.BandRecord[GrayColorIndex].VDDIO          = pwrVDDIO[4]/1000
		gRecordData.BandRecord[GrayColorIndex].IVDDIO         = pwrVDDIO[5]/100000
		gRecordData.BandRecord[GrayColorIndex].VGH            = pwrVGH[4]/1000
		gRecordData.BandRecord[GrayColorIndex].IVGH           = pwrVGH[5]/100000
		gRecordData.BandRecord[GrayColorIndex].VBL            = pwrVBL[4]/1000
		gRecordData.BandRecord[GrayColorIndex].IVBL           = pwrVBL[5]/100000
		gRecordData.BandRecord[GrayColorIndex].ELVDD          = pwrELVDD[4]/1000
		gRecordData.BandRecord[GrayColorIndex].IELVDD         = pwrELVDD[5]/100000
		gRecordData.BandRecord[GrayColorIndex].ELVSS          = pwrELVSS[4]/1000
		gRecordData.BandRecord[GrayColorIndex].IELVSS         = pwrELVSS[5]/100000
		gRecordData.BandRecord[GrayColorIndex].TPVDD          = pwrTPVDD[4]/1000
		gRecordData.BandRecord[GrayColorIndex].ITPVDD         = pwrTPVDD[5]/100000
		gRecordData.BandRecord[GrayColorIndex].TPVDDIO        = pwrTPVDDIO[4]/1000
		gRecordData.BandRecord[GrayColorIndex].ITPVDDIO       = pwrTPVDDIO[5]/100000
		
		gRecordData.BandRecord[GrayColorIndex].POWER          = tonumber(string.format("%.3f",pwrVDD[4]/1000 * pwrVDD[5]/100000000 + pwrVDDIO[4]/1000 * pwrVDDIO[5]/100000000 + pwrVGH[4]/1000 * pwrVGH[5]/100000000 + pwrVBL[4]/1000 * pwrVBL[5]/100000000 + pwrELVDD[4]/1000 * pwrELVDD[5]/100000000 + pwrELVSS[4]/1000 * pwrELVSS[5]/100000000 + pwrTPVDD[4]/1000 * pwrTPVDD[5]/100000000 + pwrTPVDDIO[4]/1000 * pwrTPVDDIO[5]/100000000))
        
        --TuningRecord      = {}, -- Gamma-Node record
        tuningRecord = {
            tuningCount = nCount,
            REGR        = gGammaRed[GrayColorIndex],
            REGG        = gGammaGreen[GrayColorIndex],
            REGB        = gGammaBlue[GrayColorIndex],
            Mesure_Lv   = xyLv["Lv"],
            Mesure_x    = xyLv["x"],
            Mesure_y    = xyLv["y"],
            TuningTime = OnceTuningTime,
        }
        table.insert(gRecordData.BandRecord, tuningRecord)


        if (LSpecIn == 1 and XSpecIn == 1 and YSpecIn == 1) then

            gRecordData.BandRecord[GrayColorIndex].PointTuningResult         = 0 -- 0:OK,1:NG
			local onegraytuningtimeend = socket.gettime()
			gRecordData.BandRecord[GrayColorIndex].PointTuningtime = tonumber(string.format("%.3f",onegraytuningtimeend - onegraytuningtimestart))
			if gTuningResultContent == nil then
				gTuningResultContent = string.format("%2d,%3d,%3d,%3d,%4d,%4d,%4d,%8.4f,%.4f,%.4f,%8.4f,%8.4f,%.4f,%.4f,%.4f,%.4f,%2d,%2d,%2d,%6.4f,%6.4f,%6.4f,%6.4f\n", bandindex, tInput["GRAY"], GrayColorIndex, nCount, tInput["REGR"], tInput["REGG"], tInput["REGB"],xyLv["Lv"], xyLv["x"], xyLv["y"],SpecLMax,SpecLMin,SpecXMax,SpecXMin,SpecYMax,SpecYMin,LSpecIn, XSpecIn, YSpecIn, TuningOneRegTime, AlgAllTime, WtitrAllTime, ReadAlltime)
				ReadAlltime = 0
				AlgAllTime = 0
				WtitrAllTime = 0
				TuningOneRegTime = 0
			else
				gTuningResultContent = string.format("%s%2d,%3d,%3d,%3d,%4d,%4d,%4d,%8.4f,%.4f,%.4f,%8.4f,%8.4f,%.4f,%.4f,%.4f,%.4f,%2d,%2d,%2d,%6.4f,%6.4f,%6.4f,%6.4f\n", gTuningResultContent, bandindex, tInput["GRAY"], GrayColorIndex, nCount, tInput["REGR"], tInput["REGG"], tInput["REGB"],xyLv["Lv"], xyLv["x"], xyLv["y"],SpecLMax,SpecLMin,SpecXMax,SpecXMin,SpecYMax,SpecYMin,LSpecIn, XSpecIn, YSpecIn, TuningOneRegTime, AlgAllTime, WtitrAllTime, ReadAlltime)
				ReadAlltime = 0
				AlgAllTime = 0
				WtitrAllTime = 0
				TuningOneRegTime = 0
			end
            --F_GammaIvpFeed(GrayColorIndex)
            MSG.Debug(">>>PASS<<<", "GREEN")
            nRet = 0;
            break;
        else
            gRecordData.BandRecord[GrayColorIndex].PointTuningResult         = 1 -- 0:OK,1:NG
			local onegraytuningtimeend = socket.gettime()
			gRecordData.BandRecord[GrayColorIndex].PointTuningtime = tonumber(string.format("%.3f",onegraytuningtimeend - onegraytuningtimestart))
            OnceStartTime = socket.gettime()
            AlgStartTime = socket.gettime()
            --[[
            MSG.Println("******************1")
            MSG.Println("******************2")
            MSG.Println("%d", g_PG_CHNO)
            for k, v in pairs(tInput) do
                MSG.Debug("%s : %s", k, v)
            end
            
            MSG.Println("******************3")
            MSG.Println("******************4")
            --]]
            tCalOutput = OCAlg.gammaOneStepCalc(chn, tInput);
            AlgEndTime = socket.gettime()
            AlgTime = AlgEndTime - AlgStartTime
			AlgAllTime = AlgAllTime + AlgTime
            -- update GammaRed,GammaGreen,GammaBlue
            gGammaRed[GrayColorIndex] = tonumber(tCalOutput["REGR"]);   --word to Number (dec)
            gGammaGreen[GrayColorIndex] = tonumber(tCalOutput["REGG"]);
            gGammaBlue[GrayColorIndex] = tonumber(tCalOutput["REGB"]);
   
			MSG.Debug("------------------")
            MSG.Debug("------------------------------------GrayColorIndex : %d", GrayColorIndex)
            MSG.Debug(tCalOutput["REGR"])
            MSG.Debug(tCalOutput["REGG"])
            MSG.Debug(tCalOutput["REGB"])
            MSG.Debug("------------------------------------2")
            --]]
			if gGammaGrayColor[GrayColorIndex] ~=  255  then
				for j = GrayColorIndex - 1, GrayColorIndex - gMAX_BLIND_NUM, -1 do
					if gGammaTuningEnable[j] == 1 then
						lastadjustindex = j
						break
					end
				end
				if gGammaRed[GrayColorIndex] > gGammaRed[lastadjustindex] then
					gGammaRed[GrayColorIndex] = gGammaRed[lastadjustindex];
				end
                
				if gGammaGreen[GrayColorIndex] > gGammaGreen[lastadjustindex] then
					gGammaGreen[GrayColorIndex] = gGammaGreen[lastadjustindex];
				end
				if gGammaBlue[GrayColorIndex] > gGammaBlue[lastadjustindex] then
					gGammaBlue[GrayColorIndex] = gGammaBlue[lastadjustindex];
				end
                
            end
        
			--]]
            if gGammaRed[GrayColorIndex] == nil then
                MSG.Error("OCAlg return gamma data is nil! GrayColorIndex : %d", GrayColorIndex)
                nRet = 1;
                break;
            end
            
            if gGammaRed[GrayColorIndex] >= 0xFFF 
            or gGammaRed[GrayColorIndex] < 0 
            or gGammaGreen[GrayColorIndex] >= 0xFFF 
            or gGammaGreen[GrayColorIndex] < 0 
            or gGammaBlue[GrayColorIndex] >= 0xFFF 
            or gGammaBlue[GrayColorIndex] < 0  then
                MSG.Debug("gammaOneStepCalc RGB reg value Out of range ~~")
            end

            --print("tCalOutput")
            --if(type(tCalOutput) == "string") then
            --  print(tCalOutput)
            --else
            --  for k, v in pairs(tCalOutput) do
            --    print(k .. " : " .. v)
            --  end
            --end
--
            --print("***************tConfig****************end222")
        end
        tCount = tCount + 1;

        if tCount > MaxIteration then
			if gTuningResultContent == nil then
				gTuningResultContent = string.format("%2d,%3d,%3d,%3d,%4X,%4X,%4X,%8.4f,%.4f,%.4f,%8.4f,%8.4f,%.4f,%.4f,%.4f,%.4f,%2d,%2d,%2d,%6.4f,%6.4f,%6.4f,%6.4f\n", bandindex, tInput["GRAY"], GrayColorIndex, nCount, tInput["REGR"], tInput["REGG"], tInput["REGB"],xyLv["Lv"], xyLv["x"], xyLv["y"],SpecLMax,SpecLMin,SpecXMax,SpecXMin,SpecYMax,SpecYMin,LSpecIn, XSpecIn, YSpecIn, OnceTuningTime, AlgTime, WriteTime, ReadTime)
			else
				gTuningResultContent = string.format("%s%2d,%3d,%3d,%3d,%4X,%4X,%4X,%8.4f,%.4f,%.4f,%8.4f,%8.4f,%.4f,%.4f,%.4f,%.4f,%2d,%2d,%2d,%6.4f,%6.4f,%6.4f,%6.4f\n", gTuningResultContent, bandindex, tInput["GRAY"], GrayColorIndex, nCount, tInput["REGR"], tInput["REGG"], tInput["REGB"],xyLv["Lv"], xyLv["x"], xyLv["y"],SpecLMax,SpecLMin,SpecXMax,SpecXMin,SpecYMax,SpecYMin,LSpecIn, XSpecIn, YSpecIn, OnceTuningTime, AlgTime, WriteTime, ReadTime)
            end
        end
	end

	--if nRet == 0 then
	--	Ret = true
	--else
	--	Ret = false
	--end

	tuning_end_time = socket.gettime()
	tunning_time = tuning_end_time - tuning_start_time

    -- print to UIS
    GammaTuningOnePointPrint2UIS(GrayColorIndex)

    return nRet
end


--*******************************************************************************
--* Function Name  : ParseLine
--* Description    : Parse string to table
--* Input          : str(string)
--* Input          : split()
--* Return         : tab(table)
--*******************************************************************************
local function ParseLine(strline)
    strline = strline .. ',';  -- ending comma
    local t = {};  -- table to collect fields
    local fieldstart = 1;

    repeat
        -- next field is quoted? (start with `"'?)
        if string.find(strline, '^"', fieldstart) then
            local a, c;
            local i  = fieldstart;
            repeat
                -- find closing quote
                a, i, c = string.find(strline, '"("?)', i+1);
            until c ~= '"'; -- quote not followed by quote?
            if not i then
                error('unmatched "');
            end
            local f = string.sub(strline, fieldstart+1, i-1);
            table.insert(t, (string.gsub(f, '""', '"')));
            fieldstart = string.find(strline, ',', i) + 1;
        else    -- unquoted; find next comma
            local nexti = string.find(strline, ',', fieldstart);
            table.insert(t, string.sub(strline, fieldstart, nexti-1));
            fieldstart = nexti + 1;
        end
    until fieldstart > string.len(strline);
    return t;
end

--*******************************************************************************
--* Function Name  : ReadCsv
--* Description    :  read CSV file to table
--* Input          : str(string)
--* Input          : split()
--* Return         : outresults(table)
--*******************************************************************************
local function ReadCsv(strFileName)
    local file = assert(io.open(strFileName, "r"));
    local line = {};
    local outresults = {};
    local linecontent = {};

    while true do
        line = file:read(); --read by line
        if nil ~= line then
            linecontent = ParseLine(line);
            table.insert(outresults, linecontent);
        else
            file:close();
            break;
        end
    end

    return outresults;
end


--*******************************************************************************
--* Function Name  : WriteCsv
--* Description    : table  Write to CSV file
--* Input          : strFileName
--* Description    : tContent
--* Return         : str(string)
--*******************************************************************************
function WriteCsv(strFileName, tContent)
    local file = ""
    local line = ""

    for i = 1, #tContent do
        for j = 1, #tContent[i] do
        if string.find(tContent[i][j], '[,"]') then
    
            tContent[i][j] = '"' .. string.gsub(tContent[i][j], '"', '""') .. '"';
        end
        line = line .. tContent[i][j] .. ","
        end
        line = line .. "\n"
    end
    
    file = assert(io.open(strFileName, "a+b"));--去掉回车
    file:write(line);
    file:close();

end


--*******************************************************************************
--* Function Name   : gray_csv
--* Description     : save data
--* Input           : strFileName
--* Input           : tContent
--* Return          : str(string)
--*******************************************************************************
function gray_csv()

    local FileName = GetLuaFolderName()
    --print(G_FileName)
    FileName = FileName .. "gammatuning.csv"
    WriteCsv(FileName, G_csvdatafile);
    
    return;

end

--[[
CSV = {
    READ = ReadCsv,
    WRITE = WriteCsv
}

SAVECSV = {

    GRAY  = gray_csv; -- Save gamma tuning data

}
--]]
--*******************************************************************************
--* Function Name  : F_UPDATA_REFERENCE_BY_TMP_REG
--* Description    : save default data
--* Return         : nil
--*******************************************************************************
local function F_UPDATA_REFERENCE_BY_TMP_REG()

    local num = #g_REF_REG_DATA;
    local nposition = #g_REF_REG_DATA;
    
    if nposition < g_MAX_REFERCE_NUM then
        g_CUR_REF_POS = nposition;
    end
    
    g_CUR_REF_POS = g_CUR_REF_POS + 1;
    
    if g_CUR_REF_POS > g_MAX_REFERCE_NUM then
        g_CUR_REF_POS = g_CUR_REF_POS - g_MAX_REFERCE_NUM;
    end
    
    g_REF_REG_DATA[g_CUR_REF_POS] = g_TMP_REFREG_DATA;

end

--*******************************************************************************
--* Function Name  : F_UPDATA_REFERENCE_BY_TMP_REG
--* Description    : update default data
--* Return         : nil
--*******************************************************************************
local function F_UPDATA_TMP_REG_BY_REG_DATA()

    g_TMP_REFREG_DATA[1] = {nil}
    g_TMP_REFREG_DATA[2] = {nil}
    g_TMP_REFREG_DATA[3] = {nil}
    
    -- update Regs Value
    for i = 1, #gGammaGrayColor do
        g_TMP_REFREG_DATA[1][i] = gGammaRed[i];
        g_TMP_REFREG_DATA[2][i] = gGammaGreen[i];
        g_TMP_REFREG_DATA[3][i] = gGammaBlue[i];
    end

end

--*******************************************************************************
--* Function Name  : F_FIND_SUITABLE_POS_BY_BAND
--* Description    : According to the adjusted value of the first band, the best initial value of the following band is obtained
--* Input          : bandindex 
--* Return         : nil
--*******************************************************************************
function F_FIND_SUITABLE_POS_BY_BAND(bandindex)

    local lastbandindex = bandindex - 1;
    local bandend = 0;
    local bandstart;
    local nMinValue = 0xFFFFFFFF;
    local nTmpValue = 0;
    local nMinIndex = 0xFFFFFFFF;
    local nAbsvalue = 0;

    bandstart =( bandindex - 1 ) * gMAX_BLIND_NUM + 1;
    bandend = bandindex * gMAX_BLIND_NUM;

    MSG.Debug("REF NUM " ..  tostring(#g_REF_REG_DATA), "RED");

    for i = 1, #g_REF_REG_DATA do

        nTmpValue = 0;
        for j = bandstart, bandend do

            if g_REF_REG_DATA[i][1][j] == nil then
                print("the cur ref " ..  tostring(i) .. "; cur pos " .. tostring(j), "RED");
            end

            if gGammaRed[j] == nil then
                print("the cur Gamma " ..  tostring(i) .. "; cur pos " .. tostring(j), "RED");
            end


            nAbsvalue = math.abs(g_REF_REG_DATA[i][1][j] - gGammaRed[j]);
            nTmpValue =  nTmpValue + nAbsvalue;

            nAbsvalue = math.abs(g_REF_REG_DATA[i][2][j] - gGammaGreen[j]);
            nTmpValue =  nTmpValue + nAbsvalue;

            nAbsvalue = math.abs(g_REF_REG_DATA[i][3][j] - gGammaBlue[j]);
            nTmpValue =  nTmpValue + nAbsvalue;

            --nTmpValue =  nTmpValue + math.abs(g_REF_REG_DATA[i][2][j] - GammaGreen[j]);
            --nTmpValue =  nTmpValue + math.abs(g_REF_REG_DATA[i][3][j] - GammaBlue[j]);
        end

        if nTmpValue <  nMinValue then
            nMinValue = nTmpValue;
            nMinIndex = i;
        end
    end

    return nMinIndex;

end

--*******************************************************************************
--* Function Name  : F_SAVE_INIT_REG
--* Description    : save Tuning value to csv
--* Return         : nil
--*******************************************************************************
function F_SAVE_INIT_REG()

    local bandno = 0;
    local index = 0;

    local tMeanValue = {}
    local g_tmpdata = {{}};
    local tmpRegData = {{{}}};
    local nTmpGoodData = 0;
    local filename = "";
    local sfilename = string.format("CSV/CH%d_InitReg.csv", g_PG_CHNO);

    filename = gScriptFolderPath .. sfilename;
    --filename = string.format("%s");

    local file = io.open(filename, "w");
    file:close();

    local n = #g_REF_REG_DATA;

    local csvcontent = {{"num", tostring(n), tostring(g_CUR_REF_POS)}}

    WriteCsv(filename, csvcontent);

    for i = 1, n  do

        tmpRegData = g_REF_REG_DATA[i];

        -- GROUP , BAND,  no, GRAY
        for j = 1, #gGammaGrayColor do
            --bandno, index = math.modf((j - 1) / gMAX_BLIND_NUM);

            bandno = math.floor((j - 1) / gMAX_BLIND_NUM);
            index = j;

            tMeanValue[index] = {};
            g_tmpdata[index] = {};

            g_tmpdata[index][1] = string.format("%d-%d-%d-%d",i, bandno, j, gGammaGrayColor[j]);
            g_tmpdata[index][2] = string.format("%x", tmpRegData[1][j]);
            g_tmpdata[index][3] = string.format("%x", tmpRegData[2][j]);
            g_tmpdata[index][4] = string.format("%x", tmpRegData[3][j]);

            if n == i and n ~= 1 then

                tMeanValue[index][1] = string.format("%d-%d-%d-%d",(i + 1), bandno, j, gGammaGrayColor[j]);

                nTmpGoodData = math.ceil((g_REF_MEAN_DATA[1][j] * (n - 1) + gGammaRed[j]) / n) ;
                tMeanValue[index][2] = string.format("%x", nTmpGoodData);

                nTmpGoodData = math.ceil((g_REF_MEAN_DATA[2][j] * (n - 1) + gGammaGreen[j]) / n) ;
                tMeanValue[index][3] = string.format("%x", nTmpGoodData);

                nTmpGoodData = math.ceil((g_REF_MEAN_DATA[3][j] * (n - 1) + gGammaBlue[j]) / n) ;
                tMeanValue[index][4] = string.format("%x", nTmpGoodData);
            end

            if (j  == #gGammaGrayColor) then
                WriteCsv(filename, g_tmpdata);

                if i == n and n ~= 1 then
                    WriteCsv(filename, tMeanValue);
                end

                
            end
        end
    g_tmpdata = {{}};
    end

end

--*******************************************************************************
--* Function Name  : F_READ_INIT_REG
--* Description    : GET tuning default value by CSV 
--* Return         : nil
--*******************************************************************************
function F_READ_INIT_REG()

    local filename = "";
    local nTotalnum = 0;
    local tmpdata = {};
    local tabTmp = {};
    local g_tmpdata = {{}};
    local strline = "";
    local sfilename = string.format("CSV/CH%d_InitReg.csv", g_PG_CHNO);
    
    filename = gScriptFolderPath  .. sfilename;
    --filename = ".\CSV\CH1_InitReg.csv"
    MSG.Debug("F_READ_INIT_REG : " .. filename)
    local fileexist = io.open(filename, "rb");

    if fileexist then
        fileexist:close()
    else
        --print("F_READ_INIT_REG not find ", "RED");
        MSG.Debug("F_READ_INIT_REG not find ", "RED")
        return;
    end

    tmpdata = ReadCsv(filename);
    --table.insert()
    nTotalnum = tonumber(tmpdata[1][2]);
    if #tmpdata <= 5 or nTotalnum  < 0 then
        --print("F_READ_INIT_REG failed ", "GREEN");
        MSG.Debug("F_READ_INIT_REG failed ", "GREEN")
        return;
    end

    for i = 1, nTotalnum  do
        g_REF_REG_DATA[i] = {};
        for j = 1, 3 do
        g_REF_REG_DATA[i][j] = {};
        end
    end

    g_REF_MEAN_DATA[1] = {}
    g_REF_MEAN_DATA[2] = {}
    g_REF_MEAN_DATA[3] = {}
    
    g_TUNING_GAMMA_SAVE[1] = {}
    g_TUNING_GAMMA_SAVE[2] = {}
    g_TUNING_GAMMA_SAVE[3] = {}

    g_CUR_REF_POS = tonumber(tmpdata[1][3]); -- 当前位置

        for i = 2, #tmpdata do
        tabTmp = {};
        local fieldstart = 1;
        local datelen = string.len(tmpdata[i][1]);
    
        strline = tmpdata[i][1] .. '-';
        repeat
            local nexti = string.find(strline, '-', fieldstart);
            table.insert(tabTmp, string.sub(strline, fieldstart, nexti-1));
            fieldstart = nexti + 1;
    
        until fieldstart >= datelen
    
        --g_REF_REG_DATA[tonumber(tabTmp[1])] = {};
        -- GROUP , BAND,  no, GRAY
        --print(strline)
    
        if tonumber(tabTmp[1]) == (nTotalnum + 1) or nTotalnum == 1 then
            g_REF_MEAN_DATA[1][tonumber(tabTmp[3])] = tonumber(tmpdata[i][2], 16);
            g_REF_MEAN_DATA[2][tonumber(tabTmp[3])] = tonumber(tmpdata[i][3], 16);
            g_REF_MEAN_DATA[3][tonumber(tabTmp[3])] = tonumber(tmpdata[i][4], 16);
    
        else
            g_REF_REG_DATA[tonumber(tabTmp[1])][1][tonumber(tabTmp[3])] = tonumber(tmpdata[i][2], 16);
            g_REF_REG_DATA[tonumber(tabTmp[1])][2][tonumber(tabTmp[3])] = tonumber(tmpdata[i][3], 16);
            g_REF_REG_DATA[tonumber(tabTmp[1])][3][tonumber(tabTmp[3])] = tonumber(tmpdata[i][4], 16);
        end
    
        if nTotalnum == 1 then
            g_REF_REG_DATA[tonumber(tabTmp[1])][1][tonumber(tabTmp[3])] = tonumber(tmpdata[i][2], 16);
            g_REF_REG_DATA[tonumber(tabTmp[1])][2][tonumber(tabTmp[3])] = tonumber(tmpdata[i][3], 16);
            g_REF_REG_DATA[tonumber(tabTmp[1])][3][tonumber(tabTmp[3])] = tonumber(tmpdata[i][4], 16);
        end
    
        if tonumber(tabTmp[1]) == g_CUR_REF_POS and g_CUR_REF_POS ~= 0 then
            g_TUNING_GAMMA_SAVE[1][tonumber(tabTmp[3])] = tonumber(tmpdata[i][2], 16);
            g_TUNING_GAMMA_SAVE[2][tonumber(tabTmp[3])] = tonumber(tmpdata[i][3], 16);
            g_TUNING_GAMMA_SAVE[3][tonumber(tabTmp[3])] = tonumber(tmpdata[i][4], 16);
    
        end

    end

    --print("total num " .. tostring(nTotalnum) .. "; ref num " .. tostring(#g_REF_REG_DATA), "BLACK");
    MSG.Debug("total num " .. tostring(nTotalnum) .. "; ref num " .. tostring(#g_REF_REG_DATA), "BLACK");
    -- GROUP , BAND, RGB, no, GRAY
    for j = 1, #gGammaGrayColor do
        gGammaRed[j] = g_REF_MEAN_DATA[1][j];
        gGammaGreen[j] = g_REF_MEAN_DATA[2][j];
        gGammaBlue[j] = g_REF_MEAN_DATA[3][j];
    end

end


--*******************************************************************************
--* Function Name  : F_SAVE_TUNING_INIT_LAST_RESULT
--* Description    : 
--* Return         : nil
--*******************************************************************************
function F_SAVE_TUNING_INIT_LAST_RESULT()

    local filename = "";
    
    local bandno = 0;
    local index = 0;
    local num = 0;
    local g_tmpdata = {{}};
    local tmpRegData = {{{}}};
    local nTmpGoodData = 0;
    
    local sfilename = string.format("CSV/CH%d_tuningreg.csv", g_PG_CHNO);
    
    filename = gScriptFolderPath  .. sfilename;
    
    local file1 = io.open(filename, "w");
    file1:close();
    
    for i = 1, #gGammaGrayColor do
        g_tmpdata = {}
        g_tmpdata = TMP_LOG_CSV[i];
        WriteCsv(filename, g_tmpdata);
    end
    
    filename = filename .. "last.csv";
    file1 = io.open(filename, "w");
    file1:close();
    
    for i = 1, #gGammaGrayColor do
        g_tmpdata = {}
        num = #TMP_LOG_CSV[i];
        g_tmpdata ={TMP_LOG_CSV[i][num]};
        WriteCsv(filename, g_tmpdata);
    end

end


--*******************************************************************************
--* Function Name  : F_UPDATA_REFERENCE_VALUE
--* Description    : 更新参考值
--* Return         : nil
--*******************************************************************************
function F_UPDATA_REFERENCE_VALUE()
    F_UPDATA_TMP_REG_BY_REG_DATA();
    F_UPDATA_REFERENCE_BY_TMP_REG();
end

--*******************************************************************************
--* Function Name  : F_UPDATA_INIT_REG_VALUE_BY_BAND
--* Description    : band reference resources
--* Return         : nil
--*******************************************************************************
function F_UPDATA_INIT_REG_VALUE_BY_BAND(bandindex)

    local nMinIndex = F_FIND_SUITABLE_POS_BY_BAND(bandindex);
    
    -- default value is nil
    if nMinIndex == 0xFFFFFFFF then
        return;
    end
    
    local lastbandindex = bandindex - 1;
    local bandend = bandindex * gMAX_BLIND_NUM;
    local bandstart =(bandindex-1) * gMAX_BLIND_NUM + 1;

    MSG.Debug("F_UPDATA_INIT_REG_VALUE_BY_BAND INDEX " .. tostring(nMinIndex), "RED");

    for i = 1, #gGammaGrayColor do
        if i <  bandstart  or i > bandend then -- 还没有tuning的寄存器需要更新
        gGammaRed[i] = g_REF_REG_DATA[nMinIndex][1][i];
        gGammaGreen[i] = g_REF_REG_DATA[nMinIndex][2][i];
        gGammaBlue[i] = g_REF_REG_DATA[nMinIndex][3][i];
        end
    end

end

--*******************************************************************************
--* Function Name  : F_UPDATA_BandByPWMAndLikelyBand
--* Description    : 
--* Input          : outbandindex
--* Input          : inbandindex 
--* Input          : pwmCount 
--* Return         : nil
--*******************************************************************************
function F_UPDATA_BandByPWMAndLikelyBand(outbandindex, inbandindex, pwmCount)

    local nMinIndex = F_FIND_SUITABLE_POS_BY_BAND(inbandindex);
    
    -- 
    if nMinIndex == 0xFFFFFFFF then
        return;
    end
    
    local outStart =  (outbandindex - 1) * gMAX_BLIND_NUM + 1;
    local outEnd = outbandindex * gMAX_BLIND_NUM;
    
    local nOffset = (outbandindex - inbandindex) * gMAX_BLIND_NUM;
    
    for i = outStart,outEnd - 1 do  -- reference resources
        if (i - outStart) < pwmCount then  
            gGammaRed[i] = gGammaRed[i - nOffset];
            gGammaGreen[i] = gGammaGreen[i - nOffset];
            gGammaBlue[i] = gGammaBlue[i - nOffset];
        else
            gGammaRed[i] = g_REF_REG_DATA[nMinIndex][1][i];
            gGammaGreen[i] = g_REF_REG_DATA[nMinIndex][2][i];
            gGammaBlue[i] = g_REF_REG_DATA[nMinIndex][3][i];
        end
    
    end


end



--*******************************************************************************
--* Function Name  : F_SAVE_BP_DATA
--* Description    : tuning end,update Reg value
--* Input          : band
--* Input          : gray
--* Input          : RVALUE
--* Input          : GVALUE
--* Input          : BVALUE
--* Input          : x
--* Input          : y
--* Input          : lv
--* Return         : nil
--*******************************************************************************
function F_SAVE_BP_DATA(band, gray, RVALUE,GVALUE, BVALUE, x,y,lv)

    local tmpdata = {}
    local filename = "";
    local filenameLvxy = ""
    local sfilename = string.format("CSV/band%d_W%d.csv", band, gray);
    
    filename =  gScriptFolderPath .. sfilename;
    
    
    tmpdata[1] = {}
    tmpdata[1][1] = x
    tmpdata[1][2] = y
    tmpdata[1][3] = lv
    tmpdata[1][4] = math.ceil(RVALUE)
    tmpdata[1][5] = math.ceil(GVALUE)
    tmpdata[1][6] = math.ceil(BVALUE)
    
    WriteCsv(filename, tmpdata);

end

--*******************************************************************************
--* Function Name  : F_Clear_StopState
--* Description    : clear ARM stop state
--* Input          : nil
--* Return         : nil
--*******************************************************************************
function F_Clear_StopState(...)
	SetGammaStatus(0);
end


GAMMA = {
    INIT            = F_GammaTuningInit,  -- 
    TUNING          = F_GammaTuningOnePoint, -- 
    sendCSV2PC      = F_SaveCSV2PC,
    setMaxIteration = setMaxIteration,
    getMaxIteration = getMaxIteration,
	StopGammaEnable = F_Clear_StopState,
}
