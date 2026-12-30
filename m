Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617884;
	b=sP7NlWnKZ583qqLRbRM8nd7IyMakuiFXJx0CXeoYfNkToU0f7e+Hodj61ono2FcrPhW5
	 PQ2yIkHWGwUli5aQjCVNG67LcaA4PFi0wKvx/7qzVMGLZ607wTTvdB1NJKoJEG/1sNFgi
	 L9R9/4cABn+a2cQPNhkutCJTFnm7xV483/4Srfnx+NhaPfT2fFSzKNvCWnDY5E8q3SCoH
	 vR9t+Z5gF+mP8YKshIj3EXP/1ACiEhqW0sEoxlxB5OFDJFfF5lLgNAJF7Dgvt6rnJubbD
	 PvB9O40sHuv3hIqHFTmzyv4Nulh67xdzDoNhHIN2PTU3Xhgsn60hljUmp0Y5fgzjk7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617884;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XhjEzJlzNRLJp5A5a9ROroGBZOJSA6xbTzRMe8Aslps=;
	b=5f0kHvHyth0QVXfJ9ZJsz3mWfr3Tk8ZUcfrtKIKW4RSAp72k6xGfYrxsD9RLV3qDyp5d
	 +/Cg2nu6oh4qLPXTUobVk/Oejh4Eq40iF+SeqRt2nzJIi/DQ8qLRjK+72JY+/dBITBCi9
	 EG3oIyksRLFgQzPXXVjwT6jlSASs3s7R3x1dGGNoWHrOUaJUUJe8HeLOWr2xMA/GDd5M0
	 VG8PG+IfF+pomjAI8MtxRyBNvDmJVFgpl1CuKFaymiN3reM5KISW/f+2SSiowUrirWCWx
	 VgbDlqDf9MlwsSa6SQUoAP5yv495aXBHkZM9EfeF6uN02NYH40XrE/lAc/OxnlY+XRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gc7MdzuS;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906EE606A690;
	Wed, 30 Dec 2026 08:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 906EE606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gc7MdzuS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=XhjEzJlzNRLJp5A5a9ROroGBZOJSA6xbTzRMe8Aslps=;
	b=gc7MdzuSgdhckTT9+qESN9lbGUGG054r04iEyOmtGxpEJTQZdzYp53r6IB9MXB
	KXPlEKV/wHMr2PN8370B23NkrQEyMSg9qWhuixwiownayuxGnfBmEl0yFQnC2yM+
	GnUIH/TDAX6mjNu4UrvKdPLPuBtMz703noe4q7Ac2SAWk=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3Nzz7ujRr4FhMSA--.18640S4;
	Wed, 30 Dec 2026 16:04:15 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vikash.garodia@oss.qualcomm.com
Cc: dikshita.agarwal@oss.qualcomm.com, abhinav.kumar@linux.dev, bod@kernel.org,
 mchehab@kernel.org, linux-arm-msm@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v3 2/2] media: iris: add VA-API and 10-bit decode support for
 SM8250 HFI Gen1
Date: Wed, 30 Dec 2026 16:04:14 +0800
Message-ID: <179861785488.15064.10930245740037963291@163.com>
In-Reply-To: <179861785187.15064.8809868865937636997@163.com>
References: <179861785187.15064.8809868865937636997@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3Nzz7ujRr4FhMSA--.18640S4
X-Coremail-Antispam: 1Uf129KBjvJXoW3Kw1kuFW5Xr4kGry5WF15Arb_yoWDuF1kpF
	yYkrZI9rW8WF1jvw1DJa1UuF98twnYgFWjgFZ3Z343Ca15Wa929ry8K3WfCrZ7JryIv3W3
	A3W3Jrs8Kw4YvrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jDKIiUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7B-V2Ws0uv+EjgAA3v

Add the DISPLAY_DELAY and DISPLAY_DELAY_ENABLE firmware capabilities, the
HFI output-order property, and a larger capture buffer pool required by
qcom-va-driver. Teach the Gen1 decoder the SM8250 0x20002 bit-depth value
and the P010/TP10 buffer formats so HEVC Main10 and VP9 profile 2 decode
correctly.

Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support.

Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 drivers/media/platform/qcom/iris/iris_ctrls.c |  8 +++++
 .../media/platform/qcom/iris/iris_hfi_gen1.c  | 10 ++++++
 .../qcom/iris/iris_hfi_gen1_command.c         | 32 +++++++++++++++----
 .../qcom/iris/iris_hfi_gen1_defines.h         |  5 +++
 .../qcom/iris/iris_hfi_gen1_response.c        | 18 +++++++++--
 .../platform/qcom/iris/iris_platform_common.h |  2 ++
 drivers/media/platform/qcom/iris/iris_vidc.c  |  2 ++
 7 files changed, 68 insertions(+), 9 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/pl=
atform/qcom/iris/iris_ctrls.c
index 232be0cb7fa0..a08e93f7140e 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -156,6 +156,10 @@ static enum platform_inst_fw_cap_type iris_get_cap_id(u3=
2 id)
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
@@ -301,6 +305,10 @@ static u32 iris_get_v4l2_id(enum platform_inst_fw_cap_ty=
pe cap_id)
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
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media=
/platform/qcom/iris/iris_hfi_gen1.c
index 0f7e7d6b25f4..b3d320b69fd0 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -14,6 +14,16 @@
 #define BITRATE_STEP		100
=20
 static struct platform_inst_fw_cap inst_fw_cap_sm8250_dec[] =3D {
+	{
+		.cap_id =3D DISPLAY_DELAY_ENABLE,
+		.min =3D 0, .max =3D 1, .step_or_mask =3D 1, .value =3D 0,
+		.flags =3D CAP_FLAG_INPUT_PORT,
+	},
+	{
+		.cap_id =3D DISPLAY_DELAY,
+		.min =3D 0, .max =3D 0, .step_or_mask =3D 1, .value =3D 0,
+		.flags =3D CAP_FLAG_INPUT_PORT,
+	},
 	{
 		.cap_id =3D PIPE,
 		/* .max, .min and .value are set via platform data */
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drive=
rs/media/platform/qcom/iris/iris_hfi_gen1_command.c
index c9f34d6ea60b..9443612025d1 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -498,6 +498,10 @@ iris_hfi_gen1_packet_session_set_property(struct hfi_ses=
sion_set_property_pkt *p
 	packet->data[0] =3D ptype;
=20
 	switch (ptype) {
+	case HFI_PROPERTY_PARAM_VDEC_OUTPUT_ORDER:
+		packet->data[1] =3D *(u32 *)pdata;
+		packet->shdr.hdr.size +=3D sizeof(u32);
+		break;
 	case HFI_PROPERTY_PARAM_FRAME_SIZE: {
 		struct hfi_framesize *in =3D pdata, *fsize =3D prop_data;
=20
@@ -839,21 +843,24 @@ static int iris_hfi_gen1_set_raw_format(struct iris_ins=
t *inst, u32 plane)
 		pixelformat =3D inst->fmt_dst->fmt.pix_mp.pixelformat;
 		if (iris_split_mode_enabled(inst)) {
 			fmt.buffer_type =3D HFI_BUFFER_OUTPUT;
-			fmt.format =3D HFI_COLOR_FORMAT_NV12_UBWC;
+			fmt.format =3D pixelformat =3D=3D V4L2_PIX_FMT_P010 ?
+				HFI_COLOR_FORMAT_TP10_UBWC : HFI_COLOR_FORMAT_NV12_UBWC;
=20
 			ret =3D hfi_gen1_set_property(inst, ptype, &fmt, sizeof(fmt));
 			if (ret)
 				return ret;
=20
 			fmt.buffer_type =3D HFI_BUFFER_OUTPUT2;
-			fmt.format =3D pixelformat =3D=3D V4L2_PIX_FMT_NV12 ?
-				HFI_COLOR_FORMAT_NV12 : HFI_COLOR_FORMAT_NV12_UBWC;
+			fmt.format =3D pixelformat =3D=3D V4L2_PIX_FMT_P010 ? HFI_COLOR_FORMAT_P0=
10 :
+				(pixelformat =3D=3D V4L2_PIX_FMT_NV12 ?
+				 HFI_COLOR_FORMAT_NV12 : HFI_COLOR_FORMAT_NV12_UBWC);
=20
 			ret =3D hfi_gen1_set_property(inst, ptype, &fmt, sizeof(fmt));
 		} else {
 			fmt.buffer_type =3D HFI_BUFFER_OUTPUT;
-			fmt.format =3D pixelformat =3D=3D V4L2_PIX_FMT_NV12 ?
-				HFI_COLOR_FORMAT_NV12 : HFI_COLOR_FORMAT_NV12_UBWC;
+			fmt.format =3D pixelformat =3D=3D V4L2_PIX_FMT_P010 ? HFI_COLOR_FORMAT_P0=
10 :
+				(pixelformat =3D=3D V4L2_PIX_FMT_NV12 ?
+				 HFI_COLOR_FORMAT_NV12 : HFI_COLOR_FORMAT_NV12_UBWC);
=20
 			ret =3D hfi_gen1_set_property(inst, ptype, &fmt, sizeof(fmt));
 		}
@@ -878,12 +885,14 @@ static int iris_hfi_gen1_set_format_constraints(struct =
iris_inst *inst, u32 plan
=20
 	pconstraint.buffer_type =3D HFI_BUFFER_OUTPUT2;
 	pconstraint.num_planes =3D 2;
-	pconstraint.plane_format[0].stride_multiples =3D 128;
+	pconstraint.plane_format[0].stride_multiples =3D
+		inst->fmt_dst->fmt.pix_mp.pixelformat =3D=3D V4L2_PIX_FMT_P010 ? 256 : 128;
 	pconstraint.plane_format[0].max_stride =3D 8192;
 	pconstraint.plane_format[0].min_plane_buffer_height_multiple =3D 32;
 	pconstraint.plane_format[0].buffer_alignment =3D 256;
=20
-	pconstraint.plane_format[1].stride_multiples =3D 128;
+	pconstraint.plane_format[1].stride_multiples =3D
+		inst->fmt_dst->fmt.pix_mp.pixelformat =3D=3D V4L2_PIX_FMT_P010 ? 256 : 128;
 	pconstraint.plane_format[1].max_stride =3D 8192;
 	pconstraint.plane_format[1].min_plane_buffer_height_multiple =3D 16;
 	pconstraint.plane_format[1].buffer_alignment =3D 256;
@@ -1123,6 +1132,15 @@ static int iris_hfi_gen1_session_set_config_params(str=
uct iris_inst *inst, u32 p
 		}
 	}
=20
+	if (inst->domain =3D=3D DECODER && V4L2_TYPE_IS_OUTPUT(plane) &&
+	    (inst->fw_caps[DISPLAY_DELAY_ENABLE].flags & CAP_FLAG_CLIENT_SET)) {
+		u32 order =3D inst->fw_caps[DISPLAY_DELAY_ENABLE].value ?
+			    HFI_OUTPUT_ORDER_DECODE : HFI_OUTPUT_ORDER_DISPLAY;
+
+		return hfi_gen1_set_property(inst, HFI_PROPERTY_PARAM_VDEC_OUTPUT_ORDER,
+					    &order, sizeof(order));
+	}
+
 	return 0;
 }
=20
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drive=
rs/media/platform/qcom/iris/iris_hfi_gen1_defines.h
index 275f3fea3d2a..3662d265d956 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
@@ -81,6 +81,9 @@
 #define HFI_BUFFER_INTERNAL_SCRATCH_2			0x8
=20
 #define HFI_PROPERTY_SYS_CODEC_POWER_PLANE_CTRL		0x5
+#define HFI_PROPERTY_PARAM_VDEC_OUTPUT_ORDER		0x1203005
+#define HFI_OUTPUT_ORDER_DISPLAY			0x1000001
+#define HFI_OUTPUT_ORDER_DECODE			0x1000002
 #define HFI_PROPERTY_SYS_IMAGE_VERSION			0x6
=20
 #define HFI_PROPERTY_PARAM_FRAME_SIZE			0x1001
@@ -99,6 +102,8 @@
 #define HFI_CORE_ID_1					1
 #define HFI_COLOR_FORMAT_NV12				0x02
 #define HFI_COLOR_FORMAT_NV12_UBWC			0x8002
+#define HFI_COLOR_FORMAT_P010				0x4003
+#define HFI_COLOR_FORMAT_TP10_UBWC			0xc002
=20
 #define HFI_MSG_SYS_INIT				0x20001
 #define HFI_MSG_SYS_SESSION_INIT			0x20006
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/driv=
ers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index fe7dbb98133e..be6741241445 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -108,9 +108,21 @@ static void iris_hfi_gen1_read_changed_params(struct iri=
s_inst *inst,
 	pixmp_ip->width =3D event.width;
 	pixmp_ip->height =3D event.height;
=20
+	/* Gen1 reports 10-bit as 2 per component, unlike Gen2's 10. */
+	if (event.bit_depth =3D=3D 0x20002) {
+		inst->fw_caps[BIT_DEPTH].value =3D BIT_DEPTH_10;
+		pixmp_op->pixelformat =3D V4L2_PIX_FMT_P010;
+	} else if (!event.bit_depth) {
+		inst->fw_caps[BIT_DEPTH].value =3D BIT_DEPTH_8;
+		if (pixmp_op->pixelformat =3D=3D V4L2_PIX_FMT_P010)
+			pixmp_op->pixelformat =3D V4L2_PIX_FMT_NV12;
+	}
+
 	pixmp_op->width =3D ALIGN(event.width, 128);
 	pixmp_op->height =3D ALIGN(event.height, 32);
-	pixmp_op->plane_fmt[0].bytesperline =3D ALIGN(event.width, 128);
+	pixmp_op->plane_fmt[0].bytesperline =3D
+		pixmp_op->pixelformat =3D=3D V4L2_PIX_FMT_P010 ?
+		ALIGN(event.width * 2, 256) : ALIGN(event.width, 128);
 	pixmp_op->plane_fmt[0].sizeimage =3D iris_get_buffer_size(inst, BUF_OUTPUT);
=20
 	matrix_coeff =3D  FIELD_GET(GENMASK(7, 0), event.colour_space);
@@ -167,7 +179,9 @@ static void iris_hfi_gen1_read_changed_params(struct iris=
_inst *inst,
 	dst_q =3D v4l2_m2m_get_dst_vq(inst->m2m_ctx);
 	dst_q->min_reqbufs_allocation =3D inst->buffers[BUF_OUTPUT].min_count;
=20
-	if (event.bit_depth || !event.pic_struct) {
+	if ((event.bit_depth &&
+	     !(event.bit_depth =3D=3D 0x20002 && pixmp_op->pixelformat =3D=3D V4L2_=
PIX_FMT_P010)) ||
+	    !event.pic_struct) {
 		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct =3D %x\=
n",
 			event.bit_depth, event.pic_struct);
 		iris_inst_change_state(inst, IRIS_INST_ERROR);
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/driver=
s/media/platform/qcom/iris/iris_platform_common.h
index a9453d539fc2..6b09fbe305e3 100644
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
=20
diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/pla=
tform/qcom/iris/iris_vidc.c
index 63c1611af6f6..1f9240a01655 100644
--- a/drivers/media/platform/qcom/iris/iris_vidc.c
+++ b/drivers/media/platform/qcom/iris/iris_vidc.c
@@ -139,6 +139,8 @@ iris_m2m_queue_init(void *priv, struct vb2_queue *src_vq,=
 struct vb2_queue *dst_
 	dst_vq->drv_priv =3D inst;
 	dst_vq->buf_struct_size =3D sizeof(struct iris_buffer);
 	dst_vq->min_reqbufs_allocation =3D MIN_BUFFERS;
+	if (inst->domain =3D=3D DECODER)
+		dst_vq->max_num_buffers =3D 64;
 	dst_vq->dev =3D inst->core->dev;
 	dst_vq->lock =3D &inst->ctx_q_lock;
=20
--=20
2.43.0

