require "IC_GAMMA_START"
require "butest"
require("IC_SpiFlashCom")
require 'IC_B12_FUNC_DECLARE'
require 'IC_LX05600_CT_G7_DEMURA'


F_START_GAMMA()  

F_INIT_I2C()
B12.I2C.F_I2C_WRITE({0x1C,0x04,0x0A})
B12.I2C.F_I2C_READ(2, 0x1C04, 1)
Gamma_All()
GAMMA_SCAN(10, 'W')

F_OTPWriteInitCode() 

SYS.CloseRGB()
SYS.SwitchPtn(gChannel, "C31.a1");
SYS.SwitchPtn(gChannel, "C128.a1");
SYS.SwitchPtn(gChannel, "C225.a1");
SYS.SwitchPtn(gChannel, "C255.a1");

----------------DEMURA------------------
F_all()
--Reload BOIS DE Param--
ReloadColor()
ReloadMono()
-- DMR ON
DemuraOnExcute()
-- DMR OFF
DemuraOffExcute()

--关闭所有算法IP
B12.I2C.F_I2C_WRITE({0x15,0xEC,0xF5}) 
---------------------switch DBV---------------
F_ENTER_MODE(1)
F_ENTER_MODE(2)
F_ENTER_MODE(3)
F_ENTER_MODE(4)
F_ENTER_MODE(5)
F_ENTER_MODE(6)
F_ENTER_MODE(7)
F_ENTER_MODE(8)
F_ENTER_MODE(9)

B12.I2C.F_INIT_I2C()
B12.I2C.F_I2C_WRITE({0x1C,0x04,0x0F})
B12.I2C.F_I2C_WRITE({0x1C,0x05,0xFF})


AUTO_FFR_F1()
SYS.SwitchPtn(chn, "FFR_0.a1");

AUTO_ISFORM_F1()

CX_AUTO_IMAGE_STICKING(3600)
CX_AUTO_Measure_Lumi_Continue(1200)
CX_AUTO_Measure_Lumi_ContinueEX(600)



SYS.SwitchRGB(chn, 255, 0, 0)
SYS.SwitchRGB(chn, 0, 255, 0)
SYS.SwitchRGB(chn, 0, 0, 255)
SYS.SwitchRGB(chn, 0, 0, 0)
SYS.SwitchRGB(chn, 255, 255, 255)
SYS.SwitchRGB(chn, 200, 200, 200)
SYS.SwitchRGB(chn, 128, 128, 128)
SYS.SwitchRGB(chn, 100, 100, 100)
SYS.SwitchRGB(chn, 90, 90, 90)
SYS.SwitchRGB(chn, 86, 86, 86)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   
SYS.SwitchRGB(chn, 70, 70, 70)
SYS.SwitchRGB(chn, 60, 60, 60)
SYS.SwitchRGB(chn, 55, 55, 55)
SYS.SwitchRGB(chn, 50, 50, 50)
SYS.SwitchRGB(chn, 48, 48, 48)
SYS.SwitchRGB(chn, 40, 40, 40)
SYS.SwitchRGB(chn, 33, 33, 33)
SYS.SwitchRGB(chn, 32, 32, 32)
SYS.SwitchRGB(chn, 31, 31, 31)
SYS.SwitchRGB(chn, 30, 30, 30)
SYS.SwitchRGB(chn, 29, 29, 29)
SYS.SwitchRGB(chn, 28, 28, 28)
SYS.SwitchRGB(chn, 27, 27, 27)
SYS.SwitchRGB(chn, 26, 26, 26)
SYS.SwitchRGB(chn, 25, 25, 25)
SYS.SwitchRGB(chn, 24, 24, 24)
SYS.SwitchRGB(chn, 23, 23, 23)
SYS.SwitchRGB(chn, 22, 22, 22)
SYS.SwitchRGB(chn, 21, 21, 21)
SYS.SwitchRGB(chn, 20, 20, 20)
SYS.SwitchRGB(chn, 16, 16, 16)
SYS.SwitchRGB(chn, 14, 14, 14)
SYS.SwitchRGB(chn, 12, 12, 12)
SYS.SwitchRGB(chn, 10, 10, 10)
SYS.SwitchRGB(chn, 9, 9, 9)
SYS.SwitchRGB(chn, 8, 8, 8)
SYS.SwitchRGB(chn, 7, 7, 7)
SYS.SwitchRGB(chn, 6, 6, 6)
SYS.SwitchRGB(chn, 5, 5, 5)
SYS.SwitchRGB(chn, 4, 4, 4)
SYS.CloseRGB()

SYS.SwitchPtn(gChannel, "Block_gray_test2.a1");
SYS.SwitchPtn(gChannel, "W255_OPR10.a1");

SYS.SwitchPtn(gChannel, "ColorBar.a1");
SYS.SwitchPtn(gChannel, "W255.a1");       
SYS.SwitchPtn(gChannel, "HV_GRAY.a1");
SYS.SwitchPtn(gChannel, "Color1.a1");
SYS.SwitchPtn(gChannel, "Color2.a1");
SYS.SwitchPtn(gChannel, "Color3.a1"); 
SYS.SwitchPtn(gChannel, "Color4.a1");
SYS.SwitchPtn(gChannel, "Girl.a1");
SYS.SwitchPtn(gChannel, "Block.a1");
SYS.SwitchPtn(gChannel, "LB_RW.a1");
SYS.SwitchPtn(gChannel, "CrossTalk_H.a1");
SYS.SwitchPtn(gChannel, "CrossTalk_V.a1");

SYS.SwitchPtn(gChannel, "HScale_0.a1");
SYS.SwitchPtn(gChannel, "HScale_1.a1");
SYS.SwitchPtn(gChannel, "VScale_0.a1");
SYS.SwitchPtn(gChannel, "VScale_1.a1");

-- Horiz CrossTalk(MO)
SYS.SwitchPtn(gChannel, "CTK_0.a1");
SYS.SwitchPtn(gChannel, "CTK_1.a1");
SYS.SwitchPtn(gChannel, "CTK_2.a1");
SYS.SwitchPtn(gChannel, "CTK_3.a1");
SYS.SwitchPtn(gChannel, "CTK_4.a1");
SYS.SwitchPtn(gChannel, "CTK_5.a1");
SYS.SwitchPtn(gChannel, "CTK_6.a1");
SYS.SwitchPtn(gChannel, "CTK_7.a1");

-- F1 CROSSTALK TEST
SYS.SwitchPtn(gChannel, "CrossTalk_Black0.a1");
SYS.SwitchPtn(gChannel, "CrossTalk_Black1.a1");
SYS.SwitchPtn(gChannel, "CrossTalk_W0.a1");
SYS.SwitchPtn(gChannel, "CrossTalk_W1.a1");
SYS.SwitchPtn(gChannel, "CrossTalk_R0.a1");
SYS.SwitchPtn(gChannel, "CrossTalk_R1.a1");
SYS.SwitchPtn(gChannel, "CrossTalk_G0.a1");
SYS.SwitchPtn(gChannel, "CrossTalk_G1.a1");
SYS.SwitchPtn(gChannel, "CrossTalk_B0.a1");
SYS.SwitchPtn(gChannel, "CrossTalk_B1.a1");
SYS.SwitchPtn(gChannel, "CrossTalk_C0.a1");
SYS.SwitchPtn(gChannel, "CrossTalk_C1.a1");
SYS.SwitchPtn(gChannel, "CrossTalk_M0.a1");
SYS.SwitchPtn(gChannel, "CrossTalk_M1.a1");
SYS.SwitchPtn(gChannel, "CrossTalk_Y0.a1");
SYS.SwitchPtn(gChannel, "CrossTalk_Y1.a1");

SYS.SwitchPtn(gChannel, "W255_APL10.a1");

F_ENTER_DBV(4095)
F_ENTER_DBV(2133)
F_ENTER_DBV(1202)
F_ENTER_DBV(388)
F_ENTER_DBV(1)


F_ENTER_MODE(10) --NOR1
F_ENTER_MODE(11) --NOR2
F_ENTER_MODE(12) --NOR3
F_ENTER_MODE(13) --NOR4
F_ENTER_MODE(14) --NOR5
F_ENTER_MODE(15) --NOR6
F_ENTER_MODE(16) --NOR7
F_ENTER_MODE(17) --NOR8
F_ENTER_MODE(18) --NOR9


SYS.SwitchPtn(gChannel, "W255_APL10.a1");
SYS.SwitchPtn(gChannel, "W255_APL20.a1");
SYS.SwitchPtn(gChannel, "W255_APL30.a1");
SYS.SwitchPtn(gChannel, "W255_APL40.a1");
SYS.SwitchPtn(gChannel, "W255_APL50.a1");
SYS.SwitchPtn(gChannel, "W255_APL60.a1");
SYS.SwitchPtn(gChannel, "W255_APL70.a1");
SYS.SwitchPtn(gChannel, "W255_APL80.a1");
SYS.SwitchPtn(gChannel, "W255_APL90.a1");
SYS.SwitchPtn(gChannel, "W255.a1");


SYS.SwitchRGB(chn, 0, 0, 0)
SYS.SwitchRGB(chn, 1, 1, 1)
SYS.SwitchRGB(chn, 2, 2, 2)
SYS.SwitchRGB(chn, 3, 3, 3)
SYS.SwitchRGB(chn, 4, 4, 4)
SYS.SwitchRGB(chn, 5, 5, 5)
SYS.SwitchRGB(chn, 6, 6, 6)
SYS.SwitchRGB(chn, 7, 7, 7)
SYS.SwitchRGB(chn, 8, 8, 8)
SYS.SwitchRGB(chn,16,16,16)
SYS.SwitchRGB(chn,32,32,32)
SYS.SwitchRGB(chn,64,64,64)
SYS.SwitchRGB(chn,128,128,128)
SYS.SwitchRGB(chn,225,225,225)
SYS.SwitchRGB(chn,255,255,255)

AUTO_ISFORM_TESTCENTER(255)
AUTO_ISFORM_TESTCENTER(0)

SYS.CloseRGB()
SYS.SwitchPtn(chn, "CTG7_4pts_cnstEvn_psEvdX200_psEvdY4_rd10_bg128.a1");
SYS.SwitchPtn(chn, "CTG7_dot_15_31_225_B.a1");
SYS.SwitchPtn(chn, "CTG7_dot_15_31_225_G.a1");
SYS.SwitchPtn(chn, "CTG7_dot_15_31_225_R.a1");
SYS.SwitchPtn(chn, "CTG7_dot_15_31_225_W.a1");
SYS.SwitchRGB(chn,225,225,225)
SYS.SwitchRGB(chn,128,128,128)
SYS.SwitchRGB(chn,31,31,31)

SYS.SwitchRGB(chn,225,0,0)
SYS.SwitchRGB(chn,128,0,0)
SYS.SwitchRGB(chn,31,0,0)

SYS.SwitchRGB(chn,0,225,0)
SYS.SwitchRGB(chn,0,128,0)
SYS.SwitchRGB(chn,0,31,0)

SYS.SwitchRGB(chn,0,0,225)
SYS.SwitchRGB(chn,0,0,128)
SYS.SwitchRGB(chn,0,0,31)

