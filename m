Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121578;
	b=B+BRpYBNWkBUIM/JaVIVs+mhCV0w4XJvq2j1QB+eWN0ixH/1fePKpXX9IAfn1Xy5M0gW
	 Ph8pqa4qR0WRGRRtEmgu3HBTlnOY96tIlsN9J6eB7w5uK+F8XtLHzxvvHL1g7bPE9vPi9
	 X93YFhY6P/VzQiT1LTu2Lk/Sj4JEdQhoGIsnnf518ko4mFXRAKiNFmwbMLTm3DV0m6AUK
	 8jkl+5UijL6mOfDL6l5q6scuO4/oO69/QgHWYbv/WMKp0DXLycot7U3M89aZ8Iz7y/65m
	 xiLOBYi3ZtJwdwWngBCUisSoUU46SzWav80Wl7f0i+Mihx7M6CBkea6TFSiNfhpO2QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121578;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=HpmhdNvYn9SANptd8hd+jmIH73kSGcqw4GJEgF9wUyQ=;
	b=wy3JIKc5tqHAT0fxzhuhfkhkafABt1nxNae+avLiDmZehl5Ygy6oIZMq6hZOYzAEqgul
	 JQ1+7brWngo5Sq0VYt3sMwyZT2HjRLvbvKHlGI+qFzTLTZR4T9LqaaQONxV4lBnGBWH/P
	 vJUbx/+0b5Ld/PXPComgYYyGVw2ekuhWiVGs4TZX0XCi10sMHyF+JkSUd4Be7l/Ubmry4
	 lxzUMujeQQXIQzYtlqKEowM68ELCI6Zwtj5CUx1WEab7QaxTIb/r3FnEol0eWlE6FuS0B
	 RW0cJbqBMt93kRIXZ7q0hH/wVDkAdzuTF2g6sfOhuQQ7G2AJnHN7lDz4zE6dKyO8/hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ojWYQ0lR;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C2D0606A32E;
	Tue,  1 Dec 2026 10:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C2D0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ojWYQ0lR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=HpmhdNvYn9SANptd8hd+jmIH73kSGcqw4G
	JEgF9wUyQ=; b=ojWYQ0lR3IJbRXrz2teqN2hKkmhxAzvfmerZ2CyFieFq2Fl4KX
	GsrUtzw9b3Tw2Vph/Ki/LioXZEn4gPKdEqz0EMk+uH4N3PLwlz4a/oQ7cD9PvIqY
	dsdyNlukXPJcEmEnSFlrzLOQaZD3ed8v8fN/NOKwn+ojoS0TAKE5W3ymY=
Received: from xuqianhui.ustc.edu.cn (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCXDjPTow5rscMWAQ--.1143S4;
	Tue, 01 Dec 2026 18:39:20 +0800 (CST)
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
Subject: [PATCH v2 2/4] drm/panel: novatek-nt36536: finish setup before attaching DSI devices
Date: Tue,  1 Dec 2026 18:39:13 +0800
Message-ID: <20261201103915.3503057-3-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201103915.3503057-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261201103915.3503057-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCXDjPTow5rscMWAQ--.1143S4
X-Coremail-Antispam: 1UD129KBjvJXoW7ZrWrZF43tryxuFykAw15XFb_yoW8KFWUpF
	48ZFyayryrXr1xta9Iy3Z7WF1fZw4IqFyfKFWDG3Z7uFnrZr4j9ryUJ3yaya13Kry8ur13
	ZFsrAFyrAa4fZ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPGb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIE
	c7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I
	8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCF
	s4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x
	0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC2
	0s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI
	0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv2
	0xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2js
	IE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIF
	yTuYvjxUI8sqDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREHB2sOByIAjwAxsu

Attaching a DSI device can bind the DRM bridge and immediately prepare
the panel. Two things must be ready by then: the backlight device, which
prepare() enables, and the MIPI DSI format/mode flags of every DSI
device of a dual-DSI panel. Resolve the backlight before
drm_panel_add()/attach, and configure all DSI devices in a separate loop
before attaching any of them.

Fixes: 75a5dbd1f4f7 ("drm/panel: Add Novatek NT36536 panel driver")
Cc: <stable@vger.kernel.org>
Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
 drivers/gpu/drm/panel/panel-novatek-nt36536.c | 26 +++++++++++--------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36536.c b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
index 4d661033791b7..fb77ae437bbc8 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36536.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
@@ -439,6 +439,18 @@ static int novatek_probe(struct mipi_dsi_device *dsi)
 	ctx->dsi[0] = dsi;
 	mipi_dsi_set_drvdata(dsi, ctx);
 
+	/* Resolve suppliers before attachment can bind DRM and prepare the panel. */
+	if (desc->has_dcs_backlight) {
+		ctx->backlight = novatek_create_backlight(ctx);
+		if (IS_ERR(ctx->backlight))
+			return dev_err_probe(dev, PTR_ERR(ctx->backlight),
+					     "Failed to create backlight\n");
+	} else {
+		ret = drm_panel_of_backlight(&ctx->panel);
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to get backlight\n");
+	}
+
 	ctx->panel.prepare_prev_first = true;
 
 	ret = devm_drm_panel_add(dev, &ctx->panel);
@@ -450,23 +462,15 @@ static int novatek_probe(struct mipi_dsi_device *dsi)
 		ctx->dsi[i]->format = desc->format;
 		ctx->dsi[i]->mode_flags = desc->mode_flags;
 		ctx->dsi[i]->dsc = &ctx->dsc;
+	}
+
+	for (i = 0; i < num_dsi; i++) {
 		ret = devm_mipi_dsi_attach(dev, ctx->dsi[i]);
 		if (ret < 0)
 			return dev_err_probe(dev, ret,
 					     "Failed to attach to DSI host\n");
 	}
 
-	if (desc->has_dcs_backlight) {
-		ctx->backlight = novatek_create_backlight(ctx);
-		if (IS_ERR(ctx->backlight))
-			return dev_err_probe(dev, PTR_ERR(ctx->backlight),
-					     "Failed to create backlight\n");
-	} else {
-		ret = drm_panel_of_backlight(&ctx->panel);
-		if (ret)
-			return dev_err_probe(dev, ret, "Failed to get backlight\n");
-	}
-
 	return 0;
 }
 
-- 
2.53.0

