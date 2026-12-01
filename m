Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116241;
	b=K+Ji87cPLtoZ80vgj+Ae5cjYFkv8o14e14FjysXAuc9b4h4CZTyJqySaIfaRISN4wwvG
	 vFEpQPx6bh7eo+cjguY6iGegpFCpBHI5A11Ofds3Tj8QA+mo/dwDoqvHMEXuLcLb8jOoF
	 vrrFUa8GosWPK62BxuHWNDAZetS9UaRWlH5D3b+8B99GWtEH9G4+m60Vf8j+wedpS4sl9
	 BVgIMo4eB551++m/sMLe4t5oBg5FrnSOG/5bnbfE3dIxhY0gyrcE+KXCW7pR2OMSVyd0s
	 S8GxjsQn981y81ZXymDRbB8nMg5zA5C9Jk/3slJ17odgPTpRUfjbPWGr6VkUDfPK9pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jtZf1I3dOhANNN6uCJa5hvEKLnpI6AQWpL4vAAFIpdE=;
	b=MugZurkScPK4IS4X8sxg3rBLaNpihKEu8cs+WuMqIBT8WB5TVQcR/EfSQP7gnbefXOvM
	 yqGaiWTSkd+q2Ld4IDhIqxNZOcXRmnyDTDNAjRSXSdfJUjUetOa2Vl8FxIjyqqi6Ner9a
	 17fdO9D377AUSGpdzCJRpcpRvW38DiuXySWd5J8bExrRMoHg1ig5zK8y7MUki+1VBCXee
	 Xxibh3ERU+hI2X2zel7JcwXTcyYVGugZ0GiW1aoh6mF1FpU016oG8FKJ5j08J8E30SMGY
	 W5Lhh3a1JIt6Q0s00qYU6LC2c9eMB8DEjFgyDYafz4ViIOimkhcx5AK87n7kL7zjDxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlYC2XLZ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B18606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 09:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B18606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlYC2XLZ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso141460455e9.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 01:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116239; x=1796721039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jtZf1I3dOhANNN6uCJa5hvEKLnpI6AQWpL4vAAFIpdE=;
        b=vlYC2XLZqp3GR+ABRV42XcHXM9Nu7xEcSrFrDArMlOAq8FbVlJLk0JR2mpkHZeh14m
         lbKZFk206lFG5OEQlOiO94gqUgZNOsgJqhDa9vNqT8loBFiVm3v6eijCDoxlp4c6B1fH
         kdQFoZT28BjwwXGsQU7TonkET5MPsb9VX2DZDF3b5AsJURBqIvx0Tl1tRjnhtqbvmATN
         1BUkkMLGLKntPAv99pTJwnf+ATFjfHC5g5CFu/uk/9KlVZr48svrqqkYj7TaQr3Wltts
         oZmxitkZ8TRQbySvySystLcrrYKiNq4KWzw30VyhtdfyZssGjrYCeseArmYuV2trhecN
         cF6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116239; x=1796721039;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jtZf1I3dOhANNN6uCJa5hvEKLnpI6AQWpL4vAAFIpdE=;
        b=Wnd2RqMOhjIIjdyG2AN7z+DyLsGdEIqvc4APFYNcQDHrLKR3ZiiJmCVLs5gvrkSVtA
         jbyL3/szKBTyIxb7A8w5IA+yyZ4uBet9V+xVSfXj1U9sD7MEiOFxt0n1rn5jQ7DUsLxU
         3mgMVmmCaXZPIAt5c4A4ctF7cU6EyfUlsKj6gWc4lQQztrcvwRr24sQoOpKTi0WZF2C0
         owAn7cnm/xlfwilveDKhUY02zkldiZ709vlybZMwtY2Pn98KBSuFbg4RiswoeEIo8tYT
         xnS7hY74PJDUZU8QPvmXhe3GGrOwL1JHzLG0BiJ4Vp55TFGnMyfSFjpNuWcY2/ZbheuV
         6dEw==
X-Forwarded-Encrypted: i=1; AL+hErHFKStoALABwiDXNOlpqLOCsP+18PqxJjFUc3Rokk3vPzAvh5DvsfYch1OLn42a49vzQNTGjCA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2P3ab+h9I7ot5zDFonHjFvf/74FSWfdplnSdHimX33hiYiAM7
	h1gs+sRm0cAcUd2dfvUZJlDFqF/pWgqslZyj8AXWdxOx2ZRvOTVECwpg
X-Gm-Gg: AZFdTZdPrBO9+aAWpQiH2J60DTxKi4700Myb+clan7/5MQeZO7NdStEHMSTiUQM08US
	9YpbTVcZSEaHN/52M05Q7xbc9mXtHDaR6hncvqCWbo7qwvtNExvxuv3MK2iGRTfMijmXZgt18AP
	4yV5ImBKXzbSawUHHe1kC/eNd+xr4mY9lZbGQQYI2fdKIwYDxNQvLPYMzZMwMnd6qhZqSAT3Qjk
	r42T4jh3JQ2rmPfYmWmtwvTG8DysDty64ZAXkQWOt+sThL6ziiH2E35XlxqXZRRIEbpWzZJ+Vyk
	suq+vk5D7YOd4+MDeUHwxfHbznMgxai/qxYYG5oM8l7IXcoKZSJ9O/yF0NPC+gxymDR/583tEyU
	zBSJXRq0a3Gg2pnz/QhK5v27ecJNkyC+31ICA93yf6m3yDTdkjvFKeXIT13gthgRySuxC0H1MeY
	ou1bseP7Jpw2kL/vCj+W8xjL2zTHwHSlnWiLfU8ccgD5wUv0UvDt5mpPaOTjFsRggk6bDIAuRQY
	5V4PNmf+Aq0gDUhypaPtlctPgib9JLY/thKnXqS8/NtGQSz3qGZZHFdyPxYHHq/PjmlwF17xwru
	7g3KUEgiBdMwCPJC2Tb0TgYrPkcxAWcQudffErNX5wlEMiVq6L10BURs
X-Received: by 2002:a05:600c:4755:b0:4bb:7033:de79 with SMTP id 5b1f17b1804b1-4bb8881dd02mr756341205e9.35.1796116238612;
        Tue, 01 Dec 2026 01:10:38 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.116.4.158])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm846922165e9.2.2026.12.01.01.10.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:10:38 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Jyri Sarha <jyri.sarha@iki.fi>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Kory Maincent <kory.maincent@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/tilcdc: Fix the driver data used in suspend and resume
Date: Tue,  1 Dec 2026 10:10:36 +0100
Message-Id: <20261201091036.230021-1-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The probe stores the driver private structure as driver data, but the
suspend and resume callbacks read it back as a struct drm_device. Since
the DRM device is embedded in the private structure, but not at its
start, they pass a wrong pointer to drm_mode_config_helper_suspend() and
drm_mode_config_helper_resume(), and suspend oopses:

  Unable to handle kernel paging request at virtual address 3bd8be0c

Get the private structure and use the DRM device embedded in it.

Fixes: 3301302060da ("drm/tilcdc: Modernize driver initialization and cleanup paths")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/gpu/drm/tilcdc/tilcdc_drv.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/tilcdc/tilcdc_drv.c b/drivers/gpu/drm/tilcdc/tilcdc_drv.c
index 1d6c9a423a41..e82cb2686c5f 100644
--- a/drivers/gpu/drm/tilcdc/tilcdc_drv.c
+++ b/drivers/gpu/drm/tilcdc/tilcdc_drv.c
@@ -235,7 +235,8 @@ static const struct drm_driver tilcdc_driver = {
 
 static int tilcdc_pm_suspend(struct device *dev)
 {
-	struct drm_device *ddev = dev_get_drvdata(dev);
+	struct tilcdc_drm_private *priv = dev_get_drvdata(dev);
+	struct drm_device *ddev = &priv->ddev;
 	int ret = 0;
 
 	ret = drm_mode_config_helper_suspend(ddev);
@@ -248,7 +249,8 @@ static int tilcdc_pm_suspend(struct device *dev)
 
 static int tilcdc_pm_resume(struct device *dev)
 {
-	struct drm_device *ddev = dev_get_drvdata(dev);
+	struct tilcdc_drm_private *priv = dev_get_drvdata(dev);
+	struct drm_device *ddev = &priv->ddev;
 
 	/* Select default pin state */
 	pinctrl_pm_select_default_state(dev);

base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
-- 
2.39.5

