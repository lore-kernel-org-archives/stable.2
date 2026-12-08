Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743457;
	b=IF35FUUlE2Q01Zj8D5kcSJ6GWCuLtp5t8PLlmse7iHIM22XIe3WlnpDkEVqILxM0OiOn
	 JcEJcfQ0FRzEFSLPRIOWcfSD6qZ7zoPDvKg+K3sa7ruJvL9jfXoib7M/atWWOJdVeLojb
	 UooqgktSi6w7a0oSpMO7eQYI0BkfgHIXU1QaD1Q7ivJlDfc86v1+bbA/nEdI0HrY7z28L
	 Z6Vn2RYibpLcV6M7oqhIvD0DXT+jhekK6mkjHSG08qZTzi00k42yLgSEl+pB/y9ma9jrH
	 pa5Om55AahU4xRAosAVLKetpqI5NSWIBfv98z+ItNFTAUXsIL2dasC01iOR18RKUvMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wyo6bxoc+ZN+G+mE59pe6yHdLECpVEbyLt5YCjH1CYs=;
	b=MbNsip/+sp2iOMkGnV6QyHoY1kUqkkUbW1uFkv8JyHF0kouUuj2M8CqBBmBceQvhxa9Q
	 kDP4coPGWRPVoBtHw1T3Auch3XeH1BvL5O2KYsbKzrtBPGCGjtnunyR2DOgKhGsAiFLOD
	 uBXGz64PCmWbPZJ9p095E9Elx8BD2PYczDxzfkxYR5Wtq01TPnY6a5XeNzaXEjum12B9Q
	 C7aPB1ZROeg/ij7vG0BvuYM+m4eDwglmvdv7u9fN7Hd+jpMf3xmZSzHYUi7MK6Gim4DZV
	 PCz+2BCiA+pp8SEKPnJfhILGY7HBIIpXyDxdMh0vqQ45ZnJP2eOhvHt0hdLN4jVpCiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ra3W9+MI;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE54606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 15:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ra3W9+MI
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso44635845e9.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 07:24:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743456; x=1797348256; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wyo6bxoc+ZN+G+mE59pe6yHdLECpVEbyLt5YCjH1CYs=;
        b=ra3W9+MIB3jP8fDBiljW8h+Gk8lXLq8eiYxS+p6se1W+G+Lh1fYXdRc0mM44u02YXv
         pfM7thqORes1Q2fN0Wm4XmudhlK7YFOSWsGIVU7wHNIv+DZPrTvET51rC/7evVlFNMcF
         D7i2JabBj526T5+Z0orGW50vWQC+aylwQ0V5xi5ZrecLVnO0oWeCfXE20sMo36iBIRe4
         gSjPVv4lWfvxhMtvXwUB7cy+nMThsgufSA7o3o5l6su6bY8UiGumcEdOQNGKZzTaQ5py
         xCojjC/PAwDVNnAtuv/mB7FX+wt4gIvHt05gVYD7mlHR+lxu+4b9KRFTJyPn6UYrAkgv
         otuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743456; x=1797348256;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wyo6bxoc+ZN+G+mE59pe6yHdLECpVEbyLt5YCjH1CYs=;
        b=lvmjMEDcPh+cbcWXfe51jswgSdPvl3s92Yr19Rd4o6i0Ir02EmOfyoRw9MzeMITX7d
         ea8ysi5yW3Pu37D1la/gPk5CVoj97SXeRHcH+g36sojJKIf9VYCGB/QSDd0TSlYcRdgs
         jDdpAFx2+0obGYrx8bT12Pf6XEerLcfdZiLzh6ySZN9Vcq7DCN+MQhJ1HbOF7d+S4gP7
         1wE4IRfajlUdjFkzBXi+BO4A9MKaw2Mc10SjTocTdCZ/GAfJ6nhbk0gH/h0+re8ItpEv
         DrDI7N17ZD1dgzdawLQgdEUGGAA22YVj4pWfNTlxZ+iFmbqzSJAvELIrtRbd+7iUhju7
         VBZQ==
X-Forwarded-Encrypted: i=1; AL+hErG31EZ+rmnCDPAWx1PjCrmUjq/aKDorWg//J77Pa7pDOyhCLHS2AR5x2KXNDgEzTEOl7sgcaWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+E9PeqG0E91CKkABz65/PU3AUr7+6OdPYr5S6Sz/ZW9mY0kCLj
	bw2DgzFIFhRV6yAKAYHTFq2XxuWaueHw5XYDdI+QjDzP4pCqBrrYhCm5qjGqjKC8
X-Gm-Gg: AZFdTZeie1LLEEoUaWgdwg3ZrjVo1s9Rbe9I7xDdF8gkjNvqhk0i3hECpL1zzAhB104
	PfE2ELSkJATzSkbGcCknddwM9lMGcsgPuhYxyIK0tlaqXi9j+vAW7lupS7HDY9StPvxKEluFYtA
	I74k/LrLbyqY8NyQYipeYUARO3ogUrRESDyu0Q9uPAhKPjdPqQRHUX7C6hCSqsdEsVUG5HaB9vH
	SoCt/yEFcl0p2rfA/N7y5j/HahuKRbNNyPnh5UOvNq5Cfyw3Q+cflf+0m/F/EgtOHw7IjGeTy+I
	JtohgQwz9h4uAxtjtCn43f5IY91iOZg9+L8i8J06oExnywIlLvnFTt9vZt9JjdeJ1gys63zWN2U
	2tsaU5d8b0ZbaNjLG2YmJC/Dgv5Ob5x4qkBP/OlpPHtlXzaRH1+dIh4v3ld16z+lpSiYH1SB9YO
	al3K322MkGXz7DEwmnVrwgBEx5pggtxefyA1GyR7VoS9scMpESqKJxd5CrS8YvzzuU7SRYCFUyy
	5OgxiWrjs/YZu9VwtvQ3Ur+hSlgKR37DSq2KDooy3hlXQMedLE3HfX31HfjuQDO9KYmp+46IgEP
	wKKf5TVYc61tND0sozSkgMi/eCVP2369hTjiSxvgImf2SeflPBzknGwpsJ3yEj8k
X-Received: by 2002:a05:600c:4f47:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bbeb89d91amr285999005e9.18.1796743455770;
        Tue, 08 Dec 2026 07:24:15 -0800 (PST)
Received: from andrey-NucBox-M7.lan ([41.249.11.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d6asm32259410f8f.25.2026.12.08.07.24.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:24:15 -0800 (PST)
From: Andrei Koshkosh <andreykoshkosh@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	stable@vger.kernel.org,
	Andrei Koshkosh <andreykoshkosh@gmail.com>
Subject: [PATCH] media: dvb-frontends: m88ds3103: re-enable TS output on warm init
Date: Tue,  8 Dec 2026 15:24:05 +0000
Message-ID: <20261208152408.65796-1-andreykoshkosh@gmail.com>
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

m88ds3103_sleep() sets the MPEG output pins to high impedance
(CTRL_14, register 0x27, bit 0 MPEG_HIMP = 0; datasheet: "MPEG Output
High Impedance: 0: MPEG pins outputs high impedance; 1: MPEG pins are
in normal operation").

The warm init path of m88ds3103_init() wakes the demod from sleep
(registers 0x08/0x04/0x23) but never restores MPEG_HIMP. After the
demod has been put to sleep (e.g. USB autosuspend calling
dvb_usbv2_suspend() -> dvb_frontend_suspend() -> ops.sleep) the chip
locks again on the next tune and reports good SNR, but never outputs
any TS data. Only a cold re-init (module reload / USB replug, which
re-downloads the firmware and lets it re-enable the TS output) makes
the device work again.

Fix it by setting MPEG_HIMP back to 1 in the warm init path. The
M88RS6000 uses register 0x29 and the M88DS3103C configures its TS
interface differently, so only the plain M88DS3103/3103B case (0x27)
is handled here.

Tested on DVBSky S960 (plain M88DS3103, dvb-usb-v2, kernel 6.12): with
this change dvblast stop/start cycles keep streaming without a module
reload, on a MIPS OpenWrt router.

Signed-off-by: Andrei Koshkosh <andreykoshkosh@gmail.com>
---
 drivers/media/dvb-frontends/m88ds3103.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/media/dvb-frontends/m88ds3103.c b/drivers/media/dvb-frontends/m88ds3103.c
index d79b88848a8c..b639088bbd8e 100644
--- a/drivers/media/dvb-frontends/m88ds3103.c
+++ b/drivers/media/dvb-frontends/m88ds3103.c
@@ -1375,6 +1375,22 @@ static int m88ds3103_init(struct dvb_frontend *fe)
 	/* warm state */
 	dev->warm = true;
 
+	/* Re-enable TS output: m88ds3103_sleep() sets the MPEG output pins to
+	 * high impedance (CTRL_14, register 0x27, bit 0 MPEG_HIMP = 0) and the
+	 * warm init path never restores them. After a suspend/sleep cycle the
+	 * demod locks again but delivers no TS until a cold re-init (module
+	 * reload / USB replug) boots the firmware anew.
+	 * M88RS6000 uses register 0x29 and M88DS3103C configures its TS
+	 * interface differently, so only touch 0x27 on the plain M88DS3103(B)
+	 */
+
+	if (dev->chip_id != M88RS6000_CHIP_ID &&
+	    dev->chip_id != M88DS3103C_CHIP_ID) {
+		ret = m88ds3103_update_bits(dev, 0x27, 0x01, 0x01);
+		if (ret)
+			goto err;
+	}
+
 	/* init stats here in order signal app which stats are supported */
 	c->cnr.len = 1;
 	c->cnr.stat[0].scale = FE_SCALE_NOT_AVAILABLE;
-- 
2.53.0

