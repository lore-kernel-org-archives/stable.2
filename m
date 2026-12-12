Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086710;
	b=vnPaC92fYomLFISsbQMm4XPK5eifUwwAq8fjyNTlou1LD1HMIONtajDeGrGdsuMLJPJC
	 bWCcPoD5W8/wRw9EP5c1TOHH6gpJv7solZIJk9ghtSGIYHyZI9Qj7rA9/5eUcpN5fJPs5
	 lz09LNxGwRF1jdPFHlp4894rwFhOnSzUAmN5QqJJtUpANPDaYvR/8xPaI7jZ+zmEuiQ8V
	 ajdcxsKly1v5ZAUemnhcGCPWj2b2GfhhMdCVBG+hFiQ5qDwUT41oaK6HQRE3Dqz2x2Oys
	 v/rwAVfd++OFYelGK8DcNofXf9PjPv2iX+3mCHNNZAfQALsT+ACd2AazHa27By2//jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086710;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=sFkoLbln8jnh741wqlXSN0SQL9DbGCFPrEdXDpzTgEM=;
	b=Ay9+uJI4veWhJ09HAHUtgeGElgav6PHds7HJIi8atfUBxnW4KiANIMlESvBBNptpnQxH
	 uhWZkYV6fdJxqXvqvlCnyQq2hTIu1kMyX3S6B4XZKKXiz67V9HZlbcYb15zOKPSe7/1Tq
	 pdJCdF2GO9KWEeL+l+VtSfuIrth2PxDnHYFR3cMEN5SmtS7htbw7YhdLD2FfUkj3Z9oRK
	 Rkr9x8NdjRNmL/zBuBZljHyVeqrSMCI6uMOnhPxmHc0pQ16DXYDuJj4fAcyDaX/K/R4L2
	 rmFjy3WjMdAsJmI/57Ql+77e+vLmT7dXEZvrMZaR1T+lOef5A5cIrX/bsdeK9oBckJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=CDvXSbRb;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612FF606A31A;
	Sat, 12 Dec 2026 14:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 612FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=CDvXSbRb
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b0487ec;
	Sat, 12 Dec 2026 22:45:05 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: radio-shark2: initialize usbdev before registering the LEDs
Date: Sat, 12 Dec 2026 22:45:02 +0800
Message-ID: <20261212144503.3791533-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26ab6f56103a1kunmc92a1edb120300
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTE5IVh4aHx4dGEtKTUofTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=CDvXSbRbZu2THLTORrsXFt7tkYoXi03/qUbyVqXriPV7vEVLFcK5lz3LqID9wXLcCWWXUauVwSgZpLgooglMIsWWukBtwfGWE7G/G7RubonzFfgpgJBuc0/FDH+FUKoDg5VZygybQv+Pe/z/B6wQBL2vpdyCXk8GAu5GKu5BXWs=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=sFkoLbln8jnh741wqlXSN0SQL9DbGCFPrEdXDpzTgEM=;
	h=date:mime-version:subject:message-id:from;

shark_register_leds() is called before shark->usbdev is assigned. It
registers the blue and red LED class devices and INIT_WORK()s
shark->led_work; the LED sysfs attributes become writable as soon as
led_classdev_register() returns for the first LED.

A brightness write in that window schedules shark_led_work(), which
passes shark->usbdev to usb_sndintpipe(). The pointer is still NULL, so
__create_pipe() reads dev->devnum at address 0.

Assign shark->usbdev before the LEDs are registered. The assignment
only depends on intf, and none of the error paths use the pointer.

BUG: KASAN: null-ptr-deref in shark_led_work+0x142/0x1e0 [shark2]
Read of size 4 at addr 0000000000000000 by task kworker/1:2/31
Workqueue: events shark_led_work
Call Trace:
 shark_led_work+0x142/0x1e0 [shark2]
 process_one_work+0x59e/0xd00
 worker_thread+0x2d0/0x6c0
 kthread+0x1a8/0x1f0
 ret_from_fork+0x3f/0x70

Fixes: 4faba767c6243b43ad975406fe027be7394e4591 ("[media] shark2: New driver for the Griffin radioSHARK v2 USB radio receiver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/radio/radio-shark2.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

Tested on Linux 7.3 (c03c1a14507d, KASAN + LOCKDEP debug kernel) with
the unmodified shark2 module: writing the blue LED brightness attribute
while led_classdev_register() was returning produced the KASAN report
above 3/3 times; with this patch applied the same trigger produced no
report 1/1. Builds with W=1 and the default options add no new
warnings. On master this patch was only applied and checked with
checkpatch --strict.

diff --git a/drivers/media/radio/radio-shark2.c b/drivers/media/radio/radio-shark2.c
index 7cc173e21074..5bd6f3ab470e 100644
--- a/drivers/media/radio/radio-shark2.c
+++ b/drivers/media/radio/radio-shark2.c
@@ -303,6 +303,8 @@ static int usb_shark_probe(struct usb_interface *intf,
 
 	v4l2_device_set_name(&shark->v4l2_dev, DRV_NAME, &shark_instance);
 
+	shark->usbdev = interface_to_usbdev(intf);
+
 	retval = shark_register_leds(shark, &intf->dev);
 	if (retval)
 		goto err_reg_leds;
@@ -314,7 +316,6 @@ static int usb_shark_probe(struct usb_interface *intf,
 		goto err_reg_dev;
 	}
 
-	shark->usbdev = interface_to_usbdev(intf);
 	shark->tea.v4l2_dev = &shark->v4l2_dev;
 	shark->tea.private_data = shark;
 	shark->tea.ops = &shark_tea_ops;
-- 
2.43.0

