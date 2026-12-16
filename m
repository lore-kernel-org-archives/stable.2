Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797426740;
	b=SK1PiqvrvhnXCrIZGv4Gsd4B6auwEIdEkzaxSCAjUFYzj43wlz/t3TmEV0eoLVKQQY4X
	 otAJIZ4REKIAlqBdgJEbUrhvX+R6mW0a4Com0WihEyMDIfNKZDhtlpHYoStFVqm7PKUv3
	 KcUZ8h77ht/B8my0KMDm/Bxrf1Caq5mbKC4NVdMherv1nAiS2ZkSeHj2D8RJxA8rPIZzS
	 Kjznv3JJYMeK0tCeSJIFuatyK/tuWyYWQAKymA0HMXzd9QshSyeEren7XWOAJ3ZB7iCPa
	 m+gwC5ahxrlQ59gKpNcHWU4qyl1TZR1t6EEJTKGFCgAsJmcZ2ijgHp74pIDwzddrtig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426740;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z/NWMAP4VEfRhDOmHc3k+NE7tUgDcVvAbdLJ5PTa+W8=;
	b=Ni3GKyKDy56gjfvnYHYwh8ZYna6qHRHdxXih1nt/ysQXjftS7CGtKRPjcg8NQc/Zp3ci
	 reOkdE8OMvQY8bzs14sbhDxCJ4mWMVwR4QGzqgtwH6Fj16dHd4Z6TyGh39K8LTvqg6e2Y
	 IzekiGBeqOrdzZnBOJc+e58nrDcl9d1hGpFEiJaKC+m3SUM40auw3Q38Jw23P6lU+tjtL
	 Is4iI0xp2PMNPiU4n+hS73cjc2/KjvG5miP9rKrwR10WyelSqHDkCv1P05Z5yL0T3ZZwD
	 mcfOlTIkMZUkDPyBn2X9H4UZzVLmq4iNK0MbyeqdvdS/DMy6OqCSsFgRLdlwRA2UCMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkBTncpH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F05606A32D;
	Wed, 16 Dec 2026 13:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkBTncpH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797426740;
	b=ePeC8WUIDrZ8lSH3fbVL1FeRWUBwNLca6bpDpQbiA8XrTCF4zAgIoUaj0oBhIXjvRBff
	 MgTQcxsfVfzHzYG6Ozt1vwvCDWwC05Gh32mTYBEW2dBz8cqZhQEnUtBl5drjovijhX9Wj
	 FE7XP8FvvIdoce8bBGCYpSooFzPqv6N364qXkmLahsH+4qesmp+U8NS8b6kDFceGdivRS
	 sbJSrjivV/CqVdIn8Rxl9LopGBIiKmRrC6AvPNx9Tfy6huMeg6XLG/1uQX7AUGFoicqHO
	 fl3q50WE5TITfXg9T7wSchsxhPWwkRb5pPadnISx9peCZwY0FttsV1UaLFtJYL+wgcg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797426740;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z/NWMAP4VEfRhDOmHc3k+NE7tUgDcVvAbdLJ5PTa+W8=;
	b=dEZTW8ICs5mI/A/9l/iJ85Gz4zCgwm6zjA5fuvzrq7VTUqdnB/yAidSiwhdvyYzLpTnT
	 /7xCP+njqtj8NYOmmiQ975V70aGTYA4ePD6Hmam4FfXY8NBILyTnJVFTBKfUspS05HJcR
	 r2pMOH8mBc7+YW3uTWW5Fs2VF9RdprNSXmOQq4Qn5bLxN2Ga/N1ERbbPGM2DZFLYN+nCL
	 +m+U7pmqodY9dBqq5BEeB08bfYhp1XYmDRcOgc25z92gc1986Ky12Yt+p4qBZh5MFUHTx
	 HsqvF04FzypCfLYW7z0L3sZenV/Jq+eqCcIRJMykhBO/iv2KYOTlz2M54rIdUKO5yXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7CD571F01562;
	Wed, 16 Dec 2026 13:12:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426740;
	bh=z/NWMAP4VEfRhDOmHc3k+NE7tUgDcVvAbdLJ5PTa+W8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PkBTncpHEAPQjJ39UEn2EeCJEpeyiJfayFhmGzsbtfZDOuXZ1cDa1ALh/t/4FRkMR
	 AdVRXYfnjUafN7eW+IjWGbEcYtbnTBd3DKb6mayu6uUZ1GcjM/LjNhNlzfS/ytZoel
	 SiWC3pFLmfeEDUAHPE0FJDo41l8tRP5CU82oomQxoT+8+iuYJPg5+zx1d2a0cJI8T7
	 2ZzRPwqoMqXySdLFpF9DeOg4BFE37I/EI1BH6BtjcXjLZNxGxCLkFmp+XQVi8jNcTI
	 LWICJYhWRAWQcv5A1mjW9YqPSCFQJjS5+VZOzWVatmzJyxaUEGhX5oWvry19Kad56G
	 a3j/k4D81MItw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 07050546D9;
	Wed, 16 Dec 2026 13:12:19 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Wed, 16 Dec 2026 21:12:15 +0800
Subject: [PATCH 1/2] clk: sophgo: sg2042-clkgen: Keep the SPI flash AHB
 gate enabled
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
Message-Id: <20261216-sg2042-sf-gate-v1-1-da9acd6ad1ad@iscas.ac.cn>
References: <20261216-sg2042-sf-gate-v1-0-da9acd6ad1ad@iscas.ac.cn>
In-Reply-To: <20261216-sg2042-sf-gate-v1-0-da9acd6ad1ad@iscas.ac.cn>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-clk@vger.kernel.org, 
 sophgo@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Icenowy Zheng <uwu@icenowy.me>, Yao Zi <me@ziyao.cc>, 
 Han Gao <rabenda.cn@gmail.com>, stable@vger.kernel.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797426737; l=1326;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=jh7vMEAXDe9k4FWmLhvGlp94r1kWpExHE2vfjS3eKNY=;
 b=SrIql87TrvlM4jihUM1EYfssL8BNd2wq90j6+GCMnS4XwuP8N0IEoHODTyaXKGDv+CIKHBybw
 4HWtHV+dOchBeKuI/FrAmFWN6lwlYWoypnm+l4NLMqxWmLFLOT8SF8V
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

GATE_CLK_AHB_SF clocks both SPI flash controllers. Firmware can still use
the boot flash after Linux starts, for example for UEFI runtime
variables. If Linux disables the gate, the firmware loses flash access.

Mark the gate as critical.

Fixes: 48cf7e01386e ("clk: sophgo: Add SG2042 clock driver")
Cc: stable@vger.kernel.org
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/clk/sophgo/clk-sg2042-clkgen.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/sophgo/clk-sg2042-clkgen.c b/drivers/clk/sophgo/clk-sg2042-clkgen.c
index 6abc2c973c4907463d4422753e340f4927bf655b..4a95a4dfb5a533eb72bc3036ab611ab9fc3ac9be 100644
--- a/drivers/clk/sophgo/clk-sg2042-clkgen.c
+++ b/drivers/clk/sophgo/clk-sg2042-clkgen.c
@@ -743,7 +743,7 @@ static const struct sg2042_gate_clock sg2042_gate_clks_level_2[] = {
 	SG2042_GATE_HW(GATE_CLK_AHB_ROM, "clk_gate_ahb_rom", clk_div_top_axi0,
 		       0, R_CLKENREG0, 8),
 	SG2042_GATE_HW(GATE_CLK_AHB_SF, "clk_gate_ahb_sf", clk_div_top_axi0,
-		       0, R_CLKENREG0, 9),
+		       CLK_IS_CRITICAL, R_CLKENREG0, 9),
 	SG2042_GATE_HW(GATE_CLK_AXI_SRAM, "clk_gate_axi_sram", clk_div_top_axi0,
 		       CLK_IGNORE_UNUSED, R_CLKENREG0, 10),
 	SG2042_GATE_HW(GATE_CLK_APB_TIMER, "clk_gate_apb_timer", clk_div_top_axi0,

-- 
2.47.3


