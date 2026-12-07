Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662394;
	b=MuiK6EOEMDw72ODMGFzQ+SjzQmeiMIcpJn8STxwGHtAsfoD0mQe9RVUp7wO7yuKFMn6W
	 b75TO/YUapqQm+yOTuwC1oxiL08IKQcZ/GB/X6XsXhTl4CchH4/fSoXdF+lk1bVm3h95g
	 D0vLypIm2MNfp3h30z3vmf8oys+TXzY6jok3YxZoZmYDYsMN+58PzbtnfE1cpHXWWP3MC
	 R6QX9gB4tX0+mqSsL89tfbikHPEzA+Y3ZpSTZBfIO1dd14oNLRqHE836IpDUL3QWJokJR
	 lesT+bAcoMq4bikJXkA73UyPoBX+G4NRmUnTiczUBGt2l+ORZFWQNPVey41uTX7Np2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Y5sPyjrXRYRfdqUvdxFZm4YrjB6b04SXsoeAWYGOMho=;
	b=Syp9FrwTqu7kCDUr4RAPEBHG+6wrpUc0WKh9aFJSyISxoBfPtnjmJ3zeSDDpKx0sFgWI
	 o4pnr1ZkA6AYZEc1XoybP7rJMxTrPbC1AmWtk7M4ubwzErVOHDa1VYBSUIhtH12qWCaI6
	 GrzsnZX0d8JAsnqoG6FwvTAcoOYcJflejLKN9v0ThdfOCUlOJCwtT288nvK5jAZLqNxob
	 deTKx7Jep6BDgyZ0mUEQhUTJFLV9+kELJj2k934unohQpuwp2JCHvi41Oy6IlhKZ9xNsF
	 dinE56zSC7dXg0lZpMzCFeyaNj0OhQfiNq89sFbOLe/16h+OI+PE0HFRgUgMFcpetVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jVgOzlle;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EFB606A68D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 16:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84EFB606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jVgOzlle
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso5073204a12.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 08:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662393; x=1797267193; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y5sPyjrXRYRfdqUvdxFZm4YrjB6b04SXsoeAWYGOMho=;
        b=jVgOzlleY9W6T3nn8CNl0j1nRm50vOdnQ3DeNciagtdC72NPyxSZDGMulau72eUfZk
         1zC7+Eyj1xmfnELuCsYiMGaJEMJnVuCxm6NqoT0u5u38jGyJsxvJbVj2GKii82JzL6oU
         V1dAwFUska+A7GX2IHXAK4D1Ki85ypI35MocIKRmv+qhoGQMlNNzKwLWR6GhFD2cIam+
         gOh9yZB5NWhnj/ap9yWzwjO3nvMCUwJbiZSHEoeaoJtwvlPlJ1ixl0kUcDHFZwjQF2NX
         7DWhIm51uOAknvyizg56fsOBRhUH5VJLWG0bVV3iQy1PJP+Emw9cgQWGF1Ik3rl8j+R8
         YuGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662393; x=1797267193;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y5sPyjrXRYRfdqUvdxFZm4YrjB6b04SXsoeAWYGOMho=;
        b=s+Fa4kvuN4GERYGseK0OeDE35LnCKoaw9+5YkqVpjss5RNHu1W+kOw53ffStOI/Mjo
         Z1vc0ODn8ExCQvQJUNqKkRAtmjxf6d7LHP5c84r7eTAxtdYAr0WG97MPEOMR2JzwZdVW
         RHbSSKXnOznidgfilt2q5OPp+u5jN2Jx7NQxwfNxlMdnVJtyhUI17ObNQNc93vmYCQ7U
         LF+NvsC/0+sVIaYvm08q6Kt4uGcqVGS9j6W8dZmOSN1VpuVX+BfjViTPQ8dcYLJCtRGu
         kwgaJwCsd1GOjlNG/QT/GvPscEzgJaol5Mbaq5C6I7V0EfVJ+UHcZ9V3EVdfRvyvS8zH
         fZyg==
X-Forwarded-Encrypted: i=1; AL+hErHKYaeaX7LcHqqYeG//O+z3Cny46tJWcmPIJrY8ZP3iy9tv7c49PigUvJTld/qd+Li9/VjgUvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3e8jb5S2cBF4nHXeVMGJrVHYPRF2zXJSpFIqgiKdm2SmE57iv
	c7zsFo0tJumMvQo+iDJD+Y4gpCf8DXBZjcbxHwbGddJIvf+cpfAaMx6G/EcKTMQ/wac=
X-Gm-Gg: AZFdTZf9JeJLhST+QC9YUWAYeC0okCvcIrsqFJpU5R/VekYCvv0ZLB0LfrwtzwrjwaU
	JZNNiHWPCP3htR0T1QcsdsFx9bP17eq4YMYNRicqYBd557ORTEs9JniBDl9DTsHdpgp1U5/rlUm
	Ns6qll8AFuL107NpzAmaL+qqMPWkea0xfD6oEVxaFK4NQ92vXY+p9T8tmYlMuClU4/tVadwrdqf
	wEM/R1tbpLpKuXU9dW/Dwkpp8jIp5hWFStr8UrMleO3ZzTnl8JY+Iwiu7+vUJkQxOTk4LZ/607J
	MaQE3ZAogee/NyYwCEQCRxkS7dMYOdmnVugoVpqyU0ixEwaDIhwJ3r9yKqx5PT3M2yPZdzQebhl
	3XMM8xBFoNCa6bUxdpEQ8FahLCIvknNGm/y33NC+KXbxmAuzLCpmz2bO8YRdjLYcu9tvfhjE8Du
	FD5O37/YWaxD7iQ6CIVnr8DuarBcna4hSvDV8RrDvbojG4LVBahJQFVnJRMZxsCC7irhhAudu/Q
	xv/WRO2C1q+ox2NWA0E2KmGjpBYyEQ4o1r8M0eVZ9a84mL2fRXLNt37PRFSzPh+LK5uSxsp00+S
	jwFFaDKf07a7NIzQZhvspVqdzWDAJE3zQaXKVOr0Ui/b4agsdk0XVoiCGTW3xd9yuxdNrrxZZwb
	fX1CWfN3jbxSUV70qYoo=
X-Received: by 2002:a05:6402:24a0:b0:6b7:cb04:7370 with SMTP id 4fb4d7f45d1cf-6bcc0c4d1d2mr6491316a12.12.1796662393127;
        Mon, 07 Dec 2026 08:53:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:04 +0000
Subject: [PATCH v3 4/7] thermal/drivers/samsung: acpm-tmu: OR pending bits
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-4-cf7a288d17cb@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

Each probe of a sensor group has its own pending register, so stopping
at the first non-zero probe in acpm_tmu_clear_pending_irq() prevents
the interrupt handler from seeing which comparators fired across the
group.

OR the pending registers of all probes of the group and return the
result. No functional change intended: the handler still clears the
interrupt and notifies the thermal core if any bit is pending.
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" uses the returned
bits to decide whether to notify the thermal core, so this is marked
for stable as well.

Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index 08856d713d5d..56f0b6c70519 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -393,12 +393,12 @@ static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
 	.set_trip_temp = acpm_tmu_set_trip_temp,
 };
 
-static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
+static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 {
 	struct acpm_tmu_priv *priv = sensor->priv;
 	const struct acpm_tmu_ops *ops = &priv->handle->ops->tmu;
 	unsigned long mask = sensor->group->mask;
-	bool pending_irq = false;
+	u32 pending = 0;
 	int i, ret;
 	u32 val;
 
@@ -407,16 +407,13 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 	for_each_set_bit(i, &mask, EXYNOS_TMU_SENSORS_MAX_COUNT) {
 		ret = regmap_field_read(priv->regmap_fields[i], &val);
 		if (ret)
-			return false;
+			return 0;
 
-		if (val) {
-			pending_irq = true;
-			break;
-		}
+		pending |= val;
 	}
 
-	if (!pending_irq)
-		return false;
+	if (!pending)
+		return 0;
 
 	ret = ops->clear_tz_irq(priv->handle, priv->mbox_chan_id,
 				sensor->group->id);
@@ -424,10 +421,10 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 		dev_err_ratelimited(priv->dev,
 				    "Sensor %u: failed to clear IRQ (%d)\n",
 				    sensor->group->id, ret);
-		return false;
+		return 0;
 	}
 
-	return true;
+	return pending;
 }
 
 static irqreturn_t acpm_tmu_thread_fn(int irq, void *id)

-- 
2.56.1.915.g69d5ec7298-goog

