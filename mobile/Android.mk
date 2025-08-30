LOCAL_PATH := $(call my-dir)/../rott

include $(CLEAR_VARS)

LOCAL_MODULE := taradino

LOCAL_CFLAGS = -DSHAREWARE=0 -DSUPERROTT=0 -DSITELICENSE=0 -fsigned-char -D__MOBILE__ -DENGINE_NAME=\"taradino\" -DPACKAGE_STRING=\"Taradino\"


LOCAL_C_INCLUDES = $(TOP_DIR)/ \
	               $(LOCAL_PATH)/../../../Clibs_OpenTouch/alpha


LOCAL_C_INCLUDES += $(SDL_INCLUDE_PATHS) \
                    $(TOP_DIR)/MobileTouchControls \
                    $(TOP_DIR)/Clibs_OpenTouch \
	                $(TOP_DIR)/Clibs_OpenTouch/alpha

LOCAL_SRC_FILES += ../mobile/game_interface.c

LOCAL_SRC_FILES += ../../../Clibs_OpenTouch/alpha/android_jni.cpp
LOCAL_SRC_FILES += ../../../Clibs_OpenTouch/alpha/touch_interface.cpp
LOCAL_SRC_FILES += ../../../Clibs_OpenTouch/touch_interface_base.cpp

FILE_LIST := $(wildcard *.c)
#LOCAL_SRC_FILES += $(FILE_LIST:$(LOCAL_PATH)%=%)
LOCAL_SRC_FILES += $(notdir $(wildcard $(LOCAL_PATH)/*.c))

LOCAL_LDLIBS := -lEGL -ldl -llog -lz -lm -lc -lGLESv1_CM
LOCAL_STATIC_LIBRARIES := logwritter
LOCAL_SHARED_LIBRARIES := touchcontrols SDL2 SDL2_mixer core_shared saffal

LOCAL_STATIC_LIBRARIES +=

include $(BUILD_SHARED_LIBRARY)






