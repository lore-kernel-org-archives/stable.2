Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202576;
	b=rlUhcfCXhDlBI8nL5ZzkR0forGHhxWf5V4GxtQV63fHrOq81c79pKOkwe88YO0a5Sfww
	 L/alabxMHVsUEdqtu3n2NMrQpEx1ROU8go3+zPlIBtvS4NHSHsjNiuwtf0MgCO8y8fBUm
	 Mr2KVSlUQlwj0Vnp6fZmD9Wl9iA7C6KnzPNg39nQpRqExr0iE7+6W/mXUPED7GLPJQIG9
	 2MGQ+RAC1R/lTZRZe09aXRpO+0IEASlOLDp5psGlbBc2SQZh2X4dDXG/s8/7Wscj4H7By
	 8W5kGWa+WZ7x7T3m2uAB9AhN3QwfpAWmp9oT40rlKTW4P2EjGVTiFKblZRgNUS8Tpcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202576;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=fnZv6m97LEjq3TlcsDs04NE40QgDl/S4wx8NoFGAFrM=;
	b=BhypwOT4JDJvhuKrt+2Ny6cbqjK69ujPIvvRhnh9ZatZvxECD5zM8xwkYKfdAtJNj8W1
	 IfSdXUMcDs8miYZl4CWHoXEy+9vSxHfUCx0O+Ag94Uvi0dXdMAd+huS8FxAeDcOD613oG
	 s4JLhuNu1iLr0L/K/aDKluIQbp8wFmQe4DYLkOFxBi+OuBnju6UEWvJTcroshs41fxJrg
	 gEXfgAdDGcBruOIY4DMWW9WhB5Fd/IbdJMwuamSJHDPtefIfHoojAyS1bMdfFnL81JarW
	 Vu52wxIZcZyZe5+FKU+a2CzGPlMwxj2EEmlkOKoPkiSAEpFCj3WmtcAu2NgZ2pelZrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=RuAMG0qY;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DECB4606A329;
	Wed,  2 Dec 2026 09:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECB4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=RuAMG0qY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=fnZv6m97LEjq3TlcsDs04NE40QgDl/S4wx
	8NoFGAFrM=; b=RuAMG0qYK2fTtXw1Rnm794TuA6tc2YdpR/9+K2an0GyIeYsQH5
	eIlk9s8ARQUm4cqPrqGKWL9V8OcSxJKc0qVzl+UTJmT4mqNDhFuIwIt9UNLdSR+b
	4vFHMe1mfgY1BAPEJbCFJKZAVmL8mUxbAMHAZ1jqDeD1RJkK1PNkDwCq0=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDHST434A9rIyQcAQ--.752S5;
	Wed, 02 Dec 2026 17:09:20 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/4] drm/panel: novatek-nt36536: power off on any prepare failure
Date: Wed,  2 Dec 2026 17:09:10 +0800
Message-ID: <20261202090911.3987891-4-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202090911.3987891-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261202090911.3987891-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:3pYKCgDHST434A9rIyQcAQ--.752S5
X-Coremail-Antispam: 1UD129KBjvJXoW7tF48ur4fWw4UZrW5tw1UZFb_yoW8Zw4Dpr
	4fWr90yrWkX395tFZFy3WxZF15Zan7tFyfKFWkGasrCwnIva1j9r1ktw15WFWYgryxJ3Wa
	gFsFyr98uFWSkrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVW8JVWxJwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7
	CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l
	x2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14
	v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IY
	x2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87
	Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU8q0P3UUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAAzsQ

prepare() only undid the power-up when the initialisation sequence
failed. Failures of the picture parameter set, the compression mode
commands or the backlight enable were ignored, leaving the panel powered
with a wrong state and -- for the backlight -- with the error swallowed.
Use a single power_off label for all error paths and also check
dsi_ctx.accum_err after the batched MIPI writes, as those helpers only
record their error there.

Fixes: 75a5dbd1f4f7 ("drm/panel: Add Novatek NT36536 panel driver")
Cc: <stable@vger.kernel.org>
Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 drivers/gpu/drm/panel/panel-novatek-nt36536.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36536.c b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
index 7aa26796e2a90..e372e346d8b77 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36536.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
@@ -100,18 +100,27 @@ static int novatek_prepare(struct drm_panel *panel)
 	ret = ctx->desc->init_sequence(&dsi_ctx);
 	if (ret < 0) {
 		dev_err(dev, "Failed to initialize panel: %d\n", ret);
-		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
-		regulator_bulk_disable(ARRAY_SIZE(novatek_supplies),
-				       ctx->supplies);
-		return ret;
+		goto power_off;
 	}
 
 	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
 	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
 	mipi_dsi_compression_mode_multi(&dsi_ctx, true);
 	mipi_dsi_msleep(&dsi_ctx, 28);
+	ret = dsi_ctx.accum_err;
+	if (ret)
+		goto power_off;
+
+	ret = backlight_enable(ctx->backlight);
+	if (ret)
+		goto power_off;
+
+	return 0;
 
-	return backlight_enable(ctx->backlight);
+power_off:
+	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
+	regulator_bulk_disable(ARRAY_SIZE(novatek_supplies), ctx->supplies);
+	return ret;
 }
 
 static int novatek_off(struct mipi_dsi_multi_context *dsi_ctx)
-- 
2.53.0

