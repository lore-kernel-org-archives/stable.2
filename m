Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796075597;
	b=CONfQwdR6F6IPGK8bd4WmlcG2Za840nwvOh/aeYS6/H0xNf9l7zhgKnumG/bb2VhJZ5s
	 j6pZkmD8cKDZSSyB1oMdPpI3Lp7V8rGPCMTDwre4XjmwGDVTb9PR2z7SI4tAhDyJLEK3y
	 DgN08uhzod9H9SqmEtYm5vaCCBnhs2XVhMAYkOsPUxltkzs+iuIkoMrZLaYBPY29uG52n
	 mmh5XiswSYDjjsCxAHUWro92B+CmIKtnHbpwmwCfdkyt+YCAd0lvyajD1CayvI+NgeI/Z
	 JmPR0y9IoCRFYOdA4dGE2NthR8WL5g+uMWjLRvAY3lSSVSa3xIVq+xWyn03GcfEmYVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075597;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ND92kB7QhzazyXwbdktO5nIDwNOJwhEoA1bBVwZdTwg=;
	b=MfuLbJJ372WJEhhEN3zmWbnpOylT1rSTMhJq4717sa+iHFGfLdf2tca+rHvp0Ddk0u4V
	 CCQGGSALSZvZnZoHsgJe7BUN4N22ZXoQ+SvF7gfn7lctDW3cp2/gIY4l7O3K+QZxrKRf5
	 7SCP+VrOgVJTS8NYoT9g6I5gUbp8mTTDERqtdtR1SRdeqGqxqjPmkza4T+lpgQ1unks/A
	 9G/uBgLkU8PPrNYvsO+v4C3TlqG47sCcbXH3UyQDqgawi6ya5YQDrG6LIZZl1+X9FpNtO
	 5D5pVof2/SSfoBErrvPU1TAONRWpS5SQxt63u+9WoMdeSI06+82G8FIqpsCCqYSJQ+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+0zNuC7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313DA606A33F;
	Mon, 30 Nov 2026 21:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+0zNuC7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796075597;
	b=jh1KsxYL+lvhsVgyhhnB995J0lsHFzcN18yeSYLi6Geikp19t3rX3uKrQL42IO9cY95t
	 LEcKnwWnPrJMM2BU3enha5X+M23j6XvFuS73SGMqrj/Kgxx+Cyunx35UFuH4K/suD/Xc3
	 0gWxF56g2fYC0JF4q6zR7PnVwPzIlGEIbOuX+cYe7s9FzEv5pI7uRhCryGbzeUzeqzdMI
	 gkd8XXxmGpfhtfNvhdRBNMt+efECLtHmJE0P+Y9KQkxZhNJ20NHrEjVMifmJxYTWtAROV
	 KiuWeL/Idg9+ivBPbdzjD+HvCXAAwclh6g5QwGKsyPBPKrstaT+7SlYB2PjI10dCxMw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796075597;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ND92kB7QhzazyXwbdktO5nIDwNOJwhEoA1bBVwZdTwg=;
	b=WvPEDQDYnT1SQkWQtz/zXYFBsgtXNI+3pK54Le+lrDbvPIwjMz6T3iWvSDwR1Lo/ZJ2T
	 DoozQFvAYPDH34RiKYtl6cLEcaD5stG6NCr4dzy7VinkUHj53exa/kcN7eq2Zim4ZiIeA
	 uXomzSSRfA5llEt8yySZt1bGnGe1dR4s57zJlco5tN/fXqjIocSt5/np+tallYIVtMhtv
	 wh8LFhc9YCQ+Y5qvvIAqLsu0T+EGzaqy/8t4ANACOyxbSQJi3dUJWx0C+9dnRNThT+MUY
	 xrZj2XX3PiFOKfR3MLRrrWgf3sk60N871V0q4tBTvkAAHoUHBUWxTn2P8N39P1sNAXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FE361F00936;
	Mon, 30 Nov 2026 21:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075596;
	bh=ND92kB7QhzazyXwbdktO5nIDwNOJwhEoA1bBVwZdTwg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k+0zNuC7XEUEoBY2KzfwrTKtHtcLeRIm9mTEvZTQY9Dweor7QMQ7a5NUUK/AZ82qG
	 L3OEwd8Sf63MpET0c7TgFWgv/4F3lYBqG8xxTpW8lncDLZL0O4wRSfPdnDxom9xTm5
	 +ABHsJlzB9eY+nuo1V0Y6QOn0TsneKHBkDGRjFHo6vtel3msrUlJ0l6L7L5psebhCT
	 Jz9/xtgw2oVUS0IOBdyzkolwlnExHSnXdsn7LtzJ8MPqslORMIN1e4+r3gR/Wl8O8G
	 17OsgzD7A5AwXLdKfQms+4JCq9j9W6Cr7f3s6NNNGQ2SuSJSQXw0Vcw3s8V2HGBlbS
	 I2fwqhknAsVdA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 692014EA39;
	Mon, 30 Nov 2026 21:53:04 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 21:53:05 +0000
Subject: [PATCH v3 4/5] media: verisilicon: Keep the CAPTURE format at the
 stream's bit depth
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
Message-Id: <20261130-hantro-fixes-v3-4-5324f239c22e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075583; l=1385;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=z6wA5UhKRyhZLv1Z8+PKeHSgyEVM6nTgCwp/U4KkJxs=;
 b=VladG89h0uzUuslMw/zFBnzN8YLTcnbe0lT2OPH0o8CUrhC7e7ohmAeasdtBBz18SYUGX8fgC
 HaJVQIfpoN8CAfs93fs+Q6VROeEiNr0CCjNNJjk6scEgD1GGQGKTIAj
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

S_FMT and TRY_FMT on the decoder CAPTURE queue accept formats ENUM_FMT
hides: an 8-bit format for a 10-bit stream, which the decoder overruns,
or a native format while the post-processor is needed. Replace such a
format with the stream's default one.

Fixes: 8d03c2ab881b ("media: hantro: Support format filtering by depth")
Fixes: 80c7373a456e ("media: verisilicon: Conditionally ignore native formats")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_v4l2.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/verisilicon/hantro_v4l2.c b/drivers/media/platform/verisilicon/hantro_v4l2.c
index 315954e090f9..d7385bcf47f2 100644
--- a/drivers/media/platform/verisilicon/hantro_v4l2.c
+++ b/drivers/media/platform/verisilicon/hantro_v4l2.c
@@ -341,6 +341,15 @@ static int hantro_try_fmt(const struct hantro_ctx *ctx,
 		pix_mp->pixelformat = fmt->fourcc;
 	}
 
+	if (!coded && !ctx->is_encoder &&
+	    (!hantro_check_depth_match(fmt, ctx->bit_depth) ||
+	     (ctx->need_postproc && !fmt->postprocessed))) {
+		fmt = hantro_get_default_fmt(ctx, false, ctx->bit_depth, ctx->need_postproc);
+		if (!fmt)
+			return -EINVAL;
+		pix_mp->pixelformat = fmt->fourcc;
+	}
+
 	if (coded) {
 		pix_mp->num_planes = 1;
 		vpu_fmt = fmt;

-- 
2.55.0


