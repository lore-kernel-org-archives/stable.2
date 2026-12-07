Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681475;
	b=oScAY1hcVhjORQXthZSDL2C4P1dUr2/0y87M6tnqc6EHJDg4UMUFxwueVjJ04Xbbhvto
	 CEaTJz8cBjkHlwPxQY/vDd1+AT0rN4JuECBfQcrBNLFeuJ+tcYEG+KAnIprWV/1n/DsXd
	 jM5ATbVUCHpWLFwwBd0DNG/qaKYZWNMXDg0hnw5ZwkaCtEOejUBa8yOCvtUcXxep7rPfd
	 77PPvowyENynu5mzrXIk7nEAscUoGfyqvI7/ocLQ+DVkxeTR79ocxpfkjce07i7X0Bvo6
	 KH77zkIdNbNWpxNbkEsK9rlDbGvOi4p/Zp5USsccHj/8VEB2IzqURFAoHbk6hFYs6Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rhFvTBqjQkUOjTe1lgwDA0Z3St8WuxDOAv3MyNnHKVg=;
	b=ggry0ZMiGof3zHW0mO4rAVIKZI6t+j5cdRhxucWNwmYOeyWg2xR92fBogvezAUozNGOA
	 0fqpJD0YW9/EQHym5r2lgGZmBBI3rrwG5TODeht0VmCiFiUOzmFvCf88AxMXZjMr++mov
	 vH2XWOEh3Mo40qvJtUe0xfP+n2P985GLjMUFaWDwCs0ikvgy/jhc735L45JJ9/LmElHCN
	 S9Hbm6bXpY+CI9b+TQOQJgpIn6Wfrham282rtPzWL9bFboYYny6VBDo3aP9rqOaNQIUT9
	 9vl1oTmK+fhvK5+WfLsJqIpcH+1+hXY/evjV6iyxD/zGgdS0vBitEjil+VatbhEhavw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyE96DQQ;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48ED6606A6A8
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 22:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48ED6606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyE96DQQ
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71ad1db7e31so213166eaf.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 14:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681474; x=1797286274; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rhFvTBqjQkUOjTe1lgwDA0Z3St8WuxDOAv3MyNnHKVg=;
        b=lyE96DQQ56ylAuursOyCyS/n/YKmQRIuImeTrbkd9PMjbw1TifGiA7L7GkuqqXUz87
         3ZrLsEWuQRkk2TvyIU04e5o7WDCInEDPIek0+crVsTRgQ3cCcv335xJGna/S80yaAvXS
         y9yQpeafJWv0k6Xj+gQ6sLj34l/hIcIh8uHXy/77oD76ugSF8OemMr8pauwh4yw+P9Ad
         OyTnGhMuAKcR1jO0jz/OWmq0VDPOSkf5tPgPYZg7AHDV8O6TJUTMn20Jz/jWsxuieji2
         VarD4BCUwcBXVCRwm13ANHUOx3PKeiSz0RJnHorryGr4sIkWFJOW+okoK19TFCDo9BUK
         i2yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681474; x=1797286274;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rhFvTBqjQkUOjTe1lgwDA0Z3St8WuxDOAv3MyNnHKVg=;
        b=lD5yduExqhXYxOBkeaotAj/Ij1+lATRd9XJgo71OYXFWz9HVLtvqT9HY8R/p6FWM4p
         Ejo1CTALF1OeZMsdmA6rv3A/yrpoacuCR96T6gy8W8DHMoznGM6WKna1ZwrQLpgHNniE
         lTttkfxoMBOmvD6Qn7wEQdOgx6r655qxbs6JJ/+mbQ5mSzG0dV+1HelRm+CEsvM8tuF8
         0+UsNQ0SOkgw0D3lNXHM75Xp31UpMfHyb/7gvnapuUDftYNwPm+Ys4zc/DK/4LBM4lyd
         nyWyy0M57qnvvx61MzFpfwr05CKHsIT2ysejEM+HL6/MiuMJj0StXkmFdDk9ipSMllST
         NWwQ==
X-Forwarded-Encrypted: i=1; AL+hErHxSZiGxmPOr6UmW5MVu6YxQNMcS0prXvz7dtU7yMMTvA2Hu3IyHZsv8jzDB66uFj0MTUHLImQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mN7znSHSR3Dl4Zt1Y1AE3vWAOhMwYMWjWyVVYBastn6wI++aK
	MxQLMjJ/RxI7D6v7WQRg6Iynv4nfveDwOOfYdizQIhu9Ww6ffvr+O1fk
X-Gm-Gg: AZFdTZdRu5W39N45fPkaS3OfGTMucNQJ2124p6XimKGX2ZKGThR6GW0oNomifEsXz3W
	Agyywx3GuoJmz3uEX4zhdeKlJpbrKmwcb9wOhTwMD94QhGW6M2sotcwAoYBYiLoI3glQKbiu56f
	hyTcDexH/bIdLQPEKPwRAyf5SRLcShfeWTi2oxtg9RIl5YqK4o8rN9a/tE5elS1X0NqgCZ2M3nG
	Pdd8V9mxsDUD6/gHKTP86e1wy45lTIvkfYT8thOgmiGVevmUWGetvJ8fn+vfjyVrYRnrO4KYPgo
	5+VgVGZ8FhskDvOUkxU70xwUa2Ju8kp04BVbMgORjp3Fm6AGWD1w3YbrJDGHRP0a1KSA2dTI0fa
	waogrD4JPKTrONLt5PB/rXcKG4rbM0cQ40pvZNlaOXEcGIB/dEIIVqRf+YaCvAmyvtop4f9NonW
	WK56VT7DRvQj67r7/xIakpzpT3lncC5+pUvGvZ+e1Be4bXDpRZLZ2BNxbfXPc45p2K0LtPtevb7
	vsRDpTsVKgzlq3LacXbueDcp2znZ2vlCjc3vftwLr2HdQe17aCEb32DRuWgWfykpElArEHMBp1W
	HZcgT5tTyPp1IeBRlysXcFKs1Ja5C6Cw7VNBdfU71EogCUeLGMlzUDDQWLYBhTj9d8/PC/u/5vC
	/7PaxIXzC+WTjiMx7B62F5WKpFHRGQBu3E7M6q0ToIxlGus9tEMqZnFZUVvhZ5284lMMJ6jHhTx
	c9BA1JE6ADvy6pU4WfVhdIQMOHgdCR+CTv3zqr+T4JFKbWfcje7+oOHpY=
X-Received: by 2002:a05:6820:4b13:b0:71a:f676:6153 with SMTP id 006d021491bc7-71c1afa297cmr679385eaf.13.1796681474187;
        Mon, 07 Dec 2026 14:11:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11751763a34.18.2026.12.07.14.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:11:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 15:11:01 -0700
Subject: [PATCH v4 1/7] nvmem: disconnect published devices before
 registration rollback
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
Message-Id: <20261207-submit-nvmem-provider-lifetime-v1-v4-1-97f75ffaee6d@gmail.com>
References: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
In-Reply-To: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Khouloud Touil <ktouil@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A consumer can acquire an NVMEM device as soon as device_add()
succeeds. If layout or sysfs setup subsequently fails, registration
tears down the layout while consumers can still enter its callbacks.
Normal unregister disconnects and drains those accesses first.

Use the same teardown for late registration failures. Clear the layout
pointer if the layout device itself could not be added, and send a
removal notification only if registration sent the matching add event.

Fixes: fc29fd821d9a ("nvmem: core: Rework layouts to become regular devices")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/core.c           | 21 ++++++++++++---------
 drivers/nvmem/layouts.c        |  1 +
 include/linux/nvmem-provider.h |  3 +++
 3 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 1b09f5ee27ca..6f51805deced 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -26,6 +26,7 @@
 #define to_nvmem_device(d) container_of(d, struct nvmem_device, dev)
 
 #define FLAG_COMPAT		BIT(0)
+#define FLAG_REGISTERED		BIT(1)
 struct nvmem_cell_entry {
 	const char		*name;
 	int			offset;
@@ -1096,7 +1097,7 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 
 	rval = nvmem_populate_layout(nvmem);
 	if (rval)
-		goto err_remove_dev;
+		goto err_unregister;
 
 	/* If the device has WP GPIO, default to read-only */
 	if (nvmem->wp_gpio)
@@ -1105,19 +1106,17 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 #ifdef CONFIG_NVMEM_SYSFS
 	rval = nvmem_populate_sysfs_cells(nvmem);
 	if (rval)
-		goto err_destroy_layout;
+		goto err_unregister;
 #endif
 
+	nvmem->flags |= FLAG_REGISTERED;
 	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_ADD, nvmem);
 
 	return nvmem;
 
-#ifdef CONFIG_NVMEM_SYSFS
-err_destroy_layout:
-	nvmem_destroy_layout(nvmem);
-#endif
-err_remove_dev:
-	device_del(&nvmem->dev);
+err_unregister:
+	nvmem_unregister(nvmem);
+	return ERR_PTR(rval);
 err_remove_compat:
 	nvmem_sysfs_remove_compat(nvmem);
 err_put_device:
@@ -1132,6 +1131,9 @@ EXPORT_SYMBOL_GPL(nvmem_register);
  * nvmem_unregister() - Unregister previously registered nvmem device
  *
  * @nvmem: Pointer to previously registered nvmem device.
+ *
+ * Stop and drain provider callbacks before returning. Existing consumers keep
+ * their core-owned metadata, but further access returns -ENODEV.
  */
 void nvmem_unregister(struct nvmem_device *nvmem)
 {
@@ -1139,7 +1141,8 @@ void nvmem_unregister(struct nvmem_device *nvmem)
 		return;
 
 	nvmem_disconnect(nvmem);
-	srcu_notifier_call_chain(&nvmem_notifier, NVMEM_REMOVE, nvmem);
+	if (nvmem->flags & FLAG_REGISTERED)
+		srcu_notifier_call_chain(&nvmem_notifier, NVMEM_REMOVE, nvmem);
 
 	nvmem_sysfs_remove_compat(nvmem);
 	nvmem_destroy_layout(nvmem);
diff --git a/drivers/nvmem/layouts.c b/drivers/nvmem/layouts.c
index 409909e3244f..74cb4e59760d 100644
--- a/drivers/nvmem/layouts.c
+++ b/drivers/nvmem/layouts.c
@@ -118,6 +118,7 @@ static int nvmem_layout_create_device(struct nvmem_device *nvmem,
 
 	ret = device_add(dev);
 	if (ret) {
+		nvmem->layout = NULL;
 		put_device(dev);
 		return ret;
 	}
diff --git a/include/linux/nvmem-provider.h b/include/linux/nvmem-provider.h
index 6063fe5b7784..dcf4c52b62c6 100644
--- a/include/linux/nvmem-provider.h
+++ b/include/linux/nvmem-provider.h
@@ -107,6 +107,9 @@ struct nvmem_cell_info {
  *
  * Note: Specifying name and setting id to -1 implies a unique device
  * whose name is provided as-is (kept unaltered).
+ *
+ * Provider callbacks and @priv must remain valid until nvmem_unregister()
+ * returns, or until a failed nvmem_register() returns.
  */
 struct nvmem_config {
 	struct device		*dev;

-- 
2.53.0

