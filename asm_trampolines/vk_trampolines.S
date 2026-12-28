// Generated from /usr/share/vulkan/registry/vk.xml by tools/gen_vk
// Pure assembly C ABI tail-jump trampolines, O(1) proc-addr hash tables, and fast wrappers.

#if defined(__x86_64__)
.macro BLOOD_VK_TRAMP name, byte_off
    .text
    .globl \name
    .type \name, @function
    .p2align 4
\name:
    movq (%rdi), %rax
    jmpq *\byte_off(%rax)
    .size \name, .-\name
.endm
#elif defined(__aarch64__)
.macro BLOOD_VK_TRAMP name, byte_off
    .text
    .globl \name
    .type \name, @function
    .p2align 4
\name:
    ldr x16, [x0]
    ldr x16, [x16, #\byte_off]
    br x16
    .size \name, .-\name
.endm
#else
#error "unsupported architecture for Vulkan trampolines"
#endif

BLOOD_VK_TRAMP vkGetPhysicalDeviceFeatures, 24
BLOOD_VK_TRAMP vkGetPhysicalDeviceFormatProperties, 32
BLOOD_VK_TRAMP vkGetPhysicalDeviceImageFormatProperties, 40
BLOOD_VK_TRAMP vkGetPhysicalDeviceProperties, 48
BLOOD_VK_TRAMP vkGetPhysicalDeviceQueueFamilyProperties, 56
BLOOD_VK_TRAMP vkGetPhysicalDeviceMemoryProperties, 64
BLOOD_VK_TRAMP vkEnumerateDeviceLayerProperties, 96
BLOOD_VK_TRAMP vkQueueSubmit, 160
BLOOD_VK_TRAMP vkQueueWaitIdle, 168
BLOOD_VK_TRAMP vkDeviceWaitIdle, 176
BLOOD_VK_TRAMP vkAllocateMemory, 184
BLOOD_VK_TRAMP vkFreeMemory, 192
BLOOD_VK_TRAMP vkMapMemory, 200
BLOOD_VK_TRAMP vkUnmapMemory, 208
BLOOD_VK_TRAMP vkFlushMappedMemoryRanges, 216
BLOOD_VK_TRAMP vkInvalidateMappedMemoryRanges, 224
BLOOD_VK_TRAMP vkGetDeviceMemoryCommitment, 232
BLOOD_VK_TRAMP vkBindBufferMemory, 240
BLOOD_VK_TRAMP vkBindImageMemory, 248
BLOOD_VK_TRAMP vkGetBufferMemoryRequirements, 256
BLOOD_VK_TRAMP vkGetImageMemoryRequirements, 264
BLOOD_VK_TRAMP vkGetImageSparseMemoryRequirements, 272
BLOOD_VK_TRAMP vkGetPhysicalDeviceSparseImageFormatProperties, 104
BLOOD_VK_TRAMP vkQueueBindSparse, 280
BLOOD_VK_TRAMP vkCreateFence, 288
BLOOD_VK_TRAMP vkDestroyFence, 296
BLOOD_VK_TRAMP vkResetFences, 304
BLOOD_VK_TRAMP vkGetFenceStatus, 312
BLOOD_VK_TRAMP vkWaitForFences, 320
BLOOD_VK_TRAMP vkCreateSemaphore, 328
BLOOD_VK_TRAMP vkDestroySemaphore, 336
BLOOD_VK_TRAMP vkCreateQueryPool, 344
BLOOD_VK_TRAMP vkDestroyQueryPool, 352
BLOOD_VK_TRAMP vkGetQueryPoolResults, 360
BLOOD_VK_TRAMP vkCreateBuffer, 368
BLOOD_VK_TRAMP vkDestroyBuffer, 376
BLOOD_VK_TRAMP vkCreateImage, 384
BLOOD_VK_TRAMP vkDestroyImage, 392
BLOOD_VK_TRAMP vkGetImageSubresourceLayout, 400
BLOOD_VK_TRAMP vkCreateImageView, 408
BLOOD_VK_TRAMP vkDestroyImageView, 416
BLOOD_VK_TRAMP vkCreateCommandPool, 424
BLOOD_VK_TRAMP vkDestroyCommandPool, 432
BLOOD_VK_TRAMP vkResetCommandPool, 440
BLOOD_VK_TRAMP vkFreeCommandBuffers, 136
BLOOD_VK_TRAMP vkBeginCommandBuffer, 448
BLOOD_VK_TRAMP vkEndCommandBuffer, 456
BLOOD_VK_TRAMP vkResetCommandBuffer, 464
BLOOD_VK_TRAMP vkCmdCopyBuffer, 472
BLOOD_VK_TRAMP vkCmdCopyImage, 480
BLOOD_VK_TRAMP vkCmdCopyBufferToImage, 488
BLOOD_VK_TRAMP vkCmdCopyImageToBuffer, 496
BLOOD_VK_TRAMP vkCmdUpdateBuffer, 504
BLOOD_VK_TRAMP vkCmdFillBuffer, 512
BLOOD_VK_TRAMP vkCmdPipelineBarrier, 80
BLOOD_VK_TRAMP vkCmdBeginQuery, 520
BLOOD_VK_TRAMP vkCmdEndQuery, 528
BLOOD_VK_TRAMP vkCmdResetQueryPool, 536
BLOOD_VK_TRAMP vkCmdWriteTimestamp, 544
BLOOD_VK_TRAMP vkCmdCopyQueryPoolResults, 552
BLOOD_VK_TRAMP vkCmdExecuteCommands, 560
BLOOD_VK_TRAMP vkCreateEvent, 568
BLOOD_VK_TRAMP vkDestroyEvent, 576
BLOOD_VK_TRAMP vkGetEventStatus, 584
BLOOD_VK_TRAMP vkSetEvent, 592
BLOOD_VK_TRAMP vkResetEvent, 600
BLOOD_VK_TRAMP vkCreateBufferView, 608
BLOOD_VK_TRAMP vkDestroyBufferView, 616
BLOOD_VK_TRAMP vkCreateShaderModule, 624
BLOOD_VK_TRAMP vkDestroyShaderModule, 632
BLOOD_VK_TRAMP vkCreatePipelineCache, 640
BLOOD_VK_TRAMP vkDestroyPipelineCache, 648
BLOOD_VK_TRAMP vkGetPipelineCacheData, 656
BLOOD_VK_TRAMP vkMergePipelineCaches, 664
BLOOD_VK_TRAMP vkCreateComputePipelines, 672
BLOOD_VK_TRAMP vkDestroyPipeline, 680
BLOOD_VK_TRAMP vkCreatePipelineLayout, 688
BLOOD_VK_TRAMP vkDestroyPipelineLayout, 696
BLOOD_VK_TRAMP vkCreateSampler, 704
BLOOD_VK_TRAMP vkDestroySampler, 712
BLOOD_VK_TRAMP vkCreateDescriptorSetLayout, 720
BLOOD_VK_TRAMP vkDestroyDescriptorSetLayout, 728
BLOOD_VK_TRAMP vkCreateDescriptorPool, 736
BLOOD_VK_TRAMP vkDestroyDescriptorPool, 744
BLOOD_VK_TRAMP vkResetDescriptorPool, 752
BLOOD_VK_TRAMP vkAllocateDescriptorSets, 760
BLOOD_VK_TRAMP vkFreeDescriptorSets, 768
BLOOD_VK_TRAMP vkUpdateDescriptorSets, 776
BLOOD_VK_TRAMP vkCmdBindPipeline, 16
BLOOD_VK_TRAMP vkCmdBindDescriptorSets, 24
BLOOD_VK_TRAMP vkCmdClearColorImage, 784
BLOOD_VK_TRAMP vkCmdDispatch, 72
BLOOD_VK_TRAMP vkCmdDispatchIndirect, 792
BLOOD_VK_TRAMP vkCmdSetEvent, 800
BLOOD_VK_TRAMP vkCmdResetEvent, 808
BLOOD_VK_TRAMP vkCmdWaitEvents, 816
BLOOD_VK_TRAMP vkCmdPushConstants, 32
BLOOD_VK_TRAMP vkCreateGraphicsPipelines, 824
BLOOD_VK_TRAMP vkCreateFramebuffer, 832
BLOOD_VK_TRAMP vkDestroyFramebuffer, 840
BLOOD_VK_TRAMP vkCreateRenderPass, 848
BLOOD_VK_TRAMP vkDestroyRenderPass, 856
BLOOD_VK_TRAMP vkGetRenderAreaGranularity, 864
BLOOD_VK_TRAMP vkCmdSetViewport, 56
BLOOD_VK_TRAMP vkCmdSetScissor, 64
BLOOD_VK_TRAMP vkCmdSetLineWidth, 872
BLOOD_VK_TRAMP vkCmdSetDepthBias, 880
BLOOD_VK_TRAMP vkCmdSetBlendConstants, 888
BLOOD_VK_TRAMP vkCmdSetDepthBounds, 896
BLOOD_VK_TRAMP vkCmdSetStencilCompareMask, 904
BLOOD_VK_TRAMP vkCmdSetStencilWriteMask, 912
BLOOD_VK_TRAMP vkCmdSetStencilReference, 920
BLOOD_VK_TRAMP vkCmdBindIndexBuffer, 48
BLOOD_VK_TRAMP vkCmdBindVertexBuffers, 40
BLOOD_VK_TRAMP vkCmdDraw, 8
BLOOD_VK_TRAMP vkCmdDrawIndexed, 0
BLOOD_VK_TRAMP vkCmdDrawIndirect, 928
BLOOD_VK_TRAMP vkCmdDrawIndexedIndirect, 936
BLOOD_VK_TRAMP vkCmdBlitImage, 944
BLOOD_VK_TRAMP vkCmdClearDepthStencilImage, 952
BLOOD_VK_TRAMP vkCmdClearAttachments, 960
BLOOD_VK_TRAMP vkCmdResolveImage, 968
BLOOD_VK_TRAMP vkCmdBeginRenderPass, 96
BLOOD_VK_TRAMP vkCmdNextSubpass, 976
BLOOD_VK_TRAMP vkCmdEndRenderPass, 104
BLOOD_VK_TRAMP vkBindBufferMemory2, 984
BLOOD_VK_TRAMP vkBindImageMemory2, 992
BLOOD_VK_TRAMP vkGetDeviceGroupPeerMemoryFeatures, 1000
BLOOD_VK_TRAMP vkCmdSetDeviceMask, 1008
BLOOD_VK_TRAMP vkGetImageMemoryRequirements2, 1016
BLOOD_VK_TRAMP vkGetBufferMemoryRequirements2, 1024
BLOOD_VK_TRAMP vkGetImageSparseMemoryRequirements2, 1032
BLOOD_VK_TRAMP vkGetPhysicalDeviceFeatures2, 120
BLOOD_VK_TRAMP vkGetPhysicalDeviceProperties2, 128
BLOOD_VK_TRAMP vkGetPhysicalDeviceFormatProperties2, 136
BLOOD_VK_TRAMP vkGetPhysicalDeviceImageFormatProperties2, 144
BLOOD_VK_TRAMP vkGetPhysicalDeviceQueueFamilyProperties2, 152
BLOOD_VK_TRAMP vkGetPhysicalDeviceMemoryProperties2, 160
BLOOD_VK_TRAMP vkGetPhysicalDeviceSparseImageFormatProperties2, 168
BLOOD_VK_TRAMP vkTrimCommandPool, 1040
BLOOD_VK_TRAMP vkGetPhysicalDeviceExternalBufferProperties, 176
BLOOD_VK_TRAMP vkGetPhysicalDeviceExternalFenceProperties, 184
BLOOD_VK_TRAMP vkGetPhysicalDeviceExternalSemaphoreProperties, 192
BLOOD_VK_TRAMP vkCmdDispatchBase, 1056
BLOOD_VK_TRAMP vkCreateDescriptorUpdateTemplate, 1064
BLOOD_VK_TRAMP vkDestroyDescriptorUpdateTemplate, 1072
BLOOD_VK_TRAMP vkUpdateDescriptorSetWithTemplate, 1080
BLOOD_VK_TRAMP vkGetDescriptorSetLayoutSupport, 1088
BLOOD_VK_TRAMP vkCreateSamplerYcbcrConversion, 1096
BLOOD_VK_TRAMP vkDestroySamplerYcbcrConversion, 1104
BLOOD_VK_TRAMP vkResetQueryPool, 1112
BLOOD_VK_TRAMP vkGetSemaphoreCounterValue, 1120
BLOOD_VK_TRAMP vkWaitSemaphores, 1128
BLOOD_VK_TRAMP vkSignalSemaphore, 1136
BLOOD_VK_TRAMP vkGetBufferDeviceAddress, 1144
BLOOD_VK_TRAMP vkGetBufferOpaqueCaptureAddress, 1152
BLOOD_VK_TRAMP vkGetDeviceMemoryOpaqueCaptureAddress, 1160
BLOOD_VK_TRAMP vkCmdDrawIndirectCount, 1168
BLOOD_VK_TRAMP vkCmdDrawIndexedIndirectCount, 1176
BLOOD_VK_TRAMP vkCreateRenderPass2, 1184
BLOOD_VK_TRAMP vkCmdBeginRenderPass2, 1192
BLOOD_VK_TRAMP vkCmdNextSubpass2, 1200
BLOOD_VK_TRAMP vkCmdEndRenderPass2, 1208
BLOOD_VK_TRAMP vkGetPhysicalDeviceToolProperties, 200
BLOOD_VK_TRAMP vkCreatePrivateDataSlot, 1216
BLOOD_VK_TRAMP vkDestroyPrivateDataSlot, 1224
BLOOD_VK_TRAMP vkSetPrivateData, 1232
BLOOD_VK_TRAMP vkGetPrivateData, 1240
BLOOD_VK_TRAMP vkCmdPipelineBarrier2, 88
BLOOD_VK_TRAMP vkCmdWriteTimestamp2, 1248
BLOOD_VK_TRAMP vkQueueSubmit2, 1256
BLOOD_VK_TRAMP vkCmdCopyBuffer2, 1264
BLOOD_VK_TRAMP vkCmdCopyImage2, 1272
BLOOD_VK_TRAMP vkCmdCopyBufferToImage2, 1280
BLOOD_VK_TRAMP vkCmdCopyImageToBuffer2, 1288
BLOOD_VK_TRAMP vkGetDeviceBufferMemoryRequirements, 1296
BLOOD_VK_TRAMP vkGetDeviceImageMemoryRequirements, 1304
BLOOD_VK_TRAMP vkGetDeviceImageSparseMemoryRequirements, 1312
BLOOD_VK_TRAMP vkCmdSetEvent2, 1320
BLOOD_VK_TRAMP vkCmdResetEvent2, 1328
BLOOD_VK_TRAMP vkCmdWaitEvents2, 1336
BLOOD_VK_TRAMP vkCmdBlitImage2, 1344
BLOOD_VK_TRAMP vkCmdResolveImage2, 1352
BLOOD_VK_TRAMP vkCmdBeginRendering, 112
BLOOD_VK_TRAMP vkCmdEndRendering, 120
BLOOD_VK_TRAMP vkCmdSetCullMode, 1360
BLOOD_VK_TRAMP vkCmdSetFrontFace, 1368
BLOOD_VK_TRAMP vkCmdSetPrimitiveTopology, 1376
BLOOD_VK_TRAMP vkCmdSetViewportWithCount, 1384
BLOOD_VK_TRAMP vkCmdSetScissorWithCount, 1392
BLOOD_VK_TRAMP vkCmdBindVertexBuffers2, 1400
BLOOD_VK_TRAMP vkCmdSetDepthTestEnable, 1408
BLOOD_VK_TRAMP vkCmdSetDepthWriteEnable, 1416
BLOOD_VK_TRAMP vkCmdSetDepthCompareOp, 1424
BLOOD_VK_TRAMP vkCmdSetDepthBoundsTestEnable, 1432
BLOOD_VK_TRAMP vkCmdSetStencilTestEnable, 1440
BLOOD_VK_TRAMP vkCmdSetStencilOp, 1448
BLOOD_VK_TRAMP vkCmdSetRasterizerDiscardEnable, 1456
BLOOD_VK_TRAMP vkCmdSetDepthBiasEnable, 1464
BLOOD_VK_TRAMP vkCmdSetPrimitiveRestartEnable, 1472
BLOOD_VK_TRAMP vkMapMemory2, 1480
BLOOD_VK_TRAMP vkUnmapMemory2, 1488
BLOOD_VK_TRAMP vkGetDeviceImageSubresourceLayout, 1496
BLOOD_VK_TRAMP vkGetImageSubresourceLayout2, 1504
BLOOD_VK_TRAMP vkCopyMemoryToImage, 1512
BLOOD_VK_TRAMP vkCopyImageToMemory, 1520
BLOOD_VK_TRAMP vkCopyImageToImage, 1528
BLOOD_VK_TRAMP vkTransitionImageLayout, 1536
BLOOD_VK_TRAMP vkCmdPushDescriptorSet, 1544
BLOOD_VK_TRAMP vkCmdPushDescriptorSetWithTemplate, 1552
BLOOD_VK_TRAMP vkCmdBindDescriptorSets2, 1560
BLOOD_VK_TRAMP vkCmdPushConstants2, 1568
BLOOD_VK_TRAMP vkCmdPushDescriptorSet2, 1576
BLOOD_VK_TRAMP vkCmdPushDescriptorSetWithTemplate2, 1584
BLOOD_VK_TRAMP vkCmdSetLineStipple, 1592
BLOOD_VK_TRAMP vkCmdBindIndexBuffer2, 1600
BLOOD_VK_TRAMP vkGetRenderingAreaGranularity, 1608
BLOOD_VK_TRAMP vkCmdSetRenderingAttachmentLocations, 1616
BLOOD_VK_TRAMP vkCmdSetRenderingInputAttachmentIndices, 1624
BLOOD_VK_TRAMP vkDestroySwapchainKHR, 1640
BLOOD_VK_TRAMP vkGetSwapchainImagesKHR, 1648
BLOOD_VK_TRAMP vkAcquireNextImageKHR, 1656
BLOOD_VK_TRAMP vkQueuePresentKHR, 1664
BLOOD_VK_TRAMP vkGetDeviceGroupPresentCapabilitiesKHR, 1672
BLOOD_VK_TRAMP vkGetDeviceGroupSurfacePresentModesKHR, 1680
BLOOD_VK_TRAMP vkGetPhysicalDevicePresentRectanglesKHR, 248
BLOOD_VK_TRAMP vkAcquireNextImage2KHR, 1688
BLOOD_VK_TRAMP vkGetPhysicalDeviceDisplayPropertiesKHR, 256
BLOOD_VK_TRAMP vkGetPhysicalDeviceDisplayPlanePropertiesKHR, 264
BLOOD_VK_TRAMP vkGetDisplayPlaneSupportedDisplaysKHR, 272
BLOOD_VK_TRAMP vkGetDisplayModePropertiesKHR, 280
BLOOD_VK_TRAMP vkCreateDisplayModeKHR, 288
BLOOD_VK_TRAMP vkGetDisplayPlaneCapabilitiesKHR, 296
BLOOD_VK_TRAMP vkCreateSharedSwapchainsKHR, 1696
BLOOD_VK_TRAMP vkGetPhysicalDeviceXlibPresentationSupportKHR, 320
BLOOD_VK_TRAMP vkGetPhysicalDeviceXcbPresentationSupportKHR, 336
BLOOD_VK_TRAMP vkGetPhysicalDeviceWaylandPresentationSupportKHR, 352
BLOOD_VK_TRAMP vkCmdBeginRenderingKHR, 1704
BLOOD_VK_TRAMP vkCmdEndRenderingKHR, 1712
BLOOD_VK_TRAMP vkGetPhysicalDeviceFeatures2KHR, 384
BLOOD_VK_TRAMP vkGetPhysicalDeviceProperties2KHR, 392
BLOOD_VK_TRAMP vkGetPhysicalDeviceFormatProperties2KHR, 400
BLOOD_VK_TRAMP vkGetPhysicalDeviceImageFormatProperties2KHR, 408
BLOOD_VK_TRAMP vkGetPhysicalDeviceQueueFamilyProperties2KHR, 416
BLOOD_VK_TRAMP vkGetPhysicalDeviceMemoryProperties2KHR, 424
BLOOD_VK_TRAMP vkGetPhysicalDeviceSparseImageFormatProperties2KHR, 432
BLOOD_VK_TRAMP vkTrimCommandPoolKHR, 1720
BLOOD_VK_TRAMP vkGetPhysicalDeviceExternalBufferPropertiesKHR, 448
BLOOD_VK_TRAMP vkGetMemoryFdKHR, 1728
BLOOD_VK_TRAMP vkGetMemoryFdPropertiesKHR, 1736
BLOOD_VK_TRAMP vkGetPhysicalDeviceExternalSemaphorePropertiesKHR, 456
BLOOD_VK_TRAMP vkCmdPushDescriptorSetKHR, 1744
BLOOD_VK_TRAMP vkCmdPushDescriptorSetWithTemplateKHR, 1752
BLOOD_VK_TRAMP vkCreateRenderPass2KHR, 1760
BLOOD_VK_TRAMP vkCmdBeginRenderPass2KHR, 1768
BLOOD_VK_TRAMP vkCmdNextSubpass2KHR, 1776
BLOOD_VK_TRAMP vkCmdEndRenderPass2KHR, 1784
BLOOD_VK_TRAMP vkGetPhysicalDeviceExternalFencePropertiesKHR, 472
BLOOD_VK_TRAMP vkGetPhysicalDeviceDisplayProperties2KHR, 496
BLOOD_VK_TRAMP vkGetPhysicalDeviceDisplayPlaneProperties2KHR, 504
BLOOD_VK_TRAMP vkGetDisplayModeProperties2KHR, 512
BLOOD_VK_TRAMP vkGetDisplayPlaneCapabilities2KHR, 520
BLOOD_VK_TRAMP vkSetDebugUtilsObjectNameEXT, 1792
BLOOD_VK_TRAMP vkSetDebugUtilsObjectTagEXT, 1800
BLOOD_VK_TRAMP vkQueueBeginDebugUtilsLabelEXT, 1808
BLOOD_VK_TRAMP vkQueueEndDebugUtilsLabelEXT, 1816
BLOOD_VK_TRAMP vkQueueInsertDebugUtilsLabelEXT, 1824
BLOOD_VK_TRAMP vkCmdBeginDebugUtilsLabelEXT, 1832
BLOOD_VK_TRAMP vkCmdEndDebugUtilsLabelEXT, 1840
BLOOD_VK_TRAMP vkCmdInsertDebugUtilsLabelEXT, 1848
BLOOD_VK_TRAMP vkGetDescriptorSetLayoutSupportKHR, 1856
BLOOD_VK_TRAMP vkGetSemaphoreCounterValueKHR, 1864
BLOOD_VK_TRAMP vkWaitSemaphoresKHR, 1872
BLOOD_VK_TRAMP vkSignalSemaphoreKHR, 1880
BLOOD_VK_TRAMP vkGetPhysicalDeviceToolPropertiesEXT, 552
BLOOD_VK_TRAMP vkGetBufferDeviceAddressKHR, 1888
BLOOD_VK_TRAMP vkGetBufferOpaqueCaptureAddressKHR, 1896
BLOOD_VK_TRAMP vkGetDeviceMemoryOpaqueCaptureAddressKHR, 1904
BLOOD_VK_TRAMP vkCmdSetEvent2KHR, 1912
BLOOD_VK_TRAMP vkCmdResetEvent2KHR, 1920
BLOOD_VK_TRAMP vkCmdWaitEvents2KHR, 1928
BLOOD_VK_TRAMP vkCmdPipelineBarrier2KHR, 1936
BLOOD_VK_TRAMP vkCmdWriteTimestamp2KHR, 1944
BLOOD_VK_TRAMP vkQueueSubmit2KHR, 1952
BLOOD_VK_TRAMP vkCmdCopyBuffer2KHR, 1960
BLOOD_VK_TRAMP vkCmdCopyImage2KHR, 1968
BLOOD_VK_TRAMP vkCmdCopyBufferToImage2KHR, 1976
BLOOD_VK_TRAMP vkCmdCopyImageToBuffer2KHR, 1984
BLOOD_VK_TRAMP vkCmdBlitImage2KHR, 1992
BLOOD_VK_TRAMP vkCmdResolveImage2KHR, 2000
BLOOD_VK_TRAMP vkGetDeviceBufferMemoryRequirementsKHR, 2008
BLOOD_VK_TRAMP vkGetDeviceImageMemoryRequirementsKHR, 2016
BLOOD_VK_TRAMP vkGetDeviceImageSparseMemoryRequirementsKHR, 2024

.section .bss
.p2align 3
.globl blood_vk_icd_cache_ptr
blood_vk_icd_cache_ptr:
    .quad 0
.p2align 3
.globl blood_vk_icd_cache_mtx
blood_vk_icd_cache_mtx:
    .zero 64

.section .rodata
.Lht_s_0:
    .asciz "vkGetInstanceProcAddr"
.Lht_s_1:
    .asciz "vkCreateInstance"
.Lht_s_2:
    .asciz "vkEnumerateInstanceVersion"
.Lht_s_3:
    .asciz "vkEnumerateInstanceExtensionProperties"
.Lht_s_4:
    .asciz "vkEnumerateInstanceLayerProperties"
.Lht_s_5:
    .asciz "vkDestroyInstance"
.Lht_s_6:
    .asciz "vkEnumeratePhysicalDevices"
.Lht_s_7:
    .asciz "vkEnumerateDeviceExtensionProperties"
.Lht_s_8:
    .asciz "vkEnumeratePhysicalDeviceGroups"
.Lht_s_9:
    .asciz "vkEnumeratePhysicalDeviceGroupsKHR"
.Lht_s_10:
    .asciz "vkCreateDevice"
.Lht_s_11:
    .asciz "vkCreateWaylandSurfaceKHR"
.Lht_s_12:
    .asciz "vkCreateXcbSurfaceKHR"
.Lht_s_13:
    .asciz "vkCreateXlibSurfaceKHR"
.Lht_s_14:
    .asciz "vkCreateHeadlessSurfaceEXT"
.Lht_s_15:
    .asciz "vkCreateDisplayPlaneSurfaceKHR"
.Lht_s_16:
    .asciz "vkDestroySurfaceKHR"
.Lht_s_17:
    .asciz "vkGetPhysicalDeviceSurfaceSupportKHR"
.Lht_s_18:
    .asciz "vkGetPhysicalDeviceSurfaceCapabilitiesKHR"
.Lht_s_19:
    .asciz "vkGetPhysicalDeviceSurfaceFormatsKHR"
.Lht_s_20:
    .asciz "vkGetPhysicalDeviceSurfacePresentModesKHR"
.Lht_s_21:
    .asciz "vkGetPhysicalDeviceSurfaceCapabilities2KHR"
.Lht_s_22:
    .asciz "vkGetPhysicalDeviceSurfaceCapabilities2EXT"
.Lht_s_23:
    .asciz "vkGetPhysicalDeviceSurfaceFormats2KHR"
.Lht_s_24:
    .asciz "vkCreateDebugUtilsMessengerEXT"
.Lht_s_25:
    .asciz "vkDestroyDebugUtilsMessengerEXT"
.Lht_s_26:
    .asciz "vkSubmitDebugUtilsMessageEXT"
.Lht_s_27:
    .asciz "vkCreateDebugReportCallbackEXT"
.Lht_s_28:
    .asciz "vkDestroyDebugReportCallbackEXT"
.Lht_s_29:
    .asciz "vkDebugReportMessageEXT"
.Lht_s_30:
    .asciz "vkGetDeviceProcAddr"
.Lht_s_31:
    .asciz "vkDestroyDevice"
.Lht_s_32:
    .asciz "vkGetDeviceQueue"
.Lht_s_33:
    .asciz "vkGetDeviceQueue2"
.Lht_s_34:
    .asciz "vkAllocateCommandBuffers"
.Lht_s_35:
    .asciz "vkCreateSwapchainKHR"
.Lht_s_36:
    .asciz "vkGetPhysicalDeviceFeatures"
.Lht_s_37:
    .asciz "vkGetPhysicalDeviceFormatProperties"
.Lht_s_38:
    .asciz "vkGetPhysicalDeviceImageFormatProperties"
.Lht_s_39:
    .asciz "vkGetPhysicalDeviceProperties"
.Lht_s_40:
    .asciz "vkGetPhysicalDeviceQueueFamilyProperties"
.Lht_s_41:
    .asciz "vkGetPhysicalDeviceMemoryProperties"
.Lht_s_42:
    .asciz "vkEnumerateDeviceLayerProperties"
.Lht_s_43:
    .asciz "vkQueueSubmit"
.Lht_s_44:
    .asciz "vkQueueWaitIdle"
.Lht_s_45:
    .asciz "vkDeviceWaitIdle"
.Lht_s_46:
    .asciz "vkAllocateMemory"
.Lht_s_47:
    .asciz "vkFreeMemory"
.Lht_s_48:
    .asciz "vkMapMemory"
.Lht_s_49:
    .asciz "vkUnmapMemory"
.Lht_s_50:
    .asciz "vkFlushMappedMemoryRanges"
.Lht_s_51:
    .asciz "vkInvalidateMappedMemoryRanges"
.Lht_s_52:
    .asciz "vkGetDeviceMemoryCommitment"
.Lht_s_53:
    .asciz "vkBindBufferMemory"
.Lht_s_54:
    .asciz "vkBindImageMemory"
.Lht_s_55:
    .asciz "vkGetBufferMemoryRequirements"
.Lht_s_56:
    .asciz "vkGetImageMemoryRequirements"
.Lht_s_57:
    .asciz "vkGetImageSparseMemoryRequirements"
.Lht_s_58:
    .asciz "vkGetPhysicalDeviceSparseImageFormatProperties"
.Lht_s_59:
    .asciz "vkQueueBindSparse"
.Lht_s_60:
    .asciz "vkCreateFence"
.Lht_s_61:
    .asciz "vkDestroyFence"
.Lht_s_62:
    .asciz "vkResetFences"
.Lht_s_63:
    .asciz "vkGetFenceStatus"
.Lht_s_64:
    .asciz "vkWaitForFences"
.Lht_s_65:
    .asciz "vkCreateSemaphore"
.Lht_s_66:
    .asciz "vkDestroySemaphore"
.Lht_s_67:
    .asciz "vkCreateQueryPool"
.Lht_s_68:
    .asciz "vkDestroyQueryPool"
.Lht_s_69:
    .asciz "vkGetQueryPoolResults"
.Lht_s_70:
    .asciz "vkCreateBuffer"
.Lht_s_71:
    .asciz "vkDestroyBuffer"
.Lht_s_72:
    .asciz "vkCreateImage"
.Lht_s_73:
    .asciz "vkDestroyImage"
.Lht_s_74:
    .asciz "vkGetImageSubresourceLayout"
.Lht_s_75:
    .asciz "vkCreateImageView"
.Lht_s_76:
    .asciz "vkDestroyImageView"
.Lht_s_77:
    .asciz "vkCreateCommandPool"
.Lht_s_78:
    .asciz "vkDestroyCommandPool"
.Lht_s_79:
    .asciz "vkResetCommandPool"
.Lht_s_80:
    .asciz "vkFreeCommandBuffers"
.Lht_s_81:
    .asciz "vkBeginCommandBuffer"
.Lht_s_82:
    .asciz "vkEndCommandBuffer"
.Lht_s_83:
    .asciz "vkResetCommandBuffer"
.Lht_s_84:
    .asciz "vkCmdCopyBuffer"
.Lht_s_85:
    .asciz "vkCmdCopyImage"
.Lht_s_86:
    .asciz "vkCmdCopyBufferToImage"
.Lht_s_87:
    .asciz "vkCmdCopyImageToBuffer"
.Lht_s_88:
    .asciz "vkCmdUpdateBuffer"
.Lht_s_89:
    .asciz "vkCmdFillBuffer"
.Lht_s_90:
    .asciz "vkCmdPipelineBarrier"
.Lht_s_91:
    .asciz "vkCmdBeginQuery"
.Lht_s_92:
    .asciz "vkCmdEndQuery"
.Lht_s_93:
    .asciz "vkCmdResetQueryPool"
.Lht_s_94:
    .asciz "vkCmdWriteTimestamp"
.Lht_s_95:
    .asciz "vkCmdCopyQueryPoolResults"
.Lht_s_96:
    .asciz "vkCmdExecuteCommands"
.Lht_s_97:
    .asciz "vkCreateEvent"
.Lht_s_98:
    .asciz "vkDestroyEvent"
.Lht_s_99:
    .asciz "vkGetEventStatus"
.Lht_s_100:
    .asciz "vkSetEvent"
.Lht_s_101:
    .asciz "vkResetEvent"
.Lht_s_102:
    .asciz "vkCreateBufferView"
.Lht_s_103:
    .asciz "vkDestroyBufferView"
.Lht_s_104:
    .asciz "vkCreateShaderModule"
.Lht_s_105:
    .asciz "vkDestroyShaderModule"
.Lht_s_106:
    .asciz "vkCreatePipelineCache"
.Lht_s_107:
    .asciz "vkDestroyPipelineCache"
.Lht_s_108:
    .asciz "vkGetPipelineCacheData"
.Lht_s_109:
    .asciz "vkMergePipelineCaches"
.Lht_s_110:
    .asciz "vkCreateComputePipelines"
.Lht_s_111:
    .asciz "vkDestroyPipeline"
.Lht_s_112:
    .asciz "vkCreatePipelineLayout"
.Lht_s_113:
    .asciz "vkDestroyPipelineLayout"
.Lht_s_114:
    .asciz "vkCreateSampler"
.Lht_s_115:
    .asciz "vkDestroySampler"
.Lht_s_116:
    .asciz "vkCreateDescriptorSetLayout"
.Lht_s_117:
    .asciz "vkDestroyDescriptorSetLayout"
.Lht_s_118:
    .asciz "vkCreateDescriptorPool"
.Lht_s_119:
    .asciz "vkDestroyDescriptorPool"
.Lht_s_120:
    .asciz "vkResetDescriptorPool"
.Lht_s_121:
    .asciz "vkAllocateDescriptorSets"
.Lht_s_122:
    .asciz "vkFreeDescriptorSets"
.Lht_s_123:
    .asciz "vkUpdateDescriptorSets"
.Lht_s_124:
    .asciz "vkCmdBindPipeline"
.Lht_s_125:
    .asciz "vkCmdBindDescriptorSets"
.Lht_s_126:
    .asciz "vkCmdClearColorImage"
.Lht_s_127:
    .asciz "vkCmdDispatch"
.Lht_s_128:
    .asciz "vkCmdDispatchIndirect"
.Lht_s_129:
    .asciz "vkCmdSetEvent"
.Lht_s_130:
    .asciz "vkCmdResetEvent"
.Lht_s_131:
    .asciz "vkCmdWaitEvents"
.Lht_s_132:
    .asciz "vkCmdPushConstants"
.Lht_s_133:
    .asciz "vkCreateGraphicsPipelines"
.Lht_s_134:
    .asciz "vkCreateFramebuffer"
.Lht_s_135:
    .asciz "vkDestroyFramebuffer"
.Lht_s_136:
    .asciz "vkCreateRenderPass"
.Lht_s_137:
    .asciz "vkDestroyRenderPass"
.Lht_s_138:
    .asciz "vkGetRenderAreaGranularity"
.Lht_s_139:
    .asciz "vkCmdSetViewport"
.Lht_s_140:
    .asciz "vkCmdSetScissor"
.Lht_s_141:
    .asciz "vkCmdSetLineWidth"
.Lht_s_142:
    .asciz "vkCmdSetDepthBias"
.Lht_s_143:
    .asciz "vkCmdSetBlendConstants"
.Lht_s_144:
    .asciz "vkCmdSetDepthBounds"
.Lht_s_145:
    .asciz "vkCmdSetStencilCompareMask"
.Lht_s_146:
    .asciz "vkCmdSetStencilWriteMask"
.Lht_s_147:
    .asciz "vkCmdSetStencilReference"
.Lht_s_148:
    .asciz "vkCmdBindIndexBuffer"
.Lht_s_149:
    .asciz "vkCmdBindVertexBuffers"
.Lht_s_150:
    .asciz "vkCmdDraw"
.Lht_s_151:
    .asciz "vkCmdDrawIndexed"
.Lht_s_152:
    .asciz "vkCmdDrawIndirect"
.Lht_s_153:
    .asciz "vkCmdDrawIndexedIndirect"
.Lht_s_154:
    .asciz "vkCmdBlitImage"
.Lht_s_155:
    .asciz "vkCmdClearDepthStencilImage"
.Lht_s_156:
    .asciz "vkCmdClearAttachments"
.Lht_s_157:
    .asciz "vkCmdResolveImage"
.Lht_s_158:
    .asciz "vkCmdBeginRenderPass"
.Lht_s_159:
    .asciz "vkCmdNextSubpass"
.Lht_s_160:
    .asciz "vkCmdEndRenderPass"
.Lht_s_161:
    .asciz "vkBindBufferMemory2"
.Lht_s_162:
    .asciz "vkBindImageMemory2"
.Lht_s_163:
    .asciz "vkGetDeviceGroupPeerMemoryFeatures"
.Lht_s_164:
    .asciz "vkCmdSetDeviceMask"
.Lht_s_165:
    .asciz "vkGetImageMemoryRequirements2"
.Lht_s_166:
    .asciz "vkGetBufferMemoryRequirements2"
.Lht_s_167:
    .asciz "vkGetImageSparseMemoryRequirements2"
.Lht_s_168:
    .asciz "vkGetPhysicalDeviceFeatures2"
.Lht_s_169:
    .asciz "vkGetPhysicalDeviceProperties2"
.Lht_s_170:
    .asciz "vkGetPhysicalDeviceFormatProperties2"
.Lht_s_171:
    .asciz "vkGetPhysicalDeviceImageFormatProperties2"
.Lht_s_172:
    .asciz "vkGetPhysicalDeviceQueueFamilyProperties2"
.Lht_s_173:
    .asciz "vkGetPhysicalDeviceMemoryProperties2"
.Lht_s_174:
    .asciz "vkGetPhysicalDeviceSparseImageFormatProperties2"
.Lht_s_175:
    .asciz "vkTrimCommandPool"
.Lht_s_176:
    .asciz "vkGetPhysicalDeviceExternalBufferProperties"
.Lht_s_177:
    .asciz "vkGetPhysicalDeviceExternalFenceProperties"
.Lht_s_178:
    .asciz "vkGetPhysicalDeviceExternalSemaphoreProperties"
.Lht_s_179:
    .asciz "vkCmdDispatchBase"
.Lht_s_180:
    .asciz "vkCreateDescriptorUpdateTemplate"
.Lht_s_181:
    .asciz "vkDestroyDescriptorUpdateTemplate"
.Lht_s_182:
    .asciz "vkUpdateDescriptorSetWithTemplate"
.Lht_s_183:
    .asciz "vkGetDescriptorSetLayoutSupport"
.Lht_s_184:
    .asciz "vkCreateSamplerYcbcrConversion"
.Lht_s_185:
    .asciz "vkDestroySamplerYcbcrConversion"
.Lht_s_186:
    .asciz "vkResetQueryPool"
.Lht_s_187:
    .asciz "vkGetSemaphoreCounterValue"
.Lht_s_188:
    .asciz "vkWaitSemaphores"
.Lht_s_189:
    .asciz "vkSignalSemaphore"
.Lht_s_190:
    .asciz "vkGetBufferDeviceAddress"
.Lht_s_191:
    .asciz "vkGetBufferOpaqueCaptureAddress"
.Lht_s_192:
    .asciz "vkGetDeviceMemoryOpaqueCaptureAddress"
.Lht_s_193:
    .asciz "vkCmdDrawIndirectCount"
.Lht_s_194:
    .asciz "vkCmdDrawIndexedIndirectCount"
.Lht_s_195:
    .asciz "vkCreateRenderPass2"
.Lht_s_196:
    .asciz "vkCmdBeginRenderPass2"
.Lht_s_197:
    .asciz "vkCmdNextSubpass2"
.Lht_s_198:
    .asciz "vkCmdEndRenderPass2"
.Lht_s_199:
    .asciz "vkGetPhysicalDeviceToolProperties"
.Lht_s_200:
    .asciz "vkCreatePrivateDataSlot"
.Lht_s_201:
    .asciz "vkDestroyPrivateDataSlot"
.Lht_s_202:
    .asciz "vkSetPrivateData"
.Lht_s_203:
    .asciz "vkGetPrivateData"
.Lht_s_204:
    .asciz "vkCmdPipelineBarrier2"
.Lht_s_205:
    .asciz "vkCmdWriteTimestamp2"
.Lht_s_206:
    .asciz "vkQueueSubmit2"
.Lht_s_207:
    .asciz "vkCmdCopyBuffer2"
.Lht_s_208:
    .asciz "vkCmdCopyImage2"
.Lht_s_209:
    .asciz "vkCmdCopyBufferToImage2"
.Lht_s_210:
    .asciz "vkCmdCopyImageToBuffer2"
.Lht_s_211:
    .asciz "vkGetDeviceBufferMemoryRequirements"
.Lht_s_212:
    .asciz "vkGetDeviceImageMemoryRequirements"
.Lht_s_213:
    .asciz "vkGetDeviceImageSparseMemoryRequirements"
.Lht_s_214:
    .asciz "vkCmdSetEvent2"
.Lht_s_215:
    .asciz "vkCmdResetEvent2"
.Lht_s_216:
    .asciz "vkCmdWaitEvents2"
.Lht_s_217:
    .asciz "vkCmdBlitImage2"
.Lht_s_218:
    .asciz "vkCmdResolveImage2"
.Lht_s_219:
    .asciz "vkCmdBeginRendering"
.Lht_s_220:
    .asciz "vkCmdEndRendering"
.Lht_s_221:
    .asciz "vkCmdSetCullMode"
.Lht_s_222:
    .asciz "vkCmdSetFrontFace"
.Lht_s_223:
    .asciz "vkCmdSetPrimitiveTopology"
.Lht_s_224:
    .asciz "vkCmdSetViewportWithCount"
.Lht_s_225:
    .asciz "vkCmdSetScissorWithCount"
.Lht_s_226:
    .asciz "vkCmdBindVertexBuffers2"
.Lht_s_227:
    .asciz "vkCmdSetDepthTestEnable"
.Lht_s_228:
    .asciz "vkCmdSetDepthWriteEnable"
.Lht_s_229:
    .asciz "vkCmdSetDepthCompareOp"
.Lht_s_230:
    .asciz "vkCmdSetDepthBoundsTestEnable"
.Lht_s_231:
    .asciz "vkCmdSetStencilTestEnable"
.Lht_s_232:
    .asciz "vkCmdSetStencilOp"
.Lht_s_233:
    .asciz "vkCmdSetRasterizerDiscardEnable"
.Lht_s_234:
    .asciz "vkCmdSetDepthBiasEnable"
.Lht_s_235:
    .asciz "vkCmdSetPrimitiveRestartEnable"
.Lht_s_236:
    .asciz "vkMapMemory2"
.Lht_s_237:
    .asciz "vkUnmapMemory2"
.Lht_s_238:
    .asciz "vkGetDeviceImageSubresourceLayout"
.Lht_s_239:
    .asciz "vkGetImageSubresourceLayout2"
.Lht_s_240:
    .asciz "vkCopyMemoryToImage"
.Lht_s_241:
    .asciz "vkCopyImageToMemory"
.Lht_s_242:
    .asciz "vkCopyImageToImage"
.Lht_s_243:
    .asciz "vkTransitionImageLayout"
.Lht_s_244:
    .asciz "vkCmdPushDescriptorSet"
.Lht_s_245:
    .asciz "vkCmdPushDescriptorSetWithTemplate"
.Lht_s_246:
    .asciz "vkCmdBindDescriptorSets2"
.Lht_s_247:
    .asciz "vkCmdPushConstants2"
.Lht_s_248:
    .asciz "vkCmdPushDescriptorSet2"
.Lht_s_249:
    .asciz "vkCmdPushDescriptorSetWithTemplate2"
.Lht_s_250:
    .asciz "vkCmdSetLineStipple"
.Lht_s_251:
    .asciz "vkCmdBindIndexBuffer2"
.Lht_s_252:
    .asciz "vkGetRenderingAreaGranularity"
.Lht_s_253:
    .asciz "vkCmdSetRenderingAttachmentLocations"
.Lht_s_254:
    .asciz "vkCmdSetRenderingInputAttachmentIndices"
.Lht_s_255:
    .asciz "vkDestroySwapchainKHR"
.Lht_s_256:
    .asciz "vkGetSwapchainImagesKHR"
.Lht_s_257:
    .asciz "vkAcquireNextImageKHR"
.Lht_s_258:
    .asciz "vkQueuePresentKHR"
.Lht_s_259:
    .asciz "vkGetDeviceGroupPresentCapabilitiesKHR"
.Lht_s_260:
    .asciz "vkGetDeviceGroupSurfacePresentModesKHR"
.Lht_s_261:
    .asciz "vkGetPhysicalDevicePresentRectanglesKHR"
.Lht_s_262:
    .asciz "vkAcquireNextImage2KHR"
.Lht_s_263:
    .asciz "vkGetPhysicalDeviceDisplayPropertiesKHR"
.Lht_s_264:
    .asciz "vkGetPhysicalDeviceDisplayPlanePropertiesKHR"
.Lht_s_265:
    .asciz "vkGetDisplayPlaneSupportedDisplaysKHR"
.Lht_s_266:
    .asciz "vkGetDisplayModePropertiesKHR"
.Lht_s_267:
    .asciz "vkCreateDisplayModeKHR"
.Lht_s_268:
    .asciz "vkGetDisplayPlaneCapabilitiesKHR"
.Lht_s_269:
    .asciz "vkCreateSharedSwapchainsKHR"
.Lht_s_270:
    .asciz "vkGetPhysicalDeviceXlibPresentationSupportKHR"
.Lht_s_271:
    .asciz "vkGetPhysicalDeviceXcbPresentationSupportKHR"
.Lht_s_272:
    .asciz "vkGetPhysicalDeviceWaylandPresentationSupportKHR"
.Lht_s_273:
    .asciz "vkCmdBeginRenderingKHR"
.Lht_s_274:
    .asciz "vkCmdEndRenderingKHR"
.Lht_s_275:
    .asciz "vkGetPhysicalDeviceFeatures2KHR"
.Lht_s_276:
    .asciz "vkGetPhysicalDeviceProperties2KHR"
.Lht_s_277:
    .asciz "vkGetPhysicalDeviceFormatProperties2KHR"
.Lht_s_278:
    .asciz "vkGetPhysicalDeviceImageFormatProperties2KHR"
.Lht_s_279:
    .asciz "vkGetPhysicalDeviceQueueFamilyProperties2KHR"
.Lht_s_280:
    .asciz "vkGetPhysicalDeviceMemoryProperties2KHR"
.Lht_s_281:
    .asciz "vkGetPhysicalDeviceSparseImageFormatProperties2KHR"
.Lht_s_282:
    .asciz "vkTrimCommandPoolKHR"
.Lht_s_283:
    .asciz "vkGetPhysicalDeviceExternalBufferPropertiesKHR"
.Lht_s_284:
    .asciz "vkGetMemoryFdKHR"
.Lht_s_285:
    .asciz "vkGetMemoryFdPropertiesKHR"
.Lht_s_286:
    .asciz "vkGetPhysicalDeviceExternalSemaphorePropertiesKHR"
.Lht_s_287:
    .asciz "vkCmdPushDescriptorSetKHR"
.Lht_s_288:
    .asciz "vkCmdPushDescriptorSetWithTemplateKHR"
.Lht_s_289:
    .asciz "vkCreateRenderPass2KHR"
.Lht_s_290:
    .asciz "vkCmdBeginRenderPass2KHR"
.Lht_s_291:
    .asciz "vkCmdNextSubpass2KHR"
.Lht_s_292:
    .asciz "vkCmdEndRenderPass2KHR"
.Lht_s_293:
    .asciz "vkGetPhysicalDeviceExternalFencePropertiesKHR"
.Lht_s_294:
    .asciz "vkGetPhysicalDeviceDisplayProperties2KHR"
.Lht_s_295:
    .asciz "vkGetPhysicalDeviceDisplayPlaneProperties2KHR"
.Lht_s_296:
    .asciz "vkGetDisplayModeProperties2KHR"
.Lht_s_297:
    .asciz "vkGetDisplayPlaneCapabilities2KHR"
.Lht_s_298:
    .asciz "vkSetDebugUtilsObjectNameEXT"
.Lht_s_299:
    .asciz "vkSetDebugUtilsObjectTagEXT"
.Lht_s_300:
    .asciz "vkQueueBeginDebugUtilsLabelEXT"
.Lht_s_301:
    .asciz "vkQueueEndDebugUtilsLabelEXT"
.Lht_s_302:
    .asciz "vkQueueInsertDebugUtilsLabelEXT"
.Lht_s_303:
    .asciz "vkCmdBeginDebugUtilsLabelEXT"
.Lht_s_304:
    .asciz "vkCmdEndDebugUtilsLabelEXT"
.Lht_s_305:
    .asciz "vkCmdInsertDebugUtilsLabelEXT"
.Lht_s_306:
    .asciz "vkGetDescriptorSetLayoutSupportKHR"
.Lht_s_307:
    .asciz "vkGetSemaphoreCounterValueKHR"
.Lht_s_308:
    .asciz "vkWaitSemaphoresKHR"
.Lht_s_309:
    .asciz "vkSignalSemaphoreKHR"
.Lht_s_310:
    .asciz "vkGetPhysicalDeviceToolPropertiesEXT"
.Lht_s_311:
    .asciz "vkGetBufferDeviceAddressKHR"
.Lht_s_312:
    .asciz "vkGetBufferOpaqueCaptureAddressKHR"
.Lht_s_313:
    .asciz "vkGetDeviceMemoryOpaqueCaptureAddressKHR"
.Lht_s_314:
    .asciz "vkCmdSetEvent2KHR"
.Lht_s_315:
    .asciz "vkCmdResetEvent2KHR"
.Lht_s_316:
    .asciz "vkCmdWaitEvents2KHR"
.Lht_s_317:
    .asciz "vkCmdPipelineBarrier2KHR"
.Lht_s_318:
    .asciz "vkCmdWriteTimestamp2KHR"
.Lht_s_319:
    .asciz "vkQueueSubmit2KHR"
.Lht_s_320:
    .asciz "vkCmdCopyBuffer2KHR"
.Lht_s_321:
    .asciz "vkCmdCopyImage2KHR"
.Lht_s_322:
    .asciz "vkCmdCopyBufferToImage2KHR"
.Lht_s_323:
    .asciz "vkCmdCopyImageToBuffer2KHR"
.Lht_s_324:
    .asciz "vkCmdBlitImage2KHR"
.Lht_s_325:
    .asciz "vkCmdResolveImage2KHR"
.Lht_s_326:
    .asciz "vkGetDeviceBufferMemoryRequirementsKHR"
.Lht_s_327:
    .asciz "vkGetDeviceImageMemoryRequirementsKHR"
.Lht_s_328:
    .asciz "vkGetDeviceImageSparseMemoryRequirementsKHR"
.p2align 3
.Lgipa_meta:
    .byte 0
    .byte 0
    .byte 127
    .byte 0
    .byte 0
    .byte 135
    .byte 67
    .byte 95
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 63
    .byte 0
    .byte 127
    .byte 0
    .byte 0
    .byte 0
    .byte 83
    .byte 0
    .byte 0
    .byte 135
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 111
    .byte 0
    .byte 0
    .byte 107
    .byte 0
    .byte 71
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 79
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 71
    .byte 95
    .byte 111
    .byte 147
    .byte 139
    .byte 0
    .byte 0
    .byte 167
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 91
    .byte 0
    .byte 51
    .byte 0
    .byte 0
    .byte 85
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 155
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 103
    .byte 59
    .byte 99
    .byte 163
    .byte 123
    .byte 0
    .byte 127
    .byte 0
    .byte 0
    .byte 59
    .byte 175
    .byte 0
    .byte 55
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 55
    .byte 99
    .byte 0
    .byte 122
    .byte 0
    .byte 0
    .byte 67
    .byte 0
    .byte 71
    .byte 0
    .byte 83
    .byte 75
    .byte 0
    .byte 75
    .byte 79
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 67
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 63
    .byte 91
    .byte 0
    .byte 0
    .byte 135
    .byte 0
    .byte 0
    .byte 47
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 55
    .byte 119
    .byte 175
    .byte 166
    .byte 166
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 91
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 79
    .byte 183
    .byte 115
    .byte 135
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 86
    .byte 163
    .byte 103
    .byte 71
    .byte 0
    .byte 91
    .byte 0
    .byte 151
    .byte 119
    .byte 0
    .byte 0
    .byte 123
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 183
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 99
    .byte 114
    .byte 71
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 79
    .byte 0
    .byte 153
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 67
    .byte 0
    .byte 0
    .byte 82
    .byte 0
    .byte 79
    .byte 0
    .byte 0
    .byte 0
    .byte 67
    .byte 0
    .byte 91
    .byte 0
    .byte 0
    .byte 135
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 71
    .byte 103
    .byte 79
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 87
    .byte 0
    .byte 0
    .byte 0
    .byte 83
    .byte 75
    .byte 122
    .byte 55
    .byte 0
    .byte 0
    .byte 0
    .byte 146
    .byte 123
    .byte 67
    .byte 67
    .byte 0
    .byte 87
    .byte 0
    .byte 0
    .byte 0
    .byte 115
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 105
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 143
    .byte 0
    .byte 0
    .byte 0
    .byte 71
    .byte 59
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 139
    .byte 0
    .byte 91
    .byte 0
    .byte 0
    .byte 79
    .byte 179
    .byte 155
    .byte 0
    .byte 0
    .byte 115
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 79
    .byte 0
    .byte 0
    .byte 0
    .byte 55
    .byte 123
    .byte 75
    .byte 75
    .byte 0
    .byte 95
    .byte 159
    .byte 0
    .byte 0
    .byte 71
    .byte 111
    .byte 0
    .byte 0
    .byte 0
    .byte 111
    .byte 0
    .byte 63
    .byte 0
    .byte 0
    .byte 0
    .byte 127
    .byte 0
    .byte 0
    .byte 55
    .byte 79
    .byte 0
    .byte 139
    .byte 0
    .byte 83
    .byte 0
    .byte 71
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 99
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 63
    .byte 63
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 75
    .byte 139
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 67
    .byte 79
    .byte 0
    .byte 115
    .byte 79
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 67
    .byte 111
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 91
    .byte 0
    .byte 0
    .byte 0
    .byte 159
    .byte 0
    .byte 102
    .byte 147
    .byte 87
    .byte 71
    .byte 79
    .byte 187
    .byte 0
    .byte 0
    .byte 0
    .byte 71
    .byte 55
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 91
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 78
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 107
    .byte 0
    .byte 83
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 87
    .byte 0
    .byte 123
    .byte 71
    .byte 79
    .byte 63
    .byte 151
    .byte 115
    .byte 0
    .byte 0
    .byte 0
    .byte 95
    .byte 95
    .byte 146
    .byte 51
    .byte 71
    .byte 0
    .byte 0
    .byte 0
    .byte 59
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 95
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 67
    .byte 147
    .byte 0
    .byte 0
    .byte 0
    .byte 131
    .byte 0
    .byte 179
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 70
    .byte 187
    .byte 103
    .byte 71
    .byte 99
    .byte 63
    .byte 0
    .byte 51
    .byte 0
    .byte 119
    .byte 0
    .byte 0
    .byte 0
    .byte 87
    .byte 0
    .byte 0
    .byte 83
    .byte 0
    .byte 71
    .byte 67
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 65
    .byte 0
    .byte 0
    .byte 147
    .byte 0
    .byte 163
    .byte 71
    .byte 0
    .byte 75
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 71
    .byte 67
    .byte 0
    .byte 91
    .byte 0
    .byte 0
    .byte 0
    .byte 71
    .byte 0
    .byte 0
    .byte 0
    .byte 75
    .byte 0
    .byte 0
    .byte 0
    .byte 63
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 59
    .byte 119
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 59
    .byte 0
    .byte 0
    .byte 75
    .byte 103
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 131
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 59
    .byte 0
    .byte 0
    .byte 0
    .byte 87
    .byte 99
    .byte 67
    .byte 0
    .byte 0
    .byte 99
    .byte 0
    .byte 91
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 91
    .byte 0
    .byte 0
    .byte 71
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 58
    .byte 66
    .byte 83
    .byte 87
    .byte 119
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 83
    .byte 151
    .byte 0
    .byte 0
    .byte 43
    .byte 146
    .byte 0
    .byte 90
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 67
    .byte 79
    .byte 0
    .byte 0
    .byte 0
    .byte 107
    .byte 87
    .byte 63
    .byte 127
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 75
    .byte 91
    .byte 135
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 95
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 79
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 99
    .byte 0
    .byte 0
    .byte 0
    .byte 119
    .byte 0
    .byte 0
    .byte 0
    .byte 155
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 83
    .byte 59
    .byte 0
    .byte 0
    .byte 179
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 115
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 91
    .byte 0
    .byte 0
    .byte 0
    .byte 195
    .byte 137
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 83
    .byte 0
    .byte 0
    .byte 0
    .byte 67
    .byte 106
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 151
    .byte 75
    .byte 123
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 83
    .byte 99
    .byte 170
    .byte 139
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 122
    .byte 75
    .byte 0
    .byte 0
    .byte 0
    .byte 171
    .byte 159
    .byte 0
    .byte 0
    .byte 99
    .byte 75
    .byte 0
    .byte 0
    .byte 71
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 126
    .byte 83
    .byte 203
    .byte 0
    .byte 0
    .byte 0
    .byte 107
    .byte 83
    .byte 119
    .byte 79
    .byte 123
    .byte 107
    .byte 103
    .byte 0
    .byte 0
    .byte 199
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 87
    .byte 67
    .byte 107
    .byte 0
    .byte 0
    .byte 163
    .byte 99
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 83
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 59
    .byte 0
    .byte 0
    .byte 167
    .byte 0
    .byte 0
    .byte 55
    .byte 87
    .byte 75
    .byte 95
    .byte 119
    .byte 187
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 87
    .byte 111
    .byte 0
    .byte 0
    .byte 0
    .byte 71
    .byte 83
    .byte 94
    .byte 0
    .byte 63
    .byte 0
    .byte 75
    .byte 0
    .byte 79
    .byte 0
    .byte 0
    .byte 78
    .byte 143
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 95
    .byte 183
    .byte 91
    .byte 0
    .byte 0
    .byte 83
    .byte 0
    .byte 143
    .byte 143
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 71
    .byte 0
    .byte 115
    .byte 0
    .byte 0
    .byte 139
    .byte 79
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 95
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 95
    .byte 0
    .byte 62
    .byte 127
    .byte 159
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 150
    .byte 143
    .byte 0
    .byte 91
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 106
    .byte 0
    .byte 0
    .byte 91
    .byte 95
    .byte 0
    .byte 0
    .byte 0
    .byte 131
    .byte 0
    .byte 0
    .byte 0
    .byte 55
    .byte 0
    .byte 0
    .byte 0
    .byte 170
    .byte 126
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 111
    .byte 0
    .byte 0
    .byte 163
    .byte 0
    .byte 119
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 111
    .byte 179
    .byte 0
    .byte 159
    .byte 0
    .byte 107
    .byte 63
    .byte 0
    .byte 0
    .byte 91
    .byte 0
    .byte 0
    .byte 0
    .byte 83
    .byte 70
    .byte 126
    .byte 98
    .byte 0
    .byte 103
    .byte 0
    .byte 0
    .byte 0
    .byte 138
    .byte 87
    .byte 79
    .byte 75
    .byte 0
    .byte 95
    .byte 0
    .byte 0
    .byte 39
    .byte 63
    .byte 0
    .byte 0
    .byte 191
    .byte 87
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 67
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 99
    .byte 0
.p2align 3
.Lgdpa_meta:
    .byte 0
    .byte 126
    .byte 134
    .byte 66
    .byte 94
    .byte 0
    .byte 0
    .byte 62
    .byte 126
    .byte 0
    .byte 82
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 110
    .byte 106
    .byte 70
    .byte 0
    .byte 0
    .byte 78
    .byte 0
    .byte 0
    .byte 0
    .byte 70
    .byte 94
    .byte 138
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 90
    .byte 50
    .byte 0
    .byte 0
    .byte 0
    .byte 154
    .byte 0
    .byte 0
    .byte 58
    .byte 102
    .byte 98
    .byte 126
    .byte 58
    .byte 122
    .byte 54
    .byte 174
    .byte 0
    .byte 0
    .byte 0
    .byte 54
    .byte 98
    .byte 0
    .byte 66
    .byte 70
    .byte 82
    .byte 74
    .byte 78
    .byte 74
    .byte 0
    .byte 0
    .byte 66
    .byte 0
    .byte 0
    .byte 0
    .byte 62
    .byte 90
    .byte 0
    .byte 0
    .byte 46
    .byte 0
    .byte 0
    .byte 54
    .byte 118
    .byte 0
    .byte 0
    .byte 90
    .byte 0
    .byte 0
    .byte 0
    .byte 78
    .byte 114
    .byte 134
    .byte 0
    .byte 0
    .byte 162
    .byte 70
    .byte 90
    .byte 102
    .byte 118
    .byte 122
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 98
    .byte 70
    .byte 0
    .byte 0
    .byte 78
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 66
    .byte 81
    .byte 78
    .byte 0
    .byte 66
    .byte 90
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 102
    .byte 70
    .byte 78
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 86
    .byte 0
    .byte 82
    .byte 54
    .byte 74
    .byte 0
    .byte 66
    .byte 122
    .byte 86
    .byte 66
    .byte 114
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 142
    .byte 0
    .byte 70
    .byte 58
    .byte 0
    .byte 138
    .byte 90
    .byte 78
    .byte 154
    .byte 0
    .byte 114
    .byte 0
    .byte 0
    .byte 0
    .byte 78
    .byte 0
    .byte 54
    .byte 74
    .byte 74
    .byte 122
    .byte 70
    .byte 110
    .byte 94
    .byte 110
    .byte 62
    .byte 0
    .byte 126
    .byte 54
    .byte 78
    .byte 138
    .byte 82
    .byte 70
    .byte 0
    .byte 0
    .byte 98
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 62
    .byte 62
    .byte 0
    .byte 0
    .byte 0
    .byte 74
    .byte 138
    .byte 0
    .byte 0
    .byte 0
    .byte 66
    .byte 78
    .byte 78
    .byte 114
    .byte 0
    .byte 0
    .byte 0
    .byte 66
    .byte 110
    .byte 0
    .byte 90
    .byte 0
    .byte 0
    .byte 70
    .byte 86
    .byte 78
    .byte 0
    .byte 0
    .byte 54
    .byte 70
    .byte 0
    .byte 0
    .byte 90
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 106
    .byte 82
    .byte 0
    .byte 0
    .byte 86
    .byte 70
    .byte 62
    .byte 114
    .byte 78
    .byte 94
    .byte 94
    .byte 70
    .byte 50
    .byte 58
    .byte 150
    .byte 0
    .byte 94
    .byte 0
    .byte 0
    .byte 66
    .byte 0
    .byte 130
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 102
    .byte 62
    .byte 50
    .byte 118
    .byte 98
    .byte 86
    .byte 70
    .byte 82
    .byte 70
    .byte 66
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 146
    .byte 70
    .byte 74
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 70
    .byte 90
    .byte 66
    .byte 70
    .byte 0
    .byte 74
    .byte 0
    .byte 62
    .byte 0
    .byte 0
    .byte 0
    .byte 58
    .byte 118
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 58
    .byte 0
    .byte 74
    .byte 102
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 58
    .byte 0
    .byte 86
    .byte 98
    .byte 98
    .byte 90
    .byte 66
    .byte 0
    .byte 0
    .byte 0
    .byte 70
    .byte 0
    .byte 0
    .byte 65
    .byte 82
    .byte 86
    .byte 118
    .byte 0
    .byte 82
    .byte 150
    .byte 42
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 66
    .byte 78
    .byte 0
    .byte 86
    .byte 62
    .byte 126
    .byte 106
    .byte 74
    .byte 90
    .byte 134
    .byte 94
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 78
    .byte 0
    .byte 0
    .byte 0
    .byte 98
    .byte 0
    .byte 118
    .byte 0
    .byte 154
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 58
    .byte 82
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 90
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 82
    .byte 0
    .byte 66
    .byte 0
    .byte 0
    .byte 150
    .byte 74
    .byte 122
    .byte 0
    .byte 0
    .byte 82
    .byte 98
    .byte 138
    .byte 0
    .byte 74
    .byte 0
    .byte 0
    .byte 0
    .byte 98
    .byte 74
    .byte 70
    .byte 0
    .byte 0
    .byte 0
    .byte 82
    .byte 0
    .byte 106
    .byte 82
    .byte 78
    .byte 102
    .byte 118
    .byte 106
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 86
    .byte 66
    .byte 106
    .byte 98
    .byte 0
    .byte 0
    .byte 0
    .byte 82
    .byte 0
    .byte 0
    .byte 58
    .byte 0
    .byte 0
    .byte 54
    .byte 74
    .byte 86
    .byte 94
    .byte 0
    .byte 86
    .byte 110
    .byte 0
    .byte 70
    .byte 82
    .byte 62
    .byte 74
    .byte 78
    .byte 77
    .byte 142
    .byte 0
    .byte 94
    .byte 90
    .byte 0
    .byte 82
    .byte 0
    .byte 0
    .byte 0
    .byte 70
    .byte 114
    .byte 0
    .byte 138
    .byte 78
    .byte 0
    .byte 0
    .byte 94
    .byte 0
    .byte 94
    .byte 61
    .byte 158
    .byte 0
    .byte 0
    .byte 142
    .byte 90
    .byte 0
    .byte 0
    .byte 0
    .byte 90
    .byte 94
    .byte 0
    .byte 0
    .byte 0
    .byte 54
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 110
    .byte 162
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 110
    .byte 0
    .byte 106
    .byte 62
    .byte 90
    .byte 0
    .byte 82
    .byte 69
    .byte 97
    .byte 102
    .byte 0
    .byte 86
    .byte 74
    .byte 78
    .byte 94
    .byte 38
    .byte 62
    .byte 86
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 0
    .byte 66
    .byte 0
    .byte 0
    .byte 98

.section .data.rel.ro
.p2align 3
.Lgipa_names:
    .quad 0
    .quad 0
    .quad .Lht_s_183
    .quad 0
    .quad 0
    .quad .Lht_s_182
    .quad .Lht_s_188
    .quad .Lht_s_209
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_217
    .quad 0
    .quad .Lht_s_185
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_282
    .quad 0
    .quad 0
    .quad .Lht_s_199
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_299
    .quad 0
    .quad 0
    .quad .Lht_s_285
    .quad 0
    .quad .Lht_s_175
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_320
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_141
    .quad .Lht_s_119
    .quad .Lht_s_36
    .quad .Lht_s_173
    .quad .Lht_s_245
    .quad 0
    .quad 0
    .quad .Lht_s_171
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_229
    .quad 0
    .quad .Lht_s_47
    .quad 0
    .quad 0
    .quad .Lht_s_0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_259
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_223
    .quad .Lht_s_85
    .quad .Lht_s_246
    .quad .Lht_s_294
    .quad .Lht_s_300
    .quad 0
    .quad .Lht_s_191
    .quad 0
    .quad 0
    .quad .Lht_s_214
    .quad .Lht_s_328
    .quad 0
    .quad .Lht_s_97
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_92
    .quad .Lht_s_290
    .quad 0
    .quad .Lht_s_15
    .quad 0
    .quad 0
    .quad .Lht_s_203
    .quad 0
    .quad .Lht_s_67
    .quad 0
    .quad .Lht_s_83
    .quad .Lht_s_218
    .quad 0
    .quad .Lht_s_242
    .quad .Lht_s_219
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_151
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_140
    .quad .Lht_s_244
    .quad 0
    .quad 0
    .quad .Lht_s_276
    .quad 0
    .quad 0
    .quad .Lht_s_48
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_127
    .quad .Lht_s_194
    .quad .Lht_s_176
    .quad .Lht_s_18
    .quad .Lht_s_20
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_289
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_93
    .quad .Lht_s_293
    .quad .Lht_s_56
    .quad .Lht_s_238
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_12
    .quad .Lht_s_313
    .quad .Lht_s_133
    .quad .Lht_s_88
    .quad 0
    .quad .Lht_s_86
    .quad 0
    .quad .Lht_s_265
    .quad .Lht_s_307
    .quad 0
    .quad 0
    .quad .Lht_s_166
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_295
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_146
    .quad .Lht_s_26
    .quad .Lht_s_222
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_315
    .quad 0
    .quad .Lht_s_3
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_159
    .quad 0
    .quad 0
    .quad .Lht_s_35
    .quad 0
    .quad .Lht_s_77
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_63
    .quad 0
    .quad .Lht_s_149
    .quad 0
    .quad 0
    .quad .Lht_s_297
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_157
    .quad .Lht_s_95
    .quad .Lht_s_247
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_257
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_135
    .quad .Lht_s_164
    .quad .Lht_s_24
    .quad .Lht_s_129
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_19
    .quad .Lht_s_51
    .quad .Lht_s_139
    .quad .Lht_s_221
    .quad 0
    .quad .Lht_s_105
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_298
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_2
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_167
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_197
    .quad .Lht_s_206
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_312
    .quad 0
    .quad .Lht_s_112
    .quad 0
    .quad 0
    .quad .Lht_s_161
    .quad .Lht_s_279
    .quad .Lht_s_326
    .quad 0
    .quad 0
    .quad .Lht_s_239
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_94
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_43
    .quad .Lht_s_184
    .quad .Lht_s_79
    .quad .Lht_s_162
    .quad 0
    .quad .Lht_s_243
    .quad .Lht_s_261
    .quad 0
    .quad 0
    .quad .Lht_s_65
    .quad .Lht_s_116
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_269
    .quad 0
    .quad .Lht_s_91
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_233
    .quad 0
    .quad 0
    .quad .Lht_s_49
    .quad .Lht_s_308
    .quad 0
    .quad .Lht_s_212
    .quad 0
    .quad .Lht_s_96
    .quad 0
    .quad .Lht_s_59
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_228
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_130
    .quad .Lht_s_84
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_324
    .quad .Lht_s_163
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_215
    .quad .Lht_s_198
    .quad 0
    .quad .Lht_s_301
    .quad .Lht_s_241
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_45
    .quad .Lht_s_52
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_193
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_280
    .quad 0
    .quad .Lht_s_11
    .quad .Lht_s_170
    .quad .Lht_s_204
    .quad .Lht_s_232
    .quad .Lht_s_144
    .quad .Lht_s_178
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_142
    .quad .Lht_s_60
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_123
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_16
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_187
    .quad 0
    .quad .Lht_s_81
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_120
    .quad 0
    .quad .Lht_s_169
    .quad .Lht_s_179
    .quad .Lht_s_316
    .quad .Lht_s_131
    .quad .Lht_s_327
    .quad .Lht_s_303
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_227
    .quad .Lht_s_234
    .quad .Lht_s_17
    .quad .Lht_s_236
    .quad .Lht_s_189
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_98
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_226
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_202
    .quad .Lht_s_310
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_180
    .quad 0
    .quad .Lht_s_271
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_5
    .quad .Lht_s_58
    .quad .Lht_s_287
    .quad .Lht_s_319
    .quad .Lht_s_190
    .quad .Lht_s_71
    .quad 0
    .quad .Lht_s_101
    .quad 0
    .quad .Lht_s_55
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_196
    .quad 0
    .quad 0
    .quad .Lht_s_78
    .quad 0
    .quad .Lht_s_124
    .quad .Lht_s_207
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_1
    .quad 0
    .quad 0
    .quad .Lht_s_253
    .quad 0
    .quad .Lht_s_38
    .quad .Lht_s_152
    .quad 0
    .quad .Lht_s_82
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_75
    .quad .Lht_s_216
    .quad 0
    .quad .Lht_s_87
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_54
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_132
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_114
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_61
    .quad .Lht_s_165
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_70
    .quad 0
    .quad 0
    .quad .Lht_s_66
    .quad .Lht_s_224
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_268
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_154
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_109
    .quad .Lht_s_201
    .quad .Lht_s_284
    .quad 0
    .quad 0
    .quad .Lht_s_153
    .quad 0
    .quad .Lht_s_108
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_267
    .quad 0
    .quad 0
    .quad .Lht_s_111
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_10
    .quad .Lht_s_32
    .quad .Lht_s_148
    .quad .Lht_s_128
    .quad .Lht_s_230
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_158
    .quad .Lht_s_288
    .quad 0
    .quad 0
    .quad .Lht_s_100
    .quad .Lht_s_7
    .quad 0
    .quad .Lht_s_13
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_46
    .quad .Lht_s_250
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_304
    .quad .Lht_s_156
    .quad .Lht_s_89
    .quad .Lht_s_302
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_102
    .quad .Lht_s_107
    .quad .Lht_s_181
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_210
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_103
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_147
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_252
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_260
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_104
    .quad .Lht_s_73
    .quad 0
    .quad 0
    .quad .Lht_s_264
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_168
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_118
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_272
    .quad .Lht_s_4
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_80
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_186
    .quad .Lht_s_14
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_192
    .quad .Lht_s_68
    .quad .Lht_s_235
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_90
    .quad .Lht_s_121
    .quad .Lht_s_21
    .quad .Lht_s_306
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_27
    .quad .Lht_s_321
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_177
    .quad .Lht_s_263
    .quad 0
    .quad 0
    .quad .Lht_s_317
    .quad .Lht_s_76
    .quad 0
    .quad 0
    .quad .Lht_s_220
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_28
    .quad .Lht_s_274
    .quad .Lht_s_281
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_322
    .quad .Lht_s_291
    .quad .Lht_s_305
    .quad .Lht_s_195
    .quad .Lht_s_296
    .quad .Lht_s_323
    .quad .Lht_s_50
    .quad 0
    .quad 0
    .quad .Lht_s_286
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_106
    .quad .Lht_s_115
    .quad .Lht_s_145
    .quad 0
    .quad 0
    .quad .Lht_s_40
    .quad .Lht_s_110
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_205
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_237
    .quad 0
    .quad 0
    .quad .Lht_s_172
    .quad 0
    .quad 0
    .quad .Lht_s_62
    .quad .Lht_s_69
    .quad .Lht_s_53
    .quad .Lht_s_113
    .quad .Lht_s_266
    .quad .Lht_s_283
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_255
    .quad .Lht_s_311
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_258
    .quad .Lht_s_309
    .quad .Lht_s_29
    .quad 0
    .quad .Lht_s_208
    .quad 0
    .quad .Lht_s_136
    .quad 0
    .quad .Lht_s_240
    .quad 0
    .quad 0
    .quad .Lht_s_30
    .quad .Lht_s_249
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_256
    .quad .Lht_s_270
    .quad .Lht_s_262
    .quad 0
    .quad 0
    .quad .Lht_s_122
    .quad 0
    .quad .Lht_s_37
    .quad .Lht_s_41
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_314
    .quad 0
    .quad .Lht_s_117
    .quad 0
    .quad 0
    .quad .Lht_s_57
    .quad .Lht_s_134
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_318
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_200
    .quad 0
    .quad .Lht_s_31
    .quad .Lht_s_275
    .quad .Lht_s_254
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_23
    .quad .Lht_s_211
    .quad 0
    .quad .Lht_s_292
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_6
    .quad 0
    .quad 0
    .quad .Lht_s_273
    .quad .Lht_s_125
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_42
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_72
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_22
    .quad .Lht_s_25
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_74
    .quad 0
    .quad 0
    .quad .Lht_s_213
    .quad 0
    .quad .Lht_s_39
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_155
    .quad .Lht_s_278
    .quad 0
    .quad .Lht_s_277
    .quad 0
    .quad .Lht_s_138
    .quad .Lht_s_64
    .quad 0
    .quad 0
    .quad .Lht_s_143
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_126
    .quad .Lht_s_33
    .quad .Lht_s_8
    .quad .Lht_s_34
    .quad 0
    .quad .Lht_s_231
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_9
    .quad .Lht_s_251
    .quad .Lht_s_137
    .quad .Lht_s_160
    .quad 0
    .quad .Lht_s_248
    .quad 0
    .quad 0
    .quad .Lht_s_150
    .quad .Lht_s_44
    .quad 0
    .quad 0
    .quad .Lht_s_174
    .quad .Lht_s_325
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_99
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_225
    .quad 0
.p2align 3
.Lgipa_addrs:
    .quad 0
    .quad 0
    .quad vkGetDescriptorSetLayoutSupport
    .quad 0
    .quad 0
    .quad vkUpdateDescriptorSetWithTemplate
    .quad vkWaitSemaphores
    .quad vkCmdCopyBufferToImage2
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdBlitImage2
    .quad 0
    .quad vkDestroySamplerYcbcrConversion
    .quad 0
    .quad 0
    .quad 0
    .quad vkTrimCommandPoolKHR
    .quad 0
    .quad 0
    .quad vkGetPhysicalDeviceToolProperties
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkSetDebugUtilsObjectTagEXT
    .quad 0
    .quad 0
    .quad vkGetMemoryFdPropertiesKHR
    .quad 0
    .quad vkTrimCommandPool
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdCopyBuffer2KHR
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdSetLineWidth
    .quad vkDestroyDescriptorPool
    .quad vkGetPhysicalDeviceFeatures
    .quad vkGetPhysicalDeviceMemoryProperties2
    .quad vkCmdPushDescriptorSetWithTemplate
    .quad 0
    .quad 0
    .quad vkGetPhysicalDeviceImageFormatProperties2
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdSetDepthCompareOp
    .quad 0
    .quad vkFreeMemory
    .quad 0
    .quad 0
    .quad vkGetInstanceProcAddr
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetDeviceGroupPresentCapabilitiesKHR
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdSetPrimitiveTopology
    .quad vkCmdCopyImage
    .quad vkCmdBindDescriptorSets2
    .quad vkGetPhysicalDeviceDisplayProperties2KHR
    .quad vkQueueBeginDebugUtilsLabelEXT
    .quad 0
    .quad vkGetBufferOpaqueCaptureAddress
    .quad 0
    .quad 0
    .quad vkCmdSetEvent2
    .quad vkGetDeviceImageSparseMemoryRequirementsKHR
    .quad 0
    .quad vkCreateEvent
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdEndQuery
    .quad vkCmdBeginRenderPass2KHR
    .quad 0
    .quad vkCreateDisplayPlaneSurfaceKHR
    .quad 0
    .quad 0
    .quad vkGetPrivateData
    .quad 0
    .quad vkCreateQueryPool
    .quad 0
    .quad vkResetCommandBuffer
    .quad vkCmdResolveImage2
    .quad 0
    .quad vkCopyImageToImage
    .quad vkCmdBeginRendering
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdDrawIndexed
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdSetScissor
    .quad vkCmdPushDescriptorSet
    .quad 0
    .quad 0
    .quad vkGetPhysicalDeviceProperties2KHR
    .quad 0
    .quad 0
    .quad vkMapMemory
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdDispatch
    .quad vkCmdDrawIndexedIndirectCount
    .quad vkGetPhysicalDeviceExternalBufferProperties
    .quad vkGetPhysicalDeviceSurfaceCapabilitiesKHR
    .quad vkGetPhysicalDeviceSurfacePresentModesKHR
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCreateRenderPass2KHR
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdResetQueryPool
    .quad vkGetPhysicalDeviceExternalFencePropertiesKHR
    .quad vkGetImageMemoryRequirements
    .quad vkGetDeviceImageSubresourceLayout
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCreateXcbSurfaceKHR
    .quad vkGetDeviceMemoryOpaqueCaptureAddressKHR
    .quad vkCreateGraphicsPipelines
    .quad vkCmdUpdateBuffer
    .quad 0
    .quad vkCmdCopyBufferToImage
    .quad 0
    .quad vkGetDisplayPlaneSupportedDisplaysKHR
    .quad vkGetSemaphoreCounterValueKHR
    .quad 0
    .quad 0
    .quad vkGetBufferMemoryRequirements2
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetPhysicalDeviceDisplayPlaneProperties2KHR
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdSetStencilWriteMask
    .quad vkSubmitDebugUtilsMessageEXT
    .quad vkCmdSetFrontFace
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdResetEvent2KHR
    .quad 0
    .quad vkEnumerateInstanceExtensionProperties
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdNextSubpass
    .quad 0
    .quad 0
    .quad vkCreateSwapchainKHR
    .quad 0
    .quad vkCreateCommandPool
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetFenceStatus
    .quad 0
    .quad vkCmdBindVertexBuffers
    .quad 0
    .quad 0
    .quad vkGetDisplayPlaneCapabilities2KHR
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdResolveImage
    .quad vkCmdCopyQueryPoolResults
    .quad vkCmdPushConstants2
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkAcquireNextImageKHR
    .quad 0
    .quad 0
    .quad 0
    .quad vkDestroyFramebuffer
    .quad vkCmdSetDeviceMask
    .quad vkCreateDebugUtilsMessengerEXT
    .quad vkCmdSetEvent
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetPhysicalDeviceSurfaceFormatsKHR
    .quad vkInvalidateMappedMemoryRanges
    .quad vkCmdSetViewport
    .quad vkCmdSetCullMode
    .quad 0
    .quad vkDestroyShaderModule
    .quad 0
    .quad 0
    .quad 0
    .quad vkSetDebugUtilsObjectNameEXT
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkEnumerateInstanceVersion
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetImageSparseMemoryRequirements2
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdNextSubpass2
    .quad vkQueueSubmit2
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetBufferOpaqueCaptureAddressKHR
    .quad 0
    .quad vkCreatePipelineLayout
    .quad 0
    .quad 0
    .quad vkBindBufferMemory2
    .quad vkGetPhysicalDeviceQueueFamilyProperties2KHR
    .quad vkGetDeviceBufferMemoryRequirementsKHR
    .quad 0
    .quad 0
    .quad vkGetImageSubresourceLayout2
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdWriteTimestamp
    .quad 0
    .quad 0
    .quad 0
    .quad vkQueueSubmit
    .quad vkCreateSamplerYcbcrConversion
    .quad vkResetCommandPool
    .quad vkBindImageMemory2
    .quad 0
    .quad vkTransitionImageLayout
    .quad vkGetPhysicalDevicePresentRectanglesKHR
    .quad 0
    .quad 0
    .quad vkCreateSemaphore
    .quad vkCreateDescriptorSetLayout
    .quad 0
    .quad 0
    .quad 0
    .quad vkCreateSharedSwapchainsKHR
    .quad 0
    .quad vkCmdBeginQuery
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdSetRasterizerDiscardEnable
    .quad 0
    .quad 0
    .quad vkUnmapMemory
    .quad vkWaitSemaphoresKHR
    .quad 0
    .quad vkGetDeviceImageMemoryRequirements
    .quad 0
    .quad vkCmdExecuteCommands
    .quad 0
    .quad vkQueueBindSparse
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdSetDepthWriteEnable
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdResetEvent
    .quad vkCmdCopyBuffer
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdBlitImage2KHR
    .quad vkGetDeviceGroupPeerMemoryFeatures
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdResetEvent2
    .quad vkCmdEndRenderPass2
    .quad 0
    .quad vkQueueEndDebugUtilsLabelEXT
    .quad vkCopyImageToMemory
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkDeviceWaitIdle
    .quad vkGetDeviceMemoryCommitment
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdDrawIndirectCount
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetPhysicalDeviceMemoryProperties2KHR
    .quad 0
    .quad vkCreateWaylandSurfaceKHR
    .quad vkGetPhysicalDeviceFormatProperties2
    .quad vkCmdPipelineBarrier2
    .quad vkCmdSetStencilOp
    .quad vkCmdSetDepthBounds
    .quad vkGetPhysicalDeviceExternalSemaphoreProperties
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdSetDepthBias
    .quad vkCreateFence
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkUpdateDescriptorSets
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkDestroySurfaceKHR
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetSemaphoreCounterValue
    .quad 0
    .quad vkBeginCommandBuffer
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkResetDescriptorPool
    .quad 0
    .quad vkGetPhysicalDeviceProperties2
    .quad vkCmdDispatchBase
    .quad vkCmdWaitEvents2KHR
    .quad vkCmdWaitEvents
    .quad vkGetDeviceImageMemoryRequirementsKHR
    .quad vkCmdBeginDebugUtilsLabelEXT
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdSetDepthTestEnable
    .quad vkCmdSetDepthBiasEnable
    .quad vkGetPhysicalDeviceSurfaceSupportKHR
    .quad vkMapMemory2
    .quad vkSignalSemaphore
    .quad 0
    .quad 0
    .quad 0
    .quad vkDestroyEvent
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdBindVertexBuffers2
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkSetPrivateData
    .quad vkGetPhysicalDeviceToolPropertiesEXT
    .quad 0
    .quad 0
    .quad 0
    .quad vkCreateDescriptorUpdateTemplate
    .quad 0
    .quad vkGetPhysicalDeviceXcbPresentationSupportKHR
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkDestroyInstance
    .quad vkGetPhysicalDeviceSparseImageFormatProperties
    .quad vkCmdPushDescriptorSetKHR
    .quad vkQueueSubmit2KHR
    .quad vkGetBufferDeviceAddress
    .quad vkDestroyBuffer
    .quad 0
    .quad vkResetEvent
    .quad 0
    .quad vkGetBufferMemoryRequirements
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdBeginRenderPass2
    .quad 0
    .quad 0
    .quad vkDestroyCommandPool
    .quad 0
    .quad vkCmdBindPipeline
    .quad vkCmdCopyBuffer2
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCreateInstance
    .quad 0
    .quad 0
    .quad vkCmdSetRenderingAttachmentLocations
    .quad 0
    .quad vkGetPhysicalDeviceImageFormatProperties
    .quad vkCmdDrawIndirect
    .quad 0
    .quad vkEndCommandBuffer
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCreateImageView
    .quad vkCmdWaitEvents2
    .quad 0
    .quad vkCmdCopyImageToBuffer
    .quad 0
    .quad 0
    .quad 0
    .quad vkBindImageMemory
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdPushConstants
    .quad 0
    .quad 0
    .quad 0
    .quad vkCreateSampler
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkDestroyFence
    .quad vkGetImageMemoryRequirements2
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCreateBuffer
    .quad 0
    .quad 0
    .quad vkDestroySemaphore
    .quad vkCmdSetViewportWithCount
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetDisplayPlaneCapabilitiesKHR
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdBlitImage
    .quad 0
    .quad 0
    .quad 0
    .quad vkMergePipelineCaches
    .quad vkDestroyPrivateDataSlot
    .quad vkGetMemoryFdKHR
    .quad 0
    .quad 0
    .quad vkCmdDrawIndexedIndirect
    .quad 0
    .quad vkGetPipelineCacheData
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCreateDisplayModeKHR
    .quad 0
    .quad 0
    .quad vkDestroyPipeline
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCreateDevice
    .quad vkGetDeviceQueue
    .quad vkCmdBindIndexBuffer
    .quad vkCmdDispatchIndirect
    .quad vkCmdSetDepthBoundsTestEnable
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdBeginRenderPass
    .quad vkCmdPushDescriptorSetWithTemplateKHR
    .quad 0
    .quad 0
    .quad vkSetEvent
    .quad vkEnumerateDeviceExtensionProperties
    .quad 0
    .quad vkCreateXlibSurfaceKHR
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkAllocateMemory
    .quad vkCmdSetLineStipple
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdEndDebugUtilsLabelEXT
    .quad vkCmdClearAttachments
    .quad vkCmdFillBuffer
    .quad vkQueueInsertDebugUtilsLabelEXT
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCreateBufferView
    .quad vkDestroyPipelineCache
    .quad vkDestroyDescriptorUpdateTemplate
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdCopyImageToBuffer2
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkDestroyBufferView
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdSetStencilReference
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetRenderingAreaGranularity
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetDeviceGroupSurfacePresentModesKHR
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCreateShaderModule
    .quad vkDestroyImage
    .quad 0
    .quad 0
    .quad vkGetPhysicalDeviceDisplayPlanePropertiesKHR
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetPhysicalDeviceFeatures2
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCreateDescriptorPool
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetPhysicalDeviceWaylandPresentationSupportKHR
    .quad vkEnumerateInstanceLayerProperties
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkFreeCommandBuffers
    .quad 0
    .quad 0
    .quad 0
    .quad vkResetQueryPool
    .quad vkCreateHeadlessSurfaceEXT
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetDeviceMemoryOpaqueCaptureAddress
    .quad vkDestroyQueryPool
    .quad vkCmdSetPrimitiveRestartEnable
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdPipelineBarrier
    .quad vkAllocateDescriptorSets
    .quad vkGetPhysicalDeviceSurfaceCapabilities2KHR
    .quad vkGetDescriptorSetLayoutSupportKHR
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCreateDebugReportCallbackEXT
    .quad vkCmdCopyImage2KHR
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetPhysicalDeviceExternalFenceProperties
    .quad vkGetPhysicalDeviceDisplayPropertiesKHR
    .quad 0
    .quad 0
    .quad vkCmdPipelineBarrier2KHR
    .quad vkDestroyImageView
    .quad 0
    .quad 0
    .quad vkCmdEndRendering
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkDestroyDebugReportCallbackEXT
    .quad vkCmdEndRenderingKHR
    .quad vkGetPhysicalDeviceSparseImageFormatProperties2KHR
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdCopyBufferToImage2KHR
    .quad vkCmdNextSubpass2KHR
    .quad vkCmdInsertDebugUtilsLabelEXT
    .quad vkCreateRenderPass2
    .quad vkGetDisplayModeProperties2KHR
    .quad vkCmdCopyImageToBuffer2KHR
    .quad vkFlushMappedMemoryRanges
    .quad 0
    .quad 0
    .quad vkGetPhysicalDeviceExternalSemaphorePropertiesKHR
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCreatePipelineCache
    .quad vkDestroySampler
    .quad vkCmdSetStencilCompareMask
    .quad 0
    .quad 0
    .quad vkGetPhysicalDeviceQueueFamilyProperties
    .quad vkCreateComputePipelines
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdWriteTimestamp2
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkUnmapMemory2
    .quad 0
    .quad 0
    .quad vkGetPhysicalDeviceQueueFamilyProperties2
    .quad 0
    .quad 0
    .quad vkResetFences
    .quad vkGetQueryPoolResults
    .quad vkBindBufferMemory
    .quad vkDestroyPipelineLayout
    .quad vkGetDisplayModePropertiesKHR
    .quad vkGetPhysicalDeviceExternalBufferPropertiesKHR
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkDestroySwapchainKHR
    .quad vkGetBufferDeviceAddressKHR
    .quad 0
    .quad 0
    .quad 0
    .quad vkQueuePresentKHR
    .quad vkSignalSemaphoreKHR
    .quad vkDebugReportMessageEXT
    .quad 0
    .quad vkCmdCopyImage2
    .quad 0
    .quad vkCreateRenderPass
    .quad 0
    .quad vkCopyMemoryToImage
    .quad 0
    .quad 0
    .quad vkGetDeviceProcAddr
    .quad vkCmdPushDescriptorSetWithTemplate2
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetSwapchainImagesKHR
    .quad vkGetPhysicalDeviceXlibPresentationSupportKHR
    .quad vkAcquireNextImage2KHR
    .quad 0
    .quad 0
    .quad vkFreeDescriptorSets
    .quad 0
    .quad vkGetPhysicalDeviceFormatProperties
    .quad vkGetPhysicalDeviceMemoryProperties
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdSetEvent2KHR
    .quad 0
    .quad vkDestroyDescriptorSetLayout
    .quad 0
    .quad 0
    .quad vkGetImageSparseMemoryRequirements
    .quad vkCreateFramebuffer
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdWriteTimestamp2KHR
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCreatePrivateDataSlot
    .quad 0
    .quad vkDestroyDevice
    .quad vkGetPhysicalDeviceFeatures2KHR
    .quad vkCmdSetRenderingInputAttachmentIndices
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetPhysicalDeviceSurfaceFormats2KHR
    .quad vkGetDeviceBufferMemoryRequirements
    .quad 0
    .quad vkCmdEndRenderPass2KHR
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkEnumeratePhysicalDevices
    .quad 0
    .quad 0
    .quad vkCmdBeginRenderingKHR
    .quad vkCmdBindDescriptorSets
    .quad 0
    .quad 0
    .quad 0
    .quad vkEnumerateDeviceLayerProperties
    .quad 0
    .quad 0
    .quad 0
    .quad vkCreateImage
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetPhysicalDeviceSurfaceCapabilities2EXT
    .quad vkDestroyDebugUtilsMessengerEXT
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetImageSubresourceLayout
    .quad 0
    .quad 0
    .quad vkGetDeviceImageSparseMemoryRequirements
    .quad 0
    .quad vkGetPhysicalDeviceProperties
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdClearDepthStencilImage
    .quad vkGetPhysicalDeviceImageFormatProperties2KHR
    .quad 0
    .quad vkGetPhysicalDeviceFormatProperties2KHR
    .quad 0
    .quad vkGetRenderAreaGranularity
    .quad vkWaitForFences
    .quad 0
    .quad 0
    .quad vkCmdSetBlendConstants
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdClearColorImage
    .quad vkGetDeviceQueue2
    .quad vkEnumeratePhysicalDeviceGroups
    .quad vkAllocateCommandBuffers
    .quad 0
    .quad vkCmdSetStencilTestEnable
    .quad 0
    .quad 0
    .quad 0
    .quad vkEnumeratePhysicalDeviceGroupsKHR
    .quad vkCmdBindIndexBuffer2
    .quad vkDestroyRenderPass
    .quad vkCmdEndRenderPass
    .quad 0
    .quad vkCmdPushDescriptorSet2
    .quad 0
    .quad 0
    .quad vkCmdDraw
    .quad vkQueueWaitIdle
    .quad 0
    .quad 0
    .quad vkGetPhysicalDeviceSparseImageFormatProperties2
    .quad vkCmdResolveImage2KHR
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkGetEventStatus
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad vkCmdSetScissorWithCount
    .quad 0
.p2align 3
.Lgdpa_names:
    .quad 0
    .quad .Lht_s_183
    .quad .Lht_s_182
    .quad .Lht_s_188
    .quad .Lht_s_209
    .quad 0
    .quad 0
    .quad .Lht_s_217
    .quad .Lht_s_185
    .quad 0
    .quad .Lht_s_282
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_299
    .quad .Lht_s_285
    .quad .Lht_s_175
    .quad 0
    .quad 0
    .quad .Lht_s_320
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_141
    .quad .Lht_s_119
    .quad .Lht_s_245
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_229
    .quad .Lht_s_47
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_259
    .quad 0
    .quad 0
    .quad .Lht_s_85
    .quad .Lht_s_223
    .quad .Lht_s_246
    .quad .Lht_s_191
    .quad .Lht_s_214
    .quad .Lht_s_300
    .quad .Lht_s_97
    .quad .Lht_s_328
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_92
    .quad .Lht_s_290
    .quad 0
    .quad .Lht_s_203
    .quad .Lht_s_67
    .quad .Lht_s_83
    .quad .Lht_s_218
    .quad .Lht_s_219
    .quad .Lht_s_242
    .quad 0
    .quad 0
    .quad .Lht_s_151
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_140
    .quad .Lht_s_244
    .quad 0
    .quad 0
    .quad .Lht_s_48
    .quad 0
    .quad 0
    .quad .Lht_s_127
    .quad .Lht_s_194
    .quad 0
    .quad 0
    .quad .Lht_s_289
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_93
    .quad .Lht_s_56
    .quad .Lht_s_238
    .quad 0
    .quad 0
    .quad .Lht_s_313
    .quad .Lht_s_88
    .quad .Lht_s_86
    .quad .Lht_s_133
    .quad .Lht_s_307
    .quad .Lht_s_166
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_146
    .quad .Lht_s_222
    .quad 0
    .quad 0
    .quad .Lht_s_315
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_159
    .quad .Lht_s_35
    .quad .Lht_s_77
    .quad 0
    .quad .Lht_s_63
    .quad .Lht_s_149
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_95
    .quad .Lht_s_157
    .quad .Lht_s_247
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_257
    .quad 0
    .quad .Lht_s_135
    .quad .Lht_s_129
    .quad .Lht_s_164
    .quad 0
    .quad .Lht_s_139
    .quad .Lht_s_51
    .quad .Lht_s_105
    .quad .Lht_s_221
    .quad .Lht_s_298
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_167
    .quad 0
    .quad .Lht_s_197
    .quad .Lht_s_206
    .quad 0
    .quad .Lht_s_312
    .quad .Lht_s_112
    .quad .Lht_s_161
    .quad .Lht_s_326
    .quad 0
    .quad .Lht_s_239
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_94
    .quad 0
    .quad .Lht_s_43
    .quad .Lht_s_79
    .quad .Lht_s_162
    .quad .Lht_s_184
    .quad .Lht_s_65
    .quad .Lht_s_116
    .quad .Lht_s_243
    .quad .Lht_s_269
    .quad .Lht_s_91
    .quad 0
    .quad .Lht_s_233
    .quad .Lht_s_49
    .quad .Lht_s_308
    .quad .Lht_s_212
    .quad .Lht_s_96
    .quad .Lht_s_59
    .quad 0
    .quad 0
    .quad .Lht_s_228
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_130
    .quad .Lht_s_84
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_324
    .quad .Lht_s_163
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_215
    .quad .Lht_s_198
    .quad .Lht_s_241
    .quad .Lht_s_301
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_45
    .quad .Lht_s_52
    .quad 0
    .quad .Lht_s_193
    .quad 0
    .quad 0
    .quad .Lht_s_232
    .quad .Lht_s_204
    .quad .Lht_s_144
    .quad 0
    .quad 0
    .quad .Lht_s_60
    .quad .Lht_s_142
    .quad 0
    .quad 0
    .quad .Lht_s_123
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_187
    .quad .Lht_s_81
    .quad 0
    .quad 0
    .quad .Lht_s_120
    .quad .Lht_s_179
    .quad .Lht_s_131
    .quad .Lht_s_303
    .quad .Lht_s_316
    .quad .Lht_s_227
    .quad .Lht_s_234
    .quad .Lht_s_189
    .quad .Lht_s_236
    .quad .Lht_s_98
    .quad .Lht_s_327
    .quad 0
    .quad .Lht_s_226
    .quad 0
    .quad 0
    .quad .Lht_s_202
    .quad 0
    .quad .Lht_s_180
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_287
    .quad .Lht_s_71
    .quad .Lht_s_101
    .quad .Lht_s_55
    .quad .Lht_s_190
    .quad .Lht_s_196
    .quad .Lht_s_319
    .quad .Lht_s_78
    .quad .Lht_s_124
    .quad .Lht_s_207
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_253
    .quad .Lht_s_152
    .quad .Lht_s_82
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_75
    .quad .Lht_s_87
    .quad .Lht_s_216
    .quad .Lht_s_54
    .quad 0
    .quad .Lht_s_132
    .quad 0
    .quad .Lht_s_114
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_61
    .quad .Lht_s_165
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_70
    .quad 0
    .quad .Lht_s_66
    .quad .Lht_s_224
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_154
    .quad 0
    .quad .Lht_s_109
    .quad .Lht_s_201
    .quad .Lht_s_153
    .quad .Lht_s_108
    .quad .Lht_s_284
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_111
    .quad 0
    .quad 0
    .quad .Lht_s_32
    .quad .Lht_s_148
    .quad .Lht_s_128
    .quad .Lht_s_230
    .quad 0
    .quad .Lht_s_158
    .quad .Lht_s_288
    .quad .Lht_s_100
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_46
    .quad .Lht_s_250
    .quad 0
    .quad .Lht_s_156
    .quad .Lht_s_89
    .quad .Lht_s_302
    .quad .Lht_s_304
    .quad .Lht_s_102
    .quad .Lht_s_107
    .quad .Lht_s_181
    .quad .Lht_s_210
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_103
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_147
    .quad 0
    .quad .Lht_s_252
    .quad 0
    .quad .Lht_s_260
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_73
    .quad .Lht_s_104
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_118
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_80
    .quad 0
    .quad .Lht_s_186
    .quad 0
    .quad 0
    .quad .Lht_s_192
    .quad .Lht_s_68
    .quad .Lht_s_235
    .quad 0
    .quad 0
    .quad .Lht_s_90
    .quad .Lht_s_121
    .quad .Lht_s_306
    .quad 0
    .quad .Lht_s_321
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_317
    .quad .Lht_s_76
    .quad .Lht_s_220
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_274
    .quad 0
    .quad .Lht_s_322
    .quad .Lht_s_291
    .quad .Lht_s_195
    .quad .Lht_s_50
    .quad .Lht_s_305
    .quad .Lht_s_323
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_106
    .quad .Lht_s_115
    .quad .Lht_s_145
    .quad .Lht_s_110
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_205
    .quad 0
    .quad 0
    .quad .Lht_s_237
    .quad 0
    .quad 0
    .quad .Lht_s_62
    .quad .Lht_s_53
    .quad .Lht_s_69
    .quad .Lht_s_113
    .quad 0
    .quad .Lht_s_255
    .quad .Lht_s_311
    .quad 0
    .quad .Lht_s_258
    .quad .Lht_s_309
    .quad .Lht_s_208
    .quad .Lht_s_136
    .quad .Lht_s_240
    .quad .Lht_s_30
    .quad .Lht_s_249
    .quad 0
    .quad .Lht_s_256
    .quad .Lht_s_262
    .quad 0
    .quad .Lht_s_122
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_314
    .quad .Lht_s_117
    .quad 0
    .quad .Lht_s_57
    .quad .Lht_s_134
    .quad 0
    .quad 0
    .quad .Lht_s_318
    .quad 0
    .quad .Lht_s_200
    .quad .Lht_s_31
    .quad .Lht_s_254
    .quad 0
    .quad 0
    .quad .Lht_s_211
    .quad .Lht_s_292
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_273
    .quad .Lht_s_125
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_72
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_74
    .quad .Lht_s_213
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_155
    .quad 0
    .quad .Lht_s_138
    .quad .Lht_s_64
    .quad .Lht_s_143
    .quad 0
    .quad .Lht_s_126
    .quad .Lht_s_33
    .quad .Lht_s_34
    .quad .Lht_s_231
    .quad 0
    .quad .Lht_s_251
    .quad .Lht_s_160
    .quad .Lht_s_137
    .quad .Lht_s_248
    .quad .Lht_s_150
    .quad .Lht_s_44
    .quad .Lht_s_325
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad .Lht_s_99
    .quad 0
    .quad 0
    .quad .Lht_s_225
.p2align 3
.Lgdpa_vals:
    .quad 0
    .quad 1088
    .quad 1080
    .quad 1128
    .quad 1280
    .quad 0
    .quad 0
    .quad 1344
    .quad 1104
    .quad 0
    .quad 1720
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 1800
    .quad 1736
    .quad 1040
    .quad 0
    .quad 0
    .quad 1960
    .quad 0
    .quad 0
    .quad 0
    .quad 872
    .quad 744
    .quad 1552
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 1424
    .quad 192
    .quad 0
    .quad 0
    .quad 0
    .quad 1672
    .quad 0
    .quad 0
    .quad 480
    .quad 1376
    .quad 1560
    .quad 1152
    .quad 1320
    .quad 1808
    .quad 568
    .quad 2024
    .quad 0
    .quad 0
    .quad 0
    .quad 528
    .quad 1768
    .quad 0
    .quad 1240
    .quad 344
    .quad 464
    .quad 1352
    .quad 112
    .quad 1528
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 64
    .quad 1544
    .quad 0
    .quad 0
    .quad 200
    .quad 0
    .quad 0
    .quad 72
    .quad 1176
    .quad 0
    .quad 0
    .quad 1760
    .quad 0
    .quad 0
    .quad 0
    .quad 536
    .quad 264
    .quad 1496
    .quad 0
    .quad 0
    .quad 1904
    .quad 504
    .quad 488
    .quad 824
    .quad 1864
    .quad 1024
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 912
    .quad 1368
    .quad 0
    .quad 0
    .quad 1920
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 976
    .quad vkCreateSwapchainKHR
    .quad 424
    .quad 0
    .quad 312
    .quad 40
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 552
    .quad 968
    .quad 1568
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 1656
    .quad 0
    .quad 840
    .quad 800
    .quad 1008
    .quad 0
    .quad 56
    .quad 224
    .quad 632
    .quad 1360
    .quad 1792
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 1032
    .quad 0
    .quad 1200
    .quad 1256
    .quad 0
    .quad 1896
    .quad 688
    .quad 984
    .quad 2008
    .quad 0
    .quad 1504
    .quad 0
    .quad 0
    .quad 0
    .quad 544
    .quad 0
    .quad 160
    .quad 440
    .quad 992
    .quad 1096
    .quad 328
    .quad 720
    .quad 1536
    .quad 1696
    .quad 520
    .quad 0
    .quad 1456
    .quad 208
    .quad 1872
    .quad 1304
    .quad 560
    .quad 280
    .quad 0
    .quad 0
    .quad 1416
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 808
    .quad 472
    .quad 0
    .quad 0
    .quad 0
    .quad 1992
    .quad 1000
    .quad 0
    .quad 0
    .quad 0
    .quad 1328
    .quad 1208
    .quad 1520
    .quad 1816
    .quad 0
    .quad 0
    .quad 0
    .quad 176
    .quad 232
    .quad 0
    .quad 1168
    .quad 0
    .quad 0
    .quad 1448
    .quad 88
    .quad 896
    .quad 0
    .quad 0
    .quad 288
    .quad 880
    .quad 0
    .quad 0
    .quad 776
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 1120
    .quad 448
    .quad 0
    .quad 0
    .quad 752
    .quad 1056
    .quad 816
    .quad 1832
    .quad 1928
    .quad 1408
    .quad 1464
    .quad 1136
    .quad 1480
    .quad 576
    .quad 2016
    .quad 0
    .quad 1400
    .quad 0
    .quad 0
    .quad 1232
    .quad 0
    .quad 1064
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 1744
    .quad 376
    .quad 600
    .quad 256
    .quad 1144
    .quad 1192
    .quad 1952
    .quad 432
    .quad 16
    .quad 1264
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 1616
    .quad 928
    .quad 456
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 408
    .quad 496
    .quad 1336
    .quad 248
    .quad 0
    .quad 32
    .quad 0
    .quad 704
    .quad 0
    .quad 0
    .quad 0
    .quad 296
    .quad 1016
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 368
    .quad 0
    .quad 336
    .quad 1384
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 944
    .quad 0
    .quad 664
    .quad 1224
    .quad 936
    .quad 656
    .quad 1728
    .quad 0
    .quad 0
    .quad 0
    .quad 680
    .quad 0
    .quad 0
    .quad vkGetDeviceQueue
    .quad 48
    .quad 792
    .quad 1432
    .quad 0
    .quad 96
    .quad 1752
    .quad 592
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 184
    .quad 1592
    .quad 0
    .quad 960
    .quad 512
    .quad 1824
    .quad 1840
    .quad 608
    .quad 648
    .quad 1072
    .quad 1288
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 616
    .quad 0
    .quad 0
    .quad 0
    .quad 920
    .quad 0
    .quad 1608
    .quad 0
    .quad 1680
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 392
    .quad 624
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 736
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 136
    .quad 0
    .quad 1112
    .quad 0
    .quad 0
    .quad 1160
    .quad 352
    .quad 1472
    .quad 0
    .quad 0
    .quad 80
    .quad 760
    .quad 1856
    .quad 0
    .quad 1968
    .quad 0
    .quad 0
    .quad 0
    .quad 1936
    .quad 416
    .quad 120
    .quad 0
    .quad 0
    .quad 0
    .quad 1712
    .quad 0
    .quad 1976
    .quad 1776
    .quad 1184
    .quad 216
    .quad 1848
    .quad 1984
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 640
    .quad 712
    .quad 904
    .quad 672
    .quad 0
    .quad 0
    .quad 0
    .quad 1248
    .quad 0
    .quad 0
    .quad 1488
    .quad 0
    .quad 0
    .quad 304
    .quad 240
    .quad 360
    .quad 696
    .quad 0
    .quad 1640
    .quad 1888
    .quad 0
    .quad 1664
    .quad 1880
    .quad 1272
    .quad 848
    .quad 1512
    .quad vkGetDeviceProcAddr
    .quad 1584
    .quad 0
    .quad 1648
    .quad 1688
    .quad 0
    .quad 768
    .quad 0
    .quad 0
    .quad 0
    .quad 1912
    .quad 728
    .quad 0
    .quad 272
    .quad 832
    .quad 0
    .quad 0
    .quad 1944
    .quad 0
    .quad 1216
    .quad vkDestroyDevice
    .quad 1624
    .quad 0
    .quad 0
    .quad 1296
    .quad 1784
    .quad 0
    .quad 0
    .quad 0
    .quad 1704
    .quad 24
    .quad 0
    .quad 0
    .quad 0
    .quad 384
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 400
    .quad 1312
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 952
    .quad 0
    .quad 864
    .quad 320
    .quad 888
    .quad 0
    .quad 784
    .quad vkGetDeviceQueue2
    .quad vkAllocateCommandBuffers
    .quad 1440
    .quad 0
    .quad 1600
    .quad 104
    .quad 856
    .quad 1576
    .quad 8
    .quad 168
    .quad 2000
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 0
    .quad 584
    .quad 0
    .quad 0
    .quad 1392

#if defined(__x86_64__)
.text
.globl vkGetInstanceProcAddr
.type vkGetInstanceProcAddr, @function
.p2align 4
vkGetInstanceProcAddr:
    testq %rsi, %rsi
    jz .Lgipa_ret0
    pxor %xmm0, %xmm0
    movq %rsi, %rdx
    andq $-16, %rdx
    movl %esi, %ecx
    andl $15, %ecx
    movdqa (%rdx), %xmm1
    pcmpeqb %xmm0, %xmm1
    pmovmskb %xmm1, %r8d
    shrl %cl, %r8d
    testl %r8d, %r8d
    jnz .Lgipa_len1
.Lgipa_lenloop:
    addq $16, %rdx
    movdqa (%rdx), %xmm1
    pcmpeqb %xmm0, %xmm1
    pmovmskb %xmm1, %r8d
    testl %r8d, %r8d
    jz .Lgipa_lenloop
    bsfl %r8d, %r8d
    subq %rsi, %rdx
    leaq (%rdx,%r8,1), %rcx
    jmp .Lgipa_lendone
.Lgipa_len1:
    bsfl %r8d, %ecx
.Lgipa_lendone:
    cmpq $8, %rcx
    jb .Lgipa_miss
    cmpq $63, %rcx
    ja .Lgipa_miss
    movl 2(%rsi), %eax
    movq %rcx, %rdx
    shrq $1, %rdx
    movl -2(%rsi,%rdx,1), %r8d
    roll $7, %r8d
    xorl %r8d, %eax
    movl -4(%rsi,%rcx,1), %r8d
    roll $13, %r8d
    xorl %r8d, %eax
    xorl %ecx, %eax
    imull $0x9e3779b1, %eax, %eax
    shrl $22, %eax
    leaq .Lgipa_meta(%rip), %r8
.Lgipa_probe:
    movzbl (%r8,%rax,1), %edx
    testl %edx, %edx
    jz .Lgipa_miss
    movl %edx, %r9d
    shrl $2, %r9d
    cmpl %ecx, %r9d
    jne .Lgipa_next
    leaq .Lgipa_names(%rip), %r10
    movq (%r10,%rax,8), %r9
    movq -8(%rsi,%rcx,1), %r11
    cmpq -8(%r9,%rcx,1), %r11
    jne .Lgipa_next
    xorl %r10d, %r10d
    leaq -8(%rcx), %rdx
.Lgipa_cmp8:
    cmpq %rdx, %r10
    jae .Lgipa_hit
    movq (%rsi,%r10,1), %r11
    cmpq (%r9,%r10,1), %r11
    jne .Lgipa_next
    addq $8, %r10
    jmp .Lgipa_cmp8
.Lgipa_next:
    incl %eax
    andl $1023, %eax
    jmp .Lgipa_probe
.Lgipa_hit:
    movzbl (%r8,%rax,1), %edx
    andl $3, %edx
    leaq .Lgipa_addrs(%rip), %r11
    cmpl $1, %edx
    je .Lgipa_ret_addr
    testq %rdi, %rdi
    jz .Lgipa_ret0
    cmpl $2, %edx
    je .Lgipa_ret_addr
    movl 588(%rdi), %ecx
    testl %ecx, %ecx
    jnz .Lgipa_slow
.Lgipa_ret_addr:
    movq (%r11,%rax,8), %rax
    ret
.Lgipa_miss:
    testq %rdi, %rdi
    jz .Lgipa_ret0
.Lgipa_slow:
    jmp blood_gipa_slow@PLT
.Lgipa_ret0:
    xorl %eax, %eax
    ret
.size vkGetInstanceProcAddr, .-vkGetInstanceProcAddr

.text
.globl blood_vk_pd_tramp_addr
.type blood_vk_pd_tramp_addr, @function
.p2align 4
blood_vk_pd_tramp_addr:
    testq %rdi, %rdi
    jz .Lpd_ret0
    pxor %xmm0, %xmm0
    movq %rdi, %rdx
    andq $-16, %rdx
    movl %edi, %ecx
    andl $15, %ecx
    movdqa (%rdx), %xmm1
    pcmpeqb %xmm0, %xmm1
    pmovmskb %xmm1, %r8d
    shrl %cl, %r8d
    testl %r8d, %r8d
    jnz .Lpd_len1
.Lpd_lenloop:
    addq $16, %rdx
    movdqa (%rdx), %xmm1
    pcmpeqb %xmm0, %xmm1
    pmovmskb %xmm1, %r8d
    testl %r8d, %r8d
    jz .Lpd_lenloop
    bsfl %r8d, %r8d
    subq %rdi, %rdx
    leaq (%rdx,%r8,1), %rcx
    jmp .Lpd_lendone
.Lpd_len1:
    bsfl %r8d, %ecx
.Lpd_lendone:
    cmpq $8, %rcx
    jb .Lpd_ret0
    cmpq $63, %rcx
    ja .Lpd_ret0
    movl 2(%rdi), %eax
    movq %rcx, %rdx
    shrq $1, %rdx
    movl -2(%rdi,%rdx,1), %r8d
    roll $7, %r8d
    xorl %r8d, %eax
    movl -4(%rdi,%rcx,1), %r8d
    roll $13, %r8d
    xorl %r8d, %eax
    xorl %ecx, %eax
    imull $0x9e3779b1, %eax, %eax
    shrl $22, %eax
    leaq .Lgipa_meta(%rip), %r8
.Lpd_probe:
    movzbl (%r8,%rax,1), %edx
    testl %edx, %edx
    jz .Lpd_ret0
    movl %edx, %r9d
    shrl $2, %r9d
    cmpl %ecx, %r9d
    jne .Lpd_next
    leaq .Lgipa_names(%rip), %r10
    movq (%r10,%rax,8), %r9
    movq -8(%rdi,%rcx,1), %r11
    cmpq -8(%r9,%rcx,1), %r11
    jne .Lpd_next
    xorl %r10d, %r10d
    leaq -8(%rcx), %rdx
.Lpd_cmp8:
    cmpq %rdx, %r10
    jae .Lpd_hit
    movq (%rdi,%r10,1), %r11
    cmpq (%r9,%r10,1), %r11
    jne .Lpd_next
    addq $8, %r10
    jmp .Lpd_cmp8
.Lpd_next:
    incl %eax
    andl $1023, %eax
    jmp .Lpd_probe
.Lpd_hit:
    movzbl (%r8,%rax,1), %edx
    andl $3, %edx
    cmpl $3, %edx
    jne .Lpd_ret0
    leaq .Lgipa_addrs(%rip), %r11
    movq (%r11,%rax,8), %rax
    ret
.Lpd_ret0:
    xorl %eax, %eax
    ret
.size blood_vk_pd_tramp_addr, .-blood_vk_pd_tramp_addr

.text
.globl vkGetDeviceProcAddr
.type vkGetDeviceProcAddr, @function
.p2align 4
vkGetDeviceProcAddr:
    testq %rsi, %rsi
    jz .Lgdpa_ret0
    pxor %xmm0, %xmm0
    movq %rsi, %rdx
    andq $-16, %rdx
    movl %esi, %ecx
    andl $15, %ecx
    movdqa (%rdx), %xmm1
    pcmpeqb %xmm0, %xmm1
    pmovmskb %xmm1, %r8d
    shrl %cl, %r8d
    testl %r8d, %r8d
    jnz .Lgdpa_len1
.Lgdpa_lenloop:
    addq $16, %rdx
    movdqa (%rdx), %xmm1
    pcmpeqb %xmm0, %xmm1
    pmovmskb %xmm1, %r8d
    testl %r8d, %r8d
    jz .Lgdpa_lenloop
    bsfl %r8d, %r8d
    subq %rsi, %rdx
    leaq (%rdx,%r8,1), %rcx
    jmp .Lgdpa_lendone
.Lgdpa_len1:
    bsfl %r8d, %ecx
.Lgdpa_lendone:
    cmpq $8, %rcx
    jb .Lgdpa_miss
    cmpq $63, %rcx
    ja .Lgdpa_miss
    movl 2(%rsi), %eax
    movq %rcx, %rdx
    shrq $1, %rdx
    movl -2(%rsi,%rdx,1), %r8d
    roll $7, %r8d
    xorl %r8d, %eax
    movl -4(%rsi,%rcx,1), %r8d
    roll $13, %r8d
    xorl %r8d, %eax
    xorl %ecx, %eax
    imull $0x9e3779b1, %eax, %eax
    shrl $23, %eax
    leaq .Lgdpa_meta(%rip), %r8
.Lgdpa_probe:
    movzbl (%r8,%rax,1), %edx
    testl %edx, %edx
    jz .Lgdpa_miss
    movl %edx, %r9d
    shrl $2, %r9d
    cmpl %ecx, %r9d
    jne .Lgdpa_next
    leaq .Lgdpa_names(%rip), %r10
    movq (%r10,%rax,8), %r9
    movq -8(%rsi,%rcx,1), %r11
    cmpq -8(%r9,%rcx,1), %r11
    jne .Lgdpa_next
    xorl %r10d, %r10d
    leaq -8(%rcx), %rdx
.Lgdpa_cmp8:
    cmpq %rdx, %r10
    jae .Lgdpa_hit
    movq (%rsi,%r10,1), %r11
    cmpq (%r9,%r10,1), %r11
    jne .Lgdpa_next
    addq $8, %r10
    jmp .Lgdpa_cmp8
.Lgdpa_next:
    incl %eax
    andl $511, %eax
    jmp .Lgdpa_probe
.Lgdpa_hit:
    movzbl (%r8,%rax,1), %edx
    andl $3, %edx
    leaq .Lgdpa_vals(%rip), %r11
    movq (%r11,%rax,8), %rax
    cmpl $1, %edx
    je .Lgdpa_ret
    testq %rdi, %rdi
    jz .Lgdpa_ret0
    movq (%rdi), %rcx
    movq (%rcx,%rax,1), %rax
.Lgdpa_ret:
    ret
.Lgdpa_miss:
    testq %rdi, %rdi
    jz .Lgdpa_ret0
    movq (%rdi), %rcx
    movq 2032(%rcx), %rax
    testq %rax, %rax
    jz .Lgdpa_ret0
    jmpq *%rax
.Lgdpa_ret0:
    xorl %eax, %eax
    ret
.size vkGetDeviceProcAddr, .-vkGetDeviceProcAddr

.text
.globl vkAllocateCommandBuffers
.type vkAllocateCommandBuffers, @function
.p2align 4
vkAllocateCommandBuffers:
    pushq %rbx
    pushq %r12
    pushq %r13
    movq (%rdi), %rbx
    movq %rsi, %r12
    movq %rdx, %r13
    callq *128(%rbx)
    testl %eax, %eax
    jnz .Lalloc_cb_done
    testq %r12, %r12
    jz .Lalloc_cb_done
    testq %r13, %r13
    jz .Lalloc_cb_done
    movl 28(%r12), %ecx
    testl %ecx, %ecx
    jz .Lalloc_cb_done
.Lalloc_cb_loop:
    movq (%r13), %rdx
    testq %rdx, %rdx
    jz .Lalloc_cb_skip
    movq %rbx, (%rdx)
.Lalloc_cb_skip:
    addq $8, %r13
    decl %ecx
    jnz .Lalloc_cb_loop
.Lalloc_cb_done:
    popq %r13
    popq %r12
    popq %rbx
    ret
.size vkAllocateCommandBuffers, .-vkAllocateCommandBuffers

.text
.globl vkGetDeviceQueue
.type vkGetDeviceQueue, @function
.p2align 4
vkGetDeviceQueue:
    pushq %rbx
    pushq %r12
    pushq %r13
    movq (%rdi), %rbx
    movq %rcx, %r12
    callq *152(%rbx)
    testq %r12, %r12
    jz .Lget_q_done
    movq (%r12), %rax
    testq %rax, %rax
    jz .Lget_q_done
    movq %rbx, (%rax)
.Lget_q_done:
    popq %r13
    popq %r12
    popq %rbx
    ret
.size vkGetDeviceQueue, .-vkGetDeviceQueue

.text
.globl vkGetDeviceQueue2
.type vkGetDeviceQueue2, @function
.p2align 4
vkGetDeviceQueue2:
    pushq %rbx
    pushq %r12
    pushq %r13
    movq (%rdi), %rbx
    movq %rdx, %r12
    callq *1048(%rbx)
    testq %r12, %r12
    jz .Lget_q2_done
    movq (%r12), %rax
    testq %rax, %rax
    jz .Lget_q2_done
    movq %rbx, (%rax)
.Lget_q2_done:
    popq %r13
    popq %r12
    popq %rbx
    ret
.size vkGetDeviceQueue2, .-vkGetDeviceQueue2
#elif defined(__aarch64__)
.text
.globl vkGetInstanceProcAddr
.type vkGetInstanceProcAddr, @function
.p2align 4
vkGetInstanceProcAddr:
    cbz x1, .Lgipa_ret0
    mov x3, x1
.Lgipa_lenloop:
    ldrb w2, [x3], #1
    cbnz w2, .Lgipa_lenloop
    sub x3, x3, x1
    sub x3, x3, #1
    cmp x3, #8
    b.lo .Lgipa_miss
    cmp x3, #63
    b.hi .Lgipa_miss
    ldr w4, [x1, #2]
    lsr x5, x3, #1
    sub x5, x5, #2
    ldr w6, [x1, x5]
    ror w6, w6, #25
    eor w4, w4, w6
    sub x5, x3, #4
    ldr w6, [x1, x5]
    ror w6, w6, #19
    eor w4, w4, w6
    eor w4, w4, w3
    movz w5, #0x79b1
    movk w5, #0x9e37, lsl #16
    mul w4, w4, w5
    lsr w4, w4, #22
    adrp x8, .Lgipa_meta
    add x8, x8, :lo12:.Lgipa_meta
    adrp x10, .Lgipa_names
    add x10, x10, :lo12:.Lgipa_names
.Lgipa_probe:
    ldrb w2, [x8, x4]
    cbz w2, .Lgipa_miss
    lsr w5, w2, #2
    cmp w5, w3
    b.ne .Lgipa_next
    ldr x9, [x10, x4, lsl #3]
    sub x6, x3, #8
    ldr x7, [x1, x6]
    ldr x12, [x9, x6]
    cmp x7, x12
    b.ne .Lgipa_next
    mov x13, #0
.Lgipa_cmp8:
    cmp x13, x6
    b.hs .Lgipa_hit
    ldr x7, [x1, x13]
    ldr x12, [x9, x13]
    cmp x7, x12
    b.ne .Lgipa_next
    add x13, x13, #8
    b .Lgipa_cmp8
.Lgipa_next:
    add w4, w4, #1
    and w4, w4, #1023
    b .Lgipa_probe
.Lgipa_hit:
    and w2, w2, #3
    adrp x11, .Lgipa_addrs
    add x11, x11, :lo12:.Lgipa_addrs
    cmp w2, #1
    b.eq .Lgipa_ret_addr
    cbz x0, .Lgipa_ret0
    cmp w2, #2
    b.eq .Lgipa_ret_addr
    ldr w6, [x0, #588]
    cbnz w6, .Lgipa_slow
.Lgipa_ret_addr:
    ldr x0, [x11, x4, lsl #3]
    ret
.Lgipa_miss:
    cbz x0, .Lgipa_ret0
.Lgipa_slow:
    b blood_gipa_slow
.Lgipa_ret0:
    mov x0, #0
    ret
.size vkGetInstanceProcAddr, .-vkGetInstanceProcAddr

.text
.globl blood_vk_pd_tramp_addr
.type blood_vk_pd_tramp_addr, @function
.p2align 4
blood_vk_pd_tramp_addr:
    cbz x0, .Lpd_ret0
    mov x3, x0
.Lpd_lenloop:
    ldrb w2, [x3], #1
    cbnz w2, .Lpd_lenloop
    sub x3, x3, x0
    sub x3, x3, #1
    cmp x3, #8
    b.lo .Lpd_ret0
    cmp x3, #63
    b.hi .Lpd_ret0
    ldr w4, [x0, #2]
    lsr x5, x3, #1
    sub x5, x5, #2
    ldr w6, [x0, x5]
    ror w6, w6, #25
    eor w4, w4, w6
    sub x5, x3, #4
    ldr w6, [x0, x5]
    ror w6, w6, #19
    eor w4, w4, w6
    eor w4, w4, w3
    movz w5, #0x79b1
    movk w5, #0x9e37, lsl #16
    mul w4, w4, w5
    lsr w4, w4, #22
    adrp x8, .Lgipa_meta
    add x8, x8, :lo12:.Lgipa_meta
    adrp x10, .Lgipa_names
    add x10, x10, :lo12:.Lgipa_names
.Lpd_probe:
    ldrb w2, [x8, x4]
    cbz w2, .Lpd_ret0
    lsr w5, w2, #2
    cmp w5, w3
    b.ne .Lpd_next
    ldr x9, [x10, x4, lsl #3]
    sub x6, x3, #8
    ldr x7, [x0, x6]
    ldr x12, [x9, x6]
    cmp x7, x12
    b.ne .Lpd_next
    mov x13, #0
.Lpd_cmp8:
    cmp x13, x6
    b.hs .Lpd_hit
    ldr x7, [x0, x13]
    ldr x12, [x9, x13]
    cmp x7, x12
    b.ne .Lpd_next
    add x13, x13, #8
    b .Lpd_cmp8
.Lpd_next:
    add w4, w4, #1
    and w4, w4, #1023
    b .Lpd_probe
.Lpd_hit:
    and w2, w2, #3
    cmp w2, #3
    b.ne .Lpd_ret0
    adrp x11, .Lgipa_addrs
    add x11, x11, :lo12:.Lgipa_addrs
    ldr x0, [x11, x4, lsl #3]
    ret
.Lpd_ret0:
    mov x0, #0
    ret
.size blood_vk_pd_tramp_addr, .-blood_vk_pd_tramp_addr

.text
.globl vkGetDeviceProcAddr
.type vkGetDeviceProcAddr, @function
.p2align 4
vkGetDeviceProcAddr:
    cbz x1, .Lgdpa_ret0
    mov x3, x1
.Lgdpa_lenloop:
    ldrb w2, [x3], #1
    cbnz w2, .Lgdpa_lenloop
    sub x3, x3, x1
    sub x3, x3, #1
    cmp x3, #8
    b.lo .Lgdpa_miss
    cmp x3, #63
    b.hi .Lgdpa_miss
    ldr w4, [x1, #2]
    lsr x5, x3, #1
    sub x5, x5, #2
    ldr w6, [x1, x5]
    ror w6, w6, #25
    eor w4, w4, w6
    sub x5, x3, #4
    ldr w6, [x1, x5]
    ror w6, w6, #19
    eor w4, w4, w6
    eor w4, w4, w3
    movz w5, #0x79b1
    movk w5, #0x9e37, lsl #16
    mul w4, w4, w5
    lsr w4, w4, #23
    adrp x8, .Lgdpa_meta
    add x8, x8, :lo12:.Lgdpa_meta
    adrp x10, .Lgdpa_names
    add x10, x10, :lo12:.Lgdpa_names
.Lgdpa_probe:
    ldrb w2, [x8, x4]
    cbz w2, .Lgdpa_miss
    lsr w5, w2, #2
    cmp w5, w3
    b.ne .Lgdpa_next
    ldr x9, [x10, x4, lsl #3]
    sub x6, x3, #8
    ldr x7, [x1, x6]
    ldr x12, [x9, x6]
    cmp x7, x12
    b.ne .Lgdpa_next
    mov x13, #0
.Lgdpa_cmp8:
    cmp x13, x6
    b.hs .Lgdpa_hit
    ldr x7, [x1, x13]
    ldr x12, [x9, x13]
    cmp x7, x12
    b.ne .Lgdpa_next
    add x13, x13, #8
    b .Lgdpa_cmp8
.Lgdpa_next:
    add w4, w4, #1
    and w4, w4, #511
    b .Lgdpa_probe
.Lgdpa_hit:
    and w2, w2, #3
    adrp x11, .Lgdpa_vals
    add x11, x11, :lo12:.Lgdpa_vals
    ldr x7, [x11, x4, lsl #3]
    cmp w2, #1
    b.eq .Lgdpa_ret_val
    cbz x0, .Lgdpa_ret0
    ldr x6, [x0]
    ldr x0, [x6, x7]
    ret
.Lgdpa_ret_val:
    mov x0, x7
    ret
.Lgdpa_miss:
    cbz x0, .Lgdpa_ret0
    ldr x6, [x0]
    ldr x16, [x6, #2032]
    cbz x16, .Lgdpa_ret0
    br x16
.Lgdpa_ret0:
    mov x0, #0
    ret
.size vkGetDeviceProcAddr, .-vkGetDeviceProcAddr

.text
.globl vkAllocateCommandBuffers
.type vkAllocateCommandBuffers, @function
.p2align 4
vkAllocateCommandBuffers:
    stp x29, x30, [sp, #-48]!
    stp x19, x20, [sp, #16]
    str x21, [sp, #32]
    ldr x19, [x0]
    mov x20, x1
    mov x21, x2
    ldr x16, [x19, #128]
    blr x16
    cbnz w0, .Lalloc_cb_done
    cbz x20, .Lalloc_cb_done
    cbz x21, .Lalloc_cb_done
    ldr w3, [x20, #28]
    cbz w3, .Lalloc_cb_done
.Lalloc_cb_loop:
    ldr x4, [x21], #8
    cbz x4, .Lalloc_cb_skip
    str x19, [x4]
.Lalloc_cb_skip:
    subs w3, w3, #1
    b.ne .Lalloc_cb_loop
.Lalloc_cb_done:
    ldr x21, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #48
    ret
.size vkAllocateCommandBuffers, .-vkAllocateCommandBuffers

.text
.globl vkGetDeviceQueue
.type vkGetDeviceQueue, @function
.p2align 4
vkGetDeviceQueue:
    stp x29, x30, [sp, #-32]!
    stp x19, x20, [sp, #16]
    ldr x19, [x0]
    mov x20, x3
    ldr x16, [x19, #152]
    blr x16
    cbz x20, .Lget_q_done
    ldr x4, [x20]
    cbz x4, .Lget_q_done
    str x19, [x4]
.Lget_q_done:
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #32
    ret
.size vkGetDeviceQueue, .-vkGetDeviceQueue

.text
.globl vkGetDeviceQueue2
.type vkGetDeviceQueue2, @function
.p2align 4
vkGetDeviceQueue2:
    stp x29, x30, [sp, #-32]!
    stp x19, x20, [sp, #16]
    ldr x19, [x0]
    mov x20, x2
    ldr x16, [x19, #1048]
    blr x16
    cbz x20, .Lget_q2_done
    ldr x4, [x20]
    cbz x4, .Lget_q2_done
    str x19, [x4]
.Lget_q2_done:
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #32
    ret
.size vkGetDeviceQueue2, .-vkGetDeviceQueue2
#endif
.section .note.GNU-stack,"",@progbits
