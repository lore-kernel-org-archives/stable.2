Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365855;
	b=AUwdAUuhoHBFWlowt0x0wdz9Dkj46XaOWBlAEl5Y6wILiLdVtye8SztCDEhH5YhQ7bzC
	 ccFSkepPVmqJbC6G8Ke7CYNCCQBSdY6qSy0Y+6nMvi9QKJkVSqrVp4x3Rh//ueq3a2Lpd
	 CULR2ff4iv75WAqOK9aWlAvs9yCxx9+pIsNLjtXwzRgT+5wOvYUaf96FxYs4pIiaYSTEO
	 ULKGxTbvIzFQGY2gRv4wGpowSCpCmSmrrwF0ZEPVbc9mcGDXqoIOiyQFPWNj6EBpGBbb8
	 7D8xTGaGwydWIiB5VGj4GQtEQ1TBznH+L77jTXdmbnXsQRz32cmaEuxuqAot2GMogBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bXM8imS9JOiU6cLAeCJy6HxQbKEu7JIC7CAlqDOw0TE=;
	b=PQmwoDBUesHcqYhtwFznVib/XdZixbhTzyYkZAgT/HP4VQ6mwgt4G9r4oYMjasQGWMLf
	 URpQJ1KITZ0SDjU/zwO2vORJLFb4LmiLb3DqmlvxBI+Hps5yIo7RznepRC1Vdel13u9Lq
	 YvLvwIpnTlYOfGn//19GLm1N3jj1lfSKvV0KC4WZKOUSCgpDbG+QPC+EzbrqsGftGoR6+
	 zy0a1dxky1P+NGJIKnGkDcfDQF1o9NL6rQ4CxfR9aoWPXpxiShEIuZ9QLSdzxKW4yhW2p
	 48ZAjDfGTbZZoLYsVvwmqLPsjjvMPLuIXjOSeEhO5wusohMkyPMKWgomyqcybM1Mj2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UfoOLN+V;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D45606A31F
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 10:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97D45606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UfoOLN+V
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so2017923a91.2
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 02:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798365854; x=1798970654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bXM8imS9JOiU6cLAeCJy6HxQbKEu7JIC7CAlqDOw0TE=;
        b=UfoOLN+V1U8/tpyBcR1+tDUmcPcD+abkk55bwvIUMGbwAA2VGrbVkOo8GaR3ILa9ds
         zY095JjoUtNf7Rf7hb+xMLFZBACZWG91pGgNjAPo+L15ORC8D8x+gSkbG8yBJ4CQlcId
         STjziZAJOCXSxvW06lAl5KZmJY5IHQ5SrHOwqUZ00kTg8/Y+iLT8AC7MygPRcER0e5SD
         Cz8xfWetcpQWaBPlDNCO5kgF7iS6jIuPSJNMetd9H0fgOy8B6leKl7gQzP2raA+LAhUt
         AdcBtF0VNVE3wIwzuQGbMe7x4oFj1vf4whIUttiDG3sM+kG8aXDXVHQJrOdR6y7xGnUg
         Z/zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798365854; x=1798970654;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bXM8imS9JOiU6cLAeCJy6HxQbKEu7JIC7CAlqDOw0TE=;
        b=b9AnM0IjxCBMBjUuTkZQAEWZTE4zc9lURzroQzyAr1y3GJekHDOCV/vePWBN+PhnKA
         /FI9N2MNbsR6e66Ashl30rtE9nSsT37rWe4STOBakjqyjeGwnYmagf9UBUwg2jwsKnqT
         vsSTMeK9Ud5PACjsOuSeVbjv6bhIq1gKVUUP5iXWu7PzXHEErnDYXV4+rLgLTuJqbohR
         Bs10IjhzJtRyAKD2JqInM9VAfKC3R+xGSJrECcBFn1b8aYQUSzf5MIcYWxI5U2mdasz0
         aOuItnLb9lPK/7LAcOWSTCvCof0iJXC7tM1Lkj92kvbWlAv67/ZlMQ0pSYMIER9nq/ng
         nsiw==
X-Forwarded-Encrypted: i=1; AL+hErGEDDCqU/rEw4sarzPK5niztdMdbov//zAspVdOXGoP/Rnx5WE5l1oAykOibzDosuvFQYDS1W0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJMoD/lbHXsdY2VZKjjXZSbPDOGp12JsahfqoRbpG6VM/RW6Q0
	Riw2/aJrEJvTiUI3sPo0SJTAM+3TjsNVJOFSU2UmPx8CNp+1rzBYTCXHUNbAO+Y=
X-Gm-Gg: AZFdTZf8v9jU+oShm17+1ickRhupfqN82zLKOcMlOZMFfoW769tzaAy0wmj9AXGKJhE
	hDYu5XXRYDQyjIWZnZNn1YwaAcnYsEHL2sabiWWVwIPTxd+L3b51MM21dNiM4pCruJZigH1eEKu
	g/fJTxZvJwUDDXxpby8BLahsRHnD/KIaRdQVOKDV7NrvP2COSeOHcWn+qGRX998TtSUF+yUrWEV
	yZ6RkLLYNKylNd5tZYaM/OYf32UyDYSsyBXqQBbmjqXppfK91Wkg9XDhm0/oMY2sXIbMF3fZ3Ry
	qS2LWVpB6/LdarP03yV0KTD2k3gn+08vsFVbbtscRpzow8g4N6lCGV1uL4mr5kxzA4PaThm3Nsc
	e7W0WRkQp/xC57llk8cNXTibULX0vXDN2DsFKhXLg7o3+mDqUuR5In/xmmpIx5xEuRc7szPxTQW
	L4F4MaVgi3UWncoc7gIGYDpVxu6PC0VL5md9GkrmrRe3w7BE6FXEQtgJ1Iq0BuabR8c4HZvymuY
	ZugcQgTAbu2IaFHZCMB2fk8C39azGgZrauQ4/0wSq+4tFgQN/MhPee2IJd+DSgvN/JdWMWCqR5g
	7feUeurkl8LJ3Idbb2QpToOdK25Q3fjCQg/MIZqHQVQ8sR14xiIcE82PCMA3SMkK
X-Received: by 2002:a17:90a:ec87:b0:3bb:e710:32f9 with SMTP id 98e67ed59e1d1-3bbe710343dmr10704791a91.27.1798365853753;
        Sun, 27 Dec 2026 02:04:13 -0800 (PST)
Received: from CONGTHANH ([2405:4802:1bb5:ee70:3585:ca11:b56c:b621])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm40921304a91.16.2026.12.27.02.04.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:04:12 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org,
	Frank.Li@nxp.com,
	tzimmermann@suse.de,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] accel: ethosu: Read the NPU ID before configuring AXI
Date: Sun, 27 Dec 2026 17:04:04 +0700
Message-ID: <20261227100404.9310-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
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

ethosu_reset() uses the NPU ID to tell a U65 from a U85. On probe,
ethosu_init() can read the ID only after ethosu_device_resume() has
enabled the clocks, and that call already runs ethosu_reset(). A U65 is
then set up as a U85: AXILIMIT0 and AXILIMIT2 get the values meant for
MEM_ATTR0 and MEM_ATTR2.

They stay wrong until the next reset, normally the first runtime resume.
On i.MX93, an inference that reads its weights from SRAM hangs at the
first convolution if it is submitted before that:

  NPU sched timed out: NPU running, cmdstream offset 0x14c: 0x2

By default only a job soon after probe hits this, as the autosuspend
delay is 50 ms. With power/control set to "on" before probe, the settings
stay wrong until something else resets the NPU.

Read the ID register in ethosu_reset() if npu_info does not have the ID
yet.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
---
Tested on i.MX93 (Ethos-U65-256, MYIR MYD-LMX9X) with the driver of
mainline 204d9a62039b. First inference after loading the module, output
compared byte for byte, number of correct runs:

                                    without the patch   with it
  NPU not suspended since probe     0 of 15             15 of 15
  NPU suspended once                10 of 10            10 of 10

Of the 15, 10 had power/control "on" before probe and 5 the default
settings. Every failure is the timeout above. The driver of linux-fslc
7.3.9 gives the same four numbers.

In 10 more runs of four jobs each, with the unpatched driver loaded once
per run, the first job timed out and the next three were correct (30 of
30).

With the patch, both registers read back the U65 values after the first
job, a small copy, in 3000 of 3000 module reloads; without it, in 0 of 30.
On a kernel with KASAN, UBSAN and lockdep, 1000 reloads and 108 inferences
with the patch gave no report. Not tested on U85 hardware, where the
branch taken does not change.

Patch 1 of the v4 fixes series [1], not part of v5, suspends the NPU at
the end of probe. On an emulated U65 with that patch, the registers were
still wrong when power/control was "on" before probe, and right in the
other four sequences tried.

[1] https://lore.kernel.org/dri-devel/20261029-ethosu-fixes-v4-1-4aa25e22578e@kernel.org/

Tools: Used Claude (Anthropic) to spot this ordering bug during code
review and assist with drafting the patch, test scripts and text. I
reproduced the hang on my i.MX93 board, verified the register behavior
and edge cases, reviewed every line, and take full responsibility for
the patch.

 drivers/accel/ethosu/ethosu_device.h | 7 ++++++-
 drivers/accel/ethosu/ethosu_drv.c    | 7 +++++--
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_device.h b/drivers/accel/ethosu/ethosu_device.h
index 1eca8590e68d..81d36f829c9b 100644
--- a/drivers/accel/ethosu/ethosu_device.h
+++ b/drivers/accel/ethosu/ethosu_device.h
@@ -221,9 +221,14 @@ struct ethosu_device {
 #define to_ethosu_device(drm_dev) \
 	((struct ethosu_device *)container_of(drm_dev, struct ethosu_device, base))
 
+static inline bool ethosu_id_is_u65(u32 id)
+{
+	return FIELD_GET(ID_ARCH_MAJOR_MASK, id) == 1;
+}
+
 static inline bool ethosu_is_u65(const struct ethosu_device *ethosudev)
 {
-	return FIELD_GET(ID_ARCH_MAJOR_MASK, ethosudev->npu_info.id) == 1;
+	return ethosu_id_is_u65(ethosudev->npu_info.id);
 }
 
 #endif
diff --git a/drivers/accel/ethosu/ethosu_drv.c b/drivers/accel/ethosu/ethosu_drv.c
index 4a24bbd2bb61..924c53f86cce 100644
--- a/drivers/accel/ethosu/ethosu_drv.c
+++ b/drivers/accel/ethosu/ethosu_drv.c
@@ -219,7 +219,7 @@ static const struct drm_driver ethosu_drm_driver = {
 static int ethosu_reset(struct ethosu_device *ethosudev)
 {
 	int ret;
-	u32 reg;
+	u32 id, reg;
 
 	writel_relaxed(RESET_PENDING_CSL, ethosudev->regs + NPU_REG_RESET);
 	ret = readl_poll_timeout(ethosudev->regs + NPU_REG_STATUS, reg,
@@ -233,12 +233,15 @@ static int ethosu_reset(struct ethosu_device *ethosudev)
 			 readl_relaxed(ethosudev->regs + NPU_REG_PROT));
 	}
 
+	/* The first reset comes before ethosu_init() has filled in npu_info */
+	id = ethosudev->npu_info.id ?: readl_relaxed(ethosudev->regs + NPU_REG_ID);
+
 	/*
 	 * Assign region 2 (SRAM) to AXI M0 (AXILIMIT0),
 	 * everything else to AXI M1 (AXILIMIT2)
 	 */
 	writel_relaxed(0x0000aa8a, ethosudev->regs + NPU_REG_REGIONCFG);
-	if (ethosu_is_u65(ethosudev)) {
+	if (ethosu_id_is_u65(id)) {
 		writel_relaxed(U65_SRAM_AXI_LIMIT_CFG, ethosudev->regs + NPU_REG_AXILIMIT0);
 		writel_relaxed(U65_DRAM_AXI_LIMIT_CFG, ethosudev->regs + NPU_REG_AXILIMIT2);
 	} else {
