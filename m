Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462775;
	b=FERGdzDq4Xp235kJY2j+CkIYoc+/eO4t/nTKLEw4giITAaBkbs1ha7JLKNMD5phNKtsB
	 Ep/9Kk+IN4bRccSG0W42feyBDCeB48cbM5jmcmIX/6kx9fHBbRtgmHb0JZxFi0GA07h3e
	 rLL1C6u0yJuNf8wMTxLxFTVhSXQNCcoZhk1umRidwM20KgFbp4RrKCyj21+tygR0CdEJD
	 G7DbANkuaJJ4IeF4MmZrndIcifk2X7d/ujf4nik1AHh0Ld0NEpSNMGsLN5VKQkPPGxfE8
	 faf7eXkhmCWtPuBiSJ7kKTeJGAW0ELKCVkAZ8rhxpPUmGEdzMlumeN+j750V654iBTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462775;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=If1o1Jvuzs5DdIwzb4C+TVCuK9IN+E6D1LCWGqwyFGo=;
	b=YZJyHX0SKWgMDIYexZCqx+9/b3G4XN6SGIMVFrSeTcu2nz4A4jPqiphpE+THrW8NKQlE
	 2LCji5girbiJixQeXhbEkpoxPqOmWc8L5flOcVBwTdS5YSkjswfAcZcIdpyvVbWyFIFol
	 2KrbCXmkrwERDT6z49Lb3RHHbiIMV0fBA4pG9l2IChcmWIPz7syIIeH8TdY1aZbI70OaS
	 3+lc2oTjPRlTp17gK+cxayaa70Q51a9IHTTEJJuedRoE1J9bA+yx+D3rbBmcE+zfWi3/t
	 NZsTj+lgjqtRicqFrhXKcZR7932V+h1p28rMO6m3jtqmiG3Sj94xdB+wrmLSEiV6Osg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Zm5WAAAR;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7787606A682;
	Mon, 28 Dec 2026 12:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7787606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Zm5WAAAR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=If
	1o1Jvuzs5DdIwzb4C+TVCuK9IN+E6D1LCWGqwyFGo=; b=Zm5WAAAR5/e7R52L0i
	0kVIL5tjiYvSbEww60+soKsyKLCsw8Bm/ylnWnd2KyYGDVwR2fuvXo7vZW1+pQGN
	aHVWqHe69oDvHv1iSlJ7cmILnM2JMzhD80CjTP9inVjiCzE+DngeJK1opEbm99zC
	9VWzfzLHx7Lj1HHQpPqxhLfgc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3X9YiXTJrFRKgRg--.64863S2;
	Mon, 28 Dec 2026 20:59:14 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vikash.garodia@oss.qualcomm.com
Cc: dikshita.agarwal@oss.qualcomm.com,
	abhinav.kumar@linux.dev,
	bod@kernel.org,
	mchehab@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/1] media: iris: fix SM8250 HFI Gen1 decode EOS and add VA-API support
Date: Mon, 28 Dec 2026 20:59:10 +0800
Message-ID: <20261228125910.4171-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-08-media-cover-20261228@163.com>
References: <river-08-media-cover-20261228@163.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3X9YiXTJrFRKgRg--.64863S2
X-Coremail-Antispam: 1Uf129KBjvAXoW3CF15tryfJrWfKr4rKrWUXFb_yoW8JFyUto
	W3XF4FvayrGr47Ga4Utr1kJFWaqwnYg3yfJ3yS9F98AFs7XrsakayUKwsruF4Fkr1rCasr
	ZF4UZr10qa1kXa4rn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUwMKuUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wLGymsyXSLvOgAA3W

The Lenovo Y700 SM8250 Venus firmware needs a NULL EOS input address for H.264/HEVC, tolerates the separate drain marker, and can emit a duplicate zero-length capture completion after LAST. Handle those without moving the session to ERROR.

Add the DISPLAY_DELAY controls, HFI output-order property and larger capture pool required by qcom-va-driver. Also teach the Gen1 decoder the 0x20002 bit-depth value and P010/TP10 buffer formats so HEVC Main10 and VP9 profile 2 decode correctly.
---
 drivers/media/platform/qcom/iris/iris_ctrls.c |  8 ++++
 .../media/platform/qcom/iris/iris_hfi_gen1.c  | 10 ++++
 .../qcom/iris/iris_hfi_gen1_command.c         | 47 ++++++++++++++++---
 .../qcom/iris/iris_hfi_gen1_defines.h         |  5 ++
 .../qcom/iris/iris_hfi_gen1_response.c        | 35 ++++++++++++--
 .../platform/qcom/iris/iris_platform_common.h |  2 +
 drivers/media/platform/qcom/iris/iris_vidc.c  |  2 +
 7 files changed, 99 insertions(+), 10 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index 232be0cb7..a08e93f71 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -156,6 +156,10 @@ static enum platform_inst_fw_cap_type iris_get_cap_id(u32 id)
 		return LAYER5_BITRATE_HEVC;
 	case V4L2_CID_MPEG_VIDEO_FORCE_KEY_FRAME:
 		return REQUEST_SYNC_FRAME;
+	case V4L2_CID_MPEG_VIDEO_DEC_DISPLAY_DELAY:
+		return DISPLAY_DELAY;
+	case V4L2_CID_MPEG_VIDEO_DEC_DISPLAY_DELAY_ENABLE:
+		return DISPLAY_DELAY_ENABLE;
 	default:
 		return INST_FW_CAP_MAX;
 	}
@@ -301,6 +305,10 @@ static u32 iris_get_v4l2_id(enum platform_inst_fw_cap_type cap_id)
 		return V4L2_CID_MPEG_VIDEO_HEVC_HIER_CODING_L5_BR;
 	case REQUEST_SYNC_FRAME:
 		return V4L2_CID_MPEG_VIDEO_FORCE_KEY_FRAME;
+	case DISPLAY_DELAY:
+		return V4L2_CID_MPEG_VIDEO_DEC_DISPLAY_DELAY;
+	case DISPLAY_DELAY_ENABLE:
+		return V4L2_CID_MPEG_VIDEO_DEC_DISPLAY_DELAY_ENABLE;
 	default:
 		return 0;
 	}
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index 0f7e7d6b2..b3d320b69 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -14,6 +14,16 @@
 #define BITRATE_STEP		100
 
 static struct platform_inst_fw_cap inst_fw_cap_sm8250_dec[] = {
+	{
+		.cap_id = DISPLAY_DELAY_ENABLE,
+		.min = 0, .max = 1, .step_or_mask = 1, .value = 0,
+		.flags = CAP_FLAG_INPUT_PORT,
+	},
+	{
+		.cap_id = DISPLAY_DELAY,
+		.min = 0, .max = 0, .step_or_mask = 1, .value = 0,
+		.flags = CAP_FLAG_INPUT_PORT,
+	},
 	{
 		.cap_id = PIPE,
 		/* .max, .min and .value are set via platform data */
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index f6e9cbfcc..2a56a59fc 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -3,6 +3,9 @@
  * Copyright (c) 2022-2024 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
+#include <linux/moduleparam.h>
+#include <linux/of.h>
+
 #include "iris_hfi_gen1.h"
 #include "iris_hfi_gen1_defines.h"
 #include "iris_instance.h"
@@ -450,6 +453,13 @@ static int iris_hfi_gen1_session_unset_buffers(struct iris_inst *inst, struct ir
 	return ret;
 }
 
+/* Lab-only A/B for the SM8250 decoder drain address. */
+static bool iris_gen1_sm8250_null_decoder_eos = true;
+module_param_named(sm8250_null_decoder_eos,
+                   iris_gen1_sm8250_null_decoder_eos, bool, 0400);
+MODULE_PARM_DESC(sm8250_null_decoder_eos,
+                 "Lab: send a NULL HFI Gen1 EOS input address for SM8250 decode");
+
 static int iris_hfi_gen1_session_drain(struct iris_inst *inst, u32 plane)
 {
 	if (inst->domain == DECODER) {
@@ -460,6 +470,11 @@ static int iris_hfi_gen1_session_drain(struct iris_inst *inst, u32 plane)
 		ip_pkt.shdr.session_id = inst->session_id;
 		ip_pkt.flags = HFI_BUFFERFLAG_EOS;
 		ip_pkt.packet_buffer = 0xdeadb000;
+		if (iris_gen1_sm8250_null_decoder_eos &&
+		    inst->codec != V4L2_PIX_FMT_VP9 &&
+		    of_device_is_compatible(inst->core->dev->of_node,
+					    "qcom,sm8250-venus"))
+			ip_pkt.packet_buffer = 0;
 
 		return iris_hfi_queue_cmd_write(inst->core, &ip_pkt, ip_pkt.shdr.hdr.size);
 	}
@@ -492,6 +507,10 @@ iris_hfi_gen1_packet_session_set_property(struct hfi_session_set_property_pkt *p
 	packet->data[0] = ptype;
 
 	switch (ptype) {
+	case HFI_PROPERTY_PARAM_VDEC_OUTPUT_ORDER:
+		packet->data[1] = *(u32 *)pdata;
+		packet->shdr.hdr.size += sizeof(u32);
+		break;
 	case HFI_PROPERTY_PARAM_FRAME_SIZE: {
 		struct hfi_framesize *in = pdata, *fsize = prop_data;
 
@@ -833,21 +852,24 @@ static int iris_hfi_gen1_set_raw_format(struct iris_inst *inst, u32 plane)
 		pixelformat = inst->fmt_dst->fmt.pix_mp.pixelformat;
 		if (iris_split_mode_enabled(inst)) {
 			fmt.buffer_type = HFI_BUFFER_OUTPUT;
-			fmt.format = HFI_COLOR_FORMAT_NV12_UBWC;
+			fmt.format = pixelformat == V4L2_PIX_FMT_P010 ?
+				HFI_COLOR_FORMAT_TP10_UBWC : HFI_COLOR_FORMAT_NV12_UBWC;
 
 			ret = hfi_gen1_set_property(inst, ptype, &fmt, sizeof(fmt));
 			if (ret)
 				return ret;
 
 			fmt.buffer_type = HFI_BUFFER_OUTPUT2;
-			fmt.format = pixelformat == V4L2_PIX_FMT_NV12 ?
-				HFI_COLOR_FORMAT_NV12 : HFI_COLOR_FORMAT_NV12_UBWC;
+			fmt.format = pixelformat == V4L2_PIX_FMT_P010 ? HFI_COLOR_FORMAT_P010 :
+				(pixelformat == V4L2_PIX_FMT_NV12 ?
+				 HFI_COLOR_FORMAT_NV12 : HFI_COLOR_FORMAT_NV12_UBWC);
 
 			ret = hfi_gen1_set_property(inst, ptype, &fmt, sizeof(fmt));
 		} else {
 			fmt.buffer_type = HFI_BUFFER_OUTPUT;
-			fmt.format = pixelformat == V4L2_PIX_FMT_NV12 ?
-				HFI_COLOR_FORMAT_NV12 : HFI_COLOR_FORMAT_NV12_UBWC;
+			fmt.format = pixelformat == V4L2_PIX_FMT_P010 ? HFI_COLOR_FORMAT_P010 :
+				(pixelformat == V4L2_PIX_FMT_NV12 ?
+				 HFI_COLOR_FORMAT_NV12 : HFI_COLOR_FORMAT_NV12_UBWC);
 
 			ret = hfi_gen1_set_property(inst, ptype, &fmt, sizeof(fmt));
 		}
@@ -872,12 +894,14 @@ static int iris_hfi_gen1_set_format_constraints(struct iris_inst *inst, u32 plan
 
 	pconstraint.buffer_type = HFI_BUFFER_OUTPUT2;
 	pconstraint.num_planes = 2;
-	pconstraint.plane_format[0].stride_multiples = 128;
+	pconstraint.plane_format[0].stride_multiples =
+		inst->fmt_dst->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_P010 ? 256 : 128;
 	pconstraint.plane_format[0].max_stride = 8192;
 	pconstraint.plane_format[0].min_plane_buffer_height_multiple = 32;
 	pconstraint.plane_format[0].buffer_alignment = 256;
 
-	pconstraint.plane_format[1].stride_multiples = 128;
+	pconstraint.plane_format[1].stride_multiples =
+		inst->fmt_dst->fmt.pix_mp.pixelformat == V4L2_PIX_FMT_P010 ? 256 : 128;
 	pconstraint.plane_format[1].max_stride = 8192;
 	pconstraint.plane_format[1].min_plane_buffer_height_multiple = 16;
 	pconstraint.plane_format[1].buffer_alignment = 256;
@@ -1117,6 +1141,15 @@ static int iris_hfi_gen1_session_set_config_params(struct iris_inst *inst, u32 p
 		}
 	}
 
+	if (inst->domain == DECODER && V4L2_TYPE_IS_OUTPUT(plane) &&
+	    (inst->fw_caps[DISPLAY_DELAY_ENABLE].flags & CAP_FLAG_CLIENT_SET)) {
+		u32 order = inst->fw_caps[DISPLAY_DELAY_ENABLE].value ?
+			    HFI_OUTPUT_ORDER_DECODE : HFI_OUTPUT_ORDER_DISPLAY;
+
+		return hfi_gen1_set_property(inst, HFI_PROPERTY_PARAM_VDEC_OUTPUT_ORDER,
+					    &order, sizeof(order));
+	}
+
 	return 0;
 }
 
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
index 275f3fea3..3662d265d 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
@@ -81,6 +81,9 @@
 #define HFI_BUFFER_INTERNAL_SCRATCH_2			0x8
 
 #define HFI_PROPERTY_SYS_CODEC_POWER_PLANE_CTRL		0x5
+#define HFI_PROPERTY_PARAM_VDEC_OUTPUT_ORDER		0x1203005
+#define HFI_OUTPUT_ORDER_DISPLAY			0x1000001
+#define HFI_OUTPUT_ORDER_DECODE			0x1000002
 #define HFI_PROPERTY_SYS_IMAGE_VERSION			0x6
 
 #define HFI_PROPERTY_PARAM_FRAME_SIZE			0x1001
@@ -99,6 +102,8 @@
 #define HFI_CORE_ID_1					1
 #define HFI_COLOR_FORMAT_NV12				0x02
 #define HFI_COLOR_FORMAT_NV12_UBWC			0x8002
+#define HFI_COLOR_FORMAT_P010				0x4003
+#define HFI_COLOR_FORMAT_TP10_UBWC			0xc002
 
 #define HFI_MSG_SYS_INIT				0x20001
 #define HFI_MSG_SYS_SESSION_INIT			0x20006
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index e2b95c22f..be6741241 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -6,6 +6,8 @@
 #include <linux/bitfield.h>
 #include <media/v4l2-mem2mem.h>
 
+#include <linux/of.h>
+
 #include "iris_hfi_gen1.h"
 #include "iris_hfi_gen1_defines.h"
 #include "iris_instance.h"
@@ -106,9 +108,21 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	pixmp_ip->width = event.width;
 	pixmp_ip->height = event.height;
 
+	/* Gen1 reports 10-bit as 2 per component, unlike Gen2's 10. */
+	if (event.bit_depth == 0x20002) {
+		inst->fw_caps[BIT_DEPTH].value = BIT_DEPTH_10;
+		pixmp_op->pixelformat = V4L2_PIX_FMT_P010;
+	} else if (!event.bit_depth) {
+		inst->fw_caps[BIT_DEPTH].value = BIT_DEPTH_8;
+		if (pixmp_op->pixelformat == V4L2_PIX_FMT_P010)
+			pixmp_op->pixelformat = V4L2_PIX_FMT_NV12;
+	}
+
 	pixmp_op->width = ALIGN(event.width, 128);
 	pixmp_op->height = ALIGN(event.height, 32);
-	pixmp_op->plane_fmt[0].bytesperline = ALIGN(event.width, 128);
+	pixmp_op->plane_fmt[0].bytesperline =
+		pixmp_op->pixelformat == V4L2_PIX_FMT_P010 ?
+		ALIGN(event.width * 2, 256) : ALIGN(event.width, 128);
 	pixmp_op->plane_fmt[0].sizeimage = iris_get_buffer_size(inst, BUF_OUTPUT);
 
 	matrix_coeff =  FIELD_GET(GENMASK(7, 0), event.colour_space);
@@ -165,7 +179,9 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
 	dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
 	dst_q->min_reqbufs_allocation = inst->buffers[BUF_OUTPUT].min_count;
 
-	if (event.bit_depth || !event.pic_struct) {
+	if ((event.bit_depth &&
+	     !(event.bit_depth == 0x20002 && pixmp_op->pixelformat == V4L2_PIX_FMT_P010)) ||
+	    !event.pic_struct) {
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
 			event.bit_depth, event.pic_struct);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
@@ -469,8 +485,21 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 				break;
 		}
 	}
-	if (!found)
+	if (!found) {
+		/*
+		 * Some SM8250 firmware reports drain EOS separately from
+		 * an actual capture buffer. Await the queued buffer returns
+		 * from the output flush above instead of failing the session.
+		 */
+		if (inst->domain == DECODER && uncom_pkt->stream_id == 1 &&
+		    !filled_len && !output_tag && !offset &&
+		    ((hfi_flags & HFI_BUFFERFLAG_EOS) || inst->last_buffer_dequeued) &&
+		    iris_drain_pending(inst) &&
+		    of_device_is_compatible(core->dev->of_node, "qcom,sm8250-venus"))
+			return;
+
 		goto error;
+	}
 
 	buf->data_offset = offset;
 	buf->data_size = filled_len;
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index a9453d539..6b09fbe30 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -186,6 +186,8 @@ enum platform_inst_fw_cap_type {
 	LAYER5_BITRATE_HEVC,
 	REQUEST_SYNC_FRAME,
 	TIME_DELTA_BASED_RC,
+	DISPLAY_DELAY,
+	DISPLAY_DELAY_ENABLE,
 	INST_FW_CAP_MAX,
 };
 
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
index 63c1611af..1f9240a01 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -139,6 +139,8 @@ iris_m2m_queue_init(void *priv, struct vb2_queue *src_vq, struct vb2_queue *dst_
 	dst_vq->drv_priv = inst;
 	dst_vq->buf_struct_size = sizeof(struct iris_buffer);
 	dst_vq->min_reqbufs_allocation = MIN_BUFFERS;
+	if (inst->domain == DECODER)
+		dst_vq->max_num_buffers = 64;
 	dst_vq->dev = inst->core->dev;
 	dst_vq->lock = &inst->ctx_q_lock;
 
-- 
2.43.0

