Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804388;
	b=v6sPsG2JxKrA08RLcuMJbeIIRJ8f0Buql9G8yMEn/V47vvyeU/kXiG9LApYvoUngF6IT
	 zRripIaoQcGwjXSfgLQftzt9fhV3b4W0OmSO+lGkk4B9rkbO+gWbjIdkT+k4n5218Y31g
	 JxF2lgyEoKWhw2YuCrSwpl8hlf15iqyvgRjLHPKpeB8EM3AY+SAK3pWHy550sgbpEBZGW
	 mph22/5d+wCAueaw5WoJRd98opb68bdmGSweimynLKKTUrbuvFl/i60/9Iy+vH5VWPEsa
	 nTJ1VorVszD7A6J96YdK+5RkwTQRvSyMQ0rBq/qJN2yHOZAT8h400PphN2s5JmtpV7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PKOaKW8978ktcm1CP65FrvH/Szal2moBEhhBzTRcc2s=;
	b=NKqoGeRbmgfaWu7ySEVk+iGAnBkLXJ+MOOAIFgtM7nmvfj/JGST8A6PffZd4243abEvt
	 6NsU2tOTUGR6KMlyQlY9jU0NM59l2Fxei1FergdydYx09zybvCNzQPTM41F1aF/fGRoy6
	 C6Ey2cW1U94yA2R/e4MVRngXFrOD7vYE3OuUOWT0sk9MqUc1H2lvo/lOqVgRD77SnGigj
	 aibar/tekd1EQx6qYGarB3nuCzK6yRSGS1Xnh64zqHj84b+zdn7TApMSXCDoCvC7ek6nj
	 G+lRzgdglNuSVHMUCgkjY0zTpXtg5lUX1TP13z3/2YJtmcNXiXsf9Ar5MqaQujO6AGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X40EhYFQ;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB44606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 08:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB44606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X40EhYFQ
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdece95eca4so275415a12.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 00:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804387; x=1797409187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PKOaKW8978ktcm1CP65FrvH/Szal2moBEhhBzTRcc2s=;
        b=X40EhYFQRtTQPGA4BSOFNblmsb5li5VIhT4llPdjAcdvQLjWQlJZW/cTACVDnd+HO3
         qLYizF5+dPUgQVhsqM7dton9UK95dmYTvE9PVnoz2TrSSEviDtdJ+xAo+96VnI1e0RXO
         zxUVcNgkE9TiKMOGn0geD/09PKBQ7eQIqvd5fc/CU4RQ2mOa7QG4fdFGYwMGUk0EbD28
         G8SYs6fWiwNLfr9odk4bC+5CFPm4WVxRaaUsbkspYv/UPz71tLlhBOQk2cU/xJPk+HUC
         ZLcP8mS46tQZCZtSjsOfMdNusPUAFAwDuPJ8dj9qlWZoLBlLZePe9gAjLK4jYiJCiDrB
         Mjfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804387; x=1797409187;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PKOaKW8978ktcm1CP65FrvH/Szal2moBEhhBzTRcc2s=;
        b=SjjvPYS6YG4vS62vKtZ+FsrWenO//s+sukqXMHRc4yIG/OeZyT7gCvoznMZwM2Cenb
         YzWLTJgjg600TuYaz6MPKCi9zTf2qpKDPvdDyST4Q5fLMRDR4XQ0ALFIalPernUSYqKz
         QO1IoczniVEcZ/2S2kiO+zV0DXVA+WNt8YEhG9fPt3t9cd9MaBIBRdcG0X2sLFqzkzal
         vigC2b5zdGYG3dYbawwh+jz5loe7ZzlbOD7EDrSADpIdMpm39o3uJSmCEMkCnfvsJ6F8
         9DSkKbd/Q2CGdPgVFfntadaTTCbs654tlxgUKkcZkJjqP0fjln2BcPUnk6m9XYZnqvOX
         ftaQ==
X-Forwarded-Encrypted: i=1; AL+hErEiJ9xl0hduPZ4gInf8XNObPFXbVhYA30O1CAOauec6WGXuTn4p+zq+8KFx3HqsGTItxuvfuT8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bn1U7/1GJi9WTYgrERnHIVsmY4s0ZAyYk9sJS/65/vfqZ7T/E
	BKZbnZSjYJq/iLL/YB2dw2bx3fVNkX/TNnHjcG6Vix+vYnqwvkPDncI=
X-Gm-Gg: AZFdTZfQWMIghQUIk23eU0yPmBGo21AzD8IZi2YdhqGThsPRHMKmES6fBaPPLmpo+Q6
	HCgllEVbtiqo1L3tKV6h68CXQ/u5xai1P+3vPfbUBhZjNId4wfQGSRJnbWC9GinhC7GS8zgNiEa
	/UctL+UhGqQ9fO0tYzFp18Dluh0XTaD5XgaNygKkSzDE6Lqv6F1RsCpp4RBWMoFypIcCoqIxnfu
	rGrexAnl935UD+EClKMdq81fQ+CSZ6yRwlYu8qkDcmjpOoEiJQRKpCJZZnKtCB0eQ6dL64yCWUg
	gC/utgKdrKx7mbI4KNreI79DAtSV8OdWmJiFKx9r4U1o2Gz8QGhYIejHtisZczbhJceUb3/cZib
	3tzeAVSKQGQuP6slgbvnqKFdRTrq82Thxop6GkfPIUKPvv9TGi68j3Qj3sMCLRU8Yoh4cTBfBxz
	9rST37QMouadvBDaMs3GDXOYXwtBFGYIbLuIYlC0TZ66xhEDlbUmL6U9i64XZETmCZ+5ZNxzirO
	qtmEWvtTPFAkHV0qjSv3qJi0gAei/9l+bwpEPQR7zi6U0Rt0DcJcOB3zrmHg3nzdyvLlUe1fgV7
	CtsUwBPQFr8pUbrXwwDt90vcZClODUKg4fPruswjrqyFSpXTCuOy5myiNuzqrbTDpTRE
X-Received: by 2002:a05:6a21:1644:b0:3fa:8368:63a6 with SMTP id adf61e73a8af0-41c5bccc397mr2100743637.68.1796804387124;
        Wed, 09 Dec 2026 00:19:47 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746ea58bsm1045557a12.5.2026.12.09.00.19.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 00:19:46 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: em28xx: Release the demodulator if the tuner attach fails
Date: Wed,  9 Dec 2026 16:19:42 +0800
Message-ID: <rc-900-20261201-vc-380-c8e1028f2119@gmail.com>
X-Mailer: git-send-email 2.50.1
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

In em28xx_dvb_init(), eight board cases keep the demodulator returned
by dvb_attach() only in dvb->fe[0] and, if the tuner attach then
fails, jump to out_free, which frees dvb without calling
dvb_frontend_detach(). em28xx_dvb_fini() then returns early because
dev->dvb is NULL, so the demodulator's release callback never runs
and, with CONFIG_MEDIA_ATTACH, the module reference taken by
dvb_attach() is never dropped, so the demodulator module can no
longer be unloaded. In five of these cases the USB device can take
this path by failing the tuner's ID read; the other three need an
allocation failure or a missing tuner module.

Call dvb_frontend_detach() before these jumps, as the KWorld A340,
PCTV 290e, MaxMedia UB425-TC and PCTV 510e cases already do. For the
PCTV HD Mini 80e, test the tda18271_attach() result instead of
assigning it to dvb->fe[0], which lost the demodulator pointer; on
success it returns the same frontend.

Fixes: d7de5d8ff74e ("V4L/DVB (11977): em28xx: Add Kworld 315 entry")
Fixes: 285eb1a40242 ("V4L/DVB (12951): em28xx: add Reddo DVB-C USB TV Box")
Fixes: fec528b77f9b ("[media] Add initial support for Terratec H5")
Fixes: 82e7dbbd4a16 ("[media] em28xx: initial support for HAUPPAUGE HVR-930C again")
Fixes: c8dce0088a64 ("[media] em28xx: Improve support for the Terratec Cinergy HTC Stick HD")
Fixes: 890401364db1 ("[media] em28xx: Better support for the Terratec Cinergy HTC USB XS")
Fixes: 6dbea9f0978f ("[media] Add support for KWorld UB435-Q V2")
Fixes: 38b2df95c53b ("[media] drx-j: add a driver for Trident drx-j frontend")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_VIDEO_EM28XX=m, CONFIG_VIDEO_EM28XX_DVB=m, CONFIG_MEDIA_ATTACH=y (object only, no new warnings).
Not runtime-tested.
Trigger: plugging a USB device with an HVR-930C, Cinergy HTC Stick/H6/EyeTV Hybrid 2008, Cinergy HTC USB XS, UB435-Q V2 or HD Mini 80e ID whose tuner fails its ID read (the three DRX-K boards set microcode_name, so drxk_attach() succeeds even if the DRX-K does not answer); the device controls it, and root can repeat it by reloading em28xx-dvb.
Found with static refcount analysis and LLM-assisted code review; the patch was drafted with LLM assistance.

 drivers/media/usb/em28xx/em28xx-dvb.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/media/usb/em28xx/em28xx-dvb.c b/drivers/media/usb/em28xx/em28xx-dvb.c
index 451d31f29f46..755fe67183fc 100644
--- a/drivers/media/usb/em28xx/em28xx-dvb.c
+++ b/drivers/media/usb/em28xx/em28xx-dvb.c
@@ -1856,6 +1856,7 @@ static int em28xx_dvb_init(struct em28xx *dev)
 			if (!dvb_attach(simple_tuner_attach, dvb->fe[0],
 					&dev->i2c_adap[dev->def_i2c_bus],
 					0x61, TUNER_THOMSON_DTT761X)) {
+				dvb_frontend_detach(dvb->fe[0]);
 				result = -EINVAL;
 				goto out_free;
 			}
@@ -1881,6 +1882,7 @@ static int em28xx_dvb_init(struct em28xx *dev)
 			if (!dvb_attach(simple_tuner_attach, dvb->fe[0],
 					&dev->i2c_adap[dev->def_i2c_bus],
 					0x60, TUNER_PHILIPS_CU1216L)) {
+				dvb_frontend_detach(dvb->fe[0]);
 				result = -EINVAL;
 				goto out_free;
 			}
@@ -1957,6 +1959,7 @@ static int em28xx_dvb_init(struct em28xx *dev)
 			dvb->fe[0]->ops.i2c_gate_ctrl(dvb->fe[0], 1);
 		if (!dvb_attach(xc5000_attach, dvb->fe[0],
 				&dev->i2c_adap[dev->def_i2c_bus], &cfg)) {
+			dvb_frontend_detach(dvb->fe[0]);
 			result = -EINVAL;
 			goto out_free;
 		}
@@ -1985,6 +1988,7 @@ static int em28xx_dvb_init(struct em28xx *dev)
 			dvb->fe[0]->ops.i2c_gate_ctrl(dvb->fe[0], 1);
 		if (!dvb_attach(tda18271c2dd_attach, dvb->fe[0],
 				&dev->i2c_adap[dev->def_i2c_bus], 0x60)) {
+			dvb_frontend_detach(dvb->fe[0]);
 			result = -EINVAL;
 			goto out_free;
 		}
@@ -2062,6 +2066,7 @@ static int em28xx_dvb_init(struct em28xx *dev)
 		if (!dvb_attach(tda18271_attach, dvb->fe[0], 0x60,
 				&dev->i2c_adap[dev->def_i2c_bus],
 				&em28xx_cxd2820r_tda18271_config)) {
+			dvb_frontend_detach(dvb->fe[0]);
 			result = -EINVAL;
 			goto out_free;
 		}
@@ -2081,6 +2086,7 @@ static int em28xx_dvb_init(struct em28xx *dev)
 		if (!dvb_attach(tda18271_attach, dvb->fe[0], 0x60,
 				&dev->i2c_adap[dev->def_i2c_bus],
 				&em28xx_cxd2820r_tda18271_config)) {
+			dvb_frontend_detach(dvb->fe[0]);
 			result = -EINVAL;
 			goto out_free;
 		}
@@ -2098,6 +2104,7 @@ static int em28xx_dvb_init(struct em28xx *dev)
 		if (!dvb_attach(tda18271_attach, dvb->fe[0], 0x60,
 				&dev->i2c_adap[dev->def_i2c_bus],
 				&kworld_ub435q_v2_config)) {
+			dvb_frontend_detach(dvb->fe[0]);
 			result = -EINVAL;
 			goto out_free;
 		}
@@ -2131,11 +2138,10 @@ static int em28xx_dvb_init(struct em28xx *dev)
 		dvb->fe[0] = dvb_attach(drx39xxj_attach,
 					&dev->i2c_adap[dev->def_i2c_bus]);
 		if (dvb->fe[0]) {
-			dvb->fe[0] = dvb_attach(tda18271_attach, dvb->fe[0],
-						0x60,
-						&dev->i2c_adap[dev->def_i2c_bus],
-						&pinnacle_80e_dvb_config);
-			if (!dvb->fe[0]) {
+			if (!dvb_attach(tda18271_attach, dvb->fe[0], 0x60,
+					&dev->i2c_adap[dev->def_i2c_bus],
+					&pinnacle_80e_dvb_config)) {
+				dvb_frontend_detach(dvb->fe[0]);
 				result = -EINVAL;
 				goto out_free;
 			}

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
