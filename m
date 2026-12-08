Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732517;
	b=4BlCRqKw1DEQgD2vOhL6J3TTqlAY6wvs5ySsgzJBpDhBIUxsqcV5TLpcslFq8/JQ7WRi
	 Enou14HdAcDc8kWxmNX10ult7hRCqtx+YB76PBo3u1RAI4QOn7i5qW7wynR3xfgPrdzx7
	 Bg7b1NAWBqsrwvjrWsq+lTeUw4+BscJ2IIREfjIe4CDBblaxIzW7VD5jqEUWohSaZE/eV
	 iGzClNiaIwKk3RtedqUdbt3WXhi5OHWNtyAWxOhCmjqh4ZSChIUhagoF3AKQzDcLR3cBT
	 nFWm7sEiwxPT/byAuaewShV7DvR6bsJnaNGmxGKo6O8bKbzPUPZW1nKweG7D5L5vZXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732517;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=fGCdAYToNW63NDRvyHNdUNDKlg7b9afixeMoi7FZFh4=;
	b=LndS37mgZg9vIp96dxnR+JuGImCZLBH4eoEH1qnvdv5Ko0h+n0qTBX3fyZ4Cy7vP57Rc
	 DFWE3vJwQ9f6gfKOQpHA+O8msjmo/bIF4iakLE76l5yOZE8ucYtYFs+cg5iA4aG5XAwGk
	 KeSHiuKTiNQBQbedZRkHzIqOB0WjNxL+D7RZxNVn61JwdDhA+OvJCxDk4uMhHKseZgPz8
	 ue+OiPnjPOZq1fiM1OkArgvcGRdIuwNac2arSh1/7O4th5rfA+TqCf2Iy63LC+WLbuZrj
	 qHigOtYSSaXCbnWuR7n98ZTS6pB0RtlAIwXVgtAV6YUvWgo1Won3vGA9q25vx9/V/rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=b9hv9Ra7;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBDE606A33F;
	Tue,  8 Dec 2026 12:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEBDE606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=b9hv9Ra7
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7029e0ffc;
	Tue, 8 Dec 2026 20:21:49 +0800 (GMT+08:00)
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
Subject: [PATCH] leds: lp55xx: set each->chip before registering the LED
Message-Id: <166FC529-0056-4D52-9A1E-F3ABA9E70561@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:21:38 +0800
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>,
 linux-leds@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa2559a5c3803a1kunm295d1a9c164614
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHhlLVhodHhpOQhpJSUhJTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=b9hv9Ra7TY+rpFzzWy/HZ7Obrkm3F/nSAjMhtjC+Ar+/bOG6Pd9Vlq3hQ7DG5Z7oqHllfKCsNoKvFr097QHvn1W8EXy3cRnDJjWbuHHVubJpvVKR4F9jt4sYKz2oPa2AUPopp7dZ3KX8TSL56VGEkHvviWpKR/wyDW0EajihBRA=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=fGCdAYToNW63NDRvyHNdUNDKlg7b9afixeMoi7FZFh4=;
	h=date:mime-version:subject:message-id:from;

lp55xx_register_leds() registers each LED before it stores the chip
pointer in it: the loop calls lp55xx_init_led(each, chip, i) at
drivers/leds/leds-lp55xx-common.c:1070, and lp55xx_init_led() registers
the LED class device (devm_led_classdev_multicolor_register() at :521 or
devm_led_classdev_register() at :523), which publishes
/sys/class/leds/<name>/ with the led_current attribute before it returns
(drivers/leds/led-class.c:537).  The assignment each->chip =3D chip only
runs at drivers/leds/leds-lp55xx-common.c:1075 (master 292ac9b693fa).

Once the class device exists, a write to /sys/class/leds/<name>/
led_current runs led_current_store() with led->chip still NULL.  It
takes chip =3D led->chip (drivers/leds/leds-lp55xx-common.c:397) and =
then
evaluates chip->cfg->set_led_current (:406), a read through the NULL
pointer.

Trace from a v7.3 KASAN test kernel with an unmodified
leds_lp55xx_common module.  The write came from a second CPU while the
probe thread was held for 1.5 s right after led_classdev_register_ext()
by a kretprobe test module:

 BUG: KASAN: null-ptr-deref in led_current_store+0xdc/0x180 =
[leds_lp55xx_common]
 Read of size 8 at addr 00000000000000a0 by task sh/84
 CPU: 1 UID: 0 PID: 84 Comm: sh Tainted: G           O        7.3.0 #1 =
PREEMPT(lazy)
 Call Trace:
  <TASK>
  led_current_store+0xdc/0x180 [leds_lp55xx_common]
  kernfs_fop_write_iter+0x1d7/0x280
  vfs_write+0x602/0x7d0
  ksys_write+0xc9/0x160
  do_syscall_64+0x116/0x5f0
  entry_SYSCALL_64_after_hwframe+0x77/0x7f
  </TASK>
 BUG: kernel NULL pointer dereference, address: 00000000000000a0
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0xa0 is the offset of cfg in struct lp55xx_chip.  On a kernel without
KASAN the same read faults in led_current_store() and the writing task
is killed by the Oops.

Set each->chip before lp55xx_init_led() registers the LED class device,
so that a write to led_current always finds the chip pointer set.
lp55xx_init_led() does not touch led->chip, and the later
cfg->set_led_current() call and the error paths are unchanged.

Fixes: 0e2023463a3c ("leds-lp55xx: use lp55xx_init_led() common =
function")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/leds/leds-lp55xx-common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
leds_lp55xx_common and leds_lp5521 modules built from an unmodified v7.3
source: a write to /sys/class/leds/b40/led_current from a second CPU
while the probe thread was held for 1.5 s right after
led_classdev_register_ext() by a kretprobe test module produced the
report above in 3/3 runs.  With this patch applied the same test gave no
KASAN report or Oops in 1/1 run and the write returned success.
checkpatch --strict is clean.  The order in lp55xx_register_leds() is
the same on master 292ac9b693fa, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/leds/leds-lp55xx-common.c =
b/drivers/leds/leds-lp55xx-common.c
index ea131177de96..e021bc8d83a1 100644
--- a/drivers/leds/leds-lp55xx-common.c
+++ b/drivers/leds/leds-lp55xx-common.c
@@ -1068,12 +1068,12 @@ static int lp55xx_register_leds(struct =
lp55xx_led
=20
 		led_current =3D pdata->led_config[i].led_current;
 		each =3D led + i;
+		each->chip =3D chip;
 		ret =3D lp55xx_init_led(each, chip, i);
 		if (ret)
 			goto err_init_led;
=20
 		chip->num_leds++;
-		each->chip =3D chip;
=20
 		/* setting led current at each channel */
 		if (cfg->set_led_current)

