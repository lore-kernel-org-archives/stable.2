Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796075594;
	b=4jJFUJNTcQGNmrfEhCXSaQsenzuZWiKHLiVVMMEMGXS/yjCubbZBmCSKSXVXZ9nW3hhm
	 eqvtFjabkeDZ2MBawIg3CfeS6eOgWNw5791eDs9+t7dxz4f1JQPpAfj4Bk91ryeceUV0r
	 SWRT+SaPw4P0zr9rJQmQAMSvGhAEBQ/X540ftMnVXiJjOD4g/zii7GrGU77w9IN6UoFxm
	 bTy597pAouKRICgXnms1rrIeWPU1r+stQ0Ay6HkMjpmTGo2/E7aMfooJZC1l7mF/twnAO
	 62IICNVXABuyrfwkoUD1O0H5CSEWVdB+6Onv5Luvs07LW7EDfMzFix5IRLKrPSOUavw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075594;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ifNX5tfB18+0g8IsBO1OnjyZGXe4gTUt1fxr4lBWLnA=;
	b=R9lg6MfWFrfP64PN7U50lZGrwgADpPeOj69I3jF4FPwkw3wMpy2AmLE0e8gz9Bsx7EPK
	 osDyeCcXZm0RDcZpHKdbNGg0O9EWLbzg0uLdTT02NR+Ycj8Bvw6gfGj3KWOkrAgQJUjdZ
	 UFkq49u9Jk+EQXm9IwXisPO8atMzeVZBXos57B9gZ/U8cdRJcheTRDFxp+O7u5zun9uot
	 gKJ7QRKCm8LZ4GsXbQiKFmRBXr9tTW7F7QP5E7TIHXkJqcLq4DKxV6f2zELK0Yb9YZCBB
	 xm5YcK/dm7Nwis5gnN52BlJI6NrAJo9URRH1yKdD4rnKU8qV5vgAzWGM0EWbbdpRjQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpDpU6KH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B14606A325;
	Mon, 30 Nov 2026 21:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpDpU6KH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796075594;
	b=RdUW6R/9sZk88IPoqPJUNWSfBN6vqsF51sGfpBONXV2dta9G/J/DEFEvOmwNJnQozycl
	 d7zYTqQQKRKM+YV0Yl/ksKd0LS9jHNHuVHROQERkBA3DiSWAq9+tIH+YNg8ZOdKnc2C70
	 941/oYwTs92nKhGr7xw9jh3VDgiC9yebI6yXCxQi5Al0eaQXz+5M1n7m45tXmSUWLK4LG
	 QKuHjQkQ6s3KTg7Z+zMhV7UjpqzZe2rvGk+OAXCSxYENfB0C+iIV2GRlpMwEP8+vlYpN+
	 WfPy4rO1JX0pAz0dVgRA7C+NOIcz6qaM8IaQuXBO/jrscmA9rt0dCcvveJNpvjcQaWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796075594;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ifNX5tfB18+0g8IsBO1OnjyZGXe4gTUt1fxr4lBWLnA=;
	b=xjhs/vtSvwxzzaeJAG1d0X2UkZAeQ9Oobfj0Lcu3DGtZw8IuGsZt3Dke1tYUjHAkjIqj
	 YRD53u0i4EFHGlEX7XB5aZclO5+wnxpYtajbyp+7r1ggF59ymn4dEew8huT+ivbDZmuTA
	 uaIsaI6VFA05qzjhmKGNr+L+dinp0PlWCf7sKDVmJl+i+jjbB2PNDZ971TvJ7ARiylAnw
	 5XVoJ4gXBBv8y8Nv8mAVzMIHUATJJojdn3Uc0F9qLz3SWKN9h8SaAPg3ALYvk4KsVkJbT
	 jEeBgg+FHJTX6sV6a4yPWzUmHasRuZ+tlDo2UJilfALRpph9Yebk232NvUUNT0LAqkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5152D1F00919;
	Mon, 30 Nov 2026 21:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075594;
	bh=ifNX5tfB18+0g8IsBO1OnjyZGXe4gTUt1fxr4lBWLnA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DpDpU6KHbON+VeO5m2QFkmH63vIGNRLBVsSfNGQSfgWxpXMnCPa0VH3M69Lw1UvN8
	 LhT5cx2MIfTuvyBrj6ycIKbsizl+mqBjvW09b8wdcl4IToDLPLhU6uEb5LrsEVvF95
	 +R/6yCqWFNV/5rJ8EhxF2tLv7cGxTzZLkiNGZUpoQ1MUnwMd7ZHyjeUd0nV4s++hYa
	 uv5WVCAPw2yrGc/Geg70mycuHZIFrObd1h3b3NrPxyyt191NPLHkHBS9yiAdwRuuUd
	 jEaBrDLvxjhqHW+vamo3J6gG/MXlxt7aXCfdGb6IeG74q1QaCwKuBslKQZ5EPh2ulW
	 OLFI6B8zzkUPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CBCC04EA0E;
	Mon, 30 Nov 2026 21:53:03 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 21:53:02 +0000
Subject: [PATCH v3 1/5] media: verisilicon: Size the VP8 segment map for
 the largest frame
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
Message-Id: <20261130-hantro-fixes-v3-1-5324f239c22e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075583; l=1244;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=jhIjKz1M8/YCrd0xprl/cX9blsCjlQoYFwPm6x3MKEw=;
 b=NZBDc346ppQRr8bPCj8rZ8sqGEJaIeN22cNF5rLAsXcBEQsu+UoC4MmwavX38ikaPLKw44hqC
 /zmOrqXsoHnAyxBdaa3vTI7wc4q8XN6yJJGT+FnfavgY7mubKkBHqpm
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The segment map is sized at STREAMON, but the CAPTURE format can grow
while streaming and overrun it. Size it for the largest frame, as VP9
does.

Fixes: bbd267daf4fc ("media: verisilicon: vp9: Allow to change resolution while streaming")
Cc: stable@vger.kernel.org
Reviewed-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_vp8.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_vp8.c b/drivers/media/platform/verisilicon/hantro_vp8.c
index 65648c017e76..19a89722bf05 100644
--- a/drivers/media/platform/verisilicon/hantro_vp8.c
+++ b/drivers/media/platform/verisilicon/hantro_vp8.c
@@ -150,8 +150,8 @@ int hantro_vp8_dec_init(struct hantro_ctx *ctx)
 	int ret;
 
 	/* segment map table size calculation */
-	mb_width = DIV_ROUND_UP(ctx->dst_fmt.width, 16);
-	mb_height = DIV_ROUND_UP(ctx->dst_fmt.height, 16);
+	mb_width = DIV_ROUND_UP(ctx->vpu_src_fmt->frmsize.max_width, 16);
+	mb_height = DIV_ROUND_UP(ctx->vpu_src_fmt->frmsize.max_height, 16);
 	segment_map_size = round_up(DIV_ROUND_UP(mb_width * mb_height, 4), 64);
 
 	/*

-- 
2.55.0


