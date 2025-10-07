--/******************** JC ***********************************************
--* File Name          : gammaCfg.lua
--* Author             : yinsjun
--* Version            : V1.0.0
--* Date               : 2020-04-03
--* Description        : Gamma public function
--*********************************************************************/
require "os" --

local socket = require "socket"

----------------------------------------------------------------------------
-----------------------------Gamma public methods---------------------------
-- Gamma band index
gGam1   = 1
gGam2   = 2
gGam3   = 3
gGam4   = 4
gGam5   = 5
gGam6   = 6
gGam7   = 7
gGam8   = 8
gGam9   = 9
gGam10  = 10
gGam11  = 11
gGam12  = 12
gGam13  = 13
gGam14  = 14
gGam15  = 15
gGam16  = 16
gGam17  = 17
gGam18  = 18
gGam19  = 19
gGam20  = 20
gGam21  = 21
gGam22  = 22
gGam23  = 23
gGam24  = 24
gGam25  = 25
gGam26  = 26
gGam27  = 27
gGam28  = 28
gGam29  = 29
gGam30  = 30

gScriptFolderPath = "" -- Script Folder Path

gGammaGrayColor     = {};   --Gamma node Gray
gGammaTuningEnable  = {};   --Gamma node Tuning Enable enable

gGammaTarget_L      = {};   --Gamma Lv Target
gGammaTarget_x      = {};   --Gamma x Target
gGammaTarget_y      = {};   --Gamma y Target

gGammaTuningLimit_L = {};       --Lv Target Upward(+) deviation(unit:%).if downward(-) deviation is nil, use to Upward and downward deviation
gGammaTuningLimit_x = {};       --x Target Upward(+) deviation(unit:%).if downward(-) deviation is nil, use to Upward and downward deviation
gGammaTuningLimit_y = {};       --y Target Upward(+) deviation(unit:%).if downward(-) deviation is nil, use to Upward and downward deviation

gGammaTuningLimit_L_N = {};     --Lv Target downward(-) deviation(unit:%)
gGammaTuningLimit_x_N = {};     --x Target downward(-) deviation(unit:%)
gGammaTuningLimit_y_N = {};     --y Target downward(-) deviation(unit:%)

gGammaTuningSpecLvXY = {}       --Lv,x,y  Gamma Tuning Spec

gGammaRed = {};                 -- Gamma node Gray Red Register Value
gGammaRedAddr = {};             -- Gamma node Gray Red Register Address
gGammaGreen = {};               -- Gamma node Gray Green Register Value
gGammaGreenAddr = {};           -- Gamma node Gray Green Register Address
gGammaBlue = {};                -- Gamma node Gray Blue Register Value
gGammaBlueAddr = {};            -- Gamma node Gray Blue Register Address

gGammaRedValueMax   = {}        -- Gamma node Gray Red Register Max-Value
gGammaGreenValueMax = {}        -- Gamma node Gray Green Register Max-Value
gGammaBlueValueMax  = {}        -- Gamma node Gray Blue Register Max-Value


-- tuning Result(0:OK,1:NG)
gRecordData = {
    TuningResult = 0, -- all tuning Result
    StopTuning = 0,   -- Abnormal interrupt
    BindResult = {},  -- every band tuning Result
    BandRecord = {},

}; 

----------------------------------------------------------------------------
-----------------------------Gamma OCAlg config-----------------------------
gAdjustedBandCount = 0          -- Total number of adjusted bands
gINIT_VALUE_TYPE = 1;           -- use Init value enable(0:not use, 1:use)
gGammaBalanceTuningMode = 2;    -- White balance adjustment mode (0: normal, 1: six times of white balance, 2: multiple groups of white balance)
gGammaTuningMode = 0;           -- Gamma Tuning Mode(0: W Tuning, 1:RGB Tuning)
gGammaRegMeanValueEnable = 1;   -- Gamma Register mean optimization enable

gGammaCurve = 2.2               -- Gamma Curve setting
gGAMMA_IC_TYPE = "";

gFLOAT_LIMIT = 0.00001          -- Judge brightness threshold

gMAX_GAMMA_REG_STEP = 30        -- GAMMA REG Max-STEP
-- GAMMA tuning config
gMaxIteration = 300              -- Maximum number of iterations

----------------------------------------------------------------------------
-----------------------------Optical Config---------------------------------
gInitMode = 1                   -- Internal trigger

gFreq_90Hz = 90.00;
gFreq_60Hz = 60.00; --Normal mode
gFreq_30Hz = 30.00; --AOD mode

gOpticalType = 2;   --0 : 310; 1:hyp; 2:410
gPreMode = 0;       -- Default manual mode needs to initialize the assignment 0 is invalid

gLPMCollectTime = 0xFF;     -- LPM Collect Time
gCalibrateCH = 0            -- Calibrate CH 
gMaxDefaultSDV = 0x1FFFFFF;
gOPTDevID = 1
gOPTSensorID = 1

----------------------------------------------------------------------------
-----------------------------InitRegValue-----------------------------------
g_PG_CHNO = 1               -- PG Channel

g_MAX_REFERCE_NUM = 80;     -- Maximum number of reference value stores
g_CUR_REF_POS = 1;          -- Current updated location

g_REF_REG_DATA = {nil};     -- Record the adjusted value of each screen to update the initial value and speed up the adjustment steps
g_TMP_REFREG_DATA = {nil};  -- Temporary record adjustment register

g_REF_MEAN_DATA = {nil}     -- Record average

g_TUNING_GAMMA_SAVE = {nil};

gScriptFolderPath = "";     --Script Folder Path
----------------------------------------------------------------------------
--------------------------------LOG------------------------------------------

UISTitleTimeGamma = 0 -- Times of gamma tunning Title printing(UIS)
----------------------------------------------------------------------------