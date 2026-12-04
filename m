Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796366265;
	b=LI6m0MWMrLjekJGqB2RtTZdqa5lPcsmDlmFE4FTuNxLtmtyx+ART99iKPHmHXncdVVqc
	 MJuAwA6Ue9WHcnkOccV80iAYGKi5w4QWs8Gkf1v0QDudiNihJ2COCCbuFQZHyicWvwi+M
	 6h2Tj2fHQBLzeVwx/GQ4iVFmUuMVCQsGSgp0P1KweaEM42PLh+Cu3I/4EH1VN+Rfxy//M
	 +FjuY8y8FPdqUDvoZupxCOsBM0GZDZg9ICKaqDAEoceimolCcwZ8FlFXdqhHou9fsb1zC
	 QMPWU9EHrAZrNDJD3DRPV8K+R2JuFS6V5x9hIGNejsJdXKdcjLkxEqwHXv2qdL6fe5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366265;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RHGseqD8MkckILcr/9859m9v/3KlRKUQHk2VdeC9BbA=;
	b=0K0kF/QGsnmbZWEiaxwQN4G20kQ3Yw+9xQVrhb7EcgQgz4KI4CfHxlBt2lFUPQpcExmS
	 tYEnPpebFn7Y0uKcZGvDdHBKx92vg9He+PzRHflAMKr6fbox00pEWtYWRU+umS49s+QV8
	 p1k+tyMi0m/ucRQ5g6KpHWM5KueTslu6/GiQw3GoQ1A2x46xccXLumYldz7DXKT93aSk3
	 xnT9yV5HO7+5dytRPXwb6uVXdoAVcMECcXA4ET6e3QEoBtweqMu7uxBM9064cZuU7kOoi
	 w+RloIrs+u49rrd1lW/8X7x6gQUPjGw8I3i8drcHGJQHji95F0FvYVZStm5l6b6cFuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZI+I47GG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C23606A685;
	Fri,  4 Dec 2026 06:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZI+I47GG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796366265;
	b=Oy3qxFWYox3nNULTsou/+CxbINkj6iqk9kU26ibaYv+nhQ9FWfwWjvFHRFc60pnTX3f4
	 6fm4k6N11Lm6lHOmuQ0S1h5f9J2BhoKMhRpyGDApMfha2JJenP38K/2+ovfQrxkfe4+G1
	 fTAocGscDIpCuQXFicQzEUklylsiffDxvFBrPhILcVSSrRkYIi02yFgoLL5+lDJLi3bzX
	 U7MPvy5IzYf19zwiMKA/MiWPNp9l4xp3tdpvo6Rd6TA15PRKXlha6eB0Y6mZY4AoYs5c+
	 FM/kJUVR98ctjXvAZf/xc1yE9oOwlFCtlV8cC6XJcTI/kzho+PlxWUHNwY/UJTEsLxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796366265;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RHGseqD8MkckILcr/9859m9v/3KlRKUQHk2VdeC9BbA=;
	b=ebgeK0R2FGH+EieZtkjgC/NHfddNMgc4g8pbKh8uQXhkUcHNpeC0MS05nHzIMoOn+T13
	 bN/mnpkl1wBcS0CBqMBfJMByJbvMb330ck/2vN+fqIRULEJOYFlKHNmo+GpbcPN9rStM7
	 8NKA5S0M5q/044O0YSzSU8ZQG5/vJyxnQw1afAqMomZ+OgpZbi0jvJwhbruel7A0320VW
	 e4v4cIf6f6QPKVPjzkptA8C4YLQbvkYPaWY203mx5KqTcoju7R1BxGwpNz29BCZj4hxfk
	 7cKb0K5jSw1u9LCBoJn0gNJC+X4gUqIU/GwOqfnOwYUuBioHfeEXB/3eMko+NNM5aTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 86AC51F0092C;
	Fri,  4 Dec 2026 06:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366265;
	bh=RHGseqD8MkckILcr/9859m9v/3KlRKUQHk2VdeC9BbA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZI+I47GGiXGx6zx+V/Rui+inT5sWBdFW/WJ6CTxYK3Hqg9ryqdZEw3cidUNxwSw6M
	 1eSNU3c6WyyNr5ZQd5OglJ5Sc4PzcHtlCIiJXiE603YxRIiJDechXKTxbn82ncxuUI
	 1OTovwckBA2gNsO00sufDnR1K7Nw1vHrxDMkXNtt95+Iwhf4/S1f4EvkegrF2aQYHT
	 XAucVNL0fuKZ55nxM48PfxHSaTcxczFKtkIdHlywBy1BERERM+JyIAQ9O/FlZ1CeNf
	 4TAVdsZlLXhw7TnT272vjDPb8Td3bcnJAeki3CvN96X1N2ecdJvBAtafmiw0k5iBbF
	 SdkjrUJMhVEXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 13CC64D97C;
	Fri,  4 Dec 2026 06:37:42 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:37:42 +0000
Subject: [PATCH v3 2/4] media: verisilicon: Don't use a reference smaller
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
Message-Id: <20261204-hantro-dec-size-check-v3-2-06a758c784e7@gmail.com>
References: <20261204-hantro-dec-size-check-v3-0-06a758c784e7@gmail.com>
In-Reply-To: <20261204-hantro-dec-size-check-v3-0-06a758c784e7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796366261; l=1164;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=p2N58lvm8YBSZKuoMO9/MnUsD+atc6ZQGsFyYv2JSIg=;
 b=Y7IBfdFPVnmamU9J4OkBHjTesnNlvrG5mieCcNEqH5lvCk4ZJzpOgn0HFP6Xfff/VTqDJVBlO
 db3JqrpYcqQD3PdeLI4yydMrRoWCKZ8KGsxwVGzrC1ln/P6LzYsPuQI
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


