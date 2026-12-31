Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749049;
	b=vSdeAYPLNX/4xQbyaR/8orIXKBeocvftNMiiKDz5lSpAME+9/hwdCL9/3sbw6SAEBmvd
	 t3JqSDgaxgEumILt059hR/uJGYiGl8ViCUugiDKU4+ptO5mRK3jBqLxvnTntnnDWZvZQw
	 FDFQR7jH2VROvNFOkOOxR8QpKvghEVk7XPf5IDEdlChg/ZXVuW+Gi3Qd8NFyVUlikogsE
	 loFYhkw9YCHk7kt4jEvt8QRbY/TRzBNmpEFNVAtGqP+kpbFwpR+tehjN8EIpMQoSKfz2+
	 CPxykxEEqecBQ46PtkTl7qUgw0y5RjjK+CaYySZhVOVG4wfWOgQ26DsQ9vHYz7o91Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tHzkpONE12mp7IXEGRGhybGrUCrZ5iB5Xo2z6Z8fftA=;
	b=3N0Xsmr2I/2KeJvcFpFJ48XzYWEfOkKKZELYvdKDo+Nk9BU2b7JnjJZ3EdBS9MXDYEQ9
	 gj+1CsGiI0akfxLWl2rZZY15HDGHa7eWiN7ExiURMC+rbdsiQTfXvzP9Hw8mkLLVBbsKI
	 j+pN6orIzBMdiynNLPYExfn9Gz33mNoryTUcGwbN30EHRNlhzevqgq/qjLhtMN3+gXsxN
	 0igjf1Ii258aqZLd7Zt1vkhlMvzzeiIOi1DzK6/g7iMhTdVuW/DE+MwPvYADNk0+6gAVX
	 ue4I7Znffnk8jv1zukGx7f+oZzAd32gXTwFJ6G6Xb5Tsxu4oZsGM5GXpf7V9stSIW6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LsAjRI1L;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A3C606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1A3C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LsAjRI1L
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f2a3f8942aso2271373b3a.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749048; x=1799353848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tHzkpONE12mp7IXEGRGhybGrUCrZ5iB5Xo2z6Z8fftA=;
        b=LsAjRI1LvItbri016i4MFa7SRH2eyriqNebBej9e3hEab5rFGnZLNniuCY0ZjRQc2l
         bxsTAS7Pi6VbRap6GnYvWlfqSYo/ObcD22vFbvlyDk5C7+EoTqgI2LzbjK3RiBLFcN0C
         PZ+l6K96TJ4Wi0IyNq0aFZ5AZ2J43dNgfF7ZHXhk7eJ+A2sbPEvfFP3u8kxV0gN3MEnP
         HCU7bKibIwprbr07hgDwgc2NU12/mAtrlufTpvbwLw8ujJQepzFVy77GKsfBm0HbPYpn
         kwnCm6ImCl92nPx9tDBvbky2Sa2/JkEiKTIT/CJOHQS8qkiWXd/4PvqzsiQhUidOC1NB
         itYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749048; x=1799353848;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tHzkpONE12mp7IXEGRGhybGrUCrZ5iB5Xo2z6Z8fftA=;
        b=Sdl+OeT4qfY1CWj0WuuSPFsL5u9SiY5/m5fiT1VQyRrumUhiYDkAZZsFiPAsLYsZJU
         1qoRTeX9NGuKQkuIEqHdWT+SoDAJyrveMUi1boR0VaspFSv1n3oa8lIuIC0DG+zxss9i
         DD9NlcwCWW8XOUOfdWO6EN4uCeVdda+8AOMaDw8ZuMsPAb09ax0Ew0xdFELe8P++zCk4
         IjfCz27t7ZpNaWBs2gFgOV9OEiKDRgfsIbovTPZJI9tt83Y+3wWH9BnIVDeeyv1QzNfD
         Lm79GOpkon6R5k3zg1VzDjQP4iiVkQo5AmzWPNDlrg398g1IZOiXkSuRxa3QvEq6o+Ze
         cUPg==
X-Forwarded-Encrypted: i=1; AL+hErFIw7r3sA89lHeGC1refUGPDhOaUJlvwVnc2Zs2mdaaCGeYyrpmqj85FWmy94u+kSM8q/olG58=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxIxBqx8YmsDSJX3hMpni+LVm7C/I4SCGuFqokoB80ysiuKchW
	v7j5UJ/7UrlECiHAF+dBBBTjx7ffI2NGidCYGZC/epY7aCUO/7OOTln2
X-Gm-Gg: AZFdTZeJSm8Lqwu8bz9V2XSZ5DtDyApuxkZ1ozaA/9BGFy5PZ8Vslo56LAaUH/EVX9z
	zOv7wtMvRgNjE5NGivskN5k/3jnjKi+V5UK2I/EpZAX2QvfclhuDvVe3nZJkY9WYTDuXAND72NP
	hJ87464FcYN36xrTxOMKZcPk0+TQOmtpsA0HkcK1DQIKwC8YmFww/PTlsP9GvgbBIfdPAmi2McG
	sI0ruSuliB5VQ+6IjbkeumZ3cKQYHzDkPs0Xv0NWdwQSr8XaI6N5sPggZ9vQTPSY1wXikKsx/ce
	B6vXv2K2XV7pFZ9Pj5ntk/ZXXjNvR7QtWj+wMwQ461YUtAeL9OKyf7sJbMjshQi5UHzIFXLrgsI
	mvoNRwS7DI77CwGTCGlkHsfDKXgWpS8xCxbjaf7h9/xtWVEgskTmwhI7cZF1nIHT3wk2g+2/Eqy
	zhTfmFDKVgNVLWaqaoHQx6Ewl0gXsYKQ5rsMwvsEph3NeCCBfvaStxUFVJSrrw4gk/v4bTFubqw
	T/7V7epLZC3QDt28U9t/5jzzMMugTGkhcYL/t+htvzqPLPZMmIOuz9cHRcW2Ic50a5fKYk9HrZO
	GOpohyR/N0acj/fpWqtQ5UqPeZWaCoGZSeI=
X-Received: by 2002:a17:902:ec86:b0:2f0:4168:fb35 with SMTP id d9443c01a7336-2f7722e78e4mr246557035ad.11.1798749048186;
        Thu, 31 Dec 2026 12:30:48 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f741f30a02sm228183875ad.63.2026.12.31.12.30.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:30:47 -0800 (PST)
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
Subject: [PATCH] drm/bridge: adv7511: free IRQ and cancel hpd_work on remove
Date: Fri,  1 Jan 2027 04:30:41 +0800
Message-ID: <20261231203041.3227654-1-0xbeac@gmail.com>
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

adv7511_remove() never stops the shared HPD interrupt or cancels
hpd_work.  A shared IRQ can schedule hpd_work while remove is tearing
down, and a pending hpd_work can run after the containing struct adv7511
has been freed.

Free the IRQ and cancel hpd_work before unregistering the bridge and
auxiliary I2C devices.

Fixes: 518cb7057a59 ("drm/bridge: adv7511: Use work_struct to defer hotplug handing to out of irq context")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/bridge/adv7511/adv7511_drv.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/bridge/adv7511/adv7511_drv.c b/drivers/gpu/drm/bridge/adv7511/adv7511_drv.c
index d3964ad..b04a212 100644
--- a/drivers/gpu/drm/bridge/adv7511/adv7511_drv.c
+++ b/drivers/gpu/drm/bridge/adv7511/adv7511_drv.c
@@ -1408,6 +1408,10 @@ static void adv7511_remove(struct i2c_client *i2c)
 {
 	struct adv7511 *adv7511 = i2c_get_clientdata(i2c);
 
+	if (adv7511->i2c_main->irq)
+		devm_free_irq(&i2c->dev, adv7511->i2c_main->irq, adv7511);
+	cancel_work_sync(&adv7511->hpd_work);
+
 	of_node_put(adv7511->host_node);
 
 	adv7511_uninit_regulators(adv7511);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

