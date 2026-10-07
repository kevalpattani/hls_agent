// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.1 (64-bit)
// Tool Version Limit: 2025.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xsoftmax.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XSoftmax_CfgInitialize(XSoftmax *InstancePtr, XSoftmax_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Control_BaseAddress = ConfigPtr->Control_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XSoftmax_Start(XSoftmax *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSoftmax_ReadReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_AP_CTRL) & 0x80;
    XSoftmax_WriteReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XSoftmax_IsDone(XSoftmax *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSoftmax_ReadReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XSoftmax_IsIdle(XSoftmax *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSoftmax_ReadReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XSoftmax_IsReady(XSoftmax *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSoftmax_ReadReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XSoftmax_Continue(XSoftmax *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSoftmax_ReadReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_AP_CTRL) & 0x80;
    XSoftmax_WriteReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_AP_CTRL, Data | 0x10);
}

void XSoftmax_EnableAutoRestart(XSoftmax *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XSoftmax_WriteReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_AP_CTRL, 0x80);
}

void XSoftmax_DisableAutoRestart(XSoftmax *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XSoftmax_WriteReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_AP_CTRL, 0);
}

void XSoftmax_Set_in_r(XSoftmax *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XSoftmax_WriteReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_IN_R_DATA, (u32)(Data));
    XSoftmax_WriteReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_IN_R_DATA + 4, (u32)(Data >> 32));
}

u64 XSoftmax_Get_in_r(XSoftmax *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSoftmax_ReadReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_IN_R_DATA);
    Data += (u64)XSoftmax_ReadReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_IN_R_DATA + 4) << 32;
    return Data;
}

void XSoftmax_Set_out_r(XSoftmax *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XSoftmax_WriteReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_OUT_R_DATA, (u32)(Data));
    XSoftmax_WriteReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_OUT_R_DATA + 4, (u32)(Data >> 32));
}

u64 XSoftmax_Get_out_r(XSoftmax *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSoftmax_ReadReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_OUT_R_DATA);
    Data += (u64)XSoftmax_ReadReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_OUT_R_DATA + 4) << 32;
    return Data;
}

void XSoftmax_InterruptGlobalEnable(XSoftmax *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XSoftmax_WriteReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_GIE, 1);
}

void XSoftmax_InterruptGlobalDisable(XSoftmax *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XSoftmax_WriteReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_GIE, 0);
}

void XSoftmax_InterruptEnable(XSoftmax *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XSoftmax_ReadReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_IER);
    XSoftmax_WriteReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_IER, Register | Mask);
}

void XSoftmax_InterruptDisable(XSoftmax *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XSoftmax_ReadReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_IER);
    XSoftmax_WriteReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_IER, Register & (~Mask));
}

void XSoftmax_InterruptClear(XSoftmax *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XSoftmax_WriteReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_ISR, Mask);
}

u32 XSoftmax_InterruptGetEnabled(XSoftmax *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XSoftmax_ReadReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_IER);
}

u32 XSoftmax_InterruptGetStatus(XSoftmax *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XSoftmax_ReadReg(InstancePtr->Control_BaseAddress, XSOFTMAX_CONTROL_ADDR_ISR);
}

