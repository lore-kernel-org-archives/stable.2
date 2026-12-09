Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848721;
	b=1/n0vUDk3YlcScewYXi4YrmMVziNX6WhhsuuYKwu9nhA5q+abvspMVzss10kxCq13i0b
	 GiMynHKzyb++OFxiRjaJ4BBRRtKsZaKtpX2sPhcz6s78/7I3cE6Cguxo1ZtJHaHl0sE6l
	 EjLQVN0zg16rOuL60A3XJqK6jDitOIQGv+OspuP+eEO6plmkIrsbWRAbAgOE0I0HHPSXu
	 3ezOlIbR9VMkNZuDWD0yf483T3PiN4zr+cz1xO6rfAZLTc5YiYF2fL9jV1Lg+gb32I1Je
	 oGhg839er0YxQN0tj3YDKxGcLEDahYZVbk6pRTs4H8m6hYkfHkLxCE6hLqUqPN5gDzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848721;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=U2Q/jBjkd8xNvVK5vU7fGiFyytRa8COjUFfsxDmtV+M=;
	b=N1RC2CpkZQrY1VxBvZdlpJg/ObZK8QfyounwDDbzB1WgW9MPVeRsU80RsJ/12n+F7tqq
	 X3FDbFfXlJA6CMkCEe2unP+pfyfk1qILmS4rLHTpb0B7iuBJHWgN7wXfCuftxu3Z13gvC
	 BNGHFJYpiHaM4XHMGKRgIn5KgS4TiaYc9iKD93d7HPc+HlgRexz6F5M4GRoWVyqbELsKU
	 4TrEJYjlqHdjC6oU8kKnyUfSSuYyywl869a2LhQjc279i6+lWa71hS7FEtbQuhzAF29tp
	 mdafbs5Ngew02y4x8AhHUYtiVP5HpHozlwyFRtYbDwSN7FuiBi8q8A2bV/+QX9LTr0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=QypUFLyu;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A92606A33B;
	Wed,  9 Dec 2026 20:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A92606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=QypUFLyu
Received: from smtpclient.apple (unknown [124.126.141.224])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7058aee78;
	Thu, 10 Dec 2026 04:38:36 +0800 (GMT+08:00)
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
Subject: [PATCH] leds: lp5812: fix NULL deref on early brightness write
Message-Id: <10746364-6322-4263-B8A8-CB1DD21CE184@stu.pku.edu.cn>
Date: Thu, 10 Dec 2026 04:38:26 +0800
Cc: linux-leds@vger.kernel.org,
 stable@vger.kernel.org
To: Nam Tran <trannamatk@gmail.com>,
 Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>,
 Griffin Kroah-Hartman <griffin@kroah.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25c8789c103a1kunmd52f31495d1e2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHUtLVhkZTEoZQx5OGhlITVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSU9VSklNVUpPSlVJSU9ZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=QypUFLyugXJe1TR+/+73vM3oT3JYvDKQM/k+kCOTPsnwkteM0K2M936axT/pLAoW00TVOwo7d+rgzRA/k0OuX3xDQ777Q491gavAL1YcuMrcvVx4e3mk0Qe4JcXW0nl8GTwj+yt9eygmj4XyduoEbLc3kMH/RqwUXjr50UEX9nM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=U2Q/jBjkd8xNvVK5vU7fGiFyytRa8COjUFfsxDmtV+M=;
	h=date:mime-version:subject:message-id:from;

lp5812_register_leds() creates the LED class devices one by one via
lp5812_init_led(), which calls devm_led_classdev_register() or
devm_led_classdev_multicolor_register().  =46rom that point on, a write
to /sys/class/leds/<name>/brightness reaches lp5812_set_brightness()
or lp5812_set_mc_brightness(), and both dereference led->chip.  The
assignment led->chip =3D chip only happens after lp5812_init_led()
returns, so a write landing in that window dereferences a NULL
pointer.  leds comes from a zeroed devm allocation and nothing writes
led->chip before the assignment, so the field is NULL in the window.

Trace from a v7.3 KASAN test kernel with an unmodified leds-lp5812
module probing a stub I2C adapter with an OF-described ti,lp5812
client; a test module holds the probe for 1.5 s right after
led_classdev_register_ext() returns and a write to the new LED's
brightness attribute lands in that window:

 BUG: KASAN: null-ptr-deref in lp5812_set_brightness+0x46/0xd0 =
[leds_lp5812]
 Read of size 8 at addr 0000000000000098 by task kworker/u8:2/36
 Workqueue: leds set_brightness_delayed
 Call Trace:
  <TASK>
  lp5812_set_brightness+0x46/0xd0 [leds_lp5812]
  set_brightness_delayed_set_brightness+0x4b/0xa0
  set_brightness_delayed+0x1d7/0x220
  process_one_work+0x59e/0xd00
  worker_thread+0x30f/0x5b0
  kthread+0x1dc/0x220
  ret_from_fork_asm+0x1a/0x30
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000098
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0x98 is the offset of the led_config member of struct lp5812_chip in
the test kernel: the first dereference is the load of chip->led_config
in lp5812_led_brightness() (leds-lp5812.c:296, inlined into
lp5812_set_brightness()); the guard(mutex) at :298 never runs.  On a
kernel without KASAN the same load faults.

Move led->chip =3D chip to the top of the per-channel loop, before the
lp5812_init_led() call.  The assignment depends only on led and chip,
both ready at the top of the loop, and the failure path (err_init_led
returns the error; leds and chip are devm resources) is unchanged.

Fixes: a0309dc699bc ("leds: Add basic support for TI/National =
Semiconductor LP5812 LED Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/leds/rgb/leds-lp5812.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with an
unmodified leds-lp5812 module built from the v7.3 source probing a stub
I2C adapter with an OF-described ti,lp5812 client (the guest has no
LP5812 hardware), and a test module holding the probe for 1.5 s right
after led_classdev_register_ext() returns: a write to the new LED's
brightness attribute inside the window produced the report above in
3/3 runs; with this patch applied the same test gave no report in 1/1
run.  On master b83b037f934ea2bc the patch applies, checkpatch --strict
is clean and git am applies it.

A reproducer is available privately on request.

diff --git a/drivers/leds/rgb/leds-lp5812.c =
b/drivers/leds/rgb/leds-lp5812.c
index 3d38d45043dd..cb4e43df4ac2 100644
--- a/drivers/leds/rgb/leds-lp5812.c
+++ b/drivers/leds/rgb/leds-lp5812.c
@@ -385,12 +385,11 @@ static int lp5812_register_leds(struct lp5812_led =
*leds, struct lp5812_chip *chi
=20
 	for (i =3D 0; i < num_channels; i++) {
 		led =3D &leds[i];
+		led->chip =3D chip;
 		ret =3D lp5812_init_led(led, chip, i);
 		if (ret)
 			goto err_init_led;
=20
-		led->chip =3D chip;
-
 		for (j =3D 0; j < chip->led_config[i].num_colors; j++) {
 			ret =3D lp5812_write(chip,
 					   LP5812_AUTO_DC_BASE + =
chip->led_config[i].led_id[j],
--=20
2.43.0

