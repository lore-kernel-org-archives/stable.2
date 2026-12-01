Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138828;
	b=Z4MWjMMsa6NAU0nR+8UTxEbpXh+T3O/R+FlQe4lvYNqmit8WFzLFYBhB+qzQ+/raqL8g
	 6AawHaZVZO5iw081dXIih1lwEfG2CV38rtUsC3y4X2w/47SeU1jYmOw0JJfeyRHrnj2Wg
	 H3D2843Ijp1jvAcfbLE6qU+Ltm/Cs9mso6Lx51v5+8U7yXJCIEysXZbeiwQ+hMtcWZNEZ
	 bHU3zuE70DD2IpwCg2JxdSPX7bKke5LvtZT2+sqjdHGDxoSHNTHxSrgSIZYIZwbQiP+aP
	 keqBrMznWSbXQ2o9/bu44B/bQyM8SvwJg5vOe4bKzjHdC40LizJFcgr3m395kUBPkPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138828;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ky4j0NeT2QKgV23Z4WfBCfP44Ms8zBRAUXp09hZDcPw=;
	b=LHvSSUkTaogLdBkf/A3+EBMYnXBsF3zH9OliuY4ITjKear1BzDuW85FlN7t6vKlMUBD0
	 6W5ODYG1Q/CZ0F8+Mng6KVjC50JzhUB8WDXUMZisC83EW20SVBc0Ef9YkPBpcv3Aij7YU
	 1uGKnENyi18gBiJEc/sisX7ie9ewYXN43OXTNYriXx/MgFyZV4TFTez/te/zwPA2acUoM
	 1BQUFt25WdHylYa1WG7sY227r4Fsj6ohN1008cXLnhbi+Pdhiz+9oUeNxonMmGBx8zg7+
	 iTJjef5WM2Sfb1cx5U4SijyXGOSma2NrgZTDwsC7e/FzmLj9S742oQO8FhHtWH3GuEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekFIkff8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7B9606A32A;
	Tue,  1 Dec 2026 15:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekFIkff8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796138827;
	b=D9rnvUucUZviN3q38sLCrXoWMWQZrI230zbB1TKIVui0cuXzqmD3p4vLx/NP/hTha27O
	 pXloMBe9iSPcPGacTDBWSE+eUC2pDxXSX8bteK5dz+LzQwhtoC2PeKOFaOrAFRG5YBHAm
	 85maHsZwh8++douNoFbjocSFMUfN/c56SXTYfxltsqtGOJgREIPWzOb0pqjxXujrT2E4L
	 Kv2ZDCZKqAZXvDm+TGuYr6WuPwxqJVnMDDTGUp8aMHPsRX54nn6TxKVbFMW6cBlqLvpMw
	 XpHYxpXidX6IJSzaMOZ1m0ba1YF/YL1nz/wiot6ezNdylPHKBmnAi1zeyGHVMNL5XhA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138827;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ky4j0NeT2QKgV23Z4WfBCfP44Ms8zBRAUXp09hZDcPw=;
	b=P0Fz2BfQf7szoK5/KenWNNTxQRg9+28m7SxjBG2fL3TeoRnztKNjVlyq48paSubbwgIZ
	 ToZt66NgfSOJPYpynwiVlVU9E5VfaiDNMHaRZVzG9fHq+xBjteBAYO0o0OqecU1WEu12T
	 NvhaM8lL9CeyVb0V5+ICyLH78I+WFek1YW90crhht4T8qm5OdDObOg7bZihAGMM1BsIaX
	 So8tz5b9YAFU3hUwfuQuc65G441W/R/MRQRtDPv9OqI2LsOpFCrJHZg1SV73EskZxt0Se
	 J3AaHEWwv1MQlRZWwYprhhwe8StM0WTKumawAATEOC+Ob0nb4uau5jWprfbB973qxKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 79F931F0089B;
	Tue,  1 Dec 2026 15:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796138827;
	bh=ky4j0NeT2QKgV23Z4WfBCfP44Ms8zBRAUXp09hZDcPw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ekFIkff87R5zMelo5vYgTtYPrpmQOlrxEtpcucXPgjr9tisgr0dKU4/rzabf+gZpg
	 8Euwh9XVW6Hh+RASFct9CEn7FdsOseXs8vp98c2AbAxBVieXrx0XpUcOu0/chPGe6T
	 UguV4ywQE+zlmhgABAkxmvfzeXfWEbqcES8gqsHj1v7orGAdKc210YT74FD2MaGn4r
	 N7OKi4Z8CB2s+w0IOGbthYnqIeZhO4OMGDrHzHzAxJzrA3swDhc88bhHm9s+P6f6pn
	 4uHe6zAyo/WhFIMVcLVJHiglvrER1Fhkv6FcLS9wwdy7BNiBN31Rk+wNtDPs5Q5vKJ
	 rqHTlH3KE3b2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F0DE04EE66;
	Tue,  1 Dec 2026 15:26:57 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 15:27:00 +0000
Subject: [PATCH 4/5] media: staging: cedrus: h265: fail the job when the
 bit reader times out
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
Message-Id: <20261201-b4-cedrus-bitreader-v1-4-678ded51faf1@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796138816; l=3882;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=4MDbdzEEv6maD3l3XBWBVCpbzc0WAaojv6piD6XP+Kw=;
 b=KuRAcIjiTq3VWapSj31kNmz8uHwWNCG18kU1Q/31pFI1qEXe5GrJklRad/oxsYzxoxx4ma0Jw
 oSsyn4t8HatDF9bVe6PqmULBK0VLv77h8PZz3lF4KVnaTd0u+hlrVqc
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

From Dmitry Osipenko's v1 [1], as Jernej asked [2].

cedrus_h265_skip_bits() logs a timeout and goes on, and
cedrus_h265_show_bits() ignores it, so the slice is set up from a wrong
position. Return -ETIMEDOUT from both and fail the job.

Fixes: 91db7a3fc7fe ("media: cedrus: Fix endless loop in cedrus_h265_skip_bits()")
Fixes: e9120e76a6f7 ("media: cedrus: hevc: Fix offset adjustments")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20220914150105.209484-1-dmitry.osipenko@collabora.com/ [1]
Link: https://lore.kernel.org/all/1733932.VLH7GnMWUR@kista/ [2]
Suggested-by: Jernej Skrabec <jernej.skrabec@gmail.com>
Co-developed-by: Dmitry Osipenko <dmitry.osipenko@collabora.com>
Signed-off-by: Dmitry Osipenko <dmitry.osipenko@collabora.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/staging/media/sunxi/cedrus/cedrus_h265.c | 37 ++++++++++++++++++------
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_h265.c b/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
index 44539936b550..a00d7bc705c3 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
@@ -237,7 +237,7 @@ static void cedrus_h265_pred_weight_write(struct cedrus_dev *dev,
 	}
 }
 
-static void cedrus_h265_skip_bits(struct cedrus_dev *dev, int num)
+static int cedrus_h265_skip_bits(struct cedrus_dev *dev, int num)
 {
 	int count = 0;
 
@@ -248,23 +248,32 @@ static void cedrus_h265_skip_bits(struct cedrus_dev *dev, int num)
 			     VE_DEC_H265_TRIGGER_FLUSH_BITS |
 			     VE_DEC_H265_TRIGGER_TYPE_N_BITS(tmp));
 
-		if (cedrus_wait_for(dev, VE_DEC_H265_STATUS, VE_DEC_H265_STATUS_VLD_BUSY))
+		if (cedrus_wait_for(dev, VE_DEC_H265_STATUS, VE_DEC_H265_STATUS_VLD_BUSY)) {
 			dev_err_ratelimited(dev->dev, "timed out waiting to skip bits\n");
+			return -ETIMEDOUT;
+		}
 
 		count += tmp;
 	}
+
+	return 0;
 }
 
-static u32 cedrus_h265_show_bits(struct cedrus_dev *dev, int num)
+static int cedrus_h265_show_bits(struct cedrus_dev *dev, int num, u32 *val)
 {
 	cedrus_write(dev, VE_DEC_H265_TRIGGER,
 		     VE_DEC_H265_TRIGGER_SHOW_BITS |
 		     VE_DEC_H265_TRIGGER_TYPE_N_BITS(num));
 
-	cedrus_wait_for(dev, VE_DEC_H265_STATUS,
-			VE_DEC_H265_STATUS_VLD_BUSY);
+	if (cedrus_wait_for(dev, VE_DEC_H265_STATUS,
+			    VE_DEC_H265_STATUS_VLD_BUSY)) {
+		dev_err_ratelimited(dev->dev, "timed out waiting to show bits\n");
+		return -ETIMEDOUT;
+	}
 
-	return cedrus_read(dev, VE_DEC_H265_BITS_READ);
+	*val = cedrus_read(dev, VE_DEC_H265_BITS_READ);
+
+	return 0;
 }
 
 static void cedrus_h265_write_scaling_list(struct cedrus_ctx *ctx,
@@ -433,8 +442,10 @@ static int cedrus_h265_setup(struct cedrus_ctx *ctx, struct cedrus_run *run)
 	u32 pic_order_cnt[2];
 	size_t slice_bytes;
 	u8 padding;
+	u32 bits;
 	int count;
 	u32 reg;
+	int ret;
 
 	sps = run->h265.sps;
 	pps = run->h265.pps;
@@ -546,9 +557,15 @@ static int cedrus_h265_setup(struct cedrus_ctx *ctx, struct cedrus_run *run)
 	if (slice_params->data_byte_offset == 0)
 		return -EOPNOTSUPP;
 
-	cedrus_h265_skip_bits(dev, (slice_params->data_byte_offset - 1) * 8);
+	ret = cedrus_h265_skip_bits(dev, (slice_params->data_byte_offset - 1) * 8);
+	if (ret)
+		return ret;
+
+	ret = cedrus_h265_show_bits(dev, 8, &bits);
+	if (ret)
+		return ret;
 
-	padding = cedrus_h265_show_bits(dev, 8);
+	padding = bits;
 
 	/* at least one bit must be set in that byte */
 	if (padding == 0)
@@ -561,7 +578,9 @@ static int cedrus_h265_setup(struct cedrus_ctx *ctx, struct cedrus_run *run)
 	/* Include the one bit. */
 	count++;
 
-	cedrus_h265_skip_bits(dev, 8 - count);
+	ret = cedrus_h265_skip_bits(dev, 8 - count);
+	if (ret)
+		return ret;
 
 	/* Bitstream parameters. */
 

-- 
2.55.0


