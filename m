Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797325853;
	b=WutXzz6Y+Lz1PeptRMbNdV36G43BE2kXVPLEQHBCAAdIvFHZaGMpbyjtB0lwfiBKw6v6
	 LVeNTMD7D6XE/ZqB9A1MSl7yBO13oY42oPGJBahg/VVXflCF69+iDCpyxV1o4w1amwokc
	 PO80KqiolqtFRWfR7OhldTkiF+Rnasf1DnJChqYEbLjRROS1jyYEUg2SVslddWaB876KV
	 o2b+Ei+DogpbIJi0Nqh1/5gqHkOFIKR4w2ywI0/JzTNUp4Zw3m1Hxeci25ZeRAhbyIK7I
	 cejTUPXEa7g7Xxc/szQ63XfMAA7YumSTnKYOmj2PZ4vykkGi+3xRDVVrCA48B2TkGUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325853;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hgpPhXIdSAuuemT1rVXP6r6ZEIJX3VNpg3VuNcMkl3w=;
	b=Su2SOO3jAbmsI++ZeyFJacg80SrkK+lYlVL86uMnEu1LYrJyGNsTH8woMNjIt4XL6NDD
	 yarDz3oPDqOoockjuAQSRYikCc6CTakxjr3akkHm0bvW9T1WtRuqsTtjLiuCZY/9R2YoE
	 M+j6qXhz2IniNGHJJ2TPY0A3SnlC4/XN0OGRjWGcuA1j3PZi2zix+5EMsiXRLedYYvQba
	 fUVei0i2tKMFFJuAITAjZHqxwOywP6tV2ZJmBkBu91e2Zfa2JeKtxJOmecFHwhAOMtorm
	 dUppWaAqnDC8G0s64/pZp8E4vzJ/AEBIfl5M3ckMBAkUDE9Obn+5Yp534WJJVqPwrtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7pU9sUq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F29606A33C;
	Tue, 15 Dec 2026 09:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7pU9sUq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797325853;
	b=miSb8knd+lNbXg3eYzH2z+JUdxM+ThcZwS+eNRHkCShVhS3JXraFaNlNCAJm7tbsA2np
	 gAFudJFT/LWBDuOeeWEGlVaRw/kFxma9mWXHkyXDi/2eCHNv+6/SDmj3OVelrcXi7jyLC
	 MO+kDNTG1nV4BZOH1pGPyZCCeI9Xm+rpzOLWSF2BB6Cu5R6aB+9CQT/lbzo1BlfFIeCl0
	 F9d2nae7X2Nh+RmLh047NiRDl9EU5m+CPGv5QkEIdUR/+0lsU9qZdcuEmUwjkyAwBwbk0
	 PpIQdAP7jUgagcllKXlVMtTkRGZ1rzN7LgzRpL5zjBI4OcGdKrWSPkFDY/k7Izl2FXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797325853;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hgpPhXIdSAuuemT1rVXP6r6ZEIJX3VNpg3VuNcMkl3w=;
	b=w7YvlkWTVGNWb1HcOLHZsEyW3qGVqBZUeDWER8vPvp81ztVp3Gg130OY9E+0Imm69nu8
	 wl6nMpIcsMOs1JeklLjdL8xcR3vmzxZG+rawwaiHyhzpEtY3mzeV4Brk4YUGtZoKKt69h
	 WraNiS0l3E9NRhO+UNtY7LLu/eKd8CvxH5mwUJWvXAg7AIkICn+yAQZduPMRfRkWCR45Q
	 OwOOVtblaRfLGavc7YT1kGSHQ5CuM7qVCu5eqdJRQvo4inEfJmlK7Lop/cU7EOFlJbUFm
	 069GLoba85bh2b82jYzZQDI22iaErahVm3Ta1kkyliCfw2/PcS8hxGnnGCE8vG8xOYw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 37A341F01567;
	Tue, 15 Dec 2026 09:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325853;
	bh=hgpPhXIdSAuuemT1rVXP6r6ZEIJX3VNpg3VuNcMkl3w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N7pU9sUqYD2Nn8f160MyBLgDfUSK3nyPkVHIO5ky1Th3pSngaunD0NL9gDwhZ3gcF
	 v/VwWmugo5QYOEypgKqjio/DiJlGUE/35XlhS2d/YIE5hkCK4FrA/xLiiRhQtgNfMn
	 9QQRrYS/ahVmOcTismu0DQLsjR6t0Y7yJgd2DcbyUWwnE1m1KHa2A3E//j6cWIpY+u
	 LNo98yzmrn2E41pBJxqnsPQQe+iIH+Bx2NLtwCFBHXDJcdjmTVD91Mf0b6mZ4DhGRc
	 aU425RJttkNpFeIfSLhnZIdUrhGRHHBghDqNr0GwdSxVamvKg250EgwF3cMGn1lOSc
	 lgTO9itHx3RSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B415854074;
	Tue, 15 Dec 2026 09:10:51 +0000 (UTC)
From: Karp Arabachyan via B4 Relay <devnull+karpacho8.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 12:10:49 +0300
Subject: [PATCH 2/2] drm/mediatek: Wait for the mutex driver to bind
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
Message-Id: <20261215-mtk-drm-probe-order-v1-2-67d5723e5fba@gmail.com>
References: <20261215-mtk-drm-probe-order-v1-0-67d5723e5fba@gmail.com>
In-Reply-To: <20261215-mtk-drm-probe-order-v1-0-67d5723e5fba@gmail.com>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Rex-BC Chen <rex-bc.chen@mediatek.com>, dri-devel@lists.freedesktop.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org, 
 Karp Arabachyan <karpacho8@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797325850; l=1420;
 i=karpacho8@gmail.com; s=20261214; h=from:subject:message-id;
 bh=yrXrOFRkaFXCmZ5y0L+BTxDlq7KMm03jhJZoBouSoeg=;
 b=+mxbjC6VsPZX5a0vgsAEMtzKe2kOt6scg86bhoHRVW9Nnt5EaFkv4w/q0e3Pr/gut6Imz/qlY
 LjQTW+IE/HTBWEnmYLxxV+SOGgC9YG68ZMnKCRfI0OBIfXJVWVLxEzY
X-Developer-Key: i=karpacho8@gmail.com; a=ed25519;
 pk=isAeDsLzAggQuxLMx36bYb1MGG32Hqe0nigmU/noZRY=
X-Endpoint-Received: by B4 Relay for karpacho8@gmail.com/20261214 with
 auth_id=1881
X-Original-From: Karp Arabachyan <karpacho8@gmail.com>
Reply-To: karpacho8@gmail.com
Content-Transfer-Encoding: 7bit

From: Karp Arabachyan <karpacho8@gmail.com>

mtk_drm_bind() looks the mutex up by its device node and goes on as
soon as the device exists. The mutex is not a component, so its driver
may not have bound yet: it may be still to come in the probe order or
have deferred its own probe. mtk_crtc_create() then calls
mtk_mutex_get() on it, which dereferences the driver data the mutex
driver has not set yet.

Defer the bind until the mutex driver is bound, as it is already
deferred until the mutex device exists.

Fixes: e1e4f7fea375 ("soc / drm: mediatek: Move mtk mutex driver to soc folder")
Cc: stable@vger.kernel.org
Signed-off-by: Karp Arabachyan <karpacho8@gmail.com>
---
 drivers/gpu/drm/mediatek/mtk_drm_drv.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/mediatek/mtk_drm_drv.c b/drivers/gpu/drm/mediatek/mtk_drm_drv.c
index b2bceab41..26417856c 100644
--- a/drivers/gpu/drm/mediatek/mtk_drm_drv.c
+++ b/drivers/gpu/drm/mediatek/mtk_drm_drv.c
@@ -639,6 +639,14 @@ static int mtk_drm_bind(struct device *dev)
 		return -EPROBE_DEFER;
 	}
 
+	/* The mutex is not a component: its driver may not be bound yet */
+	if (!device_is_bound(&pdev->dev)) {
+		dev_dbg(dev, "Waiting for disp-mutex driver %pOF\n",
+			private->mutex_node);
+		put_device(&pdev->dev);
+		return -EPROBE_DEFER;
+	}
+
 	private->mutex_dev = &pdev->dev;
 	private->mtk_drm_bound = true;
 	private->dev = dev;

-- 
2.53.0


