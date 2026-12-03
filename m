Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796276103;
	b=ctjwpOCM6fSilMAqvXOrTN7VTrgGkLzeTmh0S5bGhUg3yVmJ8Yt27iqQE47oHLKpnvXB
	 mGps+1fkTvcnQhPkD/h5CSuo3uP2FnfE9snHbi9i1Ea3vIE47gm48ITCxwvr7bEaK6HKJ
	 +msaJbODhn9mX4LidDZnNXIOitncjbjZvjVL1kACPnp1qcofGrJbV4CvN56e/98hr5dP9
	 YmHdc/suEZ3v6Lkn4l3/S9Fxlu9/cwWTomzWdqmYe2Sb3NOUaUc7aE4c503TZPYEcCzrp
	 GWy2FFnb4AYWc+eUUu6tkSti0j5evSK8EXObrsGB6wmKcta3EIUf/NJ7fGUP6Xi1sKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276103;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7erzstvTBksxpDTMjdpuwHopx4H6I/cRlEMQRuD1ybM=;
	b=ZisCIu33BMxj/jD9sd7XXaKpvSy30kbiVqH1/7YgZ4HxGHKE8k3pylDb/LsErZMq0ATV
	 pekz1k0mCv+MtNA6HfDII5Vx6o0+7E4hY0Iz6bglcsPGw5CJeCrJpYHePXCjYO0YTZ06J
	 9K804m8n+VqIs5xUq0Br7BzFbdwVFXskmqxZsaU+KwCYPb8vpLYib7uBF/Ox+CrFJq5me
	 9aCovFbpGfwuXQ9lICYCCcXXJ6h5A+SPm0Pma92Yn+AiRW1RCKEerZcnzDwu+xu1UUEQm
	 SpsOR+Ce0sE1FbY40/ytw3nwYe41FJwUwGuUPHaZzReukB/BXLbZwhKNzhscAZR9C3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KQOzD/UF";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D285606A69D;
	Thu,  3 Dec 2026 05:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQOzD/UF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796276103;
	b=3Pqx1ExCMJ80mHqViJFAn7tJ3Zq8wK3dXPP5uYxSWTwEEQaDOiiLTzvNTY9n4nbgY1qW
	 Jw/bCRpCywdeGkQqtSH7OxNP84CvMirvswUhF1aijCBPpkIf2CYxHXBX1WOVQJpz8kxms
	 JiDX79nxBP60iQvHmGwwdwpPUp9i2M6A8fhXfelyL+vBeSLczxWOIjSdPPSILl7l21SPM
	 09oDUnDlTkSd0RW6V11uihDArDd/Ffl29+Ggg5dHcPdYTYmgHdi2DPhv1yqyGMpEGXWE9
	 Gft/KF2UPlAhl/XrqBqPuFMm2i8xDl8edLD1u95r33yAJKnfITolAATRYNxK+m1loJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796276103;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7erzstvTBksxpDTMjdpuwHopx4H6I/cRlEMQRuD1ybM=;
	b=WMAT743D3YRwjbS6zS9CQiqUBwgzx7pdktgD2GYcZVgoRDrAJUnN7o+7F23ttq15bj9r
	 WRMxED3hYoIg/jfbXMhq3MWpkn9Icc7JL43GzmmmeZ7egfqXtNSRVOgZurRIDacGpYLWZ
	 h3W2i2V/Q8sBwSJNjKGvJtAxwHw/INBSjWYMPBhW42wAJvr4rLh7Rejx6gmuLaXIosX05
	 LEPbIzyW45di5axxtX1OgKvyn5wv8XjbHtgoXKpYu8m25wPYN9G4ZahXzX0W393L1Ojif
	 zYX9pS8InsZv9ES0R4DndxOtJSxWg0qg83L8wZ5GgZuh8Dy+pb7ZeMZ9SVaVqyDpV0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4679C1F00896;
	Thu,  3 Dec 2026 05:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796276102;
	bh=7erzstvTBksxpDTMjdpuwHopx4H6I/cRlEMQRuD1ybM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KQOzD/UFkLRDy51Wg1az1vKY3LC0N1BD/ovyAIsqHIQPOD22yGkp9YJ/kWU6XO6t9
	 Bxg1O5fIO2uImNkp58CGph2Dw6Bbqcl9qG/Fm9fWlmTSlP8Wao3JB4G6BdEceFYecD
	 w4bhdeMcMIJa2bWkpmwSitV+RNI76TnFQP/q/4+M3/s+XtkABAaLU15w2b1MzpgQCH
	 0nJ9UngfJG9oaKkj2TONRz9lIh5/ii4vbuCIvtYij612QF/FoWG7vI25HlGOddC3Vt
	 ehOf/NLRTHda5Gpzc0gH3LvdqDxieJXnNCGoYTvgx8QXfn0M/t6yYPyd0sXFL26Bgj
	 xKjFXfgxJVcAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C743E4F7F4;
	Thu,  3 Dec 2026 05:35:00 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 05:34:59 +0000
Subject: [PATCH v2 1/4] media: verisilicon: Check the CAPTURE buffer size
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
Message-Id: <20261203-hantro-dec-size-check-v2-1-94b63c6251a4@gmail.com>
References: <20261203-hantro-dec-size-check-v2-0-94b63c6251a4@gmail.com>
In-Reply-To: <20261203-hantro-dec-size-check-v2-0-94b63c6251a4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796276100; l=9862;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=GnjFOg8AUmSMYt3ZelaF8wdRRAwazns+Zg3I/8tV+i4=;
 b=/efZW8bGJ4JULOvbY28fkwa8IiWyjm7EtH9i9nffL40/stBySxTMNhBGMrj5lSEDXW6XWW7zz
 FRzcxoDaz++ASW/NVJaAsn3CIKO4f7vrsNlUD09aHLSjdj3ON2HRoby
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
fail the job if it does not fit.

Fixes: bbd267daf4fc ("media: verisilicon: vp9: Allow to change resolution while streaming")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c    | 28 +++++++++++++++++++++-
 .../platform/verisilicon/hantro_g1_mpeg2_dec.c     |  7 +++++-
 .../media/platform/verisilicon/hantro_g1_vp8_dec.c |  7 +++++-
 .../media/platform/verisilicon/hantro_g2_vp9_dec.c |  5 +++-
 drivers/media/platform/verisilicon/hantro_h264.c   |  5 +++-
 drivers/media/platform/verisilicon/hantro_hevc.c   |  4 +++-
 drivers/media/platform/verisilicon/hantro_hw.h     |  2 +-
 .../verisilicon/rockchip_vpu2_hw_mpeg2_dec.c       |  7 +++++-
 .../verisilicon/rockchip_vpu2_hw_vp8_dec.c         |  7 +++++-
 .../verisilicon/rockchip_vpu981_hw_av1_dec.c       |  4 +++-
 10 files changed, 66 insertions(+), 10 deletions(-)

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
index e866ff86019a..041723fd4c91 100644
--- a/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
@@ -438,8 +438,13 @@ int hantro_g1_vp8_dec_run(struct hantro_ctx *ctx)
 	size_t width = ctx->dst_fmt.width;
 	u32 mb_width, mb_height;
 	u32 reg;
+	int ret;
 
-	hantro_start_prepare_run(ctx);
+	ret = hantro_start_prepare_run(ctx);
+	if (ret) {
+		hantro_abort_prepare_run(ctx);
+		return ret;
+	}
 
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
index 15f4872dd2bd..966a0f10cc6f 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu2_hw_vp8_dec.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu2_hw_vp8_dec.c
@@ -515,8 +515,13 @@ int rockchip_vpu2_vp8_dec_run(struct hantro_ctx *ctx)
 	size_t width = ctx->dst_fmt.width;
 	u32 mb_width, mb_height;
 	u32 reg;
+	int ret;
 
-	hantro_start_prepare_run(ctx);
+	ret = hantro_start_prepare_run(ctx);
+	if (ret) {
+		hantro_abort_prepare_run(ctx);
+		return ret;
+	}
 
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


