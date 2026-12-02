Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202581;
	b=ljJsDPZcUSFXLFDpZY28ZNcS4Rlb6Ge/t+v04OuKPvywOvqERIpoAZnJSoyIsOHRloQl
	 3q2V7uKF2/Q/wghI7hCuTliMl74RZnMo3d4LozvIlegpFZOyK8g7DSro1objbsPBLhPSO
	 LL1Fgghy9obyhKzWx0/GK8tPeNAYRAsZbw0Jl8JALKXV5nm1tC+97VM0Q3DE7Z/egLtlm
	 CVHsSdjUnk5LHUzkAA+hFjtW4oIk+1WgMXq68yOGWbOC94nxDs6JSMhxWw6bX9d/TIm71
	 5/cl3QpBrRUfygNbit944feV6IJ19fHXdTG4qfXmHyYzyVrb5ojVo/HHeomySAND5pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202581;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=rih7i+W4jVx61dAAqNHHYUnu+3cIe5yH9Saz2hGDoag=;
	b=gOaUCIaMoqNbXND14NnXh85T7O7I81XeWm30I5w4ovgrXgWqlE1pe2WriQe2U/qhqoQf
	 4joNqYrkBIeBLT0APrN4/MLYXhpaK/0kjdjotvXLcPhChuGKldE4iSXxCHbvWdtCLwOvt
	 OW6SLJQovmBc30Hb35HGeiyORg9DECRG6cHZ4MVTq/PprLIEBCg/OOuv+pYIEr56LBBHR
	 sCX7uP5YnBNkkkxA6AS3lzxPSYH9t9sfo7H22kMo/PDEDLbacl5LyV2TD1QapwDcaWXbj
	 ctobuGqYtvQ9GFae0EbXCXV23U+sFLQb8DKXKu4SIAPvqt1doqgpeqbq9XwMOdNARcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=BUElONYk;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B18A7606A33E;
	Wed,  2 Dec 2026 09:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B18A7606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=BUElONYk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=rih7i+W4jVx61dAAqNHHYUnu+3cIe5yH9S
	az2hGDoag=; b=BUElONYkBmhxaSK8V6PmiyK7AzmIASwzCHdiDq8RdmHCAwUkRB
	jEhLiCCuJydCvroidzN/oTvppcZ05eVKl8K8zk606B8kR8vNoFf7ncGHPeVxXkEM
	3U6YHM78tHL/JU4quxalojHkEha0GouhXjF6cL8Gz42zpHfhsXcVb7dO0=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDHST434A9rIyQcAQ--.752S6;
	Wed, 02 Dec 2026 17:09:23 +0800 (CST)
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
Subject: [PATCH v3 4/4] drm/panel: novatek-nt36536: reject enable when prepare failed
Date: Wed,  2 Dec 2026 17:09:11 +0800
Message-ID: <20261202090911.3987891-5-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgDHST434A9rIyQcAQ--.752S6
X-Coremail-Antispam: 1UD129KBjvJXoW7urWrJw1UCw4ktF45Ar4Utwb_yoW8CFyrpF
	W7JryayrWDJF1YyanrAaykXFy5Aan7tF4xKFWDCas8ZFn0yF4UAa48Jry2kFW5trWxA3W3
	tFnxtFykWay5ArDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmjb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVW8JVWxJwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI
	1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17
	CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0
	I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I
	8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2Kfnx
	nUUI43ZEXa7IU8T5lUUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAA0sX

drm_panel_prepare() cannot report a failure to its caller, so the enable
part of the bridge chain still runs with panel->prepared unset. Provide
an enable() callback that returns -EIO in that case, so the panel is not
marked as enabled and the backlight stays off.

Checking this in drm_panel_enable() instead was considered: the state
lives in the core, but drm_panel_enable() is void and there is no way to
tell "prepare was never called" from "prepare failed". Panels that never
implement prepare(), or whose bridge ops skip drm_panel_prepare(), would
then be skipped as well, so the guard stays local to the driver that can
actually fail.

Fixes: 75a5dbd1f4f7 ("drm/panel: Add Novatek NT36536 panel driver")
Cc: <stable@vger.kernel.org>
Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 drivers/gpu/drm/panel/panel-novatek-nt36536.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36536.c b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
index e372e346d8b77..d38ddf271b0cd 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36536.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
@@ -123,6 +123,12 @@ static int novatek_prepare(struct drm_panel *panel)
 	return ret;
 }
 
+static int novatek_enable(struct drm_panel *panel)
+{
+	/* The bridge enable chain can continue after a failed prepare callback. */
+	return panel->prepared ? 0 : -EIO;
+}
+
 static int novatek_off(struct mipi_dsi_multi_context *dsi_ctx)
 {
 	mipi_dsi_dcs_set_display_off_multi(dsi_ctx);
@@ -186,6 +192,7 @@ static int novatek_get_modes(struct drm_panel *panel,
 
 static const struct drm_panel_funcs novatek_panel_funcs = {
 	.prepare = novatek_prepare,
+	.enable = novatek_enable,
 	.unprepare = novatek_unprepare,
 	.get_modes = novatek_get_modes,
 };
-- 
2.53.0

