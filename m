Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796464029;
	b=t91HxIfuVFfwAcjd+RoI9wtwCP+k1jpbQFJW2e4Nplqo8YLxJ0yq3tLsfPRUUvyG0CnL
	 A/gj/q27hIv8Tp5HYoHm8VkuvMIYWD5+BpnqixLe9RDnI3M6erqSc64L6lzntNp8aJ5sJ
	 BFo9guejRW1kAz2SjlZowvPMnv159HUHblV0OanJlXTdO6/O2d77bs3voRKUyHgo+DEwj
	 zxXXEMv5okJAhA/rY6f7DypWFzA2CzmXXYxiANV/zSYlRGscHY+TOoQZN1MBJ6bojPEGG
	 Wlco2ZHGetMZjYsUTQtW8DCKa4611sSs3V3X4nfTnbWKOfl1Cj40NyVTHfHoIOEcPzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464029;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NUk2PBN45LPL9v5XjmsnsQ29qkcuZkI1Js/hYo16/x0=;
	b=ZYIheDe/5UGAdXY1dBvOPnPLLkPI5xTqXj9abnJxFSp+caEOiwg8ZLerHwFguqYHxnYs
	 +lhruRZj0LpewvNEcUpVfUk1i5SJ+W2g1GgNYXHvoJrl3pTggfcM+FbiDsaN0YT6WvNv2
	 xDvlH7mVMt5ljLo2Vygqz/n5cm6dMvFz/CAr9eFy8a4C5d/7FZfjE/hFMdTB1Kfkib7cB
	 7vtfnzVugLZxzYb6RoTvGwZ3pXEuTBBpqlw4q8OKvSCfCsYZWgjTqshhUAbnZ+X2W0e5H
	 exTf0go6o4842ZmwrHIfHGvVSUNxngQzopQWO1Uq+6tp8kilUuQyGCiYp1uNSHhue5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkcwGkrS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F21606A335;
	Sat,  5 Dec 2026 09:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkcwGkrS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796464028;
	b=NcAzKRFXjog62HinCNcnJ3Xms0apqomttWbxllNSsDVpM8w9o0iYtMK5qzNEgTCZTDch
	 o9ooEJvaBz86PRZwxqdrKEuqX5xb6T4mno6xbgLJFB/ypLmROGVfUdcTwMvmpunAIJB0t
	 eyCKSLB+qW8sP34NLfjqO+Ak/y36luPT+zuv4i0LOUU9N+sDgLBuVsjwDOdYC2XoVHPc+
	 q7rqXRYsMHjdvczrDFb7MomWapl7NHAMPwYqKJWTmSXUxoVoqEPtE2pneb0ocFBJqn/CF
	 5+13YuCWc9Xrviu1OI68opykx4ZuWsuIPG/PML6Jk4G3lrunbvJE0+1AlarM9ji0gfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796464028;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NUk2PBN45LPL9v5XjmsnsQ29qkcuZkI1Js/hYo16/x0=;
	b=l8utAaD+Gz462AOBRY+EZ99gZuC/60AEdnMOsaHedcLtL5MTBO2sJv5IHK4jTUMjqFj1
	 s6q67wfDwzXyo7PK5yA2QQahjgX4D3yktyghqgR66DuoRT9dAuyhzlvL5ptI8daJZ1w8c
	 X4hPJXErqhDsaMRV8nhWxFNz29e9/FHC2Pu757AJOsfLxMXwiUQ9y0rzzxrVcJMs9yjy1
	 1UER8JgRCouCxIY39k5pT2Tcy2yF0pv6uEoyQ+TRP7n1lsOF+YL93Q6SmoyMiGUTgeA9b
	 gV8MloHTaFi0NlmMLv5k1ldsVJkDHhiOxP5GIRdZ10AesrFW/9RcvoJYCWSFKIfWuyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2AFF51F00A10;
	Sat,  5 Dec 2026 09:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796464028;
	bh=NUk2PBN45LPL9v5XjmsnsQ29qkcuZkI1Js/hYo16/x0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fkcwGkrS5aAHb8JP67rJxPKpeI5vYosmPbUon1EnQ8DAl/Ak2NgX7gn5gPxxQb4pG
	 jZ9XyCsKtI0L6butRJkxH2GFRJjxjuJkHl89tJAmd8JPW/lHyS0UuTukeOo/ZcrCWh
	 20C7DbmQImujlNOM9+MOxV2RonIUC9qjDmTxXXWwo6wFihDs6RdqLDw51/PdM+PT6f
	 tUXlCvV4lRuK53cfbUYed142J+AHHSnFqXTVx3YKNesgF5VV1aHBfh6fA6t/m2FcOQ
	 BPPLHbHOPVmiqAB4wtWcVN+IWcgF/uPltfOvGT2fru0YvxE+svIeFxtLYwdgR7KJea
	 vzB4lNSk08XaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AEE7850284;
	Sat,  5 Dec 2026 09:47:07 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 09:47:07 +0000
Subject: [PATCH v2 2/2] media: verisilicon: av1: Lower the VPU981 minimum
 size to 16x16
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
Message-Id: <20261205-av1-ref-stride-v2-2-e8bd05192673@gmail.com>
References: <20261205-av1-ref-stride-v2-0-e8bd05192673@gmail.com>
In-Reply-To: <20261205-av1-ref-stride-v2-0-e8bd05192673@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796464027; l=1008;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=SVX8VYW3cE8c1/1O+ypyUjpPhfWIC000kjTPhW04MV8=;
 b=HHFwnn2h2ccXhIqBWft7OOTKm75GVcyuNTS/1vy5i11QrPSiIqA3/Cqik/YRgNemk5hw+tdfp
 XK89yMNRb3yATU+d6OhmBSkjHPqoYkL5mcD9/VIQSeARaVPk0+pR15N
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


