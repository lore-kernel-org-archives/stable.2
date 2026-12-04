Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796368352;
	b=LXrGNMH3JcEPiNW8JitRURuMsHtJqiPM5DH1wnyQ/QT8PpIvAWqpa0Kl1RA38Bzk+vzx
	 9GYbCjKCQ7a8qJIGttG8/zhJ1fd1ehkZNVfG0YzZpyvhNR+Vja0LWmVdRUG2ccApHTaZK
	 VTNR0PfwquuYL8yS9ZBp9AXKVt04kZ05HPevR/pSn312cjWJCV1Jg6qDNIoPROkFr3+Jp
	 54pxDTsXUpgWeUAoo/HL9hPDIVyDYyXQKPGhwd/AhsERDuyqdym+d86tpy9y3vNPtblIm
	 78XoaqbywtELKTheImbWJCHJ7r5VjpciXPhZ/PI3yHx9IdklEzkI13mILfEdfs5Fn8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368352;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NUk2PBN45LPL9v5XjmsnsQ29qkcuZkI1Js/hYo16/x0=;
	b=0m/r64Rg/1FYzOx242kGbCNzuG2rh9JON2aIm6YAFuUf1cUEUCejxFRyh5ilbYb1Unx6
	 SQq74jGOAPkqZWKbKLiBedJYVktqBJdcOzibNIJlvSRCidZCGQLfLLzJbBfSFYUtXsvC8
	 p7T7tFjCZuNN+5HQ8ILXMhWiLFduvg6myVGQMxJnfQ/7ZrdfmVk1Jq74WDsIGHSxFy/+D
	 UZa8FyuCF1HB8rxE3basovzE5R79dmAkueGO0fO5BkKwaus9BsRvIlSQaZs7Z7IUmfwxs
	 ZSw3JsPa1sS/51vHJeBlvYGT3Yl5zMJ0NZE3SfxPR8XDq7fDEuyjjJb0/8rReN8pB6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zw17X+iN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADA6606A332;
	Fri,  4 Dec 2026 07:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zw17X+iN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796368352;
	b=svQGXNfmwMT4i7EqO/G6XLT48hA957wkcJD64qoFJr7hW4VMmYZv3IQ8lxrdjCbc+Bxq
	 dtAVxcO5OZzT0mh923SW6YEADoLKIYRC5vI9sahM5/njD2md4H3SYK6Lk33JbITQsiFBO
	 wMn6qnQPeClmA1sxB1XKZRtZ9AAnIhD0MYT/qNpVQB1tP+BDWDga+uj0sMofM5YP4tNpg
	 +B+xdqpKT7DZqRNThEGk+atZ6HVZeaNwkdrZBYK/6vdToVfehsnkaXPMCJlnfqOJrye76
	 5tt7m1tYwUtQcN5pfd+1fjLE9LAitAVyXeF8K2b+YPPgc4gRotT8d9itBLUy20wWbdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796368352;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NUk2PBN45LPL9v5XjmsnsQ29qkcuZkI1Js/hYo16/x0=;
	b=u7lhuHQKM2wIRnLWwAPrczkjl6/ykrOLwTLxHW8q2Ks6B0X+WVbvt4PZ0dvK4z4+Fwpj
	 C6zNb5ZJT+rffGn3uk1QtAboSY/ecsmN/w7J8ZTQl4KGlcYJPqmEEd9ZOLAFa/l1k57KQ
	 7EImMX020ZoMtX5+osjJW5vBSbVSIJUupWGQg3ZUjUDyjrblAdXAvVA4Uebonh2zl9yHp
	 EjiLJz6fy32AfvXso/p0DoST4WWFoliVTXodlUL9lapdrwBRhEwp8bPUm1BBQonnrhtbb
	 aXHvwzlT0HG0gfkKtMPfgxxyfcvgDCw27X9ydOLmc70rCoJ0RCySetwoMuOl+PukFnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 935391F000C2;
	Fri,  4 Dec 2026 07:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796368352;
	bh=NUk2PBN45LPL9v5XjmsnsQ29qkcuZkI1Js/hYo16/x0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Zw17X+iNIXWA9Ia2yN3B+/CeeQ9QdxY9eRAGGeNCX/+FTUfrd7nXwUO3lWbQHFXGJ
	 VdnQU7653MRBVW9sP2flY6ChkuLryG5Bf7GSDxqerxsbN29XzpfAbgrAznoAUtAd9W
	 iBbxCrlPTFNWhDG1UyPmL7YQmsyKVj5I4sdvLEhTmnt7RSj7F/xBApfz13VUJq+t3X
	 pEedHWw1NDgd91W92Sjc2OWeGg8FZTtxTWo/SBygEsTY6mecQVXAg6KXN1Y4JVs+qQ
	 XIIjJ0HRZq+oXFFnx/nrcB1qeCEvKE/AbN5+fUQJ+syeBedf4QUyhvPqXZJfTv7z1u
	 2O3Taatmrf8GA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1E8E94D9A0;
	Fri,  4 Dec 2026 07:12:31 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 07:12:32 +0000
Subject: [PATCH 2/2] media: verisilicon: av1: Lower the VPU981 minimum size
 to 16x16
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
Message-Id: <20261204-av1-ref-stride-v1-2-5d86fb6d6858@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796368350; l=1008;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=SVX8VYW3cE8c1/1O+ypyUjpPhfWIC000kjTPhW04MV8=;
 b=k+gNGhrpkAH5aGOzhJ6PkTCFfk8u69eb4NvH+aO/lUuLyfNwvZYjnseymly5bB9eha5Ns54Zc
 fK6L9KSOxsFDlqBHB72xqd3A8A9OdBhO+6ySS0yW2YfysS0ap5vZv/H
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

Frames below the 64x64 format minimum are decoded today, with the line
stride of their own width. For frames narrower than 49 pixels the stride
of the 64 pixel wide format does not match that.

Fixes: 003afda97c65 ("media: verisilicon: Enable AV1 decoder on rk3588")
Cc: stable@vger.kernel.org # 7.2+
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/rockchip_vpu_hw.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
index 1248f9086ff1..f3e7c881d85b 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
@@ -19,7 +19,7 @@
 #define RK3066_ACLK_MAX_FREQ (300 * 1000 * 1000)
 #define RK3288_ACLK_MAX_FREQ (400 * 1000 * 1000)
 
-#define ROCKCHIP_VPU981_MIN_SIZE 64
+#define ROCKCHIP_VPU981_MIN_SIZE 16
 
 /*
  * Supported formats.

-- 
2.55.0


