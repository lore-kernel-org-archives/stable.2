Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796075595;
	b=JgwQP6kizPKF5NsnzAADYu7Q8GtbpnQiqepBYz/wJJwk09VGGXeXXXBtD2mCnX5ht1OH
	 NHItwAsQYj8+AEh61fYK+EhPKmS7P8doD/DZ9VKLI7hPz3+p1meg0KAUo+KhS/u4G5uhu
	 d27QVK+BYeN+/LiwYmJuaIQGTKV4LLFKJssGMS7pCfMB6M4xxoMN7H4Zkat34o2sYH3ok
	 eHXq/Vds58CfjrCi6V2N3/dBI7lRGgLoaQ6VEXsHLkEI77DTpw/y6+Bts+pCnFRYPA4Q1
	 ah39KJNFnmSs4q4gGaceUzeIHZdI0bMY6fKrKkk1oS2eprwxxkeBxGMzKyfylCBdeSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075595;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sLCcqxZCQCfTlvx4K5sC51XLPPZay2r7AvD+5DuLu1k=;
	b=SNhrMtQVetHsPNYwZoBmd1QiyTSpk5vkQ8bs88Qg5/aStQWqOPVLK4hL/OIrbxhXSh+m
	 x0e1orLBXpGw+Wa2gutAAEwcT1ojumz0UKCScjSvZJzbKad/bmm30KHn5nS8C7rxi6kz4
	 rnywofwTrHKgYTT2tIzcPSAodmrvDYsIW/0GC5IUjLlqmWzEzCSaPSSGLIUwslT23sKJK
	 cwiU5N+nrXhjstCZKkpKfqO2sXVg3KvzqJUtR4RNB/VrvpTnRrbZ0qgvlhWda5uCjTx72
	 ZweBQjcOvPzhg3x123A9Pvxhn8vilzNdyrE2GDA1xdM+CO7gcaSqXr0nJC7YaY4I3cA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQohX5BY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EC0606A331;
	Mon, 30 Nov 2026 21:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQohX5BY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796075595;
	b=ABlG4e8EAbG+UBR6W/bWVpDZApn+dFXVEKzoFdTo9+xcnOLkHOdlG0yEFlsx/c7xpAu2
	 Of8nG2hWbNjJw6zUTja+MGQf982lwK9y9GZ8EdK+iKlE26nhWPB/vVPfb2m/qyKFBRDZv
	 ra+QLRWAwXjjKtr9Yu77lpkzEcJdnZZr6rBmrqDYmsTKdMVbRW8mFPLfRWqPhu4yioX77
	 jTMCWInBP9n7MUNp11P+r2vGYPVwU01goLGxONrDoysuVjvQqzIvfQipJcKvnI7JY5h8J
	 DNgA8cvxyaZWIebDFV6wyujTpAJDyTleBf7CcrZl7Pymd7J3Ja3s/VmKFCa157DxgNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796075595;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sLCcqxZCQCfTlvx4K5sC51XLPPZay2r7AvD+5DuLu1k=;
	b=oOnFy7OGagXlKKOBWyY4eDwrzuRf3rE2nSMqaJm1uD48cgXc8g5YndotZQOWZl8NOvBZ
	 HKmuyssqcAB873p5a8ZFYkkDY/Z2wIH36N+fTWoCyGngRhzSrph0rsCVzdE3Y23rjxlJp
	 hvJoEg7c+/NCEKx23CK0MxAdUfhtc+478VR5WZLEEpAdMh47Azr/giUqsuV5Cp3HCB2ld
	 gcjXu7zPOlRDDYX0oTl9iUpHdpNKjC9XleUPbZEXGlCWGPbD/J3Vgv0+B02ob7q8nwBCN
	 bav2EBBhY2897+ng/CAZbJ9OZsw3GKc6kJIV11ylE+Eq8QN68cHO4O2SFErmzYUfc1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 816811F00924;
	Mon, 30 Nov 2026 21:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075595;
	bh=sLCcqxZCQCfTlvx4K5sC51XLPPZay2r7AvD+5DuLu1k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nQohX5BYdPoviu6BQXooBS8QH0rtDFrcRwI7R2+5UEO9cvrNH4YZSfuSd2RkdBZ/l
	 lmQwxnCTPYYsGCLpJqkot+I8N92txy7Hd/Chggba1ueslmaxZK4E8+Zq1l/xtmk3jS
	 BjRW7FXHrijkiN9Rj5GB603o8SYiJUncM4OHdc4mLGnKFZvHsCFfRPdGC20WLaGmhN
	 peDz89E/+HZr8OxlvM7reSazDDrP4JOmwmEVTdHt0e3BRfsoUude2TGo84KvZEI7UZ
	 eyBOCQQC2RJKVRMd1nPCrGjiX01/bRBaCaGSZX+FRxSUHSX+MFj7I97foPxEzU+t2q
	 R9/WEMj/7rpyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 087EB4EA31;
	Mon, 30 Nov 2026 21:53:04 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 21:53:03 +0000
Subject: [PATCH v3 2/5] media: verisilicon: Set need_postproc before
 resetting the CAPTURE format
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
Message-Id: <20261130-hantro-fixes-v3-2-5324f239c22e@gmail.com>
References: <20261130-hantro-fixes-v3-0-5324f239c22e@gmail.com>
In-Reply-To: <20261130-hantro-fixes-v3-0-5324f239c22e@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Andrzej Pietrasiewicz <andrzej.p@collabora.com>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075583; l=1943;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=mJbsEGfoGFudE5XICZ/fFq1aPhbQR8B+vDLhcqNk6N8=;
 b=b8d09seCMttg9k8ZP0Xzi/LYkOIt1RPJ49XOx75j8YGcAW1uKcoFkdlA5my2eKFcmUNmA7BXs
 DxcdfdIEsQZBhRCb9IFJje29f7HevaFTS1waY8nYBVmNLz5CBjJWm/A
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

hantro_reset_raw_fmt() sets bit_depth and need_postproc only after
hantro_set_fmt_cap(), so hantro_try_fmt() sizes the format with the old
values: after AV1 film grain is turned off, the CAPTURE buffers lack the
motion vector area. Set them first and restore them on error.

Fixes: 80c7373a456e ("media: verisilicon: Conditionally ignore native formats")
Cc: stable@vger.kernel.org
Reviewed-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_v4l2.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_v4l2.c b/drivers/media/platform/verisilicon/hantro_v4l2.c
index 8d9545423c65..bf5f608bdbe8 100644
--- a/drivers/media/platform/verisilicon/hantro_v4l2.c
+++ b/drivers/media/platform/verisilicon/hantro_v4l2.c
@@ -449,6 +449,8 @@ hantro_reset_raw_fmt(struct hantro_ctx *ctx, int bit_depth, bool need_postproc)
 {
 	const struct hantro_fmt *raw_vpu_fmt;
 	struct v4l2_pix_format_mplane raw_fmt, *encoded_fmt;
+	bool old_need_postproc = ctx->need_postproc;
+	int old_bit_depth = ctx->bit_depth;
 	int ret;
 
 	raw_vpu_fmt = hantro_get_default_fmt(ctx, false, bit_depth, need_postproc);
@@ -465,14 +467,17 @@ hantro_reset_raw_fmt(struct hantro_ctx *ctx, int bit_depth, bool need_postproc)
 	hantro_reset_fmt(&raw_fmt, raw_vpu_fmt);
 	raw_fmt.width = encoded_fmt->width;
 	raw_fmt.height = encoded_fmt->height;
+
+	ctx->bit_depth = bit_depth;
+	ctx->need_postproc = need_postproc;
 	if (ctx->is_encoder)
 		ret = hantro_set_fmt_out(ctx, &raw_fmt, need_postproc);
 	else
 		ret = hantro_set_fmt_cap(ctx, &raw_fmt);
 
-	if (!ret) {
-		ctx->bit_depth = bit_depth;
-		ctx->need_postproc = need_postproc;
+	if (ret) {
+		ctx->bit_depth = old_bit_depth;
+		ctx->need_postproc = old_need_postproc;
 	}
 
 	return ret;

-- 
2.55.0


