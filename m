Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263673;
	b=AJdsmizsZ3H55T5peRfNyO2VhQSdTswty/DnlnoGg5PQyMBzPwzP1Wr3M9F2T0skA1LW
	 sZrmubE3KHuHW7GsoPV/g3lMiqKjhB5DCYKNGQhMLLbu8lYdfvd8lDI0Spf+scZtA1cmN
	 NNmyHp8hJ5o78dFIPdsS5NKG2fZoGrzq8BOLf42rw9rl/cJkQutIzrvF2lSWFxa8b/tee
	 HJqv7/HwJaamwFL8Sn6MKiDJ/L7aZsiqGf609o6AZX3LyMFgzzViwTFVr4AogdDrG/Mzs
	 DoHYbH5v/gB7iFBV1y1phnOL+E8GkHd4VcD3GGgeMav8Q5CuqibyZ4ukmn5Atvt24ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5R4aOIvcTaHNqIiik4I2q9YZvuD45M8QJfO6QqLG2/c=;
	b=ktLEhqWZS6T3z/Huu31yusHG9r5y/Vf+gLqTbtcqRqF2cfQlT9kMJ+jSLqnq7n6Vkqr5
	 k+XUpIXM/LldSStvar/RE8GXPAqdR0HxkEGDa+YMTegYYHm/2PmBSO80Fqw5oqVDsmaiV
	 PwzuzG1j+V0ptPCyLKIPwm43x5GEv/wzdtNpTsjp+9vEN+1eHt3c1kWj2gFCUUL6yRIij
	 Ypia4vVsJz0wBracbEZPn2JqjP6vbsRzRGLQBCjG5cANc8MYyaePIydehlRCIGJIIGv6Q
	 DF0rXl/PFTJp9bhc/21cY7BNF9EP/vWlVRfmaRFbWP2/1hhYNfcKHpEBZATkZSKNsxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pe51DKpD;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0CE6606A330
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 02:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0CE6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pe51DKpD
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f02ee04378so106953205ad.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 18:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796263672; x=1796868472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5R4aOIvcTaHNqIiik4I2q9YZvuD45M8QJfO6QqLG2/c=;
        b=Pe51DKpDXRVugnGmzNppapS8dXb6RkKiTX3PYZMAipYyiVmhCOp1GwL85AJXQp+bqO
         rLFyPXVXC5mnIO33D351kS0p1piV2/OOvO+pf/X36TnO/QdQPbjaUXqXU0rSnzgszUu7
         TPVI0M3Plwj0UKgAfNjev069rbqIBp61qoEd7lYrleF3KRryHnaprkgMlgYFS75OaGKT
         bnWMXeu+6z2hUMIjbK4JNuGwh2DBwHSIiig5rPiFz7bNdJyBAwIztoHNlszFL1EpYeK8
         KJ0GadSUQSkSobb9/8Q2G3KfCr0USOOj9Q/NGz+JzUWxgitNIqTR0FoyzMfuNaFFwtHb
         +jnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263672; x=1796868472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5R4aOIvcTaHNqIiik4I2q9YZvuD45M8QJfO6QqLG2/c=;
        b=LaKiA4Opan/hCySdYlynBhDhfKoqeyKATRe6OMuGGdb3af58uhD0qo2vt8hdZqyd6v
         tzUmJSJWRyUDpnlukC3c/Cdnv326MVeFfj8Nqg7bcyMVG5N6Z1JhQd0aF51SS+Cizjcd
         73Gh+JekABSD5Cird9XVANgQZ+nyDTsbQObFXyuU3/ddqzQWObLLCu3UotNR6FozPmmP
         qAJz2ts6lYDTyim8sVb8kCu2hcC1PTGi1MSTEVOo2RNonx3893yOoshzZVKtJmgehwMW
         2srtPrrqJoiJEtgkJmRqRJCOaXzUJAwHVK83m3Bb6knMwmcHeMERclRJEO/Z4AGlee+D
         l87g==
X-Gm-Message-State: APuU4Z8/dOH/CRrZLViKBqabHUCu7PylEAfkTu+7oVJRSdX1VbeElxir
	+LsYEjiSQLSZBUxtkggjgAEiF5vsKxJQ945Z+pMIQYe+EHrtQUmyWVtk
X-Gm-Gg: AZFdTZekCpKCsKbrCT6tuBDXpOKbjJngzvzf0daYMh0Mqr7tqlzFAgWbv0nyzaekkI6
	IZod6lyzdrvQF1tRDL9/RUlIWAE6c2tonqHDP39yiDxNPFfHT40N1BQJ1yneAb/5z4a7ZvgZd2V
	mdy48azWpigSWEI1iEDzFnIe/IkU95+z5hUP5Z6A24cN4RYMSo7er7cSG1Q8VlIfuBYJ2VFuM40
	YpoDn9oJMX3rw8yExXWPbovH0ICQuRrmVGpO1UcMmGzQxLKI7zV+UjZkRPlmOq2MPqpkHPLwGNY
	JHcezT8XCBQ2RFD1jIqRzuf9dh9MhoDyKyl/FORh0q5NJrKAmkLWHOBeXaWYY2qPwwM69m1Pwim
	TidO0tNKhsCeCvNCGkOduVG27MfiuHRhsIyjjW7P4AbZDquMJJH+olqfY88nwB/9qbIRGqgTQlP
	iTTnN3BfQZXc503Hcqc0A7iCriAQfKtmwA6ye+eejcPnZ4NdMiJyA8R2BqSVnTD7opV/Cw5D4/R
	jxzifiHVxJpXMigM/yWygbmRNcJHLIEiEKl5xG1qUVQesacoe1eAjJCfOsAhiuXAgj5JqFuqTR2
	eJk3VQQnzwcneN6V5WoiDoS7btBmho7JMq+LSzca6h0LX1JdDeMMMADm9Rle0B+IEoTaZUzmQfl
	trtkBGhNg4F6Pq5VTTaxzrk+0A3Ld8q6prcZuJmHZPw4Pu1FRJbgG+KAHasrKW2R2aR+O098bTD
	w7Ew==
X-Received: by 2002:a17:902:fac4:b0:2ea:de20:51cd with SMTP id d9443c01a7336-2f03f1cf438mr318361555ad.9.1796263672040;
        Wed, 02 Dec 2026 18:07:52 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b58fce71sm157752485ad.45.2026.12.02.18.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:07:51 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Rosen Penev <rosenp@gmail.com>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Arnaud Ebalard <arno@natisbad.org>,
	Russell King <rmk+kernel@arm.linux.org.uk>,
	Romain Perier <romain.perier@free-electrons.com>,
	linux-crypto@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 1/8] crypto: cesa - clear the IRQ affinity hint before freeing the IRQ
Date: Wed,  2 Dec 2026 18:07:26 -0800
Message-ID: <20261203020733.260995-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203020733.260995-1-rosenp@gmail.com>
References: <20261203020733.260995-1-rosenp@gmail.com>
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

Commit 8dc981ba2fad ("crypto: cesa - remove irq_set_affinity_hint")
dropped the calls that cleared the affinity hint on probe failure and
removal, on the grounds that the IRQs are devm managed. devm only calls
free_irq(), which does not clear the hint, and __free_irq() hits its
WARN_ON_ONCE(desc->affinity_hint) when it finds one still set. So
unbinding the device, or a probe that fails after the first engine's
IRQ has been requested, triggers that warning.

Clear the hint from a devm action registered right after the IRQ, so it
runs before devm frees the IRQ. Switch to irq_set_affinity_and_hint(),
which is what the deprecated irq_set_affinity_hint() wraps.

Fixes: 8dc981ba2fad ("crypto: cesa - remove irq_set_affinity_hint")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/marvell/cesa/cesa.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/marvell/cesa/cesa.c b/drivers/crypto/marvell/cesa/cesa.c
index f0fec5b3ccba..9913c850a861 100644
--- a/drivers/crypto/marvell/cesa/cesa.c
+++ b/drivers/crypto/marvell/cesa/cesa.c
@@ -415,6 +415,13 @@ static void mv_cesa_release_sram(void *data)
 				   cesa->sram_size, DMA_BIDIRECTIONAL, 0);
 }
 
+static void mv_cesa_clear_affinity_hint(void *data)
+{
+	struct mv_cesa_engine *engine = data;
+
+	irq_update_affinity_hint(engine->irq, NULL);
+}
+
 static int mv_cesa_probe(struct platform_device *pdev)
 {
 	const struct mv_cesa_caps *caps = &orion_caps;
@@ -518,7 +525,16 @@ static int mv_cesa_probe(struct platform_device *pdev)
 
 		/* Set affinity */
 		cpu = cpumask_local_spread(engine->id, NUMA_NO_NODE);
-		irq_set_affinity_hint(irq, get_cpu_mask(cpu));
+		irq_set_affinity_and_hint(irq, get_cpu_mask(cpu));
+
+		/*
+		 * free_irq() warns if the hint is still set. Registered after
+		 * the IRQ, so devm clears it before the IRQ is freed.
+		 */
+		ret = devm_add_action_or_reset(dev, mv_cesa_clear_affinity_hint,
+					       engine);
+		if (ret)
+			return ret;
 
 		crypto_init_queue(&engine->queue, CESA_CRYPTO_DEFAULT_MAX_QLEN);
 		atomic_set(&engine->load, 0);
-- 
2.56.1

