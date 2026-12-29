Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561372;
	b=zUkDX06qvFQt3nd3BgyOUBh6CgYp5AzCSGBfD5jThHcb3fhl1jwTZXD3CT/cIgppJB4f
	 bWGLE3yqlHGoDlcenS1NID/thKb6Dr9pTyXHACY+KkzlHpgUKgRg875td4zp1BwMH4eP9
	 bxGoC2eQitSFdLswPsmK5Kc1YpGzf3nkdeIFy64C+yrVKit1Pbth5lDaMoALNoSjGjIsP
	 Ax+/9MXt2rDQpB1P8XU7e5gQ4rNqnohdW30Jgs6WLtBLNnmwT9Yi39NizOAt+fXo1SV31
	 q/kj2XPW68WLZOAZ9iG+tRRJEJw32LB/FSsED2rQgkyuOZL4UVIqoIuldt4h65xQGoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561372;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Type:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=9VUtjq1NuvaPAYaUgBYAtTyKOz12yNdq0flQCw1DUPU=;
	b=TYXfVS8jKxfkY+Knjy+ZSSd5AsXXKAv1hyokFBQDo4nqIJQM9KVhmoowD5JIFY2Pv3Ho
	 OHS80q3cAXIQJVZ0q9x2NhpFtkiObJ0UYO2LfvG/zbTKhL8SZe7KOT55B00JoSVuEMxZv
	 pHpGJVDQJHnVNQiIkE6D9l4uL8O+vCf/SnfBcPJMbmrM1xPiuDwVK0LJ/VWg3oSs1qz4y
	 KfSC7FNS4/LMfNdvILu6fDlQgWFJD511tL+cpMsHypjhtbdmpGCrtFwv0w3aBGFDhirH2
	 8aVBYHBdvyB14VJ2YpItq5rdGvJNFqiBZK2tOfdC/v1VI/ac6maMZdkBwiiZUJwjmJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSZYz5dF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E990606A514;
	Tue, 29 Dec 2026 16:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSZYz5dF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561371;
	b=LCfSnZG3IUoy9HydBhv/8dwF2vLZ0LtRLUFiUpIK1HL4PE2pu2UYPmHN0SI3KZFnwns3
	 AAOs6SJXfh1fYgywqS1N3w014JSH5mHiicwilKJWiBktAcuOa9Me0WaknRtgVDmm8g/6v
	 EZmo/emoas8IGWyoXXajuPiyX7SWj0ynf1uR+zbqSWgTgyxzxkZXDjlayBbWTS7xS3qRG
	 EPsj34glSE+O0oX0m5rd8JkLFYHOsPpbUczg/2UjrvUWibIYECANXLc4LjtT5Mv1byh9v
	 l7b1eSApN8V0OC1YKK1+mVOBRsJSj+PQ0zC9P7d5Cy/gHQx3HjhQFISXCFpwOqVftKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561371;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 Content-Type:MIME-Version:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=9VUtjq1NuvaPAYaUgBYAtTyKOz12yNdq0flQCw1DUPU=;
	b=q27GdC1aJfnbcxl1oVXIGYdCsnkst0/qVx+f18FU+uS2h6kGe7hmiU2/IT57SmVhMhtm
	 kB9RkTzBV5yHHPiwOmQUJxqxFrRn58qjFXHL8uS7X9qpp4JNEms6B+IGsOGGAlxL4YQWY
	 xiTdIy0gILREXB/AEhTUI9WM7fWDdvawTD60uuQwKSKE6dQOSkeyc5MDVglWV9UfO4B+H
	 safy/WFx4V0rwu8ne/aN3VM25CwWkHRMPJoj+d2h3u/IUf3K7SJxyQAcd0L+T7iJNntQn
	 Z0tGPPZ/NRXpRJYa0V04eVucI9en2HCE+fMVITEUokVsixody538nSvIKjqi9Tz903Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 77CDD1F000D9;
	Tue, 29 Dec 2026 16:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561371;
	bh=9VUtjq1NuvaPAYaUgBYAtTyKOz12yNdq0flQCw1DUPU=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=eSZYz5dFYX7huoVhpqwXTTjr3Kqv8gxKkZFICQXASDPBkqJ9NYZlF2nB2WoveAaBH
	 RBH6fk9Ozm7+Rt5b6rw23dsFRPdIoCrrbCZ3qnRBxhq7Zbitem9l6V7pvoM6ywCrm3
	 AQRG1In71CtAZ1OlhXMLgaAg+xhVJMbzUtLn8Ql0LJnpRaM39hQjSMjQzIlemeVzZo
	 ejjNrl+qzJw2RRU8kZWDQosaY0cJ7OsLNRi89768LTkALjLmK+M4XpJ9B6+BtwFOba
	 wJBTltP1+0jXISRq1Vs6pFVWqgwVHyMxUOHQeygZ/xPQ6TepHXlSgnwkvkM0PGMXiU
	 1oB2+1yOs/kAw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0784958777;
	Tue, 29 Dec 2026 16:22:51 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Arec Kao <arec.kao@intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Jialin Yang <zeshimengxin71453@gmail.com>, 
 stable@vger.kernel.org
Subject: [PATCH] media: i2c: ov13b10: assert reset GPIO before enabling
 regulators
Date: Wed, 30 Dec 2026 00:22:50 +0800
Message-Id: <20261229-ov13b10-reset-power-on-v1-0-39c210ca26af@gmail.com>
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798561370; l=2126;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=ZcWEodXSxHFhMFh1y/x/n0XUscKT+ENncAu3FR0lSxA=;
 b=bd4oesIeunej5MrGoAS8nTuTF8v1tM4xJDoIc37UX3UiTBNNAZ79x0qJWxarsaEUjixv4bNur
 BAxEmriY3kNDn49Oo9gyfqJvUilXUGiG4bcgcW2Fiaqk17YT2IHT0QP
X-Developer-Key: i=zeshimengxin71453@gmail.com; a=ed25519;
 pk=xGA/zC6CKBm/ULj4hGbl9eLGeKlmdx5kfHaEtEOCjVI=
X-Endpoint-Received: by B4 Relay for zeshimengxin71453@gmail.com/20261218
 with auth_id=1923
X-Original-From: Jialin Yang <zeshimengxin71453@gmail.com>
Reply-To: zeshimengxin71453@gmail.com
Content-Transfer-Encoding: 7bit

From: Jialin Yang <zeshimengxin71453@gmail.com>

ov13b10_get_pm_resources() requests the reset GPIO with GPIOD_OUT_LOW
(deasserted for an active-low XSHUTDN line), and ov13b10_power_on()
enables the sensor regulators without asserting reset first.

When a shared rail such as DOVDD is toggled by another device on the
same I2C bus (observed on Xiaomi Mi Pad 5 Pro where OV13B10 shares
1.8 V DOVDD and CCI0 with an AT24 EEPROM), leaving XSHUTDN deasserted
across power-on can leave the sensor unresponsive during probe/resume.

Request the reset GPIO asserted (GPIOD_OUT_HIGH), assert it and wait
1-2 ms before enabling regulators (keeping it asserted on regulator
enable failure), and wait 1-2 ms before deasserting reset, keeping the
existing 5 ms post-reset settle delay.

Fixes: 6e28afd15228 ("media: ov13b10: add PM control support based on power resources")
Cc: stable@vger.kernel.org
Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
 drivers/media/i2c/ov13b10.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov13b10.c b/drivers/media/i2c/ov13b10.c
--- a/drivers/media/i2c/ov13b10.c
+++ b/drivers/media/i2c/ov13b10.c
@@ -1221,14 +1221,21 @@
 		dev_err(dev, "failed to enable imaging clock: %d", ret);
 		return ret;
 	}
+	if (ov13b10->reset) {
+		gpiod_set_value_cansleep(ov13b10->reset, 1);
+		usleep_range(1000, 2000);
+	}
 	ret = regulator_bulk_enable(ARRAY_SIZE(ov13b10_supply_names),
 				    ov13b10->supplies);
 	if (ret < 0) {
 		dev_err(dev, "failed to enable regulators\n");
+		gpiod_set_value_cansleep(ov13b10->reset, 1);
 		clk_disable_unprepare(ov13b10->img_clk);
 		return ret;
 	}
 
+	if (ov13b10->reset)
+		usleep_range(1000, 2000);
 	gpiod_set_value_cansleep(ov13b10->reset, 0);
 	/* 5ms to wait ready after XSHUTDN assert */
 	usleep_range(5000, 5500);
@@ -1481,7 +1488,7 @@
 	int ret;
 
 	ov13b->reset = devm_gpiod_get_optional(ov13b->dev, "reset",
-					       GPIOD_OUT_LOW);
+					       GPIOD_OUT_HIGH);
 	if (IS_ERR(ov13b->reset))
 		return dev_err_probe(ov13b->dev, PTR_ERR(ov13b->reset),
 				     "failed to get reset gpio\n");


