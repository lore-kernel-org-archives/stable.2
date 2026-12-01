Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138826;
	b=4hqPQc80twipyhVJz5CS1zxamAdr8IqbG2AiT1M41OK24UkKQPc+cgBbX4FiLomKaQNu
	 UsPO2/1As8PWbX8/d+a3kRJz4I50YVCrS3Cz5v+fMpE/KBtmC3+jptZ4LkU3tEjQBeeB6
	 s9pV52aG7f13kpzwKaaBpO421ENziOzPWCCz+BGbzy3RNX9hM1yOsmaB8SYNCRZUvpRSD
	 Njfr6JPtiiDngBrOMEXPOfDOJqXa+2DGXRjp67cOQfUE2ydMPljd+POOS5hUkxTj462tM
	 G4kB9ZOY9u7pRsDQHMSuVnWUig+s9h2ZCxIoPcn3XB2XzwiJyI2NCAH+1Nw0MVNGJTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138826;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z0l78lr46tAN0jyx6LQ/1Kb7OhFkUtVPfBBt5/vnY0Q=;
	b=wYAEZUo6WTxXeWyLyyO9oP5J2LUKhEJOyQFA+6/D/tJ6VSiYgWcblnCcf/zD+s/0S8NK
	 Z2bbrfst9jVegXp6hjHYPjrhs6yzeiKut46FNeybqxLtvk2X/Wo+mVOCDk2bi97uxWbpm
	 S/HVmw+Hd1b0Gx9lr41KszZQyVmuebg4zQBtvA3a0n8AX556i5Ao+eazfBqDnJyecbt89
	 82vh/5/9/3arBeqZTsNLuWRuJ9o2+PRxujiDRbumMhcCdDQdjGT76l4XWtY1Pr1SCrjDb
	 QUzsUqLEg1f0IfonJ+XjLp7OjgYGOzXhpd6x78UqJAeo+JABTGdQvCALSB/IwIV/EKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXmaNgpB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D2F606A32E;
	Tue,  1 Dec 2026 15:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXmaNgpB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796138825;
	b=k5q1Xf9C6TsTJLL/dQ5ZbS0D+ZwgZW02+kmXVazta1Qm8sLhtAenVMg6BIR4IJQruAcq
	 dnDTiN9jNXY9liYu3tIrALMcW5rH4XSh7zOBd8PmQ66fnGt46CZn9Zc3kp7u9OaXZZJWl
	 55TIjGWmKMtR23Gp7bg35wscEwfCdxKRp6txhKwAvr1E/twRRnBuNYOWHxNZQFidLCnDb
	 j/tVLHWrrh6yYDMn63Da+kV/0D6Gm4htXlpFo5uKZPyZuxohbZngufGR38plczByn9Sms
	 VcbvxMxGKUAcLBzY7zjOAzJB6sGBW8jneRGnG48pH6Zbhy5yilLDUwpDSibbmc5ZTYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138825;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z0l78lr46tAN0jyx6LQ/1Kb7OhFkUtVPfBBt5/vnY0Q=;
	b=0ISgTGUQPPqmMohXjIwU3Voob+OgtkLT0Y//fXbDJfZAaWpB9tCZqoOkDH0a59rjS2V6
	 S4/Zrc9uAA3yj6yN/R7PEZG0K663Mad/QajjeTBLXtCUZm7HDcwIAM1F+tm9xtqC354Iw
	 IvFNek21vJekTNePf6bki3CAIuNHAA5Jpoz0XbO0eUe+SRo11VBVFYzeIXJYLGAObG85n
	 lSDIn5LWuTri5Goc15bg+aASFnC1LmvlvG8tRg8Bcslt4fOa0pfVfLuuBZDSsE4Kea2P3
	 tSxxFXPJieuGYGxwIxDkhfnnetFQGmsdwKO0ZP2z8JZrAMG22+Z8sj6Zidd5vRp6Asw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 065AA1F000C1;
	Tue,  1 Dec 2026 15:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796138825;
	bh=Z0l78lr46tAN0jyx6LQ/1Kb7OhFkUtVPfBBt5/vnY0Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MXmaNgpB/2GFe0EiR8jI0WqWUwTeigjKqSY5JHedKY4tRaDknbvRjexKvD/MK52AS
	 n4BFYyyuu1UOWQ9k0Z6pgzUN7vHm2JM5GHSQapyosPkLgfubNasBG26dpa3abY886y
	 2XxDH7yVaGaKlvkhCvX+RAJjYqsBlO3pnbFFlAPKiPBRYQKlFAa/tDrzhXIvaQy1/O
	 JLatrfUkqp4L1+9lZisK3dT8BL75TzyXM/w5lt9HTv84snEh1OcQF2grSEr4Nh9057
	 txirYToe1Tx5oVuDZltf8UUT0aIrJzzJ00HhBkbSYqBM3ncwfg0ERUlX+1c1tafMTF
	 VBtlYtoWqnTlA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 818144EE3F;
	Tue,  1 Dec 2026 15:26:57 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 15:26:57 +0000
Subject: [PATCH 1/5] media: staging: cedrus: h264: bound the wait for the
 bit skip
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
Message-Id: <20261201-b4-cedrus-bitreader-v1-1-678ded51faf1@gmail.com>
References: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
In-Reply-To: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
To: Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796138816; l=3458;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=CsJ++nqTkpy9Djep2DaoSeJdm8taMvSxbW9ar0q6VwQ=;
 b=Fls518uxgYLCPy5drLn1h4EqL+P4oCllCJNbnSGnPrUVCx104IOwv0UXKo5bCNVwHH1HspcP8
 Rq9eWHOitYdA+TaqFaEKMl2OCN4lnw0i8tXVAHjuCNzuBFprDS5xohB
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

cedrus_skip_bits() polls the VLD busy bit without a limit. If the
bitstream engine does not go idle, device_run() spins forever with
req_queue_mutex held. Use cedrus_wait_for() as the H.265 code does and
fail the job on a timeout.

Fixes: 61ad123318c2 ("media: cedrus: Fix decoding for some H264 videos")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/staging/media/sunxi/cedrus/cedrus_h264.c | 28 +++++++++++++++---------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_h264.c b/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
index e7a3bfbc3531..c683f1261da7 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
@@ -6,7 +6,6 @@
  * Copyright (c) 2018 Bootlin
  */
 
-#include <linux/delay.h>
 #include <linux/types.h>
 
 #include <media/videobuf2-dma-contig.h>
@@ -346,7 +345,7 @@ static void cedrus_write_pred_weight_table(struct cedrus_ctx *ctx,
  * rare cases frame is not decoded correctly. However, setting offset to 0 and
  * skipping appropriate amount of bits with flush bits trigger always works.
  */
-static void cedrus_skip_bits(struct cedrus_dev *dev, int num)
+static int cedrus_skip_bits(struct cedrus_dev *dev, int num)
 {
 	int count = 0;
 
@@ -356,15 +355,21 @@ static void cedrus_skip_bits(struct cedrus_dev *dev, int num)
 		cedrus_write(dev, VE_H264_TRIGGER_TYPE,
 			     VE_H264_TRIGGER_TYPE_FLUSH_BITS |
 			     VE_H264_TRIGGER_TYPE_N_BITS(tmp));
-		while (cedrus_read(dev, VE_H264_STATUS) & VE_H264_STATUS_VLD_BUSY)
-			udelay(1);
+		if (cedrus_wait_for(dev, VE_H264_STATUS,
+				    VE_H264_STATUS_VLD_BUSY)) {
+			dev_err_ratelimited(dev->dev,
+					    "timed out waiting to skip bits\n");
+			return -ETIMEDOUT;
+		}
 
 		count += tmp;
 	}
+
+	return 0;
 }
 
-static void cedrus_set_params(struct cedrus_ctx *ctx,
-			      struct cedrus_run *run)
+static int cedrus_set_params(struct cedrus_ctx *ctx,
+			     struct cedrus_run *run)
 {
 	const struct v4l2_ctrl_h264_decode_params *decode = run->h264.decode_params;
 	const struct v4l2_ctrl_h264_slice_params *slice = run->h264.slice_params;
@@ -377,6 +382,7 @@ static void cedrus_set_params(struct cedrus_ctx *ctx,
 	unsigned int pic_width_in_mbs;
 	bool mbaff_pic;
 	u32 reg;
+	int ret;
 
 	cedrus_write(dev, VE_H264_VLD_LEN, slice_bytes * 8);
 	cedrus_write(dev, VE_H264_VLD_OFFSET, 0);
@@ -411,7 +417,9 @@ static void cedrus_set_params(struct cedrus_ctx *ctx,
 	cedrus_write(dev, VE_H264_TRIGGER_TYPE,
 		     VE_H264_TRIGGER_TYPE_INIT_SWDEC);
 
-	cedrus_skip_bits(dev, slice->header_bit_size);
+	ret = cedrus_skip_bits(dev, slice->header_bit_size);
+	if (ret)
+		return ret;
 
 	if (V4L2_H264_CTRL_PRED_WEIGHTS_REQUIRED(pps, slice))
 		cedrus_write_pred_weight_table(ctx, run);
@@ -503,6 +511,8 @@ static void cedrus_set_params(struct cedrus_ctx *ctx,
 		     VE_H264_CTRL_SLICE_DECODE_INT |
 		     VE_H264_CTRL_DECODE_ERR_INT |
 		     VE_H264_CTRL_VLD_DATA_REQ_INT);
+
+	return 0;
 }
 
 static enum cedrus_irq_status
@@ -562,9 +572,7 @@ static int cedrus_h264_setup(struct cedrus_ctx *ctx, struct cedrus_run *run)
 	if (ret)
 		return ret;
 
-	cedrus_set_params(ctx, run);
-
-	return 0;
+	return cedrus_set_params(ctx, run);
 }
 
 static int cedrus_h264_start(struct cedrus_ctx *ctx)

-- 
2.55.0


