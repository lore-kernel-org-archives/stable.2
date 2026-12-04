Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796366263;
	b=eLc81cTXRxFmGtwf/In/LJhvRTnOzgKJkroVuKifRsiSBC24Ky44CY8viCwXa3EHRWw4
	 3IaPXCpPI67gsSB2PH0NUjiuEIiV3UqMB7NItLzSlCSKWlw0BkWs56w3tTb47TcZ24VAY
	 FBQKG0D2sgf5tuJLv3MsgTO1kLyvSok+7o7m9kdiBZE6KjQdciNpatOhrefd1N1yz5pJQ
	 gjKORxlja1Rwgdao5j+njR18CAOk884MTXdt3V3kmplxxrsP0QtOSHsMneaacRD9H6AQ7
	 8l2Q3n4fT5Tb2qW40QJZP1O6IEj3WhR//ji+HF/w9kokVOVtgpPFCIb/BmZ6iCr+sVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366263;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MRxvF+jCHGy48vn9S5QmIcVH6cwClp1ANIvt9EiWHas=;
	b=TIjrMM//Su3Llf/FucIWKcackuA5rvVlT0U7FoZteLQZ/x42eNvOM5N5Q/GUuTSwSRnV
	 e6hGch5PQrpFYiXQ70xCtc1SXfSBKJ4WKCrYw3v9rmqOBRuBMbVhfgOu/3vM9h2z6U69V
	 CHNPC5pFPprs4xHIO4yGUh5bYYJh3qou086OLsSAN+4OSRa1rCyber3qvin89isDFfc0k
	 EaDWpU8t+01jWnXhl9/bnxmiA4YMYlB4Cl9NHUqMbmCfxOo4lSopUVMe3bx6uIRGKw2zn
	 hMjbOkEz6Yo6625ilOFUF2iequRPOaWvdhBPfGokEhulqyHOmplMfvqSRlkZ2sXebAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADFLH3If;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A4F606A330;
	Fri,  4 Dec 2026 06:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADFLH3If
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796366263;
	b=fvpEQE7Yj0gXcRULqpbMOXHrnjxzCqtJ4khPF28EfLrqGE2Z9dKhVeL4XMIp73xeEyoA
	 bAzwHGki8KoStCtpYBPMcL57TysRXp4Ep8LLX4SIsfpCRx7fxU15ScAYlLVwJelsxIa9g
	 9IwhNCWYgkH79g4YhCjmWLrjO4Lg63E4fJjEc+lUYKBtb8Xty5d8Y6Ey3t+gaAJwTdfF6
	 U8mpMc4KQ7V/MyoBmjDL7NQKygIauFF6ymigE2S4PECF8NsPFBmg/epKC5XMOOujogqsc
	 6PgQuz9a18yM+MuH38dOl0n6S0TaecYezKnTCRCGN6LzNFOgwOcNUtvhF3OChQdj9dw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796366263;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MRxvF+jCHGy48vn9S5QmIcVH6cwClp1ANIvt9EiWHas=;
	b=xdne6bAz+iAXWDQJ3iC6OJeG+mNFh39yMFrf4lz5Z0yUl0ZO2Jr6iIXfup0c4PP74KL/
	 kj1XQBwYSDympJh13+R4G+PyERv2gE4GmJwdGh49mfHPCysBAURLzTUpI5Mf1FHKx3P6N
	 prlQC1V8YyNoZLk3iw0pttdb3s2mCEmDDKicBUmu1EIiVMgEihegyDQI39WzQY8mOp57G
	 DLundxd+fnoLG8rdvDo/oPQoce2PO2IvMs+hspOTfBnm2011rFUHZxqp3aNj3XaUckwl2
	 YFEUGJXJX+fV3xEfh8ojCM+V9dkK8CMcZtpCjZpcFwYVZIOnf7iPcc6Ecv25aveEP9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5E5C81F00897;
	Fri,  4 Dec 2026 06:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366263;
	bh=MRxvF+jCHGy48vn9S5QmIcVH6cwClp1ANIvt9EiWHas=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ADFLH3IfakNfI4NmvoLl1VSonTVjaj7i+9zdAgjmPprAHqDPLYwHVvq5qOXE3M1k5
	 4KU9wPI3jVfqoSd2L3XICYheyC9qrJ5VAO/d6YgxpqN85TSi6OC1E3als6U38a6oQY
	 kVAHYSv/HaCE5M7WoQ/skEYMkzKETTHHqBbX6f9sp0131O7dF5XwTX57H3LqoNeaen
	 Wtgu1Bd9oMFqVRKxCoGYB9+8eDo/+KP0cfWI5iupkHAMGUckfcXlHsUQFRnJu/fV2i
	 +q/TbcSpTnDiRhvjeZVq0GOcy00sQddqyB7OLh00LxfP4dDCckFquOHaeuDo0QHsHZ
	 u3WNytsyllG3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE55A4D97B;
	Fri,  4 Dec 2026 06:37:41 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:37:41 +0000
Subject: [PATCH v3 1/4] media: verisilicon: Check the CAPTURE buffer size
 when a decode job starts
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-hantro-dec-size-check-v3-1-06a758c784e7@gmail.com>
References: <20261204-hantro-dec-size-check-v3-0-06a758c784e7@gmail.com>
In-Reply-To: <20261204-hantro-dec-size-check-v3-0-06a758c784e7@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Andrzej Pietrasiewicz <andrzej.p@collabora.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>, 
 Tharit Tangkijwanichakul <tharitt97@gmail.com>, linux-media@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796366261; l=10441;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=9IwzP5InMHyh2WDNhvG+l0yokaUWov7h3uJnDdqnRPw=;
 b=XztWK1eFFysFwnu21ML+wjrFqbFU7J0Dcf30tz3NHDoUSBmgET0d8NY1ilU115ioWq9BVDod0
 i/LlDQDW1/9CTNdRL/0k5bfx+8al/YekaF3f2CYopCilN04pV3iYjgf
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

Since commit bbd267daf4fc ("media: verisilicon: vp9: Allow to change
resolution while streaming") the CAPTURE format of a decoder can grow
while CAPTURE buffers are queued: by S_FMT on either queue, or when the
HEVC, VP9 or AV1 controls of a request change the bit depth (AV1: also
film grain). hantro_buf_prepare() checked those buffers against the old
format, so the decoder or the post-processor is started on a buffer that
is too small.

Check the CAPTURE buffer against the format again in
hantro_start_prepare_run(), after the request controls are applied, and
fail the job if it does not fit. The VP8 decoders read the picture
size before that call; read it after.

Fixes: bbd267daf4fc ("media: verisilicon: vp9: Allow to change resolution while streaming")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c    | 28 +++++++++++++++++++++-
 .../platform/verisilicon/hantro_g1_mpeg2_dec.c     |  7 +++++-
 .../media/platform/verisilicon/hantro_g1_vp8_dec.c | 13 +++++++---
 .../media/platform/verisilicon/hantro_g2_vp9_dec.c |  5 +++-
 drivers/media/platform/verisilicon/hantro_h264.c   |  5 +++-
 drivers/media/platform/verisilicon/hantro_hevc.c   |  4 +++-
 drivers/media/platform/verisilicon/hantro_hw.h     |  2 +-
 .../verisilicon/rockchip_vpu2_hw_mpeg2_dec.c       |  7 +++++-
 .../verisilicon/rockchip_vpu2_hw_vp8_dec.c         | 13 +++++++---
 .../verisilicon/rockchip_vpu981_hw_av1_dec.c       |  4 +++-
 10 files changed, 74 insertions(+), 14 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 5c962847fdf5..6e2a90dfc639 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -44,6 +44,22 @@ void *hantro_get_ctrl(struct hantro_ctx *ctx, u32 id)
 	return ctrl ? ctrl->p_cur.p : NULL;
 }
 
+/*
+ * The CAPTURE buffers of a decoder are checked against the CAPTURE format when
+ * they are queued, but the format can change while they are queued.
+ */
+static bool hantro_dec_buf_fits(struct hantro_ctx *ctx, struct vb2_buffer *buf)
+{
+	unsigned int i;
+
+	for (i = 0; i < ctx->dst_fmt.num_planes; i++) {
+		if (vb2_plane_size(buf, i) < ctx->dst_fmt.plane_fmt[i].sizeimage)
+			return false;
+	}
+
+	return true;
+}
+
 dma_addr_t hantro_get_ref(struct hantro_ctx *ctx, u64 ts)
 {
 	struct vb2_queue *q = v4l2_m2m_get_dst_vq(ctx->fh.m2m_ctx);
@@ -128,7 +144,11 @@ void hantro_watchdog(struct work_struct *work)
 	}
 }
 
-void hantro_start_prepare_run(struct hantro_ctx *ctx)
+/*
+ * Fails when the CAPTURE buffer is too small for the format that the controls
+ * of the request set; the caller then calls hantro_abort_prepare_run().
+ */
+int hantro_start_prepare_run(struct hantro_ctx *ctx)
 {
 	struct vb2_v4l2_buffer *src_buf;
 
@@ -136,12 +156,18 @@ void hantro_start_prepare_run(struct hantro_ctx *ctx)
 	v4l2_ctrl_request_setup(src_buf->vb2_buf.req_obj.req,
 				&ctx->ctrl_handler);
 
+	if (!ctx->is_encoder &&
+	    !hantro_dec_buf_fits(ctx, &hantro_get_dst_buf(ctx)->vb2_buf))
+		return -EINVAL;
+
 	if (!ctx->is_encoder && !ctx->dev->variant->late_postproc) {
 		if (hantro_needs_postproc(ctx, ctx->vpu_dst_fmt))
 			hantro_postproc_enable(ctx);
 		else
 			hantro_postproc_disable(ctx);
 	}
+
+	return 0;
 }
 
 /**
diff --git a/drivers/media/platform/verisilicon/hantro_g1_mpeg2_dec.c b/drivers/media/platform/verisilicon/hantro_g1_mpeg2_dec.c
index 5f1ce21fa6e3..0f4724c6dee7 100644
--- a/drivers/media/platform/verisilicon/hantro_g1_mpeg2_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g1_mpeg2_dec.c
@@ -152,12 +152,17 @@ int hantro_g1_mpeg2_dec_run(struct hantro_ctx *ctx)
 	const struct v4l2_ctrl_mpeg2_sequence *seq;
 	const struct v4l2_ctrl_mpeg2_picture *pic;
 	u32 reg;
+	int ret;
 
 	src_buf = hantro_get_src_buf(ctx);
 	dst_buf = hantro_get_dst_buf(ctx);
 
 	/* Apply request controls if any */
-	hantro_start_prepare_run(ctx);
+	ret = hantro_start_prepare_run(ctx);
+	if (ret) {
+		hantro_abort_prepare_run(ctx);
+		return ret;
+	}
 
 	seq = hantro_get_ctrl(ctx,
 			      V4L2_CID_STATELESS_MPEG2_SEQUENCE);
diff --git a/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c b/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
index e866ff86019a..6db06aca4511 100644
--- a/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
@@ -434,12 +434,19 @@ int hantro_g1_vp8_dec_run(struct hantro_ctx *ctx)
 	const struct v4l2_ctrl_vp8_frame *hdr;
 	struct hantro_dev *vpu = ctx->dev;
 	struct vb2_v4l2_buffer *vb2_dst;
-	size_t height = ctx->dst_fmt.height;
-	size_t width = ctx->dst_fmt.width;
+	size_t height, width;
 	u32 mb_width, mb_height;
 	u32 reg;
+	int ret;
 
-	hantro_start_prepare_run(ctx);
+	ret = hantro_start_prepare_run(ctx);
+	if (ret) {
+		hantro_abort_prepare_run(ctx);
+		return ret;
+	}
+
+	height = ctx->dst_fmt.height;
+	width = ctx->dst_fmt.width;
 
 	hdr = hantro_get_ctrl(ctx, V4L2_CID_STATELESS_VP8_FRAME);
 	if (WARN_ON(!hdr)) {
diff --git a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
index 78100d1c7e85..f161fd0c626d 100644
--- a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
@@ -30,9 +30,12 @@ static int start_prepare_run(struct hantro_ctx *ctx, const struct v4l2_ctrl_vp9_
 	struct hantro_vp9_dec_hw_ctx *vp9_ctx = &ctx->vp9_dec;
 	struct v4l2_ctrl *ctrl;
 	unsigned int fctx_idx;
+	int ret;
 
 	/* v4l2-specific stuff */
-	hantro_start_prepare_run(ctx);
+	ret = hantro_start_prepare_run(ctx);
+	if (ret)
+		return ret;
 
 	ctrl = v4l2_ctrl_find(&ctx->ctrl_handler, V4L2_CID_STATELESS_VP9_FRAME);
 	if (WARN_ON(!ctrl))
diff --git a/drivers/media/platform/verisilicon/hantro_h264.c b/drivers/media/platform/verisilicon/hantro_h264.c
index 3da3083182fb..2c37d32addc6 100644
--- a/drivers/media/platform/verisilicon/hantro_h264.c
+++ b/drivers/media/platform/verisilicon/hantro_h264.c
@@ -440,8 +440,11 @@ int hantro_h264_dec_prepare_run(struct hantro_ctx *ctx)
 	struct hantro_h264_dec_hw_ctx *h264_ctx = &ctx->h264_dec;
 	struct hantro_h264_dec_ctrls *ctrls = &h264_ctx->ctrls;
 	struct v4l2_h264_reflist_builder reflist_builder;
+	int ret;
 
-	hantro_start_prepare_run(ctx);
+	ret = hantro_start_prepare_run(ctx);
+	if (ret)
+		return ret;
 
 	ctrls->scaling =
 		hantro_get_ctrl(ctx, V4L2_CID_STATELESS_H264_SCALING_MATRIX);
diff --git a/drivers/media/platform/verisilicon/hantro_hevc.c b/drivers/media/platform/verisilicon/hantro_hevc.c
index 951ecc27ca0f..ef39d42cef1e 100644
--- a/drivers/media/platform/verisilicon/hantro_hevc.c
+++ b/drivers/media/platform/verisilicon/hantro_hevc.c
@@ -147,7 +147,9 @@ int hantro_hevc_dec_prepare_run(struct hantro_ctx *ctx)
 	struct hantro_hevc_dec_ctrls *ctrls = &hevc_ctx->ctrls;
 	int ret;
 
-	hantro_start_prepare_run(ctx);
+	ret = hantro_start_prepare_run(ctx);
+	if (ret)
+		return ret;
 
 	ctrls->decode_params =
 		hantro_get_ctrl(ctx, V4L2_CID_STATELESS_HEVC_DECODE_PARAMS);
diff --git a/drivers/media/platform/verisilicon/hantro_hw.h b/drivers/media/platform/verisilicon/hantro_hw.h
index 2d12e605cb55..38a9d38af134 100644
--- a/drivers/media/platform/verisilicon/hantro_hw.h
+++ b/drivers/media/platform/verisilicon/hantro_hw.h
@@ -433,7 +433,7 @@ extern const u32 hantro_vp8_dec_mc_filter[8][6];
 void hantro_watchdog(struct work_struct *work);
 void hantro_irq_done(struct hantro_dev *vpu,
 		     enum vb2_buffer_state result);
-void hantro_start_prepare_run(struct hantro_ctx *ctx);
+int hantro_start_prepare_run(struct hantro_ctx *ctx);
 void hantro_end_prepare_run(struct hantro_ctx *ctx);
 void hantro_abort_prepare_run(struct hantro_ctx *ctx);
 
diff --git a/drivers/media/platform/verisilicon/rockchip_vpu2_hw_mpeg2_dec.c b/drivers/media/platform/verisilicon/rockchip_vpu2_hw_mpeg2_dec.c
index 57907dd5ea9c..1799f84b6519 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu2_hw_mpeg2_dec.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu2_hw_mpeg2_dec.c
@@ -155,11 +155,16 @@ int rockchip_vpu2_mpeg2_dec_run(struct hantro_ctx *ctx)
 	const struct v4l2_ctrl_mpeg2_sequence *seq;
 	const struct v4l2_ctrl_mpeg2_picture *pic;
 	u32 reg;
+	int ret;
 
 	src_buf = hantro_get_src_buf(ctx);
 	dst_buf = hantro_get_dst_buf(ctx);
 
-	hantro_start_prepare_run(ctx);
+	ret = hantro_start_prepare_run(ctx);
+	if (ret) {
+		hantro_abort_prepare_run(ctx);
+		return ret;
+	}
 
 	seq = hantro_get_ctrl(ctx,
 			      V4L2_CID_STATELESS_MPEG2_SEQUENCE);
diff --git a/drivers/media/platform/verisilicon/rockchip_vpu2_hw_vp8_dec.c b/drivers/media/platform/verisilicon/rockchip_vpu2_hw_vp8_dec.c
index 15f4872dd2bd..60bff3ff8cd1 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu2_hw_vp8_dec.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu2_hw_vp8_dec.c
@@ -511,12 +511,19 @@ int rockchip_vpu2_vp8_dec_run(struct hantro_ctx *ctx)
 	const struct v4l2_ctrl_vp8_frame *hdr;
 	struct hantro_dev *vpu = ctx->dev;
 	struct vb2_v4l2_buffer *vb2_dst;
-	size_t height = ctx->dst_fmt.height;
-	size_t width = ctx->dst_fmt.width;
+	size_t height, width;
 	u32 mb_width, mb_height;
 	u32 reg;
+	int ret;
 
-	hantro_start_prepare_run(ctx);
+	ret = hantro_start_prepare_run(ctx);
+	if (ret) {
+		hantro_abort_prepare_run(ctx);
+		return ret;
+	}
+
+	height = ctx->dst_fmt.height;
+	width = ctx->dst_fmt.width;
 
 	hdr = hantro_get_ctrl(ctx, V4L2_CID_STATELESS_VP8_FRAME);
 	if (WARN_ON(!hdr)) {
diff --git a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
index f143df99cdb5..8c5c2418de17 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu981_hw_av1_dec.c
@@ -1379,7 +1379,9 @@ int rockchip_vpu981_av1_dec_run(struct hantro_ctx *ctx)
 	struct vb2_v4l2_buffer *vb2_src;
 	int ret;
 
-	hantro_start_prepare_run(ctx);
+	ret = hantro_start_prepare_run(ctx);
+	if (ret)
+		goto prepare_error;
 
 	ret = hantro_av1_prepare_run(ctx);
 	if (ret)

-- 
2.55.0


