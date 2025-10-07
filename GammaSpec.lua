require "gammaCfg"

---------------- OTP config-----------------
gOTPWriteEnable = 1;-- OTP enable --1 为使能开，0为使能关
g_COLLECT_DATA_ENABLE = 0; -- 数据采集使能

-------------- OPTICAL config -----------
-- 0 : PC USB
-- 1 : PG 361 USB
gOPTICALPath = 0;--1

-- 1 : PG 361 USB3.0
-- 2 : PG 361 USB2.0
gDevId =1  

--memorychannel: 0~99
gMemoryChanne = 1
gProbeMemoryChanne  = 1

--gProbeMesMode: 0-Slow, 1-Fast, 2-LTD Auto, 3-Auto
gMesMode = 1
gProbeMesMode  = 1

--gProbeDisplayMode : 0-xyLv, 1-T△uvLv, 2-Analyzer, 3-Analyzer G-REF, 4-Analyzer R-REF, 5-u'v'Lv, 6-Flicker, 7-XYZ, 8-λd,Pe,Lv
gDisplayMode = 0
gProbeDisplayMode  = 0


gProbeType = 1; --0:CA310  1:CA410  2:EYE2

----------------Gamma DLL-----------------------------
gALG_TYPE = 0;	--ALG_TYPE 0:OFF 3:ON -- 算法流程：0：没有模型; 3：有模型

----------------Gamma tuning config-----------------------------
gMAX_BLIND_NUM = 35 -- 绑点个数

gMaxIteration = 300              -- Maximum number of iterations

gReadInitReg = 1 --是否从InitReg.csv中获取初始值。1:从InitReg.csv获取初始值。其他:自定义F_READ_INIT_REG_BY_USER()

gDelayAfterGammaRegWrite = 50; --写gamma寄存器之后采集色度亮度的延时时间

gDelayAfterGammaPtnShow = 50; --显示gamma画面之后采集色度亮度的延时时间

----------------Power collect -----------------
gPowerCollectEn = 0;  --0:GAMMA.TUNING(i)过程中不采集电流电压。 1：调节过程中实时采集电流电压

g_PG_CHNO = 1;

gGam1 	= 1
gGam2	= 2
gGam3	= 3
gGam4	= 4
gGam5	= 5
gGam6	= 6
gGam7	= 7
gGam8	= 8
gGam9	= 9
gGam10	= 10
gGam11	= 11
gGam12	= 12
gGam13	= 13
gGam14	= 14
gGam15	= 15
gGam16	= 16
gGam17 	= 17
gGam18	= 18
gGam19	= 19
gGam20	= 20
gGam21	= 21
gGam22	= 22
gGam23	= 23
gGam24	= 24
gGam25	= 25
gGam26	= 26
gGam27	= 27
gGam28	= 28
gGam29	= 29
gGam30	= 30
gGam31	= 31
gGam32	= 32
gGam33	= 33
gGam34	= 34
gGam35	= 35
gGam36	= 36
gGam37	= 37
gGam38	= 38
gGam39	= 39
gGam40	= 40


gGammaTarget = {
	
--	[gGam1]  =  {0.290, 0.315, 2.2, 991.6, 0.001,255,0xFFF,0xD300}, --991.6 860  band0  0xD300-->gray0
--	[gGam2]  =  {0.290, 0.315, 2.2, 755.2, 0.001,255,0xD55,0xD200}, --755.2 655
--	[gGam3]  =  {0.290, 0.315, 2.2, 530.5, 0.001,255,0xA9A,0xD100}, --530.5 460
--	[gGam4]  =  {0.290, 0.315, 2.2, 351.7, 0.001,255,0x855,0xD000}, --351.7 305
--	[gGam5]  =  {0.290, 0.315, 2.2, 213.3, 0.001,255,0x65D,0xCF00}, --213.3 185
--	[gGam6]  =  {0.290, 0.315, 2.2, 212.8, 0.001,255,0x65C,0xCE00}, --212.8 184.5
--	[gGam7]  =  {0.290, 0.315, 2.2, 86.5,  0.001,255,0x3D0,0xCD00}, --86.5   75
--	[gGam8]  =  {0.290, 0.315, 2.2, 27.7,  0.001,255,0x19E,0xCC00}, --27.7  24
--	[gGam9]  =  {0.290, 0.315, 2.2, 5.7,   0.001,255,0x001,0xCB00}, --5.7   5  //NIO SPEC


	[gGam1]  =  {0.318, 0.318, 2.2, 1300, 0.001,255,0xFFF,0xD300}, --991.6 860  band0  0xD300-->gray0  4095
	[gGam2]  =  {0.318, 0.318, 2.2, 955.2, 0.001,255,0xD55,0xD200}, --755.2 655    3413
	[gGam3]  =  {0.318, 0.318, 2.2, 724.6, 0.001,255,0xA9A,0xD100}, --530.5 455    2714
	[gGam4]  =  {0.318, 0.318, 2.2, 545.9, 0.001,255,0x855,0xD000}, --351.7 300    2133
	[gGam5]  =  {0.318, 0.318, 2.2, 313.1, 0.001,255,0x65D,0xCF00}, --213.3 185    1629
	[gGam6]  =  {0.318, 0.318, 2.2, 312.6, 0.001,255,0x65C,0xCE00}, --212.8 184.5  1628
	[gGam7]  =  {0.318, 0.318, 2.2, 186.5,  0.001,255,0x3D0,0xCD00}, --86.5   75    976
	[gGam8]  =  {0.318, 0.318, 2.2, 27.7,  0.001,255,0x19E,0xCC00}, --27.7  24     414
	[gGam9]  =  {0.318, 0.318, 2.2, 5.7,   0.001,255,0x001,0xCB00}, --5.7   5  //NIO SPEC  1
	

	
    [gGam10]  = {0.290, 0.315, 2.2,  0, 0.001,255,0,0xCA00},
    [gGam11]  = {0.290, 0.315, 2.2,  0, 0.001,255,0,0xC900}, 
	[gGam12]  = {0.290, 0.315, 2.2,  0, 0.001,255,0,0xC800}, 
	[gGam13]  = {0.290, 0.315, 2.2,  0, 0.001,255,0,0xC700}, 
	[gGam14]  = {0.290, 0.315, 2.2,  0, 0.001,255,0,0xC600}, 
	[gGam15]  = {0.290, 0.315, 2.2,  0, 0.001,255,0,0xC500}, 
	[gGam16]  = {0.290, 0.315, 2.2,  0, 0.001,255,0,0xC400}, 
	[gGam17]  = {0.290, 0.315, 2.2,  0, 0.001,255,0,0xC300}, 
	[gGam18]  = {0.290, 0.315, 2.2,  0, 0.001,255,0,0xC200}, 
	[gGam19]  = {0.290, 0.315, 2.2,  0, 0.001,255,0,0xC100}, 
    [gGam20]  = {0.290, 0.315, 2.2,  0, 0.001,255,0,0xC000},    --band19

	
    -- 90Hz
	[gGam21]  = {0.290, 0.315, 2.2, 800, 0.001,255,0xFFF,0xE700}, 
	[gGam22]  = {0.290, 0.315, 2.2, 756, 0.001,255,0xF1E,0xE600},
	[gGam23]  = {0.290, 0.315, 2.2, 714, 0.001,255,0xE47,0xE500},
	[gGam24]  = {0.290, 0.315, 2.2, 672, 0.001,255,0xD70,0xE400},
	[gGam25]  = {0.290, 0.315, 2.2, 630, 0.001,255,0xC99,0xE300},
	[gGam26]  = {0.290, 0.315, 2.2, 588, 0.001,255,0xBC2,0xE200},
	[gGam27]  = {0.290, 0.315, 2.2, 546, 0.001,255,0xAEB,0xE100},
	[gGam28]  = {0.290, 0.315, 2.2, 504, 0.001,255,0xA14,0xE000},
	[gGam29]  = {0.290, 0.315, 2.2, 462, 0.001,255,0x93D,0xDF00},
    [gGam30]  = {0.290, 0.315, 2.2, 420, 0.001,255,0x800,0xDE00},
    [gGam31]  = {0.290, 0.315, 2.2, 378, 0.001,255,0x78F,0xDD00},
	[gGam32]  = {0.290, 0.315, 2.2, 336, 0.001,255,0x6B8,0xDC00},
	[gGam33]  = {0.290, 0.315, 2.2, 294, 0.001,255,0x5E1,0xDB00},
	[gGam34]  = {0.290, 0.315, 2.2, 252, 0.001,255,0x50A,0xDA00},
	[gGam35]  = {0.290, 0.315, 2.2, 210, 0.001,255,0x433,0xD900},
	[gGam36]  = {0.290, 0.315, 2.2, 168, 0.001,255,0x35C,0xD800}, 
	[gGam37]  = {0.290, 0.315, 2.2, 126, 0.001,255,0x285,0xD700}, 
	[gGam38]  = {0.290, 0.315, 2.2,  84, 0.001,255,0x1AE,0xD600}, 
	[gGam39]  = {0.290, 0.315, 2.2,  42, 0.001,255,0x0D7,0xD500}, 
    [gGam40]  = {0.290, 0.315, 2.2,  10, 0.001,255,    0,0xD400},   
	

}

-- band tuning enable
gGammaBandTuningEnable = {
    -- 60Hz
    [gGam1] = 1,
    [gGam2] = 1,
    [gGam3] = 1,
    [gGam4] = 1,
    [gGam5] = 1,
    [gGam6] = 1,
    [gGam7] = 1,
    [gGam8] = 1,
    [gGam9] = 1,
    [gGam10] = 0,
    [gGam11] = 0,
    [gGam12] = 0,
    [gGam13] = 0,
    [gGam14] = 0,
    [gGam15] = 0,
    [gGam16] = 0,
    [gGam17] = 0,
    [gGam18] = 0,
    [gGam19] = 0,
    [gGam20] = 0,
	
    -- 90Hz
    [gGam21] = 0,
    [gGam22] = 0,
    [gGam23] = 0,
    [gGam24] = 0,
    [gGam25] = 0,
    [gGam26] = 0,
    [gGam27] = 0,
    [gGam28] = 0,
    [gGam29] = 0,
    [gGam30] = 0,
    [gGam31] = 0,
    [gGam32] = 0,
    [gGam33] = 0,
    [gGam34] = 0,
    [gGam35] = 0,
    [gGam36] = 0,
    [gGam37] = 0,
    [gGam38] = 0,
    [gGam39] = 0,
    [gGam40] = 0,

}

function F_SET_GAMMA_GRAY_COLOR()

    --gGam1

	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,255);          --255
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,247);          --247
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,239);          --239
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,231);          --231
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,223);          --223
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,215);          --215
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,207);          --207
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,199);          --199
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,191);          --191
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,183);          --183
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,175);          --175
    F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,167);          --167
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,159);          --159
    F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,151);          --151
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,143);          --143
    F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,135);          --135
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,127);          --127
    F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,119);          --119
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,111);          --111
    F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,103);          --103
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,095);          --095
    F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,087);          --087
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,079);          --079
    F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,071);          --071
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,063);          --063
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,055);          --055
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,047);          --047
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,039);          --039
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,031);          --031
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,023);          --023
    F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,015);          --015
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,007);          --007
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,003);          --003
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,001);          --001
	F_SET_DEFAULT_VALUE_NEXT(gGammaGrayColor,000);          --000
	



	
	
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam2
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam3
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam4
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam5
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam6
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam7
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam8
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam9
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam10  
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam11
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam12
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam13
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam14
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam15
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam16
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam17
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam18
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam19
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam20
    
    -- 90Hz
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam21
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam22
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam23
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam24
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam25
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam26
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam27
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam28
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam29  
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam30 
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam31
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam32
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam33
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam34
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam35
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam36
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam37
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam38
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam39  
    F_SET_WHOLE_BAND_PARA(gGammaGrayColor);  --gGam40 


end

function F_SET_GAMMA_GRAY_VALMAX()

	for i = 1, #gGammaTarget do
		for j = 1, gMAX_BLIND_NUM do
			F_SET_DEFAULT_VALUE_NEXT(gGammaRedValueMax, 0xFFF);
			F_SET_DEFAULT_VALUE_NEXT(gGammaGreenValueMax, 0xFFF);
			F_SET_DEFAULT_VALUE_NEXT(gGammaBlueValueMax, 0xFFF);
		end
	end

end

function F_SET_GAMMA_GRAY_ADDR()
end


function F_SET_GAMMA_DEFUALT_VALUE()

	--gGam1   R
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,3159); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,3110); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,3051); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2991); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2937); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2886); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2839); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2783); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2736); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2681); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2630); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2572); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2520); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2464); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2411); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2363); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2305); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2248); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2188); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2131); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2065); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,2002); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,1928); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,1858); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,1800); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,1704); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,1632); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,1529); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,1413); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,1268); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,1123); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,948); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,888); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,856); 
	F_SET_DEFAULT_VALUE_NEXT(gGammaRed,0); 
                                                   
    
	--gGam1   G
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,3208);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,3159);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,3100);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,3049);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,2993);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,2942);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,2894);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,2842);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,2785);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,2730);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,2681);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,2625);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,2573);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,2515);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,2463);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,2403);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,2342);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,2285);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,2227);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,2162);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,2100);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,2035);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,1964);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,1894);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,1830);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,1734);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,1661);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,1558);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,1450);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,1316);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,1187);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,1013);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,950);
	F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,915);
    F_SET_DEFAULT_VALUE_NEXT(gGammaGreen,0);      --000

	--gGam1   B
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,3733);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,3675);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,3602);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,3535);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,3470);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,3412);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,3350);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,3287);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,3222);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,3156);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,3098);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,3028);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,2969);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,2904);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,2839);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,2774);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,2701);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,2636);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,2569);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,2493);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,2420);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,2347);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,2262);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,2181);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,2104);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,1998);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,1913);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,1790);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,1662);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,1509);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,1350);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,1079);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,960);
	F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,901);
    F_SET_DEFAULT_VALUE_NEXT(gGammaBlue,0);      --000  

    --gGam2
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam2  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam2  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam2  B

    --gGam3
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam3  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam3  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam3  B

    --gGam4
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam4  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam4  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam4  B

    --gGam5
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam5  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam5  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam5  B

    --gGam6
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam6  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam6  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam6  B

    --gGam7
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam7  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam7  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam7  B

    --gGam8
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam8  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam8  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam8  B

    --gGam9
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam9  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam9  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam9  B
    
    --gGam10
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam10  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam10  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam10  B
    
    --gGam11
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam11  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam11  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam11  B
    
    --gGam12
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam2  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam2  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam2  B

    --gGam13
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam3  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam3  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam3  B

    --gGam14
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam4  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam4  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam4  B

    --gGam15
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam5  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam5  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam5  B

    --gGam16
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam6  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam6  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam6  B

    --gGam17
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam7  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam7  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam7  B

    --gGam18
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam8  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam8  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam8  B

    --gGam19
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam9  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam9  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam9  B
    
    --gGam20
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam11  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam11  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam11  B
    
    --gGam21
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam11  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam11  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam11  B
    
    --gGam22
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam2  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam2  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam2  B

    --gGam23
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam3  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam3  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam3  B

    --gGam24
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam4  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam4  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam4  B

    --gGam25
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam5  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam5  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam5  B

    --gGam26
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam6  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam6  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam6  B

    --gGam27
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam7  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam7  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam7  B

    --gGam28
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam8  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam8  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam8  B

    --gGam29
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam9  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam9  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam9  B

    --gGam30
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam11  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam11  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam11  B

    --gGam31
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam11  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam11  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam11  B
    
    --gGam32
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam2  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam2  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam2  B

    --gGam33
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam3  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam3  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam3  B

    --gGam34
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam4  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam4  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam4  B

    --gGam35
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam5  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam5  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam5  B

    --gGam36
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam6  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam6  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam6  B

    --gGam37
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam7  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam7  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam7  B

    --gGam38
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam8  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam8  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam8  B

    --gGam39
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam9  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam9  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam9  B
    
    --gGam40
    F_SET_WHOLE_BAND_PARA(gGammaRed);     --gGam11  R
    F_SET_WHOLE_BAND_PARA(gGammaGreen);     --gGam11  G
    F_SET_WHOLE_BAND_PARA(gGammaBlue);     --gGam11  B

end


function F_SET_GAMMA_TUNING_SPEC()

	--gGam1
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --255
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --247
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --239
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --231
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --223
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --215
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --207
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --199
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --191
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --183
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --175
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --167
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --159
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --151
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --143
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --135
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --127
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --119
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --111
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --103
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --095
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --087
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --079
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --071
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --063
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --055
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)         --047
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --039
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --031
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --023
	F_SET_TUNING_LXY_SPEC( 1,  1,  2)      	    --015
	F_SET_TUNING_LXY_SPEC( 1.5,  1.5,  3)  	        --007
	F_SET_TUNING_LXY_SPEC( 5,  5, 10)    	    --003
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           --001
    F_SET_TUNING_LXY_SPEC(50, 50, 30)          --000 

	--gGam2
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --255
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --247
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --239
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --231
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --223
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --215
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --207
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --199
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --191
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --183
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --175
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --167
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --159
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --151
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --143
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --135
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --127
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --119
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --111
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --103
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --095
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --087
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --079
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --071
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --063
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --055
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)         --047
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)         --039
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)         --031
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --023
	F_SET_TUNING_LXY_SPEC( 1,  1,  2)      	    --015
	F_SET_TUNING_LXY_SPEC( 2,  2,  2)  	        --007
	F_SET_TUNING_LXY_SPEC( 5,  5, 10)    	    --003
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           --001
    F_SET_TUNING_LXY_SPEC(50, 50, 30)         --000



	--gGam3
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --255
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --247
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --239
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --231
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --223
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --215
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --207
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --199
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --191
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --183
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --175
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --167
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --159
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --151
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --143
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --135
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --127
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --119
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --111
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --103
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --095
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --087
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --079
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --071
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --063
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --055
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --047
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --039
	F_SET_TUNING_LXY_SPEC( 1,  1,  1)           --031
	F_SET_TUNING_LXY_SPEC( 1,  1,  1)           --023
	F_SET_TUNING_LXY_SPEC( 1.5,  1.5,  2)      	    --015
	F_SET_TUNING_LXY_SPEC( 5,  5, 10)  	        --007
	F_SET_TUNING_LXY_SPEC( 5,  5, 10)    	    --003
	F_SET_TUNING_LXY_SPEC(10, 10, 15)            --001
    F_SET_TUNING_LXY_SPEC(50, 50, 1.5)           --000


	--gGam4
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --255
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --247
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --239
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --231
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --223
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --215
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --207
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --199
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --191
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --183
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --175
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --167
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --159
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --151
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --143
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --135
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)             --127
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)             --119
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)            --111
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --103
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)            --095
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --087
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --079
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --071
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --063
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --055
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --047
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --039
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --031
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)         --023
	F_SET_TUNING_LXY_SPEC( 1.5,  1.5,  5)      	    --015
	F_SET_TUNING_LXY_SPEC( 5,  5, 10) 	        --007
	F_SET_TUNING_LXY_SPEC( 5,  5, 10)    	    --003
	F_SET_TUNING_LXY_SPEC(10, 10, 15)              --001
    F_SET_TUNING_LXY_SPEC(50, 50, 1.5)             --000


	--gGam5
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.2)       --255
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --247
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --239
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --231
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --223
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --215
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --207
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --199
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --191
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --183
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --175
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --167
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --159
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --151
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --143
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --135
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --127
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --119
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --111
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --103
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --095
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --087
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --079
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)         --071
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)         --063
	F_SET_TUNING_LXY_SPEC( 1,  1,  1)           --055
	F_SET_TUNING_LXY_SPEC( 1,  1,  1)          --047
	F_SET_TUNING_LXY_SPEC( 1,  1,  1)          --039
	F_SET_TUNING_LXY_SPEC( 1,  1,  2)           --031
	F_SET_TUNING_LXY_SPEC( 1,  1,  2)          --023
	F_SET_TUNING_LXY_SPEC( 2,  2,  5)    	    --015
	F_SET_TUNING_LXY_SPEC( 5,  5, 10)  	        --007
	F_SET_TUNING_LXY_SPEC( 5,  5, 10)    	    --003
	F_SET_TUNING_LXY_SPEC(10, 10, 15)             --001
    F_SET_TUNING_LXY_SPEC(50, 50, 1.5)          --000

	--gGam6
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.2)       --255
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --247
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --239
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --231
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --223
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --215
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --207
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --199
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --191
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --183
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --175
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --167
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --159
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --151
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --143
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)       --135
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --127
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --119
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --111
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --103
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --095
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --087
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)          --079
	F_SET_TUNING_LXY_SPEC( 1,  1,  1)           --071
	F_SET_TUNING_LXY_SPEC( 1,  1,  1)           --063
	F_SET_TUNING_LXY_SPEC( 1,  1,  1)           --055
	F_SET_TUNING_LXY_SPEC( 1,  1,  2)           --047
	F_SET_TUNING_LXY_SPEC( 1,  1,  2)           --039
	F_SET_TUNING_LXY_SPEC( 1,  1,  2)           --031
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           --023
	F_SET_TUNING_LXY_SPEC( 3,  3,  8)      	    --015
	F_SET_TUNING_LXY_SPEC( 5,  5, 15) 	        --007
	F_SET_TUNING_LXY_SPEC(10, 10, 15)     	    --003
	F_SET_TUNING_LXY_SPEC(20, 20, 40)      	    --001
    F_SET_TUNING_LXY_SPEC(50, 50, 1.5)          --000

	--gGam7
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --255
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --247
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --239
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --231
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --223
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --215
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --207
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --199
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --191
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --183
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --175
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --167
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --159
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --151
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --143
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --135
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --127
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --119
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --111
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --103
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --095
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --087
	F_SET_TUNING_LXY_SPEC( 1,  1,  1)           --079
	F_SET_TUNING_LXY_SPEC( 1,  1,  1)           --071
	F_SET_TUNING_LXY_SPEC( 1,  1,  1)           --063
	F_SET_TUNING_LXY_SPEC( 1,  1,  1)           --055
	F_SET_TUNING_LXY_SPEC( 1,  1,  2)           --047
	F_SET_TUNING_LXY_SPEC( 1,  1,  2)           --039
	F_SET_TUNING_LXY_SPEC( 1,  1,  3)           --031
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           --023
	F_SET_TUNING_LXY_SPEC( 1,  1,  8)      	    --015

	F_SET_TUNING_LXY_SPEC( 5,  5, 15)  	        --007
	F_SET_TUNING_LXY_SPEC(10, 10, 15)     	    --003
	F_SET_TUNING_LXY_SPEC(20, 20, 40)      	    --001
    F_SET_TUNING_LXY_SPEC(20, 20, 40)         --000
	
	
	--gGam8
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --255
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --247
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --239
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --231
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --223
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --215
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --207
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --199
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --191
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --183
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --175
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --167
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --159
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --151
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --143
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --135
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --127
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --119
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --111
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --103
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --095
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --087
	F_SET_TUNING_LXY_SPEC( 1,  1,  1)           --079
	F_SET_TUNING_LXY_SPEC( 1,  1,  1)           --071
	F_SET_TUNING_LXY_SPEC( 1,  1,  1)           --063
	F_SET_TUNING_LXY_SPEC( 1,  1,  1)           --055
	F_SET_TUNING_LXY_SPEC( 1,  1,  2)           --047
	F_SET_TUNING_LXY_SPEC( 1,  1,  2)           --039
	F_SET_TUNING_LXY_SPEC( 2,  2,  3)           --031
	F_SET_TUNING_LXY_SPEC( 2,  2,  5)           --023
	F_SET_TUNING_LXY_SPEC( 2,  2,  5)      	    --015
	
	F_SET_TUNING_LXY_SPEC(5, 5, 10)  	        --007
	F_SET_TUNING_LXY_SPEC(10, 10, 15)     	    --003
	F_SET_TUNING_LXY_SPEC(20, 20, 40)      	    --001
    F_SET_TUNING_LXY_SPEC(20, 20, 40)         --000
	
	--gGam9
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --255
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --247
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --239
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --231
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --223
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --215
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --207
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --199
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --191
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --183
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --175
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --167
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --159
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --151
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --143
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        --135
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --127
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)           --119
	F_SET_TUNING_LXY_SPEC(0.8, 0.8, 0.8)          --111
	F_SET_TUNING_LXY_SPEC(0.8, 0.8, 0.8)           --103
	F_SET_TUNING_LXY_SPEC(0.8, 0.8, 0.8)            --095
	F_SET_TUNING_LXY_SPEC(0.8, 0.8, 0.8)            --087
	F_SET_TUNING_LXY_SPEC(0.8, 0.8, 0.8)           --079
	F_SET_TUNING_LXY_SPEC(0.8, 0.8, 0.8)           --071
	F_SET_TUNING_LXY_SPEC(1.5, 1.5, 1.5)           --063
	F_SET_TUNING_LXY_SPEC(1.5, 1.5, 1.5)             --055
	F_SET_TUNING_LXY_SPEC( 2,  2,  2)           --047
	F_SET_TUNING_LXY_SPEC( 2,  2,  2)           --039
	
	F_SET_TUNING_LXY_SPEC( 2,  2,  3)           --031
	F_SET_TUNING_LXY_SPEC( 2,  2,  5)           --023
	F_SET_TUNING_LXY_SPEC( 2,  2,  5)      	    --015
	
	F_SET_TUNING_LXY_SPEC(5, 5, 10)  	        --007
	F_SET_TUNING_LXY_SPEC(20, 20, 30)     	    --003
	F_SET_TUNING_LXY_SPEC(20, 20, 40)      	    --001
    F_SET_TUNING_LXY_SPEC(20, 20, 40)         --000 
    
    --NORMA10
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 8,  8,  10)          
	F_SET_TUNING_LXY_SPEC( 10,  10,  15)        
	F_SET_TUNING_LXY_SPEC( 15,  15,  18)        
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80) 	        
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           

    --gGam11
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.8, 0.8, 0.8)        
	F_SET_TUNING_LXY_SPEC(0.8, 0.8, 0.8)        
	F_SET_TUNING_LXY_SPEC(0.8, 0.8, 0.8)        
	F_SET_TUNING_LXY_SPEC(0.8, 0.8,  1)         
	F_SET_TUNING_LXY_SPEC(0.8, 0.8,  1)         
	F_SET_TUNING_LXY_SPEC(0.8, 0.8,  1)         
	F_SET_TUNING_LXY_SPEC(0.8, 0.8,  1)         
	F_SET_TUNING_LXY_SPEC(1, 2,  2)             
	F_SET_TUNING_LXY_SPEC( 2,  2,  2)           
	F_SET_TUNING_LXY_SPEC(5, 3, 3)     	        
	F_SET_TUNING_LXY_SPEC(13, 5, 5) 	        
	F_SET_TUNING_LXY_SPEC(30, 30, 30)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           


	--gGam12
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.8, 0.8, 0.8)        
	F_SET_TUNING_LXY_SPEC(0.8, 0.8, 0.8)        
	F_SET_TUNING_LXY_SPEC(0.8, 0.8, 0.8)        
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  8)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  8)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 10)           
	F_SET_TUNING_LXY_SPEC(10, 10, 10)           
	F_SET_TUNING_LXY_SPEC(10, 10, 10) 	        
	F_SET_TUNING_LXY_SPEC(30, 30, 30)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           





	--gGam13
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.8, 0.8, 0.8)        
	F_SET_TUNING_LXY_SPEC(1, 1, 1)              
	F_SET_TUNING_LXY_SPEC(1, 1, 1)              
	F_SET_TUNING_LXY_SPEC(1, 1, 1)              
	F_SET_TUNING_LXY_SPEC(1, 1,  5)             
	F_SET_TUNING_LXY_SPEC(1, 1,  8)             
	F_SET_TUNING_LXY_SPEC(1, 1,  8)             
	F_SET_TUNING_LXY_SPEC(1, 1,  8)             
	F_SET_TUNING_LXY_SPEC( 1,  1,  8)           
	F_SET_TUNING_LXY_SPEC( 8,  8,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 10)           
	F_SET_TUNING_LXY_SPEC(10, 10, 10) 	        
	F_SET_TUNING_LXY_SPEC(30, 30, 30)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           


	--gGam14
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 1.5)        
	F_SET_TUNING_LXY_SPEC( 1,  1,  3)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  3)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  8)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  8)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  8)           
	F_SET_TUNING_LXY_SPEC( 4,  4,  8)           
	F_SET_TUNING_LXY_SPEC( 8,  8,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 10) 	        
	F_SET_TUNING_LXY_SPEC(30, 30, 30)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           


	--gGam15
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 1.5)        
	F_SET_TUNING_LXY_SPEC( 1,  1,  3)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1.5,  1.5,  5)       
	F_SET_TUNING_LXY_SPEC( 1.5,  1.5,  5)       
	F_SET_TUNING_LXY_SPEC( 3,  3,  5)           
	F_SET_TUNING_LXY_SPEC( 3,  3,  5)           
	F_SET_TUNING_LXY_SPEC( 3,  3,  8)           
	F_SET_TUNING_LXY_SPEC( 3,  3,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 8,  8,  8)           
	F_SET_TUNING_LXY_SPEC( 8,  8, 10)           
	F_SET_TUNING_LXY_SPEC( 8,  8, 10) 	        
	F_SET_TUNING_LXY_SPEC(30, 30, 30)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           

	--gGam16
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 1.5)        
	F_SET_TUNING_LXY_SPEC( 1,  1,  3)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  8)           
	F_SET_TUNING_LXY_SPEC( 3,  3,  8)           
	F_SET_TUNING_LXY_SPEC( 3,  3,  8)           
	F_SET_TUNING_LXY_SPEC( 3,  3,  8)           
	F_SET_TUNING_LXY_SPEC( 8,  8,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 10)           
	F_SET_TUNING_LXY_SPEC(15, 15, 20) 	        
	F_SET_TUNING_LXY_SPEC(30, 30, 30)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           

	--gGam17
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.8)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 2.0)        
	F_SET_TUNING_LXY_SPEC( 1,  1,  3)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 2,  2,  8)           
	F_SET_TUNING_LXY_SPEC( 2,  2,  8)           
	F_SET_TUNING_LXY_SPEC( 3,  3,  5)           
	F_SET_TUNING_LXY_SPEC( 3,  3,  5)           
	F_SET_TUNING_LXY_SPEC( 3,  3,  8)           
	F_SET_TUNING_LXY_SPEC( 3,  3,  8)           
	F_SET_TUNING_LXY_SPEC( 3,  3,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 8,  8,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 10)           
	F_SET_TUNING_LXY_SPEC(15, 15, 20) 	        
	F_SET_TUNING_LXY_SPEC(30, 30, 30)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           

	--gGam18
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.8)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.8)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 1.5)        
	F_SET_TUNING_LXY_SPEC( 1,  1,  2)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  2)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  2)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  3)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  4)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 3,  3,  8)           
	F_SET_TUNING_LXY_SPEC( 3,  3,  8)           
	F_SET_TUNING_LXY_SPEC( 3,  3,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 10)           
	F_SET_TUNING_LXY_SPEC( 7,  7, 10)           
	F_SET_TUNING_LXY_SPEC(10, 10, 10)           
	F_SET_TUNING_LXY_SPEC(10, 10, 20) 	        
	F_SET_TUNING_LXY_SPEC(30, 30, 30)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           

	--gGam19
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 1.0)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 1.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 2.5)        
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 3,  3,  5)           
	F_SET_TUNING_LXY_SPEC( 3,  3,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  7)           
	F_SET_TUNING_LXY_SPEC( 10,  10,  15)        
	F_SET_TUNING_LXY_SPEC( 10,  10,  10)        
    F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 20)           
	F_SET_TUNING_LXY_SPEC(10, 10, 20)           
	F_SET_TUNING_LXY_SPEC(20, 20, 40) 	        
	F_SET_TUNING_LXY_SPEC(20, 20, 30)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           

    --gGam20
    F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 1.0)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 1.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 2.5)        
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 1,  1,  5)           
	F_SET_TUNING_LXY_SPEC( 3,  3,  5)           
	F_SET_TUNING_LXY_SPEC( 3,  3,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  7)           
	F_SET_TUNING_LXY_SPEC( 10,  10,  15)        
	F_SET_TUNING_LXY_SPEC( 10,  10,  10)        
    F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 20)           
	F_SET_TUNING_LXY_SPEC(10, 10, 20)           
	F_SET_TUNING_LXY_SPEC(20, 20, 40) 	        
	F_SET_TUNING_LXY_SPEC(20, 20, 30)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    
    --gGam21
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(15, 15, 20) 	        
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           

	--gGam22
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(15, 15, 20) 	        
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           




	--gGam23
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(15, 15, 20) 	        
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           


	--gGam24  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80) 	        
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           


	--gGam25
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80) 	        
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           

	--gGam26
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80) 	        
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           

	--gGam27
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80) 	        
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           

	--gGam28
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80) 	        
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           

	--gGam29
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 8,  8,  10)          
	F_SET_TUNING_LXY_SPEC( 10,  10,  15)        
	F_SET_TUNING_LXY_SPEC( 15,  15,  18)        
	F_SET_TUNING_LXY_SPEC(50, 50, 60)           
	F_SET_TUNING_LXY_SPEC(50, 50, 60)           
	F_SET_TUNING_LXY_SPEC(60, 60, 80)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)        
	F_SET_TUNING_LXY_SPEC(80, 80, 80)        
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    
    --gGam30
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 8,  8,  10)          
	F_SET_TUNING_LXY_SPEC( 10,  10,  15)        
	F_SET_TUNING_LXY_SPEC( 15,  15,  18)        
	F_SET_TUNING_LXY_SPEC(50, 50, 60)           
	F_SET_TUNING_LXY_SPEC(50, 50, 60)           
	F_SET_TUNING_LXY_SPEC(60, 60, 80)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)        
	F_SET_TUNING_LXY_SPEC(80, 80, 80)        
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           


    --gGam31
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(15, 15, 20) 	        
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           


	--gGam32
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(15, 15, 20) 	        
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           




	--gGam33
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(15, 15, 20) 	        
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           


	--gGam34
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80) 	        
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           


	--gGam35
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80) 	        
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           

	--gGam36
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80) 	        
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           

	--gGam37
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)        
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(10, 10, 15)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80) 	        
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
	F_SET_TUNING_LXY_SPEC(80, 80, 80)           
    F_SET_TUNING_LXY_SPEC(80, 80, 80)           

	--gGam38
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  8)     
	F_SET_TUNING_LXY_SPEC(10, 10, 15)     
	F_SET_TUNING_LXY_SPEC(10, 10, 15)     
	F_SET_TUNING_LXY_SPEC(10, 10, 15)    
	F_SET_TUNING_LXY_SPEC(80, 80, 80) 	  
	F_SET_TUNING_LXY_SPEC(80, 80, 80)   
	F_SET_TUNING_LXY_SPEC(80, 80, 80)  
    F_SET_TUNING_LXY_SPEC(80, 80, 80) 

	--gGam39
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 8,  8,  10)    
	F_SET_TUNING_LXY_SPEC( 10,  10,  15)  
	F_SET_TUNING_LXY_SPEC( 15,  15,  18)  
	F_SET_TUNING_LXY_SPEC(50, 50, 60)     
	F_SET_TUNING_LXY_SPEC(50, 50, 60)     
	F_SET_TUNING_LXY_SPEC(60, 60, 80)    
	F_SET_TUNING_LXY_SPEC(80, 80, 80)
	F_SET_TUNING_LXY_SPEC(80, 80, 80) 
    F_SET_TUNING_LXY_SPEC(80, 80, 80)
    F_SET_TUNING_LXY_SPEC(80, 80, 80)
    
    --gGam40
    F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC(0.5, 0.5, 0.5)  
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 5,  5,  5)     
	F_SET_TUNING_LXY_SPEC( 8,  8,  10)    
	F_SET_TUNING_LXY_SPEC( 10,  10,  15)  
	F_SET_TUNING_LXY_SPEC( 15,  15,  18)  
	F_SET_TUNING_LXY_SPEC(50, 50, 60)     
	F_SET_TUNING_LXY_SPEC(50, 50, 60)     
	F_SET_TUNING_LXY_SPEC(60, 60, 80)    
	F_SET_TUNING_LXY_SPEC(80, 80, 80)
	F_SET_TUNING_LXY_SPEC(80, 80, 80) 
    F_SET_TUNING_LXY_SPEC(80, 80, 80)
    F_SET_TUNING_LXY_SPEC(80, 80, 80) 

end



function F_SET_GAMMA_TUNING_ENABLE()
   
    --gGam1
	
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 1);         --255
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 1);         --247
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 0);         --239
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 0);         --231
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 0);         --223
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 1);         --215
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 0);         --207
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 0);         --199
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 0);         --191
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 1);         --183
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 0);         --175
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 0);         --167
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 1);         --159
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 0);         --151
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 1);         --143
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 0);         --135
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 1);         --127
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 0);         --119
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 1);         --111
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 0);         --103
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 1);         --095
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 0);         --087
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 1);         --079
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 0);         --071
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 1);         --063
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 0);         --055
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 1);         --047
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 0);         --039
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 1);         --031
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 1);         --023
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 1);         --015
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 1);         --007
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 1);         --003
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 0);         --001
    F_SET_DEFAULT_VALUE_NEXT(gGammaTuningEnable, 0);         --000
	



	
	

    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam2
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam3
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam4
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam5
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam6
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam7
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam8
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam9
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam10
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam11
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam12
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam13
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam14
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam15
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam16
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam17
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam18
	F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam19	
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam20
	
    -- 90Hz
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam21
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam22
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam23
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam24
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam25
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam26
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam27
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam28
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam29
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam30
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam31
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam32
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam33
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam34
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam35
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam36
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam37
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam38
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam39
    F_SET_WHOLE_BAND_PARA(gGammaTuningEnable);  --gGam40

end

function F_SET_GAMMA_CURVE()
    
    -- Gamma 1
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --255
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --247
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --239
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --231
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --223
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --215
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --207
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --199
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --191
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --183
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --175
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --167
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --159
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --151
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --143
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --135
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --127
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --119
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --111
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --103
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --095
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --087
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --079
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --071
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --063
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --055
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --047
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --039
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --031
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --023
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --015
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --007
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --003
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --001
    F_SET_DEFAULT_VALUE_NEXT(gGammaCurve, 2.2);    --000
    

    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam2
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam3
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam4
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam5
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam6
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam7
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam8
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam9
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam10
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam11
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam12
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam13
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam14
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam15
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam16
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam17
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam18
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam19
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam20
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam31
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam32
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam33
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam34
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam35
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam36
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam37
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam38
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam39  
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam40
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam41
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam42
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam43
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam44
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam45
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam46
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam47
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam48
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam49  
    F_SET_WHOLE_BAND_PARA(gGammaCurve);  --gGam50
end


function F_SET_GAMMA_GRAY_TARGET()
    
    for i = 1, #gGammaTarget do
        local tarX = gGammaTarget[i][1]
        local tarY = gGammaTarget[i][2]
        local tarL = gGammaTarget[i][4]
        for j = 1, gMAX_BLIND_NUM do
            local index = gMAX_BLIND_NUM * (i-1) +j

            gGammaTarget_x[index] = tarX
            gGammaTarget_y[index] = tarY
            gGammaTarget_L[index] = tarL
        end
        
    end
    
    
end

