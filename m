Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796075616;
	b=eE2ukNTJBQIIN6JvVKNklCIlTeMJYgAVN8DrdJYtWqhI5Mm2/4LtsTfwcXTlonxTkza3
	 AoW2POHp1NGzE6jq2Ff235CL9Qu+xTa70njdJR6wMVwBDyTynb8vgGhOiSrcgSAZSWOJ/
	 i9WV/juLKXYcNqDQanZw8M8QT7yWkipkXF1s2eGrWiQLA0lZ+tYuJxeBKYUtzd7KSLmiB
	 Y1tskDlhd8BOfxYJxLRA9Wm6/4Z+vloEZYzd67b9+T+9aVW5ktMW/xb3Ad49HQfZlw8G7
	 O49O2TxhaGknl9VdQ//qCwjZ3xxp8iSUR6Qlv76aWVtIqbtxju/XJUpiOffdclSIcSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075616;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AsBJ0luJ60ofbxCO49OhT0H1pYosSFbOotiPpZ1TbII=;
	b=s1EeOUNTAjAwz11tclT42W3eZfZjwiVm3nwN0Gmd1M3rLsiAASOZusY1zDu36DBAJX7H
	 +o3aZKbWH0TN3JB/u57RtEC4Z/iY1Zyb6WCjoLIko5blFgmYjy6llBGruhjqs11pJHQc1
	 98bTj4LKsK3VExdb4f4gA2dQqPm1+vyM/Ttdoga8CdnPZdMcGq8sV2Ucs9toKFX5lyuLU
	 ykpy2gw/7jZ4SiqRRHtNNYqbOx/7D2j15Vxpl1Ta8rbzUsmMS8MOoZf2Je9WeGasTvYPE
	 OZxmoOFw04cGGr32qya0hDcCW6t9cKpLDc8Ad6T0ukV9GkwmW1lvgKwOUW1lndETpHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbMdLzYs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6564606A332;
	Mon, 30 Nov 2026 21:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbMdLzYs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796075616;
	b=cVMDEWe1AbwTY69bFtx1FCWvKFZ9k8EY4431sP7M7dlbTN2UYgyAxlMLZ75fEzuQyrZz
	 Vnt2+TQqOCwzXSf7tOhx2kuum+SA7dzqx3Vo4mQWcjoUSwrJZbJF1WqD515CMBSIP2ted
	 4kd9rm2Ay1eXgRD3mMJhkYUfOiCYNKiSJP9ns0PyG05cxDw25mHdQQuCD/90+z0CpDMXP
	 RoIkC9q/9rEx2//9CiYsLw1XPltXg1k8kY3h+UyfEOgBQ/eDRUCQ8WIc8NoZYJeGN+9jm
	 zWxIqFn5QjidelE3Ur2s9FGOlDbsbNuDcqfoobOfL+ABlTLiYDx06cRQjy8SGesEh6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796075616;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AsBJ0luJ60ofbxCO49OhT0H1pYosSFbOotiPpZ1TbII=;
	b=N9olc2ujtmhy3vo4+jFzqLhqY3xsOF7TNcfmTUXXnt9DgYG3U+XP5R2rnH/Epf5M0dBc
	 iEXja7ahIRa7t0kIkuiQSh3tr5tsFcsBPAuO+mm9nPLfoMoJtwMjTj2gmS7J8rzpdkqOR
	 UsAvT5hx4gsyYteM9aBVcTAElo3mzmxFdE5e5yuz617OEZvy5U7ffXVaBtfwPBcolFR5B
	 9BjttmJVyea/gNaOJfmk9OGpB6PM/a6h+l+fg0KyhwD0lha5FFMIFsWc4SIKgU/o/P8Bq
	 /swtMe2dJ129BKWhcRZ5yk2wdreEjmWpa3wWnq1AxyqfJSkf2GNduvh1Ln5yzSa/KJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4FDAB1F00935;
	Mon, 30 Nov 2026 21:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075616;
	bh=AsBJ0luJ60ofbxCO49OhT0H1pYosSFbOotiPpZ1TbII=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LbMdLzYsa18ZnQI3a+mlTXGyhs0TUbmk6gANIYvHzqHii7G72Zj+TViJ0qns9y7eJ
	 jzi0moQx+KuvhvDyjhPMdx9JGNc3YnOBzxtP15YkGr3m3Dou3v0GsuCx4GTG3f4CyB
	 6pZxyTDAdoZM9Kxp6/ujqtf4CwvmWQfDsLCNSuDPc7TAbsgouvgjGw5myXnudIGopT
	 23WKuTDwIoWdRYvSNGSLxNa0g/fMukpKxwAk+T6Qhm9ILUWOzPuFLAnzr6Q+DQugGn
	 BqvgD4yQK9G7h2vhr7jvnNVrYdrgt4TQaHdu2BJeNaxPy5oeiO6kirU7HNy5JKnBjR
	 FXX2rucqE9yCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 39EA14EA35;
	Mon, 30 Nov 2026 21:53:04 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 21:53:04 +0000
Subject: [PATCH v3 3/5] media: verisilicon: Size reference frames by the
 stream bit depth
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
Message-Id: <20261130-hantro-fixes-v3-3-5324f239c22e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075583; l=1210;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=bPkJrTEXY1a6wMgz+Ze6RWJhGrht5F+GUKGnlOutmIA=;
 b=n068vJo7iSd98wiQKxqDqAURVA3E7tbBe4aKIfmAWO+BblvRybLiYFOhijrFecAKZKXi/rVGx
 /y1XuSFm9CgAVkiwAd6+At8tnJHMxXlmlnZkCTiROs5tAQfe/7bqr/5
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The reference format takes its depth from the CAPTURE format. With an
8-bit post-processed CAPTURE format (NV12) on a 10-bit stream, the
reference buffers are sized for 8 bits and the decoder overruns them.
Use ctx->bit_depth instead.

Fixes: db300ab0e9d3 ("media: verisilicon: Store reference frames pixels format")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_v4l2.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_v4l2.c b/drivers/media/platform/verisilicon/hantro_v4l2.c
index bf5f608bdbe8..315954e090f9 100644
--- a/drivers/media/platform/verisilicon/hantro_v4l2.c
+++ b/drivers/media/platform/verisilicon/hantro_v4l2.c
@@ -131,9 +131,8 @@ static int
 hantro_set_reference_frames_format(struct hantro_ctx *ctx)
 {
 	const struct hantro_fmt *fmt;
-	int dst_bit_depth = hantro_get_format_depth(ctx->vpu_dst_fmt->fourcc);
 
-	fmt = hantro_get_default_fmt(ctx, false, dst_bit_depth, HANTRO_AUTO_POSTPROC);
+	fmt = hantro_get_default_fmt(ctx, false, ctx->bit_depth, HANTRO_AUTO_POSTPROC);
 	if (!fmt)
 		return -EINVAL;
 

-- 
2.55.0


