Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669314;
	b=3U6tW3IAnYZHyObu3C2ZwynGBIiNjqPqGH0qXvbfBS0ufFNoz3ecnbO/T0FPht3pumHL
	 BQGPKujBQVfGQSV/AQd7/B823S4RT6NhhWoRvRx9wmrEBK8//+rAJUIGdiEIfz6j8IA6G
	 GdI1hgp8LMKGzf4tzqgeyYUGnlO5IsbNc8/PX2AQeSQEY9B42Yl9FzWB9qA4sd4O9DWFM
	 I4rdDnQ4Ylk69ZNkXQq9ppuFCHQz7K1mu8RRChyx8B/kU95ZXvkLw2cmDrociG1sxUDu9
	 eJHXLkWdeQTJyOJ8Mj+Jm440hnwpGvbddq1Ky0BuePcpoEa2RakZ4eusqQRX8F2BYFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669314;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=/JV6Ef+V6sabqWtYNHHR020nvabO8UuoTTBXfdYsOQo=;
	b=zYUr2KTNJxJB8nXS+YXp7v20KqIn/cqP9jez/4YLgJRtC00hI3w156B2vfyhxjbXWGza
	 CegPEeFQEWszX8i285NFo4nUW/8YN73tHuPUYBrRi3smlvXYr3SJIwihaMDimyQzx+lGX
	 G13W41JHkU4g0iE/bIrjbDlQNffFF5aQD2rS9qmRjKeqJx49yFM2DmM4U4xDjSQ2g2UPL
	 SyreJw7+NvfqEzO28A70HTZ+FyMay+Wi0nAi833TOcTki8nmDRjmz6F7WqOe1a/zYaa9a
	 RqsFLVOnfW3KB+cB/vngW0WDqPvEPQz7BmyBpBSDb+CC1g//++WmLv/ipZh1pll+OVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=iDV6enon;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920C5606A31D;
	Mon,  7 Dec 2026 18:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 920C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=iDV6enon
Received: from smtpclient.apple (unknown [219.143.180.254])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700a213ac;
	Tue, 8 Dec 2026 02:48:29 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] regulator: rpi-panel-attiny: set regmap before registering 
 regulator
Message-Id: <B7A4643B-E9A1-492A-90BB-8C731F6CB9B1@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 02:48:18 +0800
Cc: linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa251d6010803a1kunm7cfbe74d125e11
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDS0JKVh5OHR1MT0JKQ0xDTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSkJVSk9IVUpDS1VJTk9ZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=iDV6enontbSowuCywmKF8iKm0DRGVPe5oS5YoOkY/oWdoqA/FNf7YPDvt7tLrp49ZPv8JcWTKHA7ZQmai4GdMUguLnDAGUfBXs1VqCtSCgZ2G6q/2hhjB+dNF8nQxXyG32OxEFkJ3Ynfcv2KCEKjfhqz3zcrgcGcZQKRCq2dZHo=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=/JV6Ef+V6sabqWtYNHHR020nvabO8UuoTTBXfdYsOQo=;
	h=date:mime-version:subject:message-id:from;

attiny_i2c_probe() registers the regulator before it stores the regmap
in state->regmap. regulator_register() adds the regulator device with
device_add(), so from that point until probe() reaches the assignment a
consumer on another CPU can look the regulator up and enable it. The
.enable callback takes the regmap from state->regmap:

  attiny_lcd_power_enable()
    attiny_set_port_state()
      regmap_write(state->regmap, ...)

state comes zeroed from devm_kzalloc_obj(), so regmap_write()
dereferences a NULL map:

  BUG: KASAN: null-ptr-deref in regmap_write+0x25/0xb0
  Read of size 4 at addr 0000000000000344 by task insmod/84
  Call Trace:
   <TASK>
   regmap_write+0x25/0xb0
   attiny_lcd_power_enable+0x58/0x150 [rpi_panel_attiny_regulator]
   _regulator_do_enable+0x78e/0x8e0
   _regulator_enable+0x300/0x390
   regulator_enable+0xa3/0x100
   attiny_kick_init+0x40/0xff0 [attiny_kick]
   </TASK>
  BUG: kernel NULL pointer dereference, address: 0000000000000344
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:regmap_write+0x25/0xb0

Store the regmap pointer before the regulator is registered. The regmap
is complete at that point. The backlight and gpiochip callbacks read the
same field; they are registered after this point.

Fixes: 8c518eb40391 ("regulator: rpi-panel: Add GPIO control for panel =
and touch resets")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on v7.3 (x86-64 QEMU guest, KASAN and lockdep, COMPILE_TEST=3Dy)
with the driver bound to a virtual I2C device and a test consumer
calling regulator_enable() on a second CPU while probe() runs. The
probe thread was held for 1.5 s after devm_regulator_register() to make
the race deterministic. Without this change 3/3 runs oops as above; with
it regulator_enable() returns 0 and probe() completes, 3/3 runs.
Without the delay, a consumer that polls for the regulator from the
second CPU hit it in 1 of 3 runs with a functionally identical build
of the test modules. With no concurrent consumer, probe() and a later
regulator_enable() behave the same with and without this change (1/1
run each).
The unmodified driver taken from master (Linux v7.4-rc6,
292ac9b693fa) still hits the same signature in 3/3 runs
(BUG: KASAN: null-ptr-deref in regmap_write+0x25/0xb0), with the same
test modules (attiny_stub + attiny_kick + kprobe_widen). A reproducer
is available privately on request.
---
 drivers/regulator/rpi-panel-attiny-regulator.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/rpi-panel-attiny-regulator.c =
b/drivers/regulator/rpi-panel-attiny-regulator.c
index 3e09300e577c..17a519eed354 100644
--- a/drivers/regulator/rpi-panel-attiny-regulator.c
+++ b/drivers/regulator/rpi-panel-attiny-regulator.c
@@ -326,6 +326,8 @@ static int attiny_i2c_probe(struct i2c_client *i2c)
 	msleep(30);
 	regmap_write(regmap, REG_PWM, 0);
=20
+	state->regmap =3D regmap;
+
 	config.dev =3D &i2c->dev;
 	config.regmap =3D regmap;
 	config.of_node =3D i2c->dev.of_node;
@@ -341,8 +343,6 @@ static int attiny_i2c_probe(struct i2c_client *i2c)
 	props.type =3D BACKLIGHT_RAW;
 	props.max_brightness =3D 0xff;
=20
-	state->regmap =3D regmap;
-
 	bl =3D devm_backlight_device_register(&i2c->dev, =
dev_name(&i2c->dev),
 					    &i2c->dev, state, =
&attiny_bl,
 					    &props);
--=20
2.43.0

