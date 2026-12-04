Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796368352;
	b=w/ikoMTg/MZyue6oOCT8Heo4I3Jgc53WRqPTjH6cYvu8ICxfDEgz9gYWWUG74q9l2MD4
	 caC/CCND3/VrU5jbZnZnrkTs9kcurBq4Z/ocHQm/aXxO/9mYxQ9u5HJOAGySU6wRsZBa9
	 07tPb+8MVptCat8oXcrW2T/CspjI/aOW7qBK8IXJneiHx+xLutBPnXj+89rl9cJ+aoOaY
	 bLGf9Stn8OZkTVjXK/E+dKwZQhO6N/lAZJ6X3IMCjBw3BAw4ciXNGb9T+ZVcnfNH/w6yM
	 kzvCe0zhiFWStVXUneX1X9+cJ1lobhdzCoMKFDsGsjbntZJZtJrKrxTs6wtZnTkKRTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368352;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3Q6hZXMZ6Htyumq51YGS3O9NlUTKmwlKay9gDMZjtGI=;
	b=sg0dYduKSSwVoMojkoqXtF+rIgGR8CBdYcUMrbtJL7/dwt2bbw/tQ9hRRmP/snoECAA2
	 QLEIYTxYKIdyF3NvsTdPzuB3YpKKXE0703Ao6UWaYnpnDyCU756mPPvc5dd6fRbq7YfkA
	 mEdFo+p/9GuQQtPtC6InJ2zsyNHo6gLqDuEomqbPnnZb7A5CjXZZmqJUdP1KASor+F4Vp
	 GTpWksXXDyryWprV3VW42db3RGxzrXqXpUpm0VDW3ttQKsh3mi66i7cElf2+26R8U/Wll
	 sJMLX7SxTCNLZGhwtJ3yVGQYcyoNtnWnyLuCFleOKL6hR1Bt1EOzfSIjtnB1yuZNylQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZ9MMRbR;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B53606A32C;
	Fri,  4 Dec 2026 07:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZ9MMRbR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796368352;
	b=E1A7REXx96FlG6ZL2Je+QZOZxKuyKoMn/sse32SlBBnjZwBoqrhwqnEpbJNtUsVg9iRs
	 4Un8vClgcLImjsZDkpBzKnyKd0VzENIlyNsfqXqKX04fVuBO0NKjtQPh97F3mbaFNfsW+
	 TC1f3tVhLuWv7WvWcStdwJLTAy3BE3Ss7WZy1JkTVd1W6jXiEPefiY+eNr7fSSWpvb+qQ
	 F3pOBtwKxZdNOUwCeO0MKY+x0b0yNY0Kw55L5fzOz+hrBEh3n+mAUO1OU6UIsdd7AWOEW
	 IEiglFAVk/eNCrhjl1BT6wDR7ezPQqNwKAOTmgCFK5kdPHJrLtuYCFmW1JJ8HMBvgqQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796368352;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3Q6hZXMZ6Htyumq51YGS3O9NlUTKmwlKay9gDMZjtGI=;
	b=0Dor1aFno2dGkUjYRG7DlkkOGBLzCmHSU8K9ucig64WljkrJZcOQ2cBV3hRwX8gMpE77
	 LPlo/BvafLdBPGcap+louHkWwY/2d7G+oNs7vD0h9ePdV/R+C8IapK9Bjf+h3Io+IIVdl
	 OFdJntM1ORUOcMyWhCnLJdOp+xbD6GCGnDcATD34VZjhkUz24nga96elfFye9hQ6Q/FEE
	 47b9RSOn8J9yPqB6mvCP/TPZEbEmqLGGNEihbdnzjDKNXIBdx079xm9tiM2STwlOiJc1b
	 jx1X1krcYtpVW3XQC+V6BBpuq9d7GUYJlTSxp3rzwzggV+q1lSVMXVeYF2TN2/7FAVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6E7E71F00897;
	Fri,  4 Dec 2026 07:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796368352;
	bh=3Q6hZXMZ6Htyumq51YGS3O9NlUTKmwlKay9gDMZjtGI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MZ9MMRbRpVhMsy/UqSDGLOaBFO1fSqMSoEavaPdDbi55txKEA79h+cIjre9n0Qm9A
	 haDsO4ISyEbcQIbeaRJ0r0Lerl4SvYdvZ4lx18MSs4GgcHIBvK2dNPtZzpA8BZo9bw
	 PNEl1EZlGAkdjyRe8xKnQ40QTKgYHcUwPlqsN1Q0I9ANXKC7AByy52L/vkQM7ieahU
	 bVkWFRqk1KRenS5n4TprQCv0WUBLF5h9MLCROU5sCWmo4A46IuW/THoKaH7YH/WUQl
	 bBrmDeuHSSDuPPkwTUE7EV3DNyA5tbHKVfwa1K8bM54iYS3eEwshzbOf143YAawc1r
	 L8oYw9GzIt5Lg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E70524D98C;
	Fri,  4 Dec 2026 07:12:30 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 07:12:31 +0000
Subject: [PATCH 1/2] media: verisilicon: Match the VPU981 line stride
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
Message-Id: <20261204-av1-ref-stride-v1-1-5d86fb6d6858@gmail.com>
References: <20261204-av1-ref-stride-v1-0-5d86fb6d6858@gmail.com>
In-Reply-To: <20261204-av1-ref-stride-v1-0-5d86fb6d6858@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796368350; l=6214;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=IZQdOIh+UZ6Yv4SwCs21fyRZGj42gorLKsN8161FqXQ=;
 b=jiz0I/KovZL1Lq0L6e1Q2o7U6P6HjzUIvjqKbxA5DjfN3Vq/qHdEPy3RRMSM4ePDuEsGOzq+v
 lUIu5Mc7vXGBNd0WG+Ixw6Sw5ytPSik9/23BBlD7TdRNsupzuNvFNev
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The VPU981 writes its 4x4 tile rows with a line stride of
ALIGN(ALIGN(width, 8) * depth, 128) / 8 bytes. The driver took the
stride from the width rounded up to 16 pixels, without alignment:

- 10-bit widths that are not a multiple of 64 got a shorter stride, so
  the luma overran the chroma and the chroma the motion vectors.
  av1-1-b10-23-film_grain-50 (352x288) decodes wrong from its second
  frame.
- 10-bit widths that are not a multiple of 16 can get a longer one:
  NV15_4L4 at 328x288 has bytesperline 420, the decoder uses 416.

Align the 4L4 strides to 16 bytes and round the AV1 and 4L4 widths up to
8 pixels. The post-processed formats keep their 16 pixel step, so check
the frame size against the reference format, which can now be narrower.

Fixes: 003afda97c65 ("media: verisilicon: Enable AV1 decoder on rk3588")
Cc: stable@vger.kernel.org # 7.2+
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
For stable: hantro_av1.c and its size check are not in 7.4 or older;
drop that hunk there.
---
 drivers/media/platform/verisilicon/hantro.h          |  2 ++
 drivers/media/platform/verisilicon/hantro_av1.c      |  8 ++++----
 drivers/media/platform/verisilicon/hantro_v4l2.c     | 10 ++++++----
 drivers/media/platform/verisilicon/rockchip_vpu_hw.c |  8 +++++---
 4 files changed, 17 insertions(+), 11 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro.h b/drivers/media/platform/verisilicon/hantro.h
index 1efa032506e1..8597a8611d8d 100644
--- a/drivers/media/platform/verisilicon/hantro.h
+++ b/drivers/media/platform/verisilicon/hantro.h
@@ -285,6 +285,7 @@ struct hantro_ctx {
  * @frmsize:	Supported range of frame sizes (only for bitstream formats).
  * @postprocessed: Indicates if this format needs the post-processor.
  * @match_depth: Indicates if format bit depth must match video bit depth
+ * @stride_align: Byte alignment of the line stride written by the decoder
  */
 struct hantro_fmt {
 	char *name;
@@ -296,6 +297,7 @@ struct hantro_fmt {
 	struct v4l2_frmsize_stepwise frmsize;
 	bool postprocessed;
 	bool match_depth;
+	u8 stride_align;
 };
 
 struct hantro_reg {
diff --git a/drivers/media/platform/verisilicon/hantro_av1.c b/drivers/media/platform/verisilicon/hantro_av1.c
index 2e79de145f48..d83a182f8a28 100644
--- a/drivers/media/platform/verisilicon/hantro_av1.c
+++ b/drivers/media/platform/verisilicon/hantro_av1.c
@@ -413,13 +413,13 @@ int hantro_av1_prepare_run(struct hantro_ctx *ctx)
 	/*
 	 * The frame size comes from userspace. The decoder writes a frame of
 	 * that size, upscaled to upscaled_width, into buffers that are made
-	 * for the CAPTURE format, so the frame has to fit in that format. As
+	 * for the reference format, so the frame has to fit in that format. As
 	 * the format is within the limits of the decoder, this also keeps the
 	 * frame height in the range the tile column buffers can be sized for.
 	 */
-	if (ctrls->frame->frame_width_minus_1 >= ctx->dst_fmt.width ||
-	    ctrls->frame->frame_height_minus_1 >= ctx->dst_fmt.height ||
-	    ctrls->frame->upscaled_width > ctx->dst_fmt.width)
+	if (ctrls->frame->frame_width_minus_1 >= ctx->ref_fmt.width ||
+	    ctrls->frame->frame_height_minus_1 >= ctx->ref_fmt.height ||
+	    ctrls->frame->upscaled_width > ctx->ref_fmt.width)
 		return -EINVAL;
 
 	ctrls->film_grain =
diff --git a/drivers/media/platform/verisilicon/hantro_v4l2.c b/drivers/media/platform/verisilicon/hantro_v4l2.c
index 8d9545423c65..d6e5834e39ab 100644
--- a/drivers/media/platform/verisilicon/hantro_v4l2.c
+++ b/drivers/media/platform/verisilicon/hantro_v4l2.c
@@ -141,8 +141,9 @@ hantro_set_reference_frames_format(struct hantro_ctx *ctx)
 	ctx->ref_fmt.height = ctx->src_fmt.height;
 
 	v4l2_apply_frmsize_constraints(&ctx->ref_fmt.width, &ctx->ref_fmt.height, &fmt->frmsize);
-	return v4l2_fill_pixfmt_mp(&ctx->ref_fmt, fmt->fourcc,
-				   ctx->ref_fmt.width, ctx->ref_fmt.height);
+	return v4l2_fill_pixfmt_mp_aligned(&ctx->ref_fmt, fmt->fourcc,
+					   ctx->ref_fmt.width, ctx->ref_fmt.height,
+					   fmt->stride_align ?: 1);
 }
 
 const struct hantro_fmt *
@@ -364,8 +365,9 @@ static int hantro_try_fmt(const struct hantro_ctx *ctx,
 
 	if (!coded) {
 		/* Fill remaining fields */
-		v4l2_fill_pixfmt_mp(pix_mp, fmt->fourcc, pix_mp->width,
-				    pix_mp->height);
+		v4l2_fill_pixfmt_mp_aligned(pix_mp, fmt->fourcc, pix_mp->width,
+					    pix_mp->height,
+					    fmt->stride_align ?: 1);
 		if (ctx->vpu_src_fmt->fourcc == V4L2_PIX_FMT_H264_SLICE &&
 		    !hantro_needs_postproc(ctx, fmt))
 			pix_mp->plane_fmt[0].sizeimage +=
diff --git a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
index 614d54e3a8ef..1248f9086ff1 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
@@ -330,10 +330,11 @@ static const struct hantro_fmt rockchip_vpu981_dec_fmts[] = {
 		.fourcc = V4L2_PIX_FMT_NV12_4L4,
 		.codec_mode = HANTRO_MODE_NONE,
 		.match_depth = true,
+		.stride_align = 16,
 		.frmsize = {
 			.min_width = ROCKCHIP_VPU981_MIN_SIZE,
 			.max_width = FMT_4K_WIDTH,
-			.step_width = MB_DIM,
+			.step_width = 8,
 			.min_height = ROCKCHIP_VPU981_MIN_SIZE,
 			.max_height = FMT_4K_HEIGHT,
 			.step_height = MB_DIM,
@@ -343,10 +344,11 @@ static const struct hantro_fmt rockchip_vpu981_dec_fmts[] = {
 		.fourcc = V4L2_PIX_FMT_NV15_4L4,
 		.codec_mode = HANTRO_MODE_NONE,
 		.match_depth = true,
+		.stride_align = 16,
 		.frmsize = {
 			.min_width = ROCKCHIP_VPU981_MIN_SIZE,
 			.max_width = FMT_4K_WIDTH,
-			.step_width = MB_DIM,
+			.step_width = 8,
 			.min_height = ROCKCHIP_VPU981_MIN_SIZE,
 			.max_height = FMT_4K_HEIGHT,
 			.step_height = MB_DIM,
@@ -359,7 +361,7 @@ static const struct hantro_fmt rockchip_vpu981_dec_fmts[] = {
 		.frmsize = {
 			.min_width = ROCKCHIP_VPU981_MIN_SIZE,
 			.max_width = FMT_4K_WIDTH,
-			.step_width = MB_DIM,
+			.step_width = 8,
 			.min_height = ROCKCHIP_VPU981_MIN_SIZE,
 			.max_height = FMT_4K_HEIGHT,
 			.step_height = MB_DIM,

-- 
2.55.0


