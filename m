Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850240;
	b=Ngb3kxQrNWD1vXFDBPGdyIDgqI/tzkPmCh42zZO9TnmMYQuCuagUrvJFM1Jz/W+9AhKS
	 tiubKc60bxK44vagn8MsuKgNX4aYmi2PBkcpo7BNeOjnLKO+9ffei+SEJy86alL08itTS
	 DWL+13umYlGdMpyUTHvBpOqdB3ITTkGyxUXRC8/RVop2fXNPEVzwc/A8pKC3s7Ndl+YVu
	 /nQ8qirLslg7fucnYs6TJKoVuSw6AKZ9VLlZlCtH2ldWP2my2JCjyAchYEl0c1UbySUeI
	 +ePBcS3FOFlf1mFUHKgMYxeplRpUmAMCU8+ZhF9I5H0fUYlVbrLYXQm30RjGlpiT5KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=65z7L1Iz1SYZBoumhuG+irn9q2eEr5dH1+24TF8zb30=;
	b=dbbMAjgk4b/iKELQIGRFzsZrjnxgODZKTNZstUgqIu+06LZywc/6XnBp3hlC4R+L8vQI
	 fXvGCBUisEUMeFiaTkeokFfWhOuPhQjdmyjJK2guE1vX64JzufkxyFgSBNCdas0wIItEm
	 J9xnSsxzaUuSnje5ilCHsUuHsDWJjnsIAcVfV+/aDQJ/tque5KxTbr2Mqjq6igVgcFm9U
	 MgU1nl1m4JGK8bJvjmSLXYj+AOvWiXgaDQ0ou0iCDIUS2zfg5haihtk1KwZ5PZ/ccmY6p
	 9Uyz0voIjU7ofc7OGaUoSAlhMNwUDI3h5l2B6cw4VDPiBDDLM8+pAv5jtDI1A9Im9gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=3qVKSwEm;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D872606A33F
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 10:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D872606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=3qVKSwEm
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so5529219a12.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 02:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797850239; x=1798455039; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=65z7L1Iz1SYZBoumhuG+irn9q2eEr5dH1+24TF8zb30=;
        b=3qVKSwEmrWUOxl6HJEOQm606+V3Bim4EhvcNigAU3WdIj6wBgfAq/9uk/UUqBRKmlt
         75aZLHRzzVi+dJrxFrUhggriKjqxmEKRAFSLwHH3xE4mMRXIsMp40txMuT+TmgRIqpKk
         P5+tYhrcoo4zxIqjfdmIlO+8HrJDy0b3Avwp2lKaNbFm+1crYsTtn1RkInWrnX0oTF2A
         9EtoH/N9M6Acx04eVrOEIy4nkOF61iJEQRX53E7CwEQrylAHpIGD2VXtgnMgm5RFSwMh
         kSdM6YtHOUIOwsVh/kkzB44EHLa1wqUI9eTqcx8ZCeV6PTNVNi9E7wRV2+MSqciFF5Fr
         Bv7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850239; x=1798455039;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=65z7L1Iz1SYZBoumhuG+irn9q2eEr5dH1+24TF8zb30=;
        b=kqEv5c+5Qui/Z124Kih64x/1/3CQHmDVwMeKCWQk/WOKnY6paFz7sHYHB+X2uVxfqy
         sDWdFJ9WhS68J5xqEyjaDQZ8tdLyhNj2yvb5F+p0NXo6XMlqAJBI3lCOoY2gaC1ZBaS8
         BzLIwx/+OhqwhlZhlsN4bmZjTvY8Se9z2OK1KRF4hBSC269uyaZVOo2FL4H/q2CUUOzV
         PH7wcXJPOkEI0VHu5sDxSiHhDKHUZ8EGH3Zk9yLS3oPER/jnlKk0kFa31/WWcYrlFjVQ
         dE9MsSQ9LzJHnu5i82zyU6Cyg/gi1exWs7+lomFJXIRYsvNlS3kmS/Zue31tSvJ0HB1d
         PgpA==
X-Forwarded-Encrypted: i=1; AL+hErExpq/ZdM9uivgbxpFF28WUKOzz5GxkEwvVIyYdtlNhzd9a3eatdu1lMDj2VgpV78q+KrCkOE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ/tuxV0ov9ybVq2KMnHuNQbmMtDBobfPPQ9HfIjgHvRoe/CDg
	0wdy9xU5wvmJhcUJHlC9BUyEqLp9bHilEBYU5Nwl9TR3KN3ls5WkXugxxoX1+6+HT04=
X-Gm-Gg: AZFdTZdi1up+XFj3+z9bYDD59EUnv+PyqOvH1mFB+S2CAnpZlYDZcJPaE1Se37zV32e
	f6YinLyLqEog1j+Va1Obz+9oSzA3+WJ9VQ9+XYCz2gi5tqua/Ea6nSiTNSywOyJ/Xe7rFjBt/Fn
	IoK6E22utUkqwpuO8pYckyP7Tpen/Rt45ZRfN4MKzx43L69M4AiWVoZAttow3iNUwAA3jzynw1D
	o50SZm4VDjK8DK1xnec2wvVz1sUaMLZRJsxoyIIETzlkdDN7DQiuWPkFtKA5mAt779pRjxKRPf8
	hv7Wnj16CdAT9WpGFXlXtLICu8Lw7fMnND5fRa+F81q1W+G5FmySa72Sq2bN7uIuSNHiO4wiyh4
	pFiyf1T1PN7PR9n9nsf2ZoCgJLgdcnoCJweYX1C8ZTuMxmuiNa5SbFkfeixTNqfsluL82cEVo34
	/GY8Soclm9MoP4TZGvEvLa5cFOCG0GwIEtLXvdJj0ArTdcvRaOVOf0+JxqueMqWnKrcBNtxtryX
	LzdGg/ogQKuK3bqdjLfDoElpV3IigdHDEvLIuqHqPWL/l4150JeYiAg1NBHQU/4gbVfvFqqviAY
	kAQF1rSp7PB63g2WMq3j6yQfokJgnFM81bNnhS6HGSJB1iGoSK7Vcb7y0YZYl43PBuDD1u6QDHz
	7wgcCTX/Ri0CbfAluHYxM8Qb5I1oO8vY=
X-Received: by 2002:a05:6402:c50a:10b0:6c3:950a:1d72 with SMTP id 4fb4d7f45d1cf-6ce64987867mr2249285a12.17.1797850238688;
        Mon, 21 Dec 2026 02:50:38 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm866941a12.25.2026.12.21.02.50.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:50:38 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 14:50:24 +0400
Subject: [PATCH 1/3] drm/display: hdmi-state-helper: Reject scrambled rates
 without sink SCDC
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
Message-Id: <20261221-hdmi-scdc-max-rate-v1-1-d0c2a13cb690@flipper.net>
References: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
In-Reply-To: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1830; i=alchark@flipper.net;
 h=from:subject:message-id; bh=I+ua6WAoOErpR31BuQb6TjhbTXfhNqwJwpFlJHJUAmM=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRrstSe3+n3deWB1BWnGc19NFRMvZ/GThN+vzO8Ona7o
 ezxZyLyHRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEy1QzYjw/79m9dH+d9ceea/w5m7MSdrJk2ZH334kkLZarOGf3cUyp4x/OFYnuf
 O/uXQnmtvX89ar7JFuIqF/3qYy5KQ/9mn3qXzC3MAAA==
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Above 340MHz the TMDS link must be scrambled, and the sink is told to
expect that over SCDC. Some sinks advertise a Max_TMDS_Character_Rate
above 340MHz in their HF-VSDB while leaving SCDC_Present clear, e.g. the
Acer V277U, which claims 600MHz. Such a rate then passes the atomic
check, and only drm_connector_hdmi_enable_scrambling() notices the sink
doesn't advertise scrambling, failing with -EINVAL at enable time. The
source carries on unscrambled and the sink shows a black screen: on the
V277U this hits its preferred 2560x1440@75Hz mode at 10 bpc (371MHz).

Treat rates above 340MHz as too high for sinks without SCDC scrambling,
so that mode validation prunes them and the output format selection
falls back to a lower bpc that fits.

Fixes: 23eef7a1c5f3 ("drm/display: hdmi-state-helper: Set HDMI scrambling requirement")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20260901193938.547E11F000E9@smtp.kernel.org/
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpu/drm/display/drm_hdmi_state_helper.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
index 7cdb7ca3dc12..0d56701611da 100644
--- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
+++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
@@ -566,6 +566,11 @@ hdmi_clock_valid(const struct drm_connector *connector,
 	    clock > connector->hdmi.max_tmds_char_rate)
 		return MODE_CLOCK_HIGH;
 
+	/* Rates above 340MHz need scrambling, which is set up through SCDC */
+	if (clock > HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ &&
+	    !info->hdmi.scdc.scrambling.supported)
+		return MODE_CLOCK_HIGH;
+
 	if (funcs && funcs->tmds_char_rate_valid) {
 		enum drm_mode_status status;
 

-- 
2.56.1

