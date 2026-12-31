Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749056;
	b=qfspvC25BxvOz+ylOFk4+BQEm5VOzRtDfyXMUCv0kbOqWbahtE9NbKmnsXsZzrgV58Ba
	 4C4snwRxQQX9nX3pCpu4CtODHlbrCS0cRnhRLK6+MQfQ4AJ82gD0LAxYPD5y2u2FevZPA
	 sW5s6DfhWjqfCYUIJzFvd9gYQDUI3dGcuZwKGPZ6bu69esC8X7Zj0jez0/rNhQNDS9KY4
	 8LqlsSd0hIP/kTbX1X2GiKqffUACeIEGGayJ3TyNqWqf1aM2Kw9GWEaI64P8OVZbvLCRG
	 r8WY0RiMU388tvvMpzUoroMtPKl/zWThxs7cn/Rt7heU+g3jE9bSHkafw5NkebOrSuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d3t9Inox8g1wscw4H1EkBkMToLYN/rOxKbvgxQbaT+Y=;
	b=0laDd1Nw+c6RJXYecBENLCuDu0AsrYbln5sU/o4mBThY8zDxnvyk3bcheHw9hIC9PUDy
	 0BEH8sV1EdBPAh4YJbhuDReBwlrDmPUJkm9lceUgnWndRLpGM3JJ9VpW+Oh1KEmSrcq1I
	 /DpOx/FkfQ+y5YR++2PAIjWjLHijDVM3p/maVz44BYLp2nGUv/P6FkP89L8m0QpizW7re
	 FoBSJ5kb/4uNyRZUGplpk3zGxlnec5nOGBjM6aA0Y51d1+UX+RUiJ1I6oMmKRjqcWV04/
	 51AzQzMJXvVE4bgn4rr/6xPl0q4Ewpp4PkwfNjtoDATY1xlEvRrsi0Dn+Pu1IaUP4+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvzQ78sd;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D59F606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D59F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvzQ78sd
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso5456690b3a.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749056; x=1799353856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d3t9Inox8g1wscw4H1EkBkMToLYN/rOxKbvgxQbaT+Y=;
        b=XvzQ78sdvwsH3AfajH97em9hYoMR4U4p82ynwTMmnKkCV5A8SBCD9TXQ0P4Yq7u8Ow
         FQrirsC1mfpKTo4UDH8WvEYgZlKEh8MBhITVBTKFeSjaLChXJYQ/zaroSctagAmSzlnV
         yaOFiAWNvasL+qFfKZ1QCzz+4oGD8FyO2mikFiHYWCa9WNU/nEoAXKTa5H1PXNofadZT
         sdKviD8ckbzpD/cjrKglMvzgQs6gFXNwhsGvKBacFxhWGp6ddx0XvM0iDYBDQ9B42dk9
         pXq0kYJWpxJQ/GUPzIhFp2YRfCUfbh8QDir188YasSUFOtpPdmqJzsu3Rjxc7ZJ/o1xO
         6ydg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749056; x=1799353856;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d3t9Inox8g1wscw4H1EkBkMToLYN/rOxKbvgxQbaT+Y=;
        b=RIOjNE9/Ip2bj5Utg/bjbgRbIcLagypnx8h7Bc5SZg4PHhpXFZ7OoqsN/li7MV5ZBR
         MUtC3aPBia8t9xWQ5MPpesLAjoPnaGJNTY9580okAZKzL3YjwemMik/0KSxeHOsl/ToE
         zD4CIVNPgNHMjlF+iDhNRoGxmpn9Z4vrJKav4GS0zGFUqXXbNtx08cuIpac4xIUfIfze
         DwRnM0fMzAQmY8XVraG6MBF2XSHWOEfcOLzJnsNnjRV9mUwfdQsal3qSPXibdA/9/Lms
         4V4UPh/tBxz+2rbxc0DQ65KuRWed6yw0HXOePv4hN0WVtXCeBiW39gmyftVtyq4wWMQm
         akWg==
X-Forwarded-Encrypted: i=1; AL+hErF9q9b27m/lrSKhsTRzSTvNmywXxX02ywMeTrr9esaXMxXn/Xs4PlXyayhlnoTQuPWyGsbfyU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFigKjLfSA22C7EWLc/V8IERQRYshxuPMQYLO+RN1MTioUEzVYz
	PCTkPXL/ExJ7Y76F8jl4pyPi0JE5zlOqcG/xbsA3RpSue2mddeepkTPy
X-Gm-Gg: AZFdTZeF/LFmgZsRyFjcNfbVdSAi8d2zYqS/M0c3C26Vfb298CPUUG36XNk6qDEbhlG
	9tSmPiwHmKMdFxKUKwyudBMB2Xf4rLN0A6h+49oy0bG7e9zXjUWGoXPn78rfYoyKd832I83pQcL
	RmlfdUXle480g5U7W44oQjVR1o0g6icsfhROBGj+dpJDcjsTWL0Tdu7DJhlFUJX3qyTrGACdHP6
	JITvaEDjRS0lK3Osblpx5E6Ml6UuviafEoycjWZWuFDMVWWVu4aDWQ4lC83pLjWJDPpSN9k9HvC
	poOw8Hyo555dgrnG4tcoO2k7gh77gEUbDSwAxf7lJKUsm4gi3JaeArZBPxcxqfyEphPKluD+qT2
	U3Pug6fe4zoNPNvf+dTzLVbP62x9qJAI3/OxNcJyjMvg6Qjv62k1D825P4hEFcETHGUy5Xv64Z1
	JfVIrpHWtSZWbuhXMEc87VcESDXjcj9fV+Qd4RxISdhtHnxY//mfowTi8dEwLs2lpuBOrqbpi0j
	Wid3ebny1UtMHiY5wEaIbiDB1e59PM20He5wKpHZYijMbWL73pC0xkuvybnL1GSiRefa4mlVP69
	iIUJCGGwHl3WgPkjcutVr2z5+/S5aA+yLYA=
X-Received: by 2002:a17:90a:d2d0:b0:3bc:ce5b:1f0d with SMTP id 98e67ed59e1d1-3bcce5b2106mr5911472a91.0.1798749055791;
        Thu, 31 Dec 2026 12:30:55 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm41760889a91.9.2026.12.31.12.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:30:55 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/bridge: cdns-mhdp8546: free IRQ and cancel hpd_work
Date: Fri,  1 Jan 2027 04:30:49 +0800
Message-ID: <20261231203049.3227775-1-0xbeac@gmail.com>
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

cdns_mhdp_remove() flushes hpd_work but leaves the shared IRQ
registered until devres teardown.  The IRQ handler can schedule hpd_work
again after the flush, so the work runs after the platform device and
the containing struct cdns_mhdp_device have been freed.

Free the IRQ before the bridge teardown and cancel hpd_work so it cannot
be requeued.

Fixes: fb43aa0acdfd ("drm: bridge: Add support for Cadence MHDP8546 DPI/DP bridge")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c b/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c
index f47717b..7192849 100644
--- a/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c
+++ b/drivers/gpu/drm/bridge/cadence/cdns-mhdp8546-core.c
@@ -2403,7 +2403,11 @@ static void cdns_mhdp_remove(struct platform_device *pdev)
 {
 	struct cdns_mhdp_device *mhdp = platform_get_drvdata(pdev);
 	unsigned long timeout = msecs_to_jiffies(100);
-	int ret;
+	int irq, ret;
+
+	irq = platform_get_irq(pdev, 0);
+	if (irq > 0)
+		devm_free_irq(&pdev->dev, irq, mhdp);
 
 	drm_bridge_remove(&mhdp->bridge);
 
@@ -2433,7 +2437,7 @@ static void cdns_mhdp_remove(struct platform_device *pdev)
 	pm_runtime_disable(&pdev->dev);
 
 	cancel_work_sync(&mhdp->modeset_retry_work);
-	flush_work(&mhdp->hpd_work);
+	cancel_work_sync(&mhdp->hpd_work);
 	/* Ignoring mhdp->hdcp.check_work and mhdp->hdcp.prop_work here. */
 }
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

