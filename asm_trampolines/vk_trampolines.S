// Generated from /usr/share/vulkan/registry/vk.xml by tools/gen_vk
// Pure assembly C ABI tail-jump trampolines reading *(u64*)(*(u64*)arg0 + byte_off).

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
BLOOD_VK_TRAMP vkQueueSubmit, 16
BLOOD_VK_TRAMP vkQueueWaitIdle, 24
BLOOD_VK_TRAMP vkDeviceWaitIdle, 32
BLOOD_VK_TRAMP vkAllocateMemory, 40
BLOOD_VK_TRAMP vkFreeMemory, 48
BLOOD_VK_TRAMP vkMapMemory, 56
BLOOD_VK_TRAMP vkUnmapMemory, 64
BLOOD_VK_TRAMP vkFlushMappedMemoryRanges, 72
BLOOD_VK_TRAMP vkInvalidateMappedMemoryRanges, 80
BLOOD_VK_TRAMP vkGetDeviceMemoryCommitment, 88
BLOOD_VK_TRAMP vkBindBufferMemory, 96
BLOOD_VK_TRAMP vkBindImageMemory, 104
BLOOD_VK_TRAMP vkGetBufferMemoryRequirements, 112
BLOOD_VK_TRAMP vkGetImageMemoryRequirements, 120
BLOOD_VK_TRAMP vkGetImageSparseMemoryRequirements, 128
BLOOD_VK_TRAMP vkGetPhysicalDeviceSparseImageFormatProperties, 104
BLOOD_VK_TRAMP vkQueueBindSparse, 136
BLOOD_VK_TRAMP vkCreateFence, 144
BLOOD_VK_TRAMP vkDestroyFence, 152
BLOOD_VK_TRAMP vkResetFences, 160
BLOOD_VK_TRAMP vkGetFenceStatus, 168
BLOOD_VK_TRAMP vkWaitForFences, 176
BLOOD_VK_TRAMP vkCreateSemaphore, 184
BLOOD_VK_TRAMP vkDestroySemaphore, 192
BLOOD_VK_TRAMP vkCreateQueryPool, 200
BLOOD_VK_TRAMP vkDestroyQueryPool, 208
BLOOD_VK_TRAMP vkGetQueryPoolResults, 216
BLOOD_VK_TRAMP vkCreateBuffer, 224
BLOOD_VK_TRAMP vkDestroyBuffer, 232
BLOOD_VK_TRAMP vkCreateImage, 240
BLOOD_VK_TRAMP vkDestroyImage, 248
BLOOD_VK_TRAMP vkGetImageSubresourceLayout, 256
BLOOD_VK_TRAMP vkCreateImageView, 264
BLOOD_VK_TRAMP vkDestroyImageView, 272
BLOOD_VK_TRAMP vkCreateCommandPool, 280
BLOOD_VK_TRAMP vkDestroyCommandPool, 288
BLOOD_VK_TRAMP vkResetCommandPool, 296
BLOOD_VK_TRAMP vkFreeCommandBuffers, 312
BLOOD_VK_TRAMP vkBeginCommandBuffer, 320
BLOOD_VK_TRAMP vkEndCommandBuffer, 328
BLOOD_VK_TRAMP vkResetCommandBuffer, 336
BLOOD_VK_TRAMP vkCmdCopyBuffer, 344
BLOOD_VK_TRAMP vkCmdCopyImage, 352
BLOOD_VK_TRAMP vkCmdCopyBufferToImage, 360
BLOOD_VK_TRAMP vkCmdCopyImageToBuffer, 368
BLOOD_VK_TRAMP vkCmdUpdateBuffer, 376
BLOOD_VK_TRAMP vkCmdFillBuffer, 384
BLOOD_VK_TRAMP vkCmdPipelineBarrier, 392
BLOOD_VK_TRAMP vkCmdBeginQuery, 400
BLOOD_VK_TRAMP vkCmdEndQuery, 408
BLOOD_VK_TRAMP vkCmdResetQueryPool, 416
BLOOD_VK_TRAMP vkCmdWriteTimestamp, 424
BLOOD_VK_TRAMP vkCmdCopyQueryPoolResults, 432
BLOOD_VK_TRAMP vkCmdExecuteCommands, 440
BLOOD_VK_TRAMP vkCreateEvent, 448
BLOOD_VK_TRAMP vkDestroyEvent, 456
BLOOD_VK_TRAMP vkGetEventStatus, 464
BLOOD_VK_TRAMP vkSetEvent, 472
BLOOD_VK_TRAMP vkResetEvent, 480
BLOOD_VK_TRAMP vkCreateBufferView, 488
BLOOD_VK_TRAMP vkDestroyBufferView, 496
BLOOD_VK_TRAMP vkCreateShaderModule, 504
BLOOD_VK_TRAMP vkDestroyShaderModule, 512
BLOOD_VK_TRAMP vkCreatePipelineCache, 520
BLOOD_VK_TRAMP vkDestroyPipelineCache, 528
BLOOD_VK_TRAMP vkGetPipelineCacheData, 536
BLOOD_VK_TRAMP vkMergePipelineCaches, 544
BLOOD_VK_TRAMP vkCreateComputePipelines, 552
BLOOD_VK_TRAMP vkDestroyPipeline, 560
BLOOD_VK_TRAMP vkCreatePipelineLayout, 568
BLOOD_VK_TRAMP vkDestroyPipelineLayout, 576
BLOOD_VK_TRAMP vkCreateSampler, 584
BLOOD_VK_TRAMP vkDestroySampler, 592
BLOOD_VK_TRAMP vkCreateDescriptorSetLayout, 600
BLOOD_VK_TRAMP vkDestroyDescriptorSetLayout, 608
BLOOD_VK_TRAMP vkCreateDescriptorPool, 616
BLOOD_VK_TRAMP vkDestroyDescriptorPool, 624
BLOOD_VK_TRAMP vkResetDescriptorPool, 632
BLOOD_VK_TRAMP vkAllocateDescriptorSets, 640
BLOOD_VK_TRAMP vkFreeDescriptorSets, 648
BLOOD_VK_TRAMP vkUpdateDescriptorSets, 656
BLOOD_VK_TRAMP vkCmdBindPipeline, 664
BLOOD_VK_TRAMP vkCmdBindDescriptorSets, 672
BLOOD_VK_TRAMP vkCmdClearColorImage, 680
BLOOD_VK_TRAMP vkCmdDispatch, 688
BLOOD_VK_TRAMP vkCmdDispatchIndirect, 696
BLOOD_VK_TRAMP vkCmdSetEvent, 704
BLOOD_VK_TRAMP vkCmdResetEvent, 712
BLOOD_VK_TRAMP vkCmdWaitEvents, 720
BLOOD_VK_TRAMP vkCmdPushConstants, 728
BLOOD_VK_TRAMP vkCreateGraphicsPipelines, 736
BLOOD_VK_TRAMP vkCreateFramebuffer, 744
BLOOD_VK_TRAMP vkDestroyFramebuffer, 752
BLOOD_VK_TRAMP vkCreateRenderPass, 760
BLOOD_VK_TRAMP vkDestroyRenderPass, 768
BLOOD_VK_TRAMP vkGetRenderAreaGranularity, 776
BLOOD_VK_TRAMP vkCmdSetViewport, 784
BLOOD_VK_TRAMP vkCmdSetScissor, 792
BLOOD_VK_TRAMP vkCmdSetLineWidth, 800
BLOOD_VK_TRAMP vkCmdSetDepthBias, 808
BLOOD_VK_TRAMP vkCmdSetBlendConstants, 816
BLOOD_VK_TRAMP vkCmdSetDepthBounds, 824
BLOOD_VK_TRAMP vkCmdSetStencilCompareMask, 832
BLOOD_VK_TRAMP vkCmdSetStencilWriteMask, 840
BLOOD_VK_TRAMP vkCmdSetStencilReference, 848
BLOOD_VK_TRAMP vkCmdBindIndexBuffer, 856
BLOOD_VK_TRAMP vkCmdBindVertexBuffers, 864
BLOOD_VK_TRAMP vkCmdDraw, 872
BLOOD_VK_TRAMP vkCmdDrawIndexed, 880
BLOOD_VK_TRAMP vkCmdDrawIndirect, 888
BLOOD_VK_TRAMP vkCmdDrawIndexedIndirect, 896
BLOOD_VK_TRAMP vkCmdBlitImage, 904
BLOOD_VK_TRAMP vkCmdClearDepthStencilImage, 912
BLOOD_VK_TRAMP vkCmdClearAttachments, 920
BLOOD_VK_TRAMP vkCmdResolveImage, 928
BLOOD_VK_TRAMP vkCmdBeginRenderPass, 936
BLOOD_VK_TRAMP vkCmdNextSubpass, 944
BLOOD_VK_TRAMP vkCmdEndRenderPass, 952
BLOOD_VK_TRAMP vkBindBufferMemory2, 960
BLOOD_VK_TRAMP vkBindImageMemory2, 968
BLOOD_VK_TRAMP vkGetDeviceGroupPeerMemoryFeatures, 976
BLOOD_VK_TRAMP vkCmdSetDeviceMask, 984
BLOOD_VK_TRAMP vkGetImageMemoryRequirements2, 992
BLOOD_VK_TRAMP vkGetBufferMemoryRequirements2, 1000
BLOOD_VK_TRAMP vkGetImageSparseMemoryRequirements2, 1008
BLOOD_VK_TRAMP vkGetPhysicalDeviceFeatures2, 120
BLOOD_VK_TRAMP vkGetPhysicalDeviceProperties2, 128
BLOOD_VK_TRAMP vkGetPhysicalDeviceFormatProperties2, 136
BLOOD_VK_TRAMP vkGetPhysicalDeviceImageFormatProperties2, 144
BLOOD_VK_TRAMP vkGetPhysicalDeviceQueueFamilyProperties2, 152
BLOOD_VK_TRAMP vkGetPhysicalDeviceMemoryProperties2, 160
BLOOD_VK_TRAMP vkGetPhysicalDeviceSparseImageFormatProperties2, 168
BLOOD_VK_TRAMP vkTrimCommandPool, 1016
BLOOD_VK_TRAMP vkGetPhysicalDeviceExternalBufferProperties, 176
BLOOD_VK_TRAMP vkGetPhysicalDeviceExternalFenceProperties, 184
BLOOD_VK_TRAMP vkGetPhysicalDeviceExternalSemaphoreProperties, 192
BLOOD_VK_TRAMP vkCmdDispatchBase, 1032
BLOOD_VK_TRAMP vkCreateDescriptorUpdateTemplate, 1040
BLOOD_VK_TRAMP vkDestroyDescriptorUpdateTemplate, 1048
BLOOD_VK_TRAMP vkUpdateDescriptorSetWithTemplate, 1056
BLOOD_VK_TRAMP vkGetDescriptorSetLayoutSupport, 1064
BLOOD_VK_TRAMP vkCreateSamplerYcbcrConversion, 1072
BLOOD_VK_TRAMP vkDestroySamplerYcbcrConversion, 1080
BLOOD_VK_TRAMP vkResetQueryPool, 1088
BLOOD_VK_TRAMP vkGetSemaphoreCounterValue, 1096
BLOOD_VK_TRAMP vkWaitSemaphores, 1104
BLOOD_VK_TRAMP vkSignalSemaphore, 1112
BLOOD_VK_TRAMP vkGetBufferDeviceAddress, 1120
BLOOD_VK_TRAMP vkGetBufferOpaqueCaptureAddress, 1128
BLOOD_VK_TRAMP vkGetDeviceMemoryOpaqueCaptureAddress, 1136
BLOOD_VK_TRAMP vkCmdDrawIndirectCount, 1144
BLOOD_VK_TRAMP vkCmdDrawIndexedIndirectCount, 1152
BLOOD_VK_TRAMP vkCreateRenderPass2, 1160
BLOOD_VK_TRAMP vkCmdBeginRenderPass2, 1168
BLOOD_VK_TRAMP vkCmdNextSubpass2, 1176
BLOOD_VK_TRAMP vkCmdEndRenderPass2, 1184
BLOOD_VK_TRAMP vkGetPhysicalDeviceToolProperties, 200
BLOOD_VK_TRAMP vkCreatePrivateDataSlot, 1192
BLOOD_VK_TRAMP vkDestroyPrivateDataSlot, 1200
BLOOD_VK_TRAMP vkSetPrivateData, 1208
BLOOD_VK_TRAMP vkGetPrivateData, 1216
BLOOD_VK_TRAMP vkCmdPipelineBarrier2, 1224
BLOOD_VK_TRAMP vkCmdWriteTimestamp2, 1232
BLOOD_VK_TRAMP vkQueueSubmit2, 1240
BLOOD_VK_TRAMP vkCmdCopyBuffer2, 1248
BLOOD_VK_TRAMP vkCmdCopyImage2, 1256
BLOOD_VK_TRAMP vkCmdCopyBufferToImage2, 1264
BLOOD_VK_TRAMP vkCmdCopyImageToBuffer2, 1272
BLOOD_VK_TRAMP vkGetDeviceBufferMemoryRequirements, 1280
BLOOD_VK_TRAMP vkGetDeviceImageMemoryRequirements, 1288
BLOOD_VK_TRAMP vkGetDeviceImageSparseMemoryRequirements, 1296
BLOOD_VK_TRAMP vkCmdSetEvent2, 1304
BLOOD_VK_TRAMP vkCmdResetEvent2, 1312
BLOOD_VK_TRAMP vkCmdWaitEvents2, 1320
BLOOD_VK_TRAMP vkCmdBlitImage2, 1328
BLOOD_VK_TRAMP vkCmdResolveImage2, 1336
BLOOD_VK_TRAMP vkCmdBeginRendering, 1344
BLOOD_VK_TRAMP vkCmdEndRendering, 1352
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

.section .rodata
.Ltramp_s_0:
    .asciz "vkGetPhysicalDeviceFeatures"
.Ltramp_s_1:
    .asciz "vkGetPhysicalDeviceFormatProperties"
.Ltramp_s_2:
    .asciz "vkGetPhysicalDeviceImageFormatProperties"
.Ltramp_s_3:
    .asciz "vkGetPhysicalDeviceProperties"
.Ltramp_s_4:
    .asciz "vkGetPhysicalDeviceQueueFamilyProperties"
.Ltramp_s_5:
    .asciz "vkGetPhysicalDeviceMemoryProperties"
.Ltramp_s_6:
    .asciz "vkEnumerateDeviceLayerProperties"
.Ltramp_s_7:
    .asciz "vkQueueSubmit"
.Ltramp_s_8:
    .asciz "vkQueueWaitIdle"
.Ltramp_s_9:
    .asciz "vkDeviceWaitIdle"
.Ltramp_s_10:
    .asciz "vkAllocateMemory"
.Ltramp_s_11:
    .asciz "vkFreeMemory"
.Ltramp_s_12:
    .asciz "vkMapMemory"
.Ltramp_s_13:
    .asciz "vkUnmapMemory"
.Ltramp_s_14:
    .asciz "vkFlushMappedMemoryRanges"
.Ltramp_s_15:
    .asciz "vkInvalidateMappedMemoryRanges"
.Ltramp_s_16:
    .asciz "vkGetDeviceMemoryCommitment"
.Ltramp_s_17:
    .asciz "vkBindBufferMemory"
.Ltramp_s_18:
    .asciz "vkBindImageMemory"
.Ltramp_s_19:
    .asciz "vkGetBufferMemoryRequirements"
.Ltramp_s_20:
    .asciz "vkGetImageMemoryRequirements"
.Ltramp_s_21:
    .asciz "vkGetImageSparseMemoryRequirements"
.Ltramp_s_22:
    .asciz "vkGetPhysicalDeviceSparseImageFormatProperties"
.Ltramp_s_23:
    .asciz "vkQueueBindSparse"
.Ltramp_s_24:
    .asciz "vkCreateFence"
.Ltramp_s_25:
    .asciz "vkDestroyFence"
.Ltramp_s_26:
    .asciz "vkResetFences"
.Ltramp_s_27:
    .asciz "vkGetFenceStatus"
.Ltramp_s_28:
    .asciz "vkWaitForFences"
.Ltramp_s_29:
    .asciz "vkCreateSemaphore"
.Ltramp_s_30:
    .asciz "vkDestroySemaphore"
.Ltramp_s_31:
    .asciz "vkCreateQueryPool"
.Ltramp_s_32:
    .asciz "vkDestroyQueryPool"
.Ltramp_s_33:
    .asciz "vkGetQueryPoolResults"
.Ltramp_s_34:
    .asciz "vkCreateBuffer"
.Ltramp_s_35:
    .asciz "vkDestroyBuffer"
.Ltramp_s_36:
    .asciz "vkCreateImage"
.Ltramp_s_37:
    .asciz "vkDestroyImage"
.Ltramp_s_38:
    .asciz "vkGetImageSubresourceLayout"
.Ltramp_s_39:
    .asciz "vkCreateImageView"
.Ltramp_s_40:
    .asciz "vkDestroyImageView"
.Ltramp_s_41:
    .asciz "vkCreateCommandPool"
.Ltramp_s_42:
    .asciz "vkDestroyCommandPool"
.Ltramp_s_43:
    .asciz "vkResetCommandPool"
.Ltramp_s_44:
    .asciz "vkFreeCommandBuffers"
.Ltramp_s_45:
    .asciz "vkBeginCommandBuffer"
.Ltramp_s_46:
    .asciz "vkEndCommandBuffer"
.Ltramp_s_47:
    .asciz "vkResetCommandBuffer"
.Ltramp_s_48:
    .asciz "vkCmdCopyBuffer"
.Ltramp_s_49:
    .asciz "vkCmdCopyImage"
.Ltramp_s_50:
    .asciz "vkCmdCopyBufferToImage"
.Ltramp_s_51:
    .asciz "vkCmdCopyImageToBuffer"
.Ltramp_s_52:
    .asciz "vkCmdUpdateBuffer"
.Ltramp_s_53:
    .asciz "vkCmdFillBuffer"
.Ltramp_s_54:
    .asciz "vkCmdPipelineBarrier"
.Ltramp_s_55:
    .asciz "vkCmdBeginQuery"
.Ltramp_s_56:
    .asciz "vkCmdEndQuery"
.Ltramp_s_57:
    .asciz "vkCmdResetQueryPool"
.Ltramp_s_58:
    .asciz "vkCmdWriteTimestamp"
.Ltramp_s_59:
    .asciz "vkCmdCopyQueryPoolResults"
.Ltramp_s_60:
    .asciz "vkCmdExecuteCommands"
.Ltramp_s_61:
    .asciz "vkCreateEvent"
.Ltramp_s_62:
    .asciz "vkDestroyEvent"
.Ltramp_s_63:
    .asciz "vkGetEventStatus"
.Ltramp_s_64:
    .asciz "vkSetEvent"
.Ltramp_s_65:
    .asciz "vkResetEvent"
.Ltramp_s_66:
    .asciz "vkCreateBufferView"
.Ltramp_s_67:
    .asciz "vkDestroyBufferView"
.Ltramp_s_68:
    .asciz "vkCreateShaderModule"
.Ltramp_s_69:
    .asciz "vkDestroyShaderModule"
.Ltramp_s_70:
    .asciz "vkCreatePipelineCache"
.Ltramp_s_71:
    .asciz "vkDestroyPipelineCache"
.Ltramp_s_72:
    .asciz "vkGetPipelineCacheData"
.Ltramp_s_73:
    .asciz "vkMergePipelineCaches"
.Ltramp_s_74:
    .asciz "vkCreateComputePipelines"
.Ltramp_s_75:
    .asciz "vkDestroyPipeline"
.Ltramp_s_76:
    .asciz "vkCreatePipelineLayout"
.Ltramp_s_77:
    .asciz "vkDestroyPipelineLayout"
.Ltramp_s_78:
    .asciz "vkCreateSampler"
.Ltramp_s_79:
    .asciz "vkDestroySampler"
.Ltramp_s_80:
    .asciz "vkCreateDescriptorSetLayout"
.Ltramp_s_81:
    .asciz "vkDestroyDescriptorSetLayout"
.Ltramp_s_82:
    .asciz "vkCreateDescriptorPool"
.Ltramp_s_83:
    .asciz "vkDestroyDescriptorPool"
.Ltramp_s_84:
    .asciz "vkResetDescriptorPool"
.Ltramp_s_85:
    .asciz "vkAllocateDescriptorSets"
.Ltramp_s_86:
    .asciz "vkFreeDescriptorSets"
.Ltramp_s_87:
    .asciz "vkUpdateDescriptorSets"
.Ltramp_s_88:
    .asciz "vkCmdBindPipeline"
.Ltramp_s_89:
    .asciz "vkCmdBindDescriptorSets"
.Ltramp_s_90:
    .asciz "vkCmdClearColorImage"
.Ltramp_s_91:
    .asciz "vkCmdDispatch"
.Ltramp_s_92:
    .asciz "vkCmdDispatchIndirect"
.Ltramp_s_93:
    .asciz "vkCmdSetEvent"
.Ltramp_s_94:
    .asciz "vkCmdResetEvent"
.Ltramp_s_95:
    .asciz "vkCmdWaitEvents"
.Ltramp_s_96:
    .asciz "vkCmdPushConstants"
.Ltramp_s_97:
    .asciz "vkCreateGraphicsPipelines"
.Ltramp_s_98:
    .asciz "vkCreateFramebuffer"
.Ltramp_s_99:
    .asciz "vkDestroyFramebuffer"
.Ltramp_s_100:
    .asciz "vkCreateRenderPass"
.Ltramp_s_101:
    .asciz "vkDestroyRenderPass"
.Ltramp_s_102:
    .asciz "vkGetRenderAreaGranularity"
.Ltramp_s_103:
    .asciz "vkCmdSetViewport"
.Ltramp_s_104:
    .asciz "vkCmdSetScissor"
.Ltramp_s_105:
    .asciz "vkCmdSetLineWidth"
.Ltramp_s_106:
    .asciz "vkCmdSetDepthBias"
.Ltramp_s_107:
    .asciz "vkCmdSetBlendConstants"
.Ltramp_s_108:
    .asciz "vkCmdSetDepthBounds"
.Ltramp_s_109:
    .asciz "vkCmdSetStencilCompareMask"
.Ltramp_s_110:
    .asciz "vkCmdSetStencilWriteMask"
.Ltramp_s_111:
    .asciz "vkCmdSetStencilReference"
.Ltramp_s_112:
    .asciz "vkCmdBindIndexBuffer"
.Ltramp_s_113:
    .asciz "vkCmdBindVertexBuffers"
.Ltramp_s_114:
    .asciz "vkCmdDraw"
.Ltramp_s_115:
    .asciz "vkCmdDrawIndexed"
.Ltramp_s_116:
    .asciz "vkCmdDrawIndirect"
.Ltramp_s_117:
    .asciz "vkCmdDrawIndexedIndirect"
.Ltramp_s_118:
    .asciz "vkCmdBlitImage"
.Ltramp_s_119:
    .asciz "vkCmdClearDepthStencilImage"
.Ltramp_s_120:
    .asciz "vkCmdClearAttachments"
.Ltramp_s_121:
    .asciz "vkCmdResolveImage"
.Ltramp_s_122:
    .asciz "vkCmdBeginRenderPass"
.Ltramp_s_123:
    .asciz "vkCmdNextSubpass"
.Ltramp_s_124:
    .asciz "vkCmdEndRenderPass"
.Ltramp_s_125:
    .asciz "vkBindBufferMemory2"
.Ltramp_s_126:
    .asciz "vkBindImageMemory2"
.Ltramp_s_127:
    .asciz "vkGetDeviceGroupPeerMemoryFeatures"
.Ltramp_s_128:
    .asciz "vkCmdSetDeviceMask"
.Ltramp_s_129:
    .asciz "vkGetImageMemoryRequirements2"
.Ltramp_s_130:
    .asciz "vkGetBufferMemoryRequirements2"
.Ltramp_s_131:
    .asciz "vkGetImageSparseMemoryRequirements2"
.Ltramp_s_132:
    .asciz "vkGetPhysicalDeviceFeatures2"
.Ltramp_s_133:
    .asciz "vkGetPhysicalDeviceProperties2"
.Ltramp_s_134:
    .asciz "vkGetPhysicalDeviceFormatProperties2"
.Ltramp_s_135:
    .asciz "vkGetPhysicalDeviceImageFormatProperties2"
.Ltramp_s_136:
    .asciz "vkGetPhysicalDeviceQueueFamilyProperties2"
.Ltramp_s_137:
    .asciz "vkGetPhysicalDeviceMemoryProperties2"
.Ltramp_s_138:
    .asciz "vkGetPhysicalDeviceSparseImageFormatProperties2"
.Ltramp_s_139:
    .asciz "vkTrimCommandPool"
.Ltramp_s_140:
    .asciz "vkGetPhysicalDeviceExternalBufferProperties"
.Ltramp_s_141:
    .asciz "vkGetPhysicalDeviceExternalFenceProperties"
.Ltramp_s_142:
    .asciz "vkGetPhysicalDeviceExternalSemaphoreProperties"
.Ltramp_s_143:
    .asciz "vkCmdDispatchBase"
.Ltramp_s_144:
    .asciz "vkCreateDescriptorUpdateTemplate"
.Ltramp_s_145:
    .asciz "vkDestroyDescriptorUpdateTemplate"
.Ltramp_s_146:
    .asciz "vkUpdateDescriptorSetWithTemplate"
.Ltramp_s_147:
    .asciz "vkGetDescriptorSetLayoutSupport"
.Ltramp_s_148:
    .asciz "vkCreateSamplerYcbcrConversion"
.Ltramp_s_149:
    .asciz "vkDestroySamplerYcbcrConversion"
.Ltramp_s_150:
    .asciz "vkResetQueryPool"
.Ltramp_s_151:
    .asciz "vkGetSemaphoreCounterValue"
.Ltramp_s_152:
    .asciz "vkWaitSemaphores"
.Ltramp_s_153:
    .asciz "vkSignalSemaphore"
.Ltramp_s_154:
    .asciz "vkGetBufferDeviceAddress"
.Ltramp_s_155:
    .asciz "vkGetBufferOpaqueCaptureAddress"
.Ltramp_s_156:
    .asciz "vkGetDeviceMemoryOpaqueCaptureAddress"
.Ltramp_s_157:
    .asciz "vkCmdDrawIndirectCount"
.Ltramp_s_158:
    .asciz "vkCmdDrawIndexedIndirectCount"
.Ltramp_s_159:
    .asciz "vkCreateRenderPass2"
.Ltramp_s_160:
    .asciz "vkCmdBeginRenderPass2"
.Ltramp_s_161:
    .asciz "vkCmdNextSubpass2"
.Ltramp_s_162:
    .asciz "vkCmdEndRenderPass2"
.Ltramp_s_163:
    .asciz "vkGetPhysicalDeviceToolProperties"
.Ltramp_s_164:
    .asciz "vkCreatePrivateDataSlot"
.Ltramp_s_165:
    .asciz "vkDestroyPrivateDataSlot"
.Ltramp_s_166:
    .asciz "vkSetPrivateData"
.Ltramp_s_167:
    .asciz "vkGetPrivateData"
.Ltramp_s_168:
    .asciz "vkCmdPipelineBarrier2"
.Ltramp_s_169:
    .asciz "vkCmdWriteTimestamp2"
.Ltramp_s_170:
    .asciz "vkQueueSubmit2"
.Ltramp_s_171:
    .asciz "vkCmdCopyBuffer2"
.Ltramp_s_172:
    .asciz "vkCmdCopyImage2"
.Ltramp_s_173:
    .asciz "vkCmdCopyBufferToImage2"
.Ltramp_s_174:
    .asciz "vkCmdCopyImageToBuffer2"
.Ltramp_s_175:
    .asciz "vkGetDeviceBufferMemoryRequirements"
.Ltramp_s_176:
    .asciz "vkGetDeviceImageMemoryRequirements"
.Ltramp_s_177:
    .asciz "vkGetDeviceImageSparseMemoryRequirements"
.Ltramp_s_178:
    .asciz "vkCmdSetEvent2"
.Ltramp_s_179:
    .asciz "vkCmdResetEvent2"
.Ltramp_s_180:
    .asciz "vkCmdWaitEvents2"
.Ltramp_s_181:
    .asciz "vkCmdBlitImage2"
.Ltramp_s_182:
    .asciz "vkCmdResolveImage2"
.Ltramp_s_183:
    .asciz "vkCmdBeginRendering"
.Ltramp_s_184:
    .asciz "vkCmdEndRendering"
.Ltramp_s_185:
    .asciz "vkCmdSetCullMode"
.Ltramp_s_186:
    .asciz "vkCmdSetFrontFace"
.Ltramp_s_187:
    .asciz "vkCmdSetPrimitiveTopology"
.Ltramp_s_188:
    .asciz "vkCmdSetViewportWithCount"
.Ltramp_s_189:
    .asciz "vkCmdSetScissorWithCount"
.Ltramp_s_190:
    .asciz "vkCmdBindVertexBuffers2"
.Ltramp_s_191:
    .asciz "vkCmdSetDepthTestEnable"
.Ltramp_s_192:
    .asciz "vkCmdSetDepthWriteEnable"
.Ltramp_s_193:
    .asciz "vkCmdSetDepthCompareOp"
.Ltramp_s_194:
    .asciz "vkCmdSetDepthBoundsTestEnable"
.Ltramp_s_195:
    .asciz "vkCmdSetStencilTestEnable"
.Ltramp_s_196:
    .asciz "vkCmdSetStencilOp"
.Ltramp_s_197:
    .asciz "vkCmdSetRasterizerDiscardEnable"
.Ltramp_s_198:
    .asciz "vkCmdSetDepthBiasEnable"
.Ltramp_s_199:
    .asciz "vkCmdSetPrimitiveRestartEnable"
.Ltramp_s_200:
    .asciz "vkMapMemory2"
.Ltramp_s_201:
    .asciz "vkUnmapMemory2"
.Ltramp_s_202:
    .asciz "vkGetDeviceImageSubresourceLayout"
.Ltramp_s_203:
    .asciz "vkGetImageSubresourceLayout2"
.Ltramp_s_204:
    .asciz "vkCopyMemoryToImage"
.Ltramp_s_205:
    .asciz "vkCopyImageToMemory"
.Ltramp_s_206:
    .asciz "vkCopyImageToImage"
.Ltramp_s_207:
    .asciz "vkTransitionImageLayout"
.Ltramp_s_208:
    .asciz "vkCmdPushDescriptorSet"
.Ltramp_s_209:
    .asciz "vkCmdPushDescriptorSetWithTemplate"
.Ltramp_s_210:
    .asciz "vkCmdBindDescriptorSets2"
.Ltramp_s_211:
    .asciz "vkCmdPushConstants2"
.Ltramp_s_212:
    .asciz "vkCmdPushDescriptorSet2"
.Ltramp_s_213:
    .asciz "vkCmdPushDescriptorSetWithTemplate2"
.Ltramp_s_214:
    .asciz "vkCmdSetLineStipple"
.Ltramp_s_215:
    .asciz "vkCmdBindIndexBuffer2"
.Ltramp_s_216:
    .asciz "vkGetRenderingAreaGranularity"
.Ltramp_s_217:
    .asciz "vkCmdSetRenderingAttachmentLocations"
.Ltramp_s_218:
    .asciz "vkCmdSetRenderingInputAttachmentIndices"
.Ltramp_s_219:
    .asciz "vkDestroySwapchainKHR"
.Ltramp_s_220:
    .asciz "vkGetSwapchainImagesKHR"
.Ltramp_s_221:
    .asciz "vkAcquireNextImageKHR"
.Ltramp_s_222:
    .asciz "vkQueuePresentKHR"
.Ltramp_s_223:
    .asciz "vkGetDeviceGroupPresentCapabilitiesKHR"
.Ltramp_s_224:
    .asciz "vkGetDeviceGroupSurfacePresentModesKHR"
.Ltramp_s_225:
    .asciz "vkGetPhysicalDevicePresentRectanglesKHR"
.Ltramp_s_226:
    .asciz "vkAcquireNextImage2KHR"
.Ltramp_s_227:
    .asciz "vkGetPhysicalDeviceDisplayPropertiesKHR"
.Ltramp_s_228:
    .asciz "vkGetPhysicalDeviceDisplayPlanePropertiesKHR"
.Ltramp_s_229:
    .asciz "vkGetDisplayPlaneSupportedDisplaysKHR"
.Ltramp_s_230:
    .asciz "vkGetDisplayModePropertiesKHR"
.Ltramp_s_231:
    .asciz "vkCreateDisplayModeKHR"
.Ltramp_s_232:
    .asciz "vkGetDisplayPlaneCapabilitiesKHR"
.Ltramp_s_233:
    .asciz "vkCreateSharedSwapchainsKHR"
.Ltramp_s_234:
    .asciz "vkGetPhysicalDeviceXlibPresentationSupportKHR"
.Ltramp_s_235:
    .asciz "vkGetPhysicalDeviceXcbPresentationSupportKHR"
.Ltramp_s_236:
    .asciz "vkGetPhysicalDeviceWaylandPresentationSupportKHR"
.Ltramp_s_237:
    .asciz "vkCmdBeginRenderingKHR"
.Ltramp_s_238:
    .asciz "vkCmdEndRenderingKHR"
.Ltramp_s_239:
    .asciz "vkGetPhysicalDeviceFeatures2KHR"
.Ltramp_s_240:
    .asciz "vkGetPhysicalDeviceProperties2KHR"
.Ltramp_s_241:
    .asciz "vkGetPhysicalDeviceFormatProperties2KHR"
.Ltramp_s_242:
    .asciz "vkGetPhysicalDeviceImageFormatProperties2KHR"
.Ltramp_s_243:
    .asciz "vkGetPhysicalDeviceQueueFamilyProperties2KHR"
.Ltramp_s_244:
    .asciz "vkGetPhysicalDeviceMemoryProperties2KHR"
.Ltramp_s_245:
    .asciz "vkGetPhysicalDeviceSparseImageFormatProperties2KHR"
.Ltramp_s_246:
    .asciz "vkTrimCommandPoolKHR"
.Ltramp_s_247:
    .asciz "vkGetPhysicalDeviceExternalBufferPropertiesKHR"
.Ltramp_s_248:
    .asciz "vkGetMemoryFdKHR"
.Ltramp_s_249:
    .asciz "vkGetMemoryFdPropertiesKHR"
.Ltramp_s_250:
    .asciz "vkGetPhysicalDeviceExternalSemaphorePropertiesKHR"
.Ltramp_s_251:
    .asciz "vkCmdPushDescriptorSetKHR"
.Ltramp_s_252:
    .asciz "vkCmdPushDescriptorSetWithTemplateKHR"
.Ltramp_s_253:
    .asciz "vkCreateRenderPass2KHR"
.Ltramp_s_254:
    .asciz "vkCmdBeginRenderPass2KHR"
.Ltramp_s_255:
    .asciz "vkCmdNextSubpass2KHR"
.Ltramp_s_256:
    .asciz "vkCmdEndRenderPass2KHR"
.Ltramp_s_257:
    .asciz "vkGetPhysicalDeviceExternalFencePropertiesKHR"
.Ltramp_s_258:
    .asciz "vkGetPhysicalDeviceDisplayProperties2KHR"
.Ltramp_s_259:
    .asciz "vkGetPhysicalDeviceDisplayPlaneProperties2KHR"
.Ltramp_s_260:
    .asciz "vkGetDisplayModeProperties2KHR"
.Ltramp_s_261:
    .asciz "vkGetDisplayPlaneCapabilities2KHR"
.Ltramp_s_262:
    .asciz "vkSetDebugUtilsObjectNameEXT"
.Ltramp_s_263:
    .asciz "vkSetDebugUtilsObjectTagEXT"
.Ltramp_s_264:
    .asciz "vkQueueBeginDebugUtilsLabelEXT"
.Ltramp_s_265:
    .asciz "vkQueueEndDebugUtilsLabelEXT"
.Ltramp_s_266:
    .asciz "vkQueueInsertDebugUtilsLabelEXT"
.Ltramp_s_267:
    .asciz "vkCmdBeginDebugUtilsLabelEXT"
.Ltramp_s_268:
    .asciz "vkCmdEndDebugUtilsLabelEXT"
.Ltramp_s_269:
    .asciz "vkCmdInsertDebugUtilsLabelEXT"
.Ltramp_s_270:
    .asciz "vkGetDescriptorSetLayoutSupportKHR"
.Ltramp_s_271:
    .asciz "vkGetSemaphoreCounterValueKHR"
.Ltramp_s_272:
    .asciz "vkWaitSemaphoresKHR"
.Ltramp_s_273:
    .asciz "vkSignalSemaphoreKHR"
.Ltramp_s_274:
    .asciz "vkGetPhysicalDeviceToolPropertiesEXT"
.Ltramp_s_275:
    .asciz "vkGetBufferDeviceAddressKHR"
.Ltramp_s_276:
    .asciz "vkGetBufferOpaqueCaptureAddressKHR"
.Ltramp_s_277:
    .asciz "vkGetDeviceMemoryOpaqueCaptureAddressKHR"
.Ltramp_s_278:
    .asciz "vkCmdSetEvent2KHR"
.Ltramp_s_279:
    .asciz "vkCmdResetEvent2KHR"
.Ltramp_s_280:
    .asciz "vkCmdWaitEvents2KHR"
.Ltramp_s_281:
    .asciz "vkCmdPipelineBarrier2KHR"
.Ltramp_s_282:
    .asciz "vkCmdWriteTimestamp2KHR"
.Ltramp_s_283:
    .asciz "vkQueueSubmit2KHR"
.Ltramp_s_284:
    .asciz "vkCmdCopyBuffer2KHR"
.Ltramp_s_285:
    .asciz "vkCmdCopyImage2KHR"
.Ltramp_s_286:
    .asciz "vkCmdCopyBufferToImage2KHR"
.Ltramp_s_287:
    .asciz "vkCmdCopyImageToBuffer2KHR"
.Ltramp_s_288:
    .asciz "vkCmdBlitImage2KHR"
.Ltramp_s_289:
    .asciz "vkCmdResolveImage2KHR"
.Ltramp_s_290:
    .asciz "vkGetDeviceBufferMemoryRequirementsKHR"
.Ltramp_s_291:
    .asciz "vkGetDeviceImageMemoryRequirementsKHR"
.Ltramp_s_292:
    .asciz "vkGetDeviceImageSparseMemoryRequirementsKHR"

.section .data.rel.ro
.p2align 3
.Ltramp_table:
    .quad .Ltramp_s_0, vkGetPhysicalDeviceFeatures
    .quad .Ltramp_s_1, vkGetPhysicalDeviceFormatProperties
    .quad .Ltramp_s_2, vkGetPhysicalDeviceImageFormatProperties
    .quad .Ltramp_s_3, vkGetPhysicalDeviceProperties
    .quad .Ltramp_s_4, vkGetPhysicalDeviceQueueFamilyProperties
    .quad .Ltramp_s_5, vkGetPhysicalDeviceMemoryProperties
    .quad .Ltramp_s_6, vkEnumerateDeviceLayerProperties
    .quad .Ltramp_s_7, vkQueueSubmit
    .quad .Ltramp_s_8, vkQueueWaitIdle
    .quad .Ltramp_s_9, vkDeviceWaitIdle
    .quad .Ltramp_s_10, vkAllocateMemory
    .quad .Ltramp_s_11, vkFreeMemory
    .quad .Ltramp_s_12, vkMapMemory
    .quad .Ltramp_s_13, vkUnmapMemory
    .quad .Ltramp_s_14, vkFlushMappedMemoryRanges
    .quad .Ltramp_s_15, vkInvalidateMappedMemoryRanges
    .quad .Ltramp_s_16, vkGetDeviceMemoryCommitment
    .quad .Ltramp_s_17, vkBindBufferMemory
    .quad .Ltramp_s_18, vkBindImageMemory
    .quad .Ltramp_s_19, vkGetBufferMemoryRequirements
    .quad .Ltramp_s_20, vkGetImageMemoryRequirements
    .quad .Ltramp_s_21, vkGetImageSparseMemoryRequirements
    .quad .Ltramp_s_22, vkGetPhysicalDeviceSparseImageFormatProperties
    .quad .Ltramp_s_23, vkQueueBindSparse
    .quad .Ltramp_s_24, vkCreateFence
    .quad .Ltramp_s_25, vkDestroyFence
    .quad .Ltramp_s_26, vkResetFences
    .quad .Ltramp_s_27, vkGetFenceStatus
    .quad .Ltramp_s_28, vkWaitForFences
    .quad .Ltramp_s_29, vkCreateSemaphore
    .quad .Ltramp_s_30, vkDestroySemaphore
    .quad .Ltramp_s_31, vkCreateQueryPool
    .quad .Ltramp_s_32, vkDestroyQueryPool
    .quad .Ltramp_s_33, vkGetQueryPoolResults
    .quad .Ltramp_s_34, vkCreateBuffer
    .quad .Ltramp_s_35, vkDestroyBuffer
    .quad .Ltramp_s_36, vkCreateImage
    .quad .Ltramp_s_37, vkDestroyImage
    .quad .Ltramp_s_38, vkGetImageSubresourceLayout
    .quad .Ltramp_s_39, vkCreateImageView
    .quad .Ltramp_s_40, vkDestroyImageView
    .quad .Ltramp_s_41, vkCreateCommandPool
    .quad .Ltramp_s_42, vkDestroyCommandPool
    .quad .Ltramp_s_43, vkResetCommandPool
    .quad .Ltramp_s_44, vkFreeCommandBuffers
    .quad .Ltramp_s_45, vkBeginCommandBuffer
    .quad .Ltramp_s_46, vkEndCommandBuffer
    .quad .Ltramp_s_47, vkResetCommandBuffer
    .quad .Ltramp_s_48, vkCmdCopyBuffer
    .quad .Ltramp_s_49, vkCmdCopyImage
    .quad .Ltramp_s_50, vkCmdCopyBufferToImage
    .quad .Ltramp_s_51, vkCmdCopyImageToBuffer
    .quad .Ltramp_s_52, vkCmdUpdateBuffer
    .quad .Ltramp_s_53, vkCmdFillBuffer
    .quad .Ltramp_s_54, vkCmdPipelineBarrier
    .quad .Ltramp_s_55, vkCmdBeginQuery
    .quad .Ltramp_s_56, vkCmdEndQuery
    .quad .Ltramp_s_57, vkCmdResetQueryPool
    .quad .Ltramp_s_58, vkCmdWriteTimestamp
    .quad .Ltramp_s_59, vkCmdCopyQueryPoolResults
    .quad .Ltramp_s_60, vkCmdExecuteCommands
    .quad .Ltramp_s_61, vkCreateEvent
    .quad .Ltramp_s_62, vkDestroyEvent
    .quad .Ltramp_s_63, vkGetEventStatus
    .quad .Ltramp_s_64, vkSetEvent
    .quad .Ltramp_s_65, vkResetEvent
    .quad .Ltramp_s_66, vkCreateBufferView
    .quad .Ltramp_s_67, vkDestroyBufferView
    .quad .Ltramp_s_68, vkCreateShaderModule
    .quad .Ltramp_s_69, vkDestroyShaderModule
    .quad .Ltramp_s_70, vkCreatePipelineCache
    .quad .Ltramp_s_71, vkDestroyPipelineCache
    .quad .Ltramp_s_72, vkGetPipelineCacheData
    .quad .Ltramp_s_73, vkMergePipelineCaches
    .quad .Ltramp_s_74, vkCreateComputePipelines
    .quad .Ltramp_s_75, vkDestroyPipeline
    .quad .Ltramp_s_76, vkCreatePipelineLayout
    .quad .Ltramp_s_77, vkDestroyPipelineLayout
    .quad .Ltramp_s_78, vkCreateSampler
    .quad .Ltramp_s_79, vkDestroySampler
    .quad .Ltramp_s_80, vkCreateDescriptorSetLayout
    .quad .Ltramp_s_81, vkDestroyDescriptorSetLayout
    .quad .Ltramp_s_82, vkCreateDescriptorPool
    .quad .Ltramp_s_83, vkDestroyDescriptorPool
    .quad .Ltramp_s_84, vkResetDescriptorPool
    .quad .Ltramp_s_85, vkAllocateDescriptorSets
    .quad .Ltramp_s_86, vkFreeDescriptorSets
    .quad .Ltramp_s_87, vkUpdateDescriptorSets
    .quad .Ltramp_s_88, vkCmdBindPipeline
    .quad .Ltramp_s_89, vkCmdBindDescriptorSets
    .quad .Ltramp_s_90, vkCmdClearColorImage
    .quad .Ltramp_s_91, vkCmdDispatch
    .quad .Ltramp_s_92, vkCmdDispatchIndirect
    .quad .Ltramp_s_93, vkCmdSetEvent
    .quad .Ltramp_s_94, vkCmdResetEvent
    .quad .Ltramp_s_95, vkCmdWaitEvents
    .quad .Ltramp_s_96, vkCmdPushConstants
    .quad .Ltramp_s_97, vkCreateGraphicsPipelines
    .quad .Ltramp_s_98, vkCreateFramebuffer
    .quad .Ltramp_s_99, vkDestroyFramebuffer
    .quad .Ltramp_s_100, vkCreateRenderPass
    .quad .Ltramp_s_101, vkDestroyRenderPass
    .quad .Ltramp_s_102, vkGetRenderAreaGranularity
    .quad .Ltramp_s_103, vkCmdSetViewport
    .quad .Ltramp_s_104, vkCmdSetScissor
    .quad .Ltramp_s_105, vkCmdSetLineWidth
    .quad .Ltramp_s_106, vkCmdSetDepthBias
    .quad .Ltramp_s_107, vkCmdSetBlendConstants
    .quad .Ltramp_s_108, vkCmdSetDepthBounds
    .quad .Ltramp_s_109, vkCmdSetStencilCompareMask
    .quad .Ltramp_s_110, vkCmdSetStencilWriteMask
    .quad .Ltramp_s_111, vkCmdSetStencilReference
    .quad .Ltramp_s_112, vkCmdBindIndexBuffer
    .quad .Ltramp_s_113, vkCmdBindVertexBuffers
    .quad .Ltramp_s_114, vkCmdDraw
    .quad .Ltramp_s_115, vkCmdDrawIndexed
    .quad .Ltramp_s_116, vkCmdDrawIndirect
    .quad .Ltramp_s_117, vkCmdDrawIndexedIndirect
    .quad .Ltramp_s_118, vkCmdBlitImage
    .quad .Ltramp_s_119, vkCmdClearDepthStencilImage
    .quad .Ltramp_s_120, vkCmdClearAttachments
    .quad .Ltramp_s_121, vkCmdResolveImage
    .quad .Ltramp_s_122, vkCmdBeginRenderPass
    .quad .Ltramp_s_123, vkCmdNextSubpass
    .quad .Ltramp_s_124, vkCmdEndRenderPass
    .quad .Ltramp_s_125, vkBindBufferMemory2
    .quad .Ltramp_s_126, vkBindImageMemory2
    .quad .Ltramp_s_127, vkGetDeviceGroupPeerMemoryFeatures
    .quad .Ltramp_s_128, vkCmdSetDeviceMask
    .quad .Ltramp_s_129, vkGetImageMemoryRequirements2
    .quad .Ltramp_s_130, vkGetBufferMemoryRequirements2
    .quad .Ltramp_s_131, vkGetImageSparseMemoryRequirements2
    .quad .Ltramp_s_132, vkGetPhysicalDeviceFeatures2
    .quad .Ltramp_s_133, vkGetPhysicalDeviceProperties2
    .quad .Ltramp_s_134, vkGetPhysicalDeviceFormatProperties2
    .quad .Ltramp_s_135, vkGetPhysicalDeviceImageFormatProperties2
    .quad .Ltramp_s_136, vkGetPhysicalDeviceQueueFamilyProperties2
    .quad .Ltramp_s_137, vkGetPhysicalDeviceMemoryProperties2
    .quad .Ltramp_s_138, vkGetPhysicalDeviceSparseImageFormatProperties2
    .quad .Ltramp_s_139, vkTrimCommandPool
    .quad .Ltramp_s_140, vkGetPhysicalDeviceExternalBufferProperties
    .quad .Ltramp_s_141, vkGetPhysicalDeviceExternalFenceProperties
    .quad .Ltramp_s_142, vkGetPhysicalDeviceExternalSemaphoreProperties
    .quad .Ltramp_s_143, vkCmdDispatchBase
    .quad .Ltramp_s_144, vkCreateDescriptorUpdateTemplate
    .quad .Ltramp_s_145, vkDestroyDescriptorUpdateTemplate
    .quad .Ltramp_s_146, vkUpdateDescriptorSetWithTemplate
    .quad .Ltramp_s_147, vkGetDescriptorSetLayoutSupport
    .quad .Ltramp_s_148, vkCreateSamplerYcbcrConversion
    .quad .Ltramp_s_149, vkDestroySamplerYcbcrConversion
    .quad .Ltramp_s_150, vkResetQueryPool
    .quad .Ltramp_s_151, vkGetSemaphoreCounterValue
    .quad .Ltramp_s_152, vkWaitSemaphores
    .quad .Ltramp_s_153, vkSignalSemaphore
    .quad .Ltramp_s_154, vkGetBufferDeviceAddress
    .quad .Ltramp_s_155, vkGetBufferOpaqueCaptureAddress
    .quad .Ltramp_s_156, vkGetDeviceMemoryOpaqueCaptureAddress
    .quad .Ltramp_s_157, vkCmdDrawIndirectCount
    .quad .Ltramp_s_158, vkCmdDrawIndexedIndirectCount
    .quad .Ltramp_s_159, vkCreateRenderPass2
    .quad .Ltramp_s_160, vkCmdBeginRenderPass2
    .quad .Ltramp_s_161, vkCmdNextSubpass2
    .quad .Ltramp_s_162, vkCmdEndRenderPass2
    .quad .Ltramp_s_163, vkGetPhysicalDeviceToolProperties
    .quad .Ltramp_s_164, vkCreatePrivateDataSlot
    .quad .Ltramp_s_165, vkDestroyPrivateDataSlot
    .quad .Ltramp_s_166, vkSetPrivateData
    .quad .Ltramp_s_167, vkGetPrivateData
    .quad .Ltramp_s_168, vkCmdPipelineBarrier2
    .quad .Ltramp_s_169, vkCmdWriteTimestamp2
    .quad .Ltramp_s_170, vkQueueSubmit2
    .quad .Ltramp_s_171, vkCmdCopyBuffer2
    .quad .Ltramp_s_172, vkCmdCopyImage2
    .quad .Ltramp_s_173, vkCmdCopyBufferToImage2
    .quad .Ltramp_s_174, vkCmdCopyImageToBuffer2
    .quad .Ltramp_s_175, vkGetDeviceBufferMemoryRequirements
    .quad .Ltramp_s_176, vkGetDeviceImageMemoryRequirements
    .quad .Ltramp_s_177, vkGetDeviceImageSparseMemoryRequirements
    .quad .Ltramp_s_178, vkCmdSetEvent2
    .quad .Ltramp_s_179, vkCmdResetEvent2
    .quad .Ltramp_s_180, vkCmdWaitEvents2
    .quad .Ltramp_s_181, vkCmdBlitImage2
    .quad .Ltramp_s_182, vkCmdResolveImage2
    .quad .Ltramp_s_183, vkCmdBeginRendering
    .quad .Ltramp_s_184, vkCmdEndRendering
    .quad .Ltramp_s_185, vkCmdSetCullMode
    .quad .Ltramp_s_186, vkCmdSetFrontFace
    .quad .Ltramp_s_187, vkCmdSetPrimitiveTopology
    .quad .Ltramp_s_188, vkCmdSetViewportWithCount
    .quad .Ltramp_s_189, vkCmdSetScissorWithCount
    .quad .Ltramp_s_190, vkCmdBindVertexBuffers2
    .quad .Ltramp_s_191, vkCmdSetDepthTestEnable
    .quad .Ltramp_s_192, vkCmdSetDepthWriteEnable
    .quad .Ltramp_s_193, vkCmdSetDepthCompareOp
    .quad .Ltramp_s_194, vkCmdSetDepthBoundsTestEnable
    .quad .Ltramp_s_195, vkCmdSetStencilTestEnable
    .quad .Ltramp_s_196, vkCmdSetStencilOp
    .quad .Ltramp_s_197, vkCmdSetRasterizerDiscardEnable
    .quad .Ltramp_s_198, vkCmdSetDepthBiasEnable
    .quad .Ltramp_s_199, vkCmdSetPrimitiveRestartEnable
    .quad .Ltramp_s_200, vkMapMemory2
    .quad .Ltramp_s_201, vkUnmapMemory2
    .quad .Ltramp_s_202, vkGetDeviceImageSubresourceLayout
    .quad .Ltramp_s_203, vkGetImageSubresourceLayout2
    .quad .Ltramp_s_204, vkCopyMemoryToImage
    .quad .Ltramp_s_205, vkCopyImageToMemory
    .quad .Ltramp_s_206, vkCopyImageToImage
    .quad .Ltramp_s_207, vkTransitionImageLayout
    .quad .Ltramp_s_208, vkCmdPushDescriptorSet
    .quad .Ltramp_s_209, vkCmdPushDescriptorSetWithTemplate
    .quad .Ltramp_s_210, vkCmdBindDescriptorSets2
    .quad .Ltramp_s_211, vkCmdPushConstants2
    .quad .Ltramp_s_212, vkCmdPushDescriptorSet2
    .quad .Ltramp_s_213, vkCmdPushDescriptorSetWithTemplate2
    .quad .Ltramp_s_214, vkCmdSetLineStipple
    .quad .Ltramp_s_215, vkCmdBindIndexBuffer2
    .quad .Ltramp_s_216, vkGetRenderingAreaGranularity
    .quad .Ltramp_s_217, vkCmdSetRenderingAttachmentLocations
    .quad .Ltramp_s_218, vkCmdSetRenderingInputAttachmentIndices
    .quad .Ltramp_s_219, vkDestroySwapchainKHR
    .quad .Ltramp_s_220, vkGetSwapchainImagesKHR
    .quad .Ltramp_s_221, vkAcquireNextImageKHR
    .quad .Ltramp_s_222, vkQueuePresentKHR
    .quad .Ltramp_s_223, vkGetDeviceGroupPresentCapabilitiesKHR
    .quad .Ltramp_s_224, vkGetDeviceGroupSurfacePresentModesKHR
    .quad .Ltramp_s_225, vkGetPhysicalDevicePresentRectanglesKHR
    .quad .Ltramp_s_226, vkAcquireNextImage2KHR
    .quad .Ltramp_s_227, vkGetPhysicalDeviceDisplayPropertiesKHR
    .quad .Ltramp_s_228, vkGetPhysicalDeviceDisplayPlanePropertiesKHR
    .quad .Ltramp_s_229, vkGetDisplayPlaneSupportedDisplaysKHR
    .quad .Ltramp_s_230, vkGetDisplayModePropertiesKHR
    .quad .Ltramp_s_231, vkCreateDisplayModeKHR
    .quad .Ltramp_s_232, vkGetDisplayPlaneCapabilitiesKHR
    .quad .Ltramp_s_233, vkCreateSharedSwapchainsKHR
    .quad .Ltramp_s_234, vkGetPhysicalDeviceXlibPresentationSupportKHR
    .quad .Ltramp_s_235, vkGetPhysicalDeviceXcbPresentationSupportKHR
    .quad .Ltramp_s_236, vkGetPhysicalDeviceWaylandPresentationSupportKHR
    .quad .Ltramp_s_237, vkCmdBeginRenderingKHR
    .quad .Ltramp_s_238, vkCmdEndRenderingKHR
    .quad .Ltramp_s_239, vkGetPhysicalDeviceFeatures2KHR
    .quad .Ltramp_s_240, vkGetPhysicalDeviceProperties2KHR
    .quad .Ltramp_s_241, vkGetPhysicalDeviceFormatProperties2KHR
    .quad .Ltramp_s_242, vkGetPhysicalDeviceImageFormatProperties2KHR
    .quad .Ltramp_s_243, vkGetPhysicalDeviceQueueFamilyProperties2KHR
    .quad .Ltramp_s_244, vkGetPhysicalDeviceMemoryProperties2KHR
    .quad .Ltramp_s_245, vkGetPhysicalDeviceSparseImageFormatProperties2KHR
    .quad .Ltramp_s_246, vkTrimCommandPoolKHR
    .quad .Ltramp_s_247, vkGetPhysicalDeviceExternalBufferPropertiesKHR
    .quad .Ltramp_s_248, vkGetMemoryFdKHR
    .quad .Ltramp_s_249, vkGetMemoryFdPropertiesKHR
    .quad .Ltramp_s_250, vkGetPhysicalDeviceExternalSemaphorePropertiesKHR
    .quad .Ltramp_s_251, vkCmdPushDescriptorSetKHR
    .quad .Ltramp_s_252, vkCmdPushDescriptorSetWithTemplateKHR
    .quad .Ltramp_s_253, vkCreateRenderPass2KHR
    .quad .Ltramp_s_254, vkCmdBeginRenderPass2KHR
    .quad .Ltramp_s_255, vkCmdNextSubpass2KHR
    .quad .Ltramp_s_256, vkCmdEndRenderPass2KHR
    .quad .Ltramp_s_257, vkGetPhysicalDeviceExternalFencePropertiesKHR
    .quad .Ltramp_s_258, vkGetPhysicalDeviceDisplayProperties2KHR
    .quad .Ltramp_s_259, vkGetPhysicalDeviceDisplayPlaneProperties2KHR
    .quad .Ltramp_s_260, vkGetDisplayModeProperties2KHR
    .quad .Ltramp_s_261, vkGetDisplayPlaneCapabilities2KHR
    .quad .Ltramp_s_262, vkSetDebugUtilsObjectNameEXT
    .quad .Ltramp_s_263, vkSetDebugUtilsObjectTagEXT
    .quad .Ltramp_s_264, vkQueueBeginDebugUtilsLabelEXT
    .quad .Ltramp_s_265, vkQueueEndDebugUtilsLabelEXT
    .quad .Ltramp_s_266, vkQueueInsertDebugUtilsLabelEXT
    .quad .Ltramp_s_267, vkCmdBeginDebugUtilsLabelEXT
    .quad .Ltramp_s_268, vkCmdEndDebugUtilsLabelEXT
    .quad .Ltramp_s_269, vkCmdInsertDebugUtilsLabelEXT
    .quad .Ltramp_s_270, vkGetDescriptorSetLayoutSupportKHR
    .quad .Ltramp_s_271, vkGetSemaphoreCounterValueKHR
    .quad .Ltramp_s_272, vkWaitSemaphoresKHR
    .quad .Ltramp_s_273, vkSignalSemaphoreKHR
    .quad .Ltramp_s_274, vkGetPhysicalDeviceToolPropertiesEXT
    .quad .Ltramp_s_275, vkGetBufferDeviceAddressKHR
    .quad .Ltramp_s_276, vkGetBufferOpaqueCaptureAddressKHR
    .quad .Ltramp_s_277, vkGetDeviceMemoryOpaqueCaptureAddressKHR
    .quad .Ltramp_s_278, vkCmdSetEvent2KHR
    .quad .Ltramp_s_279, vkCmdResetEvent2KHR
    .quad .Ltramp_s_280, vkCmdWaitEvents2KHR
    .quad .Ltramp_s_281, vkCmdPipelineBarrier2KHR
    .quad .Ltramp_s_282, vkCmdWriteTimestamp2KHR
    .quad .Ltramp_s_283, vkQueueSubmit2KHR
    .quad .Ltramp_s_284, vkCmdCopyBuffer2KHR
    .quad .Ltramp_s_285, vkCmdCopyImage2KHR
    .quad .Ltramp_s_286, vkCmdCopyBufferToImage2KHR
    .quad .Ltramp_s_287, vkCmdCopyImageToBuffer2KHR
    .quad .Ltramp_s_288, vkCmdBlitImage2KHR
    .quad .Ltramp_s_289, vkCmdResolveImage2KHR
    .quad .Ltramp_s_290, vkGetDeviceBufferMemoryRequirementsKHR
    .quad .Ltramp_s_291, vkGetDeviceImageMemoryRequirementsKHR
    .quad .Ltramp_s_292, vkGetDeviceImageSparseMemoryRequirementsKHR
    .quad 0, 0

#if defined(__x86_64__)
.text
.globl blood_vk_pd_tramp_addr
.type blood_vk_pd_tramp_addr, @function
.p2align 4
blood_vk_pd_tramp_addr:
    leaq .Ltramp_table(%rip), %rdx
.Ltramp_loop:
    movq (%rdx), %rsi
    testq %rsi, %rsi
    jz .Ltramp_not_found
    movq %rdi, %rcx
.Ltramp_cmp:
    movzbl (%rcx), %eax
    movzbl (%rsi), %r8d
    cmpl %r8d, %eax
    jne .Ltramp_next
    testl %eax, %eax
    jz .Ltramp_found
    incq %rcx
    incq %rsi
    jmp .Ltramp_cmp
.Ltramp_next:
    addq $16, %rdx
    jmp .Ltramp_loop
.Ltramp_found:
    movq 8(%rdx), %rax
    ret
.Ltramp_not_found:
    xorl %eax, %eax
    ret
.size blood_vk_pd_tramp_addr, .-blood_vk_pd_tramp_addr
#elif defined(__aarch64__)
.text
.globl blood_vk_pd_tramp_addr
.type blood_vk_pd_tramp_addr, @function
.p2align 4
blood_vk_pd_tramp_addr:
    adrp x2, .Ltramp_table
    add x2, x2, :lo12:.Ltramp_table
.Ltramp_loop:
    ldr x1, [x2]
    cbz x1, .Ltramp_not_found
    mov x3, x0
.Ltramp_cmp:
    ldrb w4, [x3], #1
    ldrb w5, [x1], #1
    cmp w4, w5
    b.ne .Ltramp_next
    cbz w4, .Ltramp_found
    b .Ltramp_cmp
.Ltramp_next:
    add x2, x2, #16
    b .Ltramp_loop
.Ltramp_found:
    ldr x0, [x2, #8]
    ret
.Ltramp_not_found:
    mov x0, #0
    ret
.size blood_vk_pd_tramp_addr, .-blood_vk_pd_tramp_addr
#endif
.section .note.GNU-stack,"",@progbits
