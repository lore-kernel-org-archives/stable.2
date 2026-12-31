Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749021;
	b=p6L7bqjEpJi/rUopk9OoP0wkRyzfRLrEym/jQgbhe8fJd5EFCm8EN4JcFVbdyxebBHKw
	 Ub3qtHgS2CH5aIC+baE3repvH4NxnWja6dZYUS3VXqI32iEGFrnckZd4n1/AST94A+YxN
	 91klCLLy9dBUUkV3TdIulph7KscOef/FzHmd0z3DWuCElR48hhg3wF/v4GkA73Cav5f+n
	 WWzrxq1LwKrgWtSL93gSTLgD/639Y7p5S8K537/S4V49xKsXe+9bVwbpsP6ukHZWJ8gLS
	 OI/h+pXMvmcVbH+Bm4tX07eoSCC4el1vyBS3gnc2/uVbgudNbDgMmy7P8Mo4Ia5Jisg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bTulQGjbd+77HTUYxf2z6cLA7LLj3jv743KyZ74H8VA=;
	b=uVkD3CUq/0JpxzOvmJqunutBa/BJVPBj1EFyof1bON8BuZn7M2kA7RcMrj2SbuzHbw5O
	 GP4BHRohchDeLCXMU90VZMWh4qK98EQoBFzjm5y7bpzivQaOTXE1V48PieRRGxTy7cPRK
	 74ymcORgoQttm0rq/C8Lcge3wxpxBxvUZnjFcHEv4tV7Y+mctq/aIRmYwg8Fktgbl7dJ3
	 YLnaB4M428+Kpe8ofoZns6coYpdlqWGMPf1hkGiBl90zH2a8KQPPqk7Q+hVBe4bC8ZL03
	 txD1y0ru4+tNQPmLCLbypOmd7F1mB+7aQH728nEVfQcdA89gS0kDD6ARNwDzbKrhFlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZfuG+86;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6F8606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B6F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZfuG+86
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386bd881d39so14015665eec.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749021; x=1799353821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bTulQGjbd+77HTUYxf2z6cLA7LLj3jv743KyZ74H8VA=;
        b=mZfuG+86HfatnIrq7mwyRR+b1hYpHHeDxTfq1K4XwCnFVdXvvfC66nfRvOoDF1u/b9
         4qE/3fapA3U9falGCreqGMgCQtE+hR46dXYfo6hSTOr1LsW1nWlhTwpzzTF0jZXKN789
         qJhL1tVTvpCbx0ievapnDu2n0pLQkKdBKH7SLVyxiIJCjXgP9dgNMp+P7noLU1rnl7LU
         ZlyZiTq5nnZgDMwZjsncfyADCNPaxdijIF/ZUxoNVRyWz5zJXKqkvTib6K6foDYBwuZ6
         GnuwKdJneT20dtoUrOtAvoE8oGD9vQz13sI1E4k6s73yxtWVFyssvCY+KMeTZtkDqUca
         BVpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749021; x=1799353821;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bTulQGjbd+77HTUYxf2z6cLA7LLj3jv743KyZ74H8VA=;
        b=qrGNk+YRJq6qYgUP8JPuI5Bz9DJQ1V25ZruX/sP+M2vI5JSkIjzgL/59DqNFNoFWcQ
         h+O0iJm/aSubCju8xZf4s9DqjkoEA6EvAu71fUJGCCCUdT5RF4e3irNQJAYN+imdgYcd
         7E0IagCOt2g5ikgqNOl5P2NCqtEFoiuQMqFziNS9zXTV+cJZNT6qnotMCqaleKdmqd6S
         hi2KG9pvRZdjAy5Ygtrt3cjPqGO6Uy5lGZFrhI/+ygIcAXUeEP3IvGIezCccFqyqieyv
         Gy5PDh1LdlxJDKLOd0n/mTiB4w755uiX6I4NOMdZ7oYQjcNKeirvqoMS4UisEruauNUe
         B8Qg==
X-Forwarded-Encrypted: i=1; AL+hErGp07hcLhfq0S/3D1Ii6NkSp2kJWOk1K9ohGfhbP0ULecdqkDR5s/KWWhff8UhMqMu0396vf/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsLcHr/yuTImtfekbRUq3+wAW9VTZ8mWjckDNvORoX8XZaruk7
	lwH2VGO8VMuISXHon5eCum9tiTOMjFGjdqEFKm/A8H7E6/08H7knfOeF
X-Gm-Gg: AZFdTZdgq/jXzFzeJM29FZ6BgTkL03CAgeRvPJ2YD6cEN/3n1jlHIdfMk1VQtx6N8W1
	e8XHuS9fWWkfULkISssjtC3uq1r9fWTJYgEJzWYvpsG7+r9z46rQg9Sn0q2tBvMXO5qpMn23iT2
	/UrUHcw2AefUroMetwWhgLegv9/VNFCzmHCmnEcUAduPEnr15e4zsr/TheizGw9w9fdcHxzUomr
	qyTCwibmKIM34jMUaUuhp4EBv7lCWOvJIo32b6LAa0Esu5cecklrlMhsjeuGVPJ7OwKHFpq25UJ
	pzyod0QhmMZ613xYkd1rpHa2ZdPH1s/kK13RXMmleTPrsXU2gR7MXMbChccYsd5z/3ehNBi8QDd
	5Mqf5EdS0Oy77GSOgEgd2Z8UeVk6dxN5m9miNk998CkD2pyJf9x1XfVOncwi4X3cibprekgK90x
	qb3Lh9T+c+tD8FfziUb/IE4i22PFnQQi/MgI7p8TC7TckDDzAcK28CDvt0NgTOw5yPfkPusKWGW
	lPOiarq7i4p1QzE6rYhgX0Ty4JBOXwGvAwCkx2wNsXkXTdjAjRxwRjKIitHzgWCdZ5LGKqrGF2J
	mp/hYE4qzzuIknHtmizSrCEQnLquyeFbR/A=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38b27906c26mr45630242eec.26.1798749020792;
        Thu, 31 Dec 2026 12:30:20 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm95710841eec.0.2026.12.31.12.30.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:30:20 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Marek Vasut <marex@denx.de>,
	Stefan Agner <stefan@agner.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/lcdif: free the IRQ before dropping the DRM device
Date: Fri,  1 Jan 2027 04:30:13 +0800
Message-ID: <20261231203013.3227143-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

lcdif_load() registers its interrupt with devm_request_irq() on the DRM
device, but lcdif_unload() only clears drm->dev_private and lcdif_remove()
drops the last DRM device reference with drm_dev_put().  The IRQ handler
therefore remains registered until devres teardown and can run with a
freed drm_device after remove returns.

Release the IRQ explicitly in lcdif_unload() before clearing dev_private.

Fixes: 9db35bb349a0 ("drm: lcdif: Add support for i.MX8MP LCDIF variant")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/mxsfb/lcdif_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lcdif_drv.c
index 2be5a76..4457dbc 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c
@@ -222,6 +222,8 @@ static void lcdif_unload(struct drm_device *drm)
 
 	drm_kms_helper_poll_fini(drm);
 
+	devm_free_irq(drm->dev, lcdif->irq, drm);
+
 	pm_runtime_put_sync(drm->dev);
 	pm_runtime_disable(drm->dev);
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

