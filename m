Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804803;
	b=DUwQ0sIGVPQChdqcqjiByZGijYIhnN5z1fXjG8q+QvAjiBRxOFErqVS6iXIO2d+ytu5z
	 fzI0QJAPWBqsRRy1zWfcgqdwFKimkC+wNU2rYfE2+BafyrkBD1UnEGIU8xKYEOArAckvJ
	 gptxdiFnF5KDBlztjZHx+OfziDilXDK9C4/Mi/s7++Y4wXwto+jIJBkwmRwqFRrr+xWzG
	 Ua2ao0jh/iyARRrfA1XhYle5/tXTUrHuc6MrwMvxI6k+4RBmBd6lnMN0Oie6JOH2Z/Kp3
	 rzLRBgzmjpdJKzr1CdRvFOPGMw0JK38k6mBBWtfrpnhUvdrP4ieXyINejMtsZpfnwDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QUtEpuZcbfiSXgO2ljOoMnojraYaDG2BxSDSD0bTC1A=;
	b=Bl5UaG7Hf0YSuWaG8FQqamVIlAjpWDA8Z6x7Gtsu0KMIyf+5X5DUeOoIeoHwzR7PtMhF
	 65bEjYTKU1s1X+GajVdit/dtBHghwqq3Jlrx1gwSENAddXBP7PMb/s+Wm9QXSnEe73Z/h
	 F6TDgig0NwrPRIJYsrn+s870rh/S1QP5qcN0nQHuY2Pt/jNpaFJPuiOGl5N9kzea6R4NH
	 5E12XPcFKFDng9DYsSaUm/44+GF9tLZU7q6/vPDCXx9p+aaQovQoqydSMZ8sIPLbmI8ob
	 Si+bL9LxC4l69aGuqzLkTI8XvLkMY9rH8nqDzD4SHISC4NLLIqjgQRx/OEkr0OvaCpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wr4BhtZ4;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CE5606A33E
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60CE5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wr4BhtZ4
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so2542509f8f.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 14:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797804802; x=1798409602; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QUtEpuZcbfiSXgO2ljOoMnojraYaDG2BxSDSD0bTC1A=;
        b=Wr4BhtZ4DcV8IhIlNSmA8jdGlDaVg2r7PLuXxzFAKzMPFFdgJpNHYEWTD/BF8begtj
         KDeG121vzW1CyoqP2Y1TCyGUCLW0s1SZghteejsuy+dv0HDc/12gLZLZ9r1mt38bVQI7
         V31quaztcSK/NE8H2tX0sEwOtULR4C5JJTvT02fn4OlaM5hiH78bzOkGOcEdA17kx9lb
         Zj5eRoylMCY1e+BHS5B5iqc8YY3a9WYEKGkp+UjNMsZAU1hBRBkZS5Iz8vQBFAjyorWH
         iZ/0BlDbrHcvUlyII8e5kmIaftCaDcJzepC1idH3gzKEnpFBEnd0SEe4i7rlog9I6cy9
         th/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797804802; x=1798409602;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QUtEpuZcbfiSXgO2ljOoMnojraYaDG2BxSDSD0bTC1A=;
        b=RE/xgnWcy7QAUN9dRv2m/45mMhdypRK/X7iX5lcggUDCy3rxo5dz1fcRASWkB9GCUv
         dOyx17KF9lzxiVAPT9ujicfJiO/lB+q+/5Y1AqLUO/HO4QK605EgyxIzjAnADL5e09Vc
         WEnhgOy/5aIv1EiNq3Ag54vWXKzcR4L+WeW35EzZDSTyNylGT3qDwif8UaOsApxVu7xo
         94f+9JDIdfPQ2Dtf1u/ZJpo99afYSBQuMvvBOk0xBtU8YFpkFbo7z3baYlhezjS0Bg9Y
         srRtwoZvX9+26Yq4zc+B/sqa8zxkE7nUumGdoIiRNK2b6ZL1Bl1somVBYmBskILyiKrc
         rb/g==
X-Forwarded-Encrypted: i=1; AL+hErHGf7I4HCwhxPUDEW1MldPgZkePkg9T/w09skbaDYsdzyOHkTJo1X0Rme4n4XDl8lyUWT1AGfM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuwef0KE2gdRkNE1rMGiqaBvJPdMuAvxK4D17Oe/PAc4CVfOB+
	ob3lHX4VwTfclsJVdbN/SbBVtKcmGVW9rIP2g31TrEB8iHLMtJxETHn1
X-Gm-Gg: AZFdTZeTFz845zEydA6LMh/Y+vyd7ez52XwmBr8EPxMKBUAO4ZNonkCEhrdBjUcdP3x
	11Bb8fS7RwhAsC+cKXCLfagbVP06eK7R20tT830eDhPl49PlHB3ZV2sEQIKBSKzzqOpj4ODeeEV
	922cvJGCeY8rGmBMKOg2YY/loCTql2GtqIN0aMrPwKm9I4lpMrHG/j8/jjSyJ5mhVrYWGM70yhn
	dWUQr+idT3CfoY+12fesZf8W9THcaWasHoncrtSiK1QT1AUV0BAnKzRUdlZH7Wyk0RNSXNLX7sq
	qmCBhZXl+S9MW3ZGBSDt4n4L7z/Loy7FD16kVg1Qlublss9mL3ohDH4/hDvvIxO4ZcmLZWoCaQJ
	NIF/9IVt4Y1sdP7W5dxathsi3gDdp9/NVcNRX30lKD5au+OM2+xA2SH0RQ8v0CC0Pc3xRimArx1
	JybKOcB1xEAhMO4o7ACJnZRVl9NnOxo0h4vJWIkSybYAQ25lMmOBUqV3plfA7fbRzK/k2h6gDzL
	p71nv2feDQbNuLdkAkJLCY7m9FLB1Ha8F66VdN9nTl2uPcw9vJYzxxufe0xRnAX4jt2NNeTmk3b
	SjgZMFwWcrRBEVPZJmX7jBsBMhi0LtFm1DrBh456vqlQnoHXh9lJ59uPF4zeg1Dz1sr/q64FHaM
	ivmEHOQoUr6613lkiH0zGV40TT/jdQVTtTYJdu1pv5QqhA4Zws6JQJv52WE9iU88Jv/7eRLty
X-Received: by 2002:a05:6000:2410:b0:4ec:a2b6:3615 with SMTP id ffacd0b85a97d-4eee2a44ae9mr7783999f8f.54.1797804801561;
        Sun, 20 Dec 2026 14:13:21 -0800 (PST)
Received: from localhost.localdomain (80-108-121-211.cable.dynamic.surfer.at. [80.108.121.211])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm13305442f8f.23.2026.12.20.14.13.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:13:20 -0800 (PST)
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Sun, 20 Dec 2026 23:13:12 +0100
Subject: [PATCH v3 2/9] drm/etnaviv: Stop the IRQ handler and the sync
 point worker for hang recovery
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-etnaviv-gpu-freq-trace-v3-2-87db5bb351af@igalia.com>
References: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
In-Reply-To: <20261220-etnaviv-gpu-freq-trace-v3-0-87db5bb351af@igalia.com>
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: kernel-dev@igalia.com, etnaviv@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Christian Gmeiner <cgmeiner@igalia.com>

Hang recovery frees all events, but the IRQ handler or a queued sync
point worker can free the same events. The worker also restarts the FE
of the reset GPU. Disable the IRQ and flush the worker first.

Fixes: a8c21a5451d8 ("drm/etnaviv: add initial etnaviv DRM driver")
Fixes: 357713ce9bc8 ("drm/etnaviv: add 'sync point' support")
Cc: stable@vger.kernel.org
---
 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 5ddc8175dcd5..af0db49d351e 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1516,6 +1516,10 @@ void etnaviv_gpu_recover_hang(struct etnaviv_gem_submit *submit)
 	if (pm_runtime_get_sync(gpu->dev) < 0)
 		goto pm_put;
 
+	/* the IRQ handler and a sync point free events, finish them first */
+	disable_irq(gpu->irq);
+	flush_work(&gpu->sync_point_work);
+
 	mutex_lock(&gpu->lock);
 
 	etnaviv_hw_reset(gpu);
@@ -1529,6 +1533,7 @@ void etnaviv_gpu_recover_hang(struct etnaviv_gem_submit *submit)
 	etnaviv_gpu_hw_init(gpu);
 
 	mutex_unlock(&gpu->lock);
+	enable_irq(gpu->irq);
 	pm_runtime_mark_last_busy(gpu->dev);
 pm_put:
 	pm_runtime_put_autosuspend(gpu->dev);

-- 
2.56.1

