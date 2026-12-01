Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138832;
	b=dQ7oogx73N99RE1he6zZiYDHv9+5E0EX8/24EJ7KYIX8IYuj/X04cv/B/fV9rgM29NDS
	 Abk/Efgz7rlT5+N+WfXh8OTaeUxrJinRT1Y8s1R4UHllUfB2Yb2U9D387tc88K6cai+zJ
	 Cu7IcE3xwcUdTl9djpGrgRSxI9yZTRLjqQm+A18AcGiyjeryRa1KlpVCgNrMLXctxD7DC
	 fGvypOZzlVVX+hajXpCNGLEsdf3C46a1qmM0eC4E9Ee5uejfsCRaZ2T5fSF0xPu1o/U80
	 i7wbeMjeZonGasEGXg/Paiv7eu6rBBOYN2BMG3TTq4HemO2RgRwh/JfZGNR++T4znYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138832;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lQbT6TequJ67/bEHRgMLhrYjfEt/ES4OfkL6xJ2rZm8=;
	b=x6nbQ+MXl9MxbSsTZVNhxLp2PX78cyLqHY0Lljr/Evtf6Fdo2A19fQAf1Hfu71JURH6o
	 3mQ1SNxRZSv6lO2V4ywmxZ9vBW0hLNQm5xxedPIrn/KgAXF+syci9X7XvbaTAWKk42hyy
	 GZMSjcEAyEXKUwtv2PxBqE0UxQRxeJ43isOOerT671E93SzWKhkqy3ll6V20PsXH2ZuMK
	 52geZk1sZpCdW9+qe92jpz/6kElQNYNJR8gQZ5lGzTCYclCggeBnCyvGLDDBojK0tJf5+
	 GbJg9rrjzAakODFg8NVCDGjvpg2zTL74MBLjDdkPGOc7I7/CtJK7/7V1s0fTRHemw2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MOTlDmcE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD901606A32E;
	Tue,  1 Dec 2026 15:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MOTlDmcE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796138832;
	b=gtsFQIijNwKhcGUgwDD5s4IflmVrIvSwT4cKCMtVafeDCAl9MvP+FCcx4vmZIGkGe69h
	 AA9tpyt4G15YHcR3O384IIMv/jdmkZt9TqBKOnqbDPVWmm6qlI66xLmJdgFIMp+OVo2Ld
	 p2SZkDqsL2BObQWsmMVobKZHCqXJYJFk3J+2cjrEWEZrvGhhfEBh/hbyyWtGZ2TBCjX4C
	 bLMb1phfiV7UW1wX3qWay87rccXmzsxLX0YUvP/JAG+0P4AUAQUHBB3vZ5hQfoQ9gMjzM
	 ynb87GK9T6Ej0Hj4naTKdyyY3tSPqtEASJUhDSvt1GiasjQoLN2Xv3tTGEd/LYooH/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138832;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lQbT6TequJ67/bEHRgMLhrYjfEt/ES4OfkL6xJ2rZm8=;
	b=W24KC9IKCLClsBUeAFzipmDfBffAK5g9NUlVsVWOhkJGj+qRjW21A+0O07j2x+zE605z
	 Y+39ZDpPhG8I0mfIljlZYMnXRDoCifHVZe4beDkx249jCInmKBpUulEf2zxRjWAQRMUYh
	 miocpGrU0LWYd/Fqi8azwTnjKnhhc9S7uMzMVAXZ1D4Q37VgfzjzXjmYNfaqdPAjfig8C
	 gks/hG0XamufvTWGfcWSe596D9WA/Hu25cgES7EBu3aTQk7zduVbfcpqv7KgNLFaG2S4F
	 trp9zH11lFd0F1dGFOmOQ1z57+lHrrOFUZ9B/QZXb0d9YRaDSHT0irtDbZXSAPDd8tw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 15BA11F00899;
	Tue,  1 Dec 2026 15:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796138832;
	bh=lQbT6TequJ67/bEHRgMLhrYjfEt/ES4OfkL6xJ2rZm8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MOTlDmcEFACo1YMaYnCTuAPIHsGN5sIk8XeMaI5Fs08jm8EgqbafCbxJlS1X67O+s
	 D/iJnWMlXMOKV4wykpuaGVtpjFxD8Xjgjl+A7PhbqqMEAfDEhwd7HLVUzrpK7MVhk5
	 eYtfUFeRFO3SRivJuyFUqVbHJ5pAcz3Hjqka+w4kGYCOpnEDw7jxzr+PhYCM26lO6v
	 L4hASrqBApw3mnRMNaOyEx8pyugmJTYXSySo3YDZYN0FgU+jLVa08k2IqFtFInCUVc
	 gvp8NvR7zGGnXLW8tzAZIMDNZqVc9Tpjmc7IF0ztte0G/p2Yay2nnXxG9+otfiAtvf
	 8Ya80KUNhmvYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1EBBB4EE6A;
	Tue,  1 Dec 2026 15:26:58 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 15:27:01 +0000
Subject: [PATCH 5/5] media: staging: cedrus: vp8: fail the job on a bit
 reader timeout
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
Message-Id: <20261201-b4-cedrus-bitreader-v1-5-678ded51faf1@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796138816; l=9040;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=/bgQxqzIUM8UC3an05hDaY8pNl8cGNKsMYMKngsqjeU=;
 b=iqjjUQsIG0A0iBgwuk3xYFnszMYKpQ5mrInIsdktEU0gJM80of8TmxHiWS44mn+qzvvaK2na8
 1W2G9cNzbE4DcMuHPe9om9lGXrhT359qPyHpKQzgqjJzYldClfrWQre
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The VP8 header parser ignores bit reader timeouts and decodes the frame
from a wrong position. Stop reading after the first timeout and fail
the job.

Fixes: 3c39a16d30d8 ("media: cedrus: Add support for VP8 decoding")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/staging/media/sunxi/cedrus/cedrus_vp8.c | 159 ++++++++++++++----------
 1 file changed, 91 insertions(+), 68 deletions(-)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_vp8.c b/drivers/staging/media/sunxi/cedrus/cedrus_vp8.c
index bb32232d37ff..b5ae9a2f9d96 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_vp8.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_vp8.c
@@ -433,87 +433,101 @@ static const u8 k_mv_entropy_update_probs[2][V4L2_VP8_MV_PROB_CNT] = {
 	  254, 254, 254, 254, 254, 251, 251, 254, 254, 254 }
 };
 
-static uint8_t read_bits(struct cedrus_dev *dev, unsigned int bits_count,
+struct cedrus_vp8_bits {
+	struct cedrus_dev *dev;
+	int error;
+};
+
+static uint8_t read_bits(struct cedrus_vp8_bits *b, unsigned int bits_count,
 			 unsigned int probability)
 {
+	struct cedrus_dev *dev = b->dev;
+
+	if (b->error)
+		return 0;
+
 	cedrus_write(dev, VE_H264_TRIGGER_TYPE,
 		     VE_H264_TRIGGER_TYPE_VP8_GET_BITS |
 		     VE_H264_TRIGGER_TYPE_BIN_LENS(bits_count) |
 		     VE_H264_TRIGGER_TYPE_PROBABILITY(probability));
 
-	cedrus_wait_for(dev, VE_H264_STATUS, VE_H264_STATUS_VLD_BUSY);
+	if (cedrus_wait_for(dev, VE_H264_STATUS, VE_H264_STATUS_VLD_BUSY)) {
+		dev_err_ratelimited(dev->dev, "timed out waiting to read bits\n");
+		b->error = -ETIMEDOUT;
+		return 0;
+	}
 
 	return cedrus_read(dev, VE_H264_BASIC_BITS);
 }
 
-static void get_delta_q(struct cedrus_dev *dev)
+static void get_delta_q(struct cedrus_vp8_bits *b)
 {
-	if (read_bits(dev, 1, VP8_PROB_HALF)) {
-		read_bits(dev, 4, VP8_PROB_HALF);
-		read_bits(dev, 1, VP8_PROB_HALF);
+	if (read_bits(b, 1, VP8_PROB_HALF)) {
+		read_bits(b, 4, VP8_PROB_HALF);
+		read_bits(b, 1, VP8_PROB_HALF);
 	}
 }
 
-static void process_segmentation_info(struct cedrus_dev *dev)
+static void process_segmentation_info(struct cedrus_vp8_bits *b)
 {
 	int update, i;
 
-	update = read_bits(dev, 1, VP8_PROB_HALF);
+	update = read_bits(b, 1, VP8_PROB_HALF);
 
-	if (read_bits(dev, 1, VP8_PROB_HALF)) {
-		read_bits(dev, 1, VP8_PROB_HALF);
+	if (read_bits(b, 1, VP8_PROB_HALF)) {
+		read_bits(b, 1, VP8_PROB_HALF);
 
 		for (i = 0; i < 4; i++)
-			if (read_bits(dev, 1, VP8_PROB_HALF)) {
-				read_bits(dev, 7, VP8_PROB_HALF);
-				read_bits(dev, 1, VP8_PROB_HALF);
+			if (read_bits(b, 1, VP8_PROB_HALF)) {
+				read_bits(b, 7, VP8_PROB_HALF);
+				read_bits(b, 1, VP8_PROB_HALF);
 			}
 
 		for (i = 0; i < 4; i++)
-			if (read_bits(dev, 1, VP8_PROB_HALF)) {
-				read_bits(dev, 6, VP8_PROB_HALF);
-				read_bits(dev, 1, VP8_PROB_HALF);
+			if (read_bits(b, 1, VP8_PROB_HALF)) {
+				read_bits(b, 6, VP8_PROB_HALF);
+				read_bits(b, 1, VP8_PROB_HALF);
 			}
 	}
 
 	if (update)
 		for (i = 0; i < 3; i++)
-			if (read_bits(dev, 1, VP8_PROB_HALF))
-				read_bits(dev, 8, VP8_PROB_HALF);
+			if (read_bits(b, 1, VP8_PROB_HALF))
+				read_bits(b, 8, VP8_PROB_HALF);
 }
 
-static void process_ref_lf_delta_info(struct cedrus_dev *dev)
+static void process_ref_lf_delta_info(struct cedrus_vp8_bits *b)
 {
-	if (read_bits(dev, 1, VP8_PROB_HALF)) {
+	if (read_bits(b, 1, VP8_PROB_HALF)) {
 		int i;
 
 		for (i = 0; i < 4; i++)
-			if (read_bits(dev, 1, VP8_PROB_HALF)) {
-				read_bits(dev, 6, VP8_PROB_HALF);
-				read_bits(dev, 1, VP8_PROB_HALF);
+			if (read_bits(b, 1, VP8_PROB_HALF)) {
+				read_bits(b, 6, VP8_PROB_HALF);
+				read_bits(b, 1, VP8_PROB_HALF);
 			}
 
 		for (i = 0; i < 4; i++)
-			if (read_bits(dev, 1, VP8_PROB_HALF)) {
-				read_bits(dev, 6, VP8_PROB_HALF);
-				read_bits(dev, 1, VP8_PROB_HALF);
+			if (read_bits(b, 1, VP8_PROB_HALF)) {
+				read_bits(b, 6, VP8_PROB_HALF);
+				read_bits(b, 1, VP8_PROB_HALF);
 			}
 	}
 }
 
-static void process_ref_frame_info(struct cedrus_dev *dev)
+static void process_ref_frame_info(struct cedrus_vp8_bits *b)
 {
-	u8 refresh_golden_frame = read_bits(dev, 1, VP8_PROB_HALF);
-	u8 refresh_alt_ref_frame = read_bits(dev, 1, VP8_PROB_HALF);
+	u8 refresh_golden_frame = read_bits(b, 1, VP8_PROB_HALF);
+	u8 refresh_alt_ref_frame = read_bits(b, 1, VP8_PROB_HALF);
 
 	if (!refresh_golden_frame)
-		read_bits(dev, 2, VP8_PROB_HALF);
+		read_bits(b, 2, VP8_PROB_HALF);
 
 	if (!refresh_alt_ref_frame)
-		read_bits(dev, 2, VP8_PROB_HALF);
+		read_bits(b, 2, VP8_PROB_HALF);
 
-	read_bits(dev, 1, VP8_PROB_HALF);
-	read_bits(dev, 1, VP8_PROB_HALF);
+	read_bits(b, 1, VP8_PROB_HALF);
+	read_bits(b, 1, VP8_PROB_HALF);
 }
 
 static void cedrus_irq_clear(struct cedrus_dev *dev)
@@ -522,73 +536,79 @@ static void cedrus_irq_clear(struct cedrus_dev *dev)
 		     VE_H264_STATUS_INT_MASK);
 }
 
-static void cedrus_read_header(struct cedrus_dev *dev,
-			       const struct v4l2_ctrl_vp8_frame *slice)
+static int cedrus_read_header(struct cedrus_dev *dev,
+			      const struct v4l2_ctrl_vp8_frame *slice)
 {
+	struct cedrus_vp8_bits b = { .dev = dev };
 	int i, j;
 
 	if (V4L2_VP8_FRAME_IS_KEY_FRAME(slice)) {
-		read_bits(dev, 1, VP8_PROB_HALF);
-		read_bits(dev, 1, VP8_PROB_HALF);
+		read_bits(&b, 1, VP8_PROB_HALF);
+		read_bits(&b, 1, VP8_PROB_HALF);
 	}
 
-	if (read_bits(dev, 1, VP8_PROB_HALF))
-		process_segmentation_info(dev);
+	if (read_bits(&b, 1, VP8_PROB_HALF))
+		process_segmentation_info(&b);
 
-	read_bits(dev, 1, VP8_PROB_HALF);
-	read_bits(dev, 6, VP8_PROB_HALF);
-	read_bits(dev, 3, VP8_PROB_HALF);
+	read_bits(&b, 1, VP8_PROB_HALF);
+	read_bits(&b, 6, VP8_PROB_HALF);
+	read_bits(&b, 3, VP8_PROB_HALF);
 
-	if (read_bits(dev, 1, VP8_PROB_HALF))
-		process_ref_lf_delta_info(dev);
+	if (read_bits(&b, 1, VP8_PROB_HALF))
+		process_ref_lf_delta_info(&b);
 
-	read_bits(dev, 2, VP8_PROB_HALF);
+	read_bits(&b, 2, VP8_PROB_HALF);
 
 	/* y_ac_qi */
-	read_bits(dev, 7, VP8_PROB_HALF);
+	read_bits(&b, 7, VP8_PROB_HALF);
 
 	/* Parses y_dc_delta, y2_dc_delta, etc. */
 	for (i = 0; i < QUANT_DELTA_COUNT; i++)
-		get_delta_q(dev);
+		get_delta_q(&b);
 
 	if (!V4L2_VP8_FRAME_IS_KEY_FRAME(slice))
-		process_ref_frame_info(dev);
+		process_ref_frame_info(&b);
 
-	read_bits(dev, 1, VP8_PROB_HALF);
+	read_bits(&b, 1, VP8_PROB_HALF);
 
 	if (!V4L2_VP8_FRAME_IS_KEY_FRAME(slice))
-		read_bits(dev, 1, VP8_PROB_HALF);
+		read_bits(&b, 1, VP8_PROB_HALF);
+
+	if (b.error)
+		return b.error;
 
 	cedrus_write(dev, VE_H264_TRIGGER_TYPE, VE_H264_TRIGGER_TYPE_VP8_UPDATE_COEF);
 	cedrus_wait_for(dev, VE_H264_STATUS, VE_H264_STATUS_VP8_UPPROB_BUSY);
 	cedrus_irq_clear(dev);
 
-	if (read_bits(dev, 1, VP8_PROB_HALF))
-		read_bits(dev, 8, VP8_PROB_HALF);
+	if (read_bits(&b, 1, VP8_PROB_HALF))
+		read_bits(&b, 8, VP8_PROB_HALF);
 
 	if (!V4L2_VP8_FRAME_IS_KEY_FRAME(slice)) {
-		read_bits(dev, 8, VP8_PROB_HALF);
-		read_bits(dev, 8, VP8_PROB_HALF);
-		read_bits(dev, 8, VP8_PROB_HALF);
-
-		if (read_bits(dev, 1, VP8_PROB_HALF)) {
-			read_bits(dev, 8, VP8_PROB_HALF);
-			read_bits(dev, 8, VP8_PROB_HALF);
-			read_bits(dev, 8, VP8_PROB_HALF);
-			read_bits(dev, 8, VP8_PROB_HALF);
+		read_bits(&b, 8, VP8_PROB_HALF);
+		read_bits(&b, 8, VP8_PROB_HALF);
+		read_bits(&b, 8, VP8_PROB_HALF);
+
+		if (read_bits(&b, 1, VP8_PROB_HALF)) {
+			read_bits(&b, 8, VP8_PROB_HALF);
+			read_bits(&b, 8, VP8_PROB_HALF);
+			read_bits(&b, 8, VP8_PROB_HALF);
+			read_bits(&b, 8, VP8_PROB_HALF);
 		}
 
-		if (read_bits(dev, 1, VP8_PROB_HALF)) {
-			read_bits(dev, 8, VP8_PROB_HALF);
-			read_bits(dev, 8, VP8_PROB_HALF);
-			read_bits(dev, 8, VP8_PROB_HALF);
+		if (read_bits(&b, 1, VP8_PROB_HALF)) {
+			read_bits(&b, 8, VP8_PROB_HALF);
+			read_bits(&b, 8, VP8_PROB_HALF);
+			read_bits(&b, 8, VP8_PROB_HALF);
 		}
 
 		for (i = 0; i < 2; i++)
 			for (j = 0; j < V4L2_VP8_MV_PROB_CNT; j++)
-				if (read_bits(dev, 1, k_mv_entropy_update_probs[i][j]))
-					read_bits(dev, 7, VP8_PROB_HALF);
+				if (read_bits(&b, 1, k_mv_entropy_update_probs[i][j]))
+					read_bits(&b, 7, VP8_PROB_HALF);
 	}
+
+	return b.error;
 }
 
 static void cedrus_vp8_update_probs(const struct v4l2_ctrl_vp8_frame *slice,
@@ -659,6 +679,7 @@ static int cedrus_vp8_setup(struct cedrus_ctx *ctx, struct cedrus_run *run)
 	struct cedrus_dev *dev = ctx->dev;
 	dma_addr_t luma_addr, chroma_addr;
 	dma_addr_t src_buf_addr;
+	int ret;
 	int header_size;
 	u32 reg;
 
@@ -766,7 +787,9 @@ static int cedrus_vp8_setup(struct cedrus_ctx *ctx, struct cedrus_run *run)
 		reg |= VE_VP8_PPS_PIC_TYPE_P_FRAME;
 	cedrus_write(dev, VE_VP8_PPS, reg);
 
-	cedrus_read_header(dev, slice);
+	ret = cedrus_read_header(dev, slice);
+	if (ret)
+		return ret;
 
 	/* reset registers changed by HW */
 	cedrus_write(dev, VE_H264_CUR_MB_NUM, 0);

-- 
2.55.0


