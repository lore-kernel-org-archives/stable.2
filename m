Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086682;
	b=ZHRqrOy4Cky9E4hvkTaZkS8bTsbWI7ZxA+7Jn1qTijXrmSmDvuRG3vI4Itv6StGG5tWh
	 FLvbK2XK1w0zzUSJf29L9lMmQ/1JLCQHRqfjPDorodOqjMFPIjywnkURXDW1LmbtZllzB
	 nxFLsnfy0oiRTsYjlx6BqwX3RkmgFqg7oEHsdYE6Nq/2/iJPQUTfZ+Q7HikJD7Z4J0fgN
	 SX4JcpcZqqcmhqwlLl2mr2OePq3xsDaJfFJ4igvUq+/xA5I+AMtaQ25+njrGwQrcM80mt
	 H0VhuMQC/7ulNOmIwQrR/mAPK8bcTrbo78qdQhcrin4To8zvGx6Sf3Wobm69YrJ8aUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086682;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=j1rNwPn24A6ua14Hx2MDw9IndzKisZbYFWWe2yxH948=;
	b=02CgyiI5Hp15fayVX3w+Go/qIU2oyYnMDbmEbyhdj8OrtO6BH+6mAox2UUw2QsAjm7rY
	 cCseHTA4UbZzVz2v1YHK3Fc8whg+lHERbf7Ju3b9w82qnkyJtl6jNzvrlVxnDmmg+BfY0
	 KRbfPwaioxU7A06IxnXp6gDf0hVtMdmwjenzeRB+w/Pu9SoCj6BqmCtTX9d+vyzM2sZk4
	 kRkA63uz3ekc3PUJ+5ccx3rYUFbtFubB5x4Rv4jKz+DCGl89xCTlZ++N3O0e+wfJxxRTV
	 gQDXN/za83lD2/k04Ib+//oqrAdb9LupYRirrnlrsixQC1+iiiKeJBmwWR6dxkTVpZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=BQC+ujth;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3602606A31A;
	Sat, 12 Dec 2026 14:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3602606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=BQC+ujth
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b0484c3;
	Sat, 12 Dec 2026 22:44:36 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: radio-shark: initialize usbdev before registering the LEDs
Date: Sat, 12 Dec 2026 22:44:34 +0800
Message-ID: <20261212144435.3790592-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa26ab687bc03a1kunm682892831202bf
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTRgaVksdTxpNSEhKQ05NSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=BQC+ujthlCr26wwSYh1pw2LeD8uMg6g4Hx77TpyWWN/jychR0lc2IpJstAdfq5i31alQShKbIDKLDbyab5z63PKDJYCDxqrpkodfSbqDl9rWFm2Ewyy0u2GbBsVof1m7VCx7qiougS/bOYgwYlLhi/vTDS682QhuXMtE6ODT3nQ=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=j1rNwPn24A6ua14Hx2MDw9IndzKisZbYFWWe2yxH948=;
	h=date:mime-version:subject:message-id:from;

shark_register_leds() is called before shark->usbdev is assigned. It
registers three LED class devices and INIT_WORK()s shark->led_work; the
LED sysfs attributes become writable as soon as
led_classdev_register() returns for the first LED.

A brightness write in that window schedules shark_led_work(), which
passes shark->usbdev to usb_sndintpipe(). The pointer is still NULL, so
__create_pipe() reads dev->devnum at address 0.

Assign shark->usbdev before the LEDs are registered. The assignment
only depends on intf, and none of the error paths use the pointer.

BUG: KASAN: null-ptr-deref in shark_led_work+0x14e/0x280 [radio_shark]
Read of size 4 at addr 0000000000000000 by task kworker/1:0/24
Workqueue: events shark_led_work
Call Trace:
 shark_led_work+0x14e/0x280 [radio_shark]
 process_one_work+0x59e/0xd00
 worker_thread+0x2d0/0x6c0
 kthread+0x1a8/0x1f0
 ret_from_fork+0x3f/0x70

Fixes: 8e2ce73e932b629c3e12546e5fffac7ee54d0093 ("[media] radio-shark: New driver for the Griffin radioSHARK USB radio receiver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/radio/radio-shark.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

Tested on Linux 7.3 (c03c1a14507d, KASAN + LOCKDEP debug kernel) with
the unmodified radio-shark module: writing the blue LED brightness
attribute while led_classdev_register() was returning produced the
KASAN report above 3/3 times; with this patch applied the same trigger
produced no report 1/1. Builds with W=1 and the default options add no
new warnings. On master this patch was only applied and checked with
checkpatch --strict.

diff --git a/drivers/media/radio/radio-shark.c b/drivers/media/radio/radio-shark.c
index c1f356c5f41e..8451be538ce6 100644
--- a/drivers/media/radio/radio-shark.c
+++ b/drivers/media/radio/radio-shark.c
@@ -337,6 +337,8 @@ static int usb_shark_probe(struct usb_interface *intf,
 
 	v4l2_device_set_name(&shark->v4l2_dev, DRV_NAME, &shark_instance);
 
+	shark->usbdev = interface_to_usbdev(intf);
+
 	retval = shark_register_leds(shark, &intf->dev);
 	if (retval)
 		goto err_reg_leds;
@@ -348,7 +350,6 @@ static int usb_shark_probe(struct usb_interface *intf,
 		goto err_reg_dev;
 	}
 
-	shark->usbdev = interface_to_usbdev(intf);
 	shark->tea.v4l2_dev = &shark->v4l2_dev;
 	shark->tea.private_data = shark;
 	shark->tea.radio_nr = -1;
-- 
2.43.0

