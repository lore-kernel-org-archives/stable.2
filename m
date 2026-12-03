Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796276103;
	b=CPcwYIZpK6lknAPMKNCPREeNA0ngX1/WQPTdIwXQxXX+T1KMJyCrfwdpBynoVmqukdIn
	 crxZYm+ApKrT8WQMWu2dNFo6S41J4wfEL2k+0YhCfOOALERW/d4xQg1LCy2bdgbOw6u1K
	 JIpnjFt7+emnacVpkzd4v/aHvYCEHa3GnNnsL1L2gloqYV1p1Zs0vKnEcYNl4H4xDJWlz
	 sOrB/7SYaY7+4YRgCe8HwumNMkAsC8PTjCZu/fumSraS6lQhH8gbua5d0M9ic/CefR9M2
	 pzYhL7lsFJl1+dTPp382Gx4ttPMDop4tmaI9CqC1hodutZu7AX8g8ClRaQtmVBUJhsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276103;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RHGseqD8MkckILcr/9859m9v/3KlRKUQHk2VdeC9BbA=;
	b=YjgYq5z0U84pVPrZDylSyt+iPgfG1HmlSKTwoSy9zgPvMK0SW5Tl9lnxN+5S0tF4hHYG
	 PqwSPp3FHh5Q6u1IjuXlLCqkHl/hagafSoGxlUmCd7o7RCwUjWK79f/tTMbYz8xglZGc8
	 HoSBWf3DWWjokhQEJfb0G9VE1vBWgJzPcMdhHtM2uMRXkoJt0sGaff+gcL9tSB0PX0PJO
	 N8cAya2H4/5HQgMOT2TmAA83WT+jCBECCgoOkawn0BdovwlxHauR2DG9rg49UN3LZUKhB
	 yJ2c9D4Pw3Mx+ipODUBRJJ7xR3OzjjQiCHtkCWFut6YiuTaetgEZfOCSNyRgLFrhmUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJlqyJ7+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E392E606A688;
	Thu,  3 Dec 2026 05:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJlqyJ7+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796276102;
	b=KyWePGXS+6sYOtuhpEkWbNjjZRFECAC1ys/GVye+PEYVkA16S/iKQ6mEBCoPlcm1yvB/
	 Tp0OLwVynhcfMZoOT0mVtty3bWobkr3D1v5si8jTzIid8fWOQZlFDUy3P1JvyrP/yH+9j
	 sSozNYMrWWNsyay/VxgZbw6rR9UqqbWf0a+sCrzuelnNABDav4ivQMg3Ye73Fiq+xjes2
	 dtkSZZkvK7ISftw13sMP3WSzsfLUlM77VO+1VYpp6PY73cSPgSmS1UZXWQ2SbVS1nzGlx
	 iE407jB6o9EomGB7xQ+4u9Da8SHHf4QR5WaV/YwPQCmRkF567kw5JGKsdKHVSG1JZsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796276102;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RHGseqD8MkckILcr/9859m9v/3KlRKUQHk2VdeC9BbA=;
	b=PmirouzODEyle04u/6mhybJIEqqIX3A/kkGpsilWBcdYl8zQ9GWwsdYDtehkU/uRHlHC
	 EyMbBFJV9zZ3n5LEptPjhKEBv6sdcqDogEuyd9v6IqSPe0tjZlxYZsxZ68/tAeiSZkZDq
	 XBjzIBXKzC6bSx1xNDWSBPBxflqPRJNIni/6poSI9VpEBMTnBE3Jze72k+/8u+ZG4SRst
	 uQE8kQnNA23bTMxOyl+lgEnhcAktmSd5MauCz4VVz48fzgHAar3qA1l2/Dw4EE35/v2iy
	 rJIwmvpgi27mr7IEQ9JcOqvhUMrbHpHrqd/DtjwA34O1iRHTK2RexAI+5ljb3sbxBog==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6B5451F00899;
	Thu,  3 Dec 2026 05:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796276102;
	bh=RHGseqD8MkckILcr/9859m9v/3KlRKUQHk2VdeC9BbA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jJlqyJ7+Cnmd/YQX5/PLBW8EPJxuTRQNxQdDWkwpLX39F5iMhvXhpDv5qSRufpAB/
	 rL16K4AVomWsh3XZBUQI2tl4Nszy3QvOBfTh0NcOx4cBC/BqIBdRVLJsHfbRr2HMED
	 miibsB2RJBT63GIxbnvOuHveR5N7cLyGsCxkjotxfCSnvhleuJLVEmLFJV9Y92TuSS
	 +h1esxfSeBCUB9TqL4pc/hSEJ8TVN80k0UPaI9Jdo3+T9mhx11OO8JGON9a6Si0Rz3
	 dxKxfcf1A5D1lrK1psctgWBaqIrzX+6uBoRCgjtdbuJTw6Pc9jc2mqBbt5mJE5Cqdv
	 jhoTI3qeGYwyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EC66E4F7FF;
	Thu,  3 Dec 2026 05:35:00 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 05:35:00 +0000
Subject: [PATCH v2 2/4] media: verisilicon: Don't use a reference smaller
 than the CAPTURE format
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
Message-Id: <20261203-hantro-dec-size-check-v2-2-94b63c6251a4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796276100; l=1164;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=p2N58lvm8YBSZKuoMO9/MnUsD+atc6ZQGsFyYv2JSIg=;
 b=KHixW1VvonOd0dQPeRuR8Fqut4tlsti/mcCn2R3cpf0CtFA5HcCuhN38xuFrpmrxj7AIHmSyz
 cZM1sg5zXnfCQ+d+eZNg5CB4fnuJAUPB1UNCuTjzttVSt8x78z3ROux
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

hantro_get_ref() returns a CAPTURE buffer by timestamp without checking
its size. A buffer decoded before the CAPTURE format grew, or one whose
job was refused for being too small, is then read as a reference at the
new size, past its end.

Treat such a buffer as a missing reference: the callers then use the
current picture.

Fixes: bbd267daf4fc ("media: verisilicon: vp9: Allow to change resolution while streaming")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 6e2a90dfc639..573818ecc9d8 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -66,7 +66,7 @@ dma_addr_t hantro_get_ref(struct hantro_ctx *ctx, u64 ts)
 	struct vb2_buffer *buf;
 
 	buf = vb2_find_buffer(q, ts);
-	if (!buf)
+	if (!buf || !hantro_dec_buf_fits(ctx, buf))
 		return 0;
 	return hantro_get_dec_buf_addr(ctx, buf);
 }

-- 
2.55.0


