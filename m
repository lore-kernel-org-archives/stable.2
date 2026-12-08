Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745762;
	b=sHBBLBHVjrrvxL22evcizqsjqeLPSE5YA334K3m7kwTG0+F/gdCskgEq/DR7SDuzUVqp
	 No9tm50h0/gZq05KDpMwzUbEoZvYnptjMom+j7SEtJir2c/d7oAjdb6Mw9/lpM48M9/Ks
	 IVAZtusiXNXbEEhmtzvkk4iKkhUz+Tiajx1egQuS/xgHUBtR0pRglHbA1GN3xHkTx7h8P
	 Lhpj0PFanmNrpOC1C7mV1bsRSqY9Is/TcM6ke0mKkesM0hTBqhu2XJLd+Zy9APHoV7YFR
	 59xGOx914MS/ZYEEdKYlGQjWPZRI27++4HqEh1NRArpdIUXrWDPkMWB0E7vEq9dYGRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745762;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=S7SOFdiO/lJ10coU6YbNBYBFatym0QCiQG+JzMst6q8=;
	b=I32qKZV88PiYnQUm/BRfnRegXQJTZLOr+MKDOWEcMYUlgaXEoC+BjZIKLEpr5PSH8D07
	 9W3cqYAh6NI2uaMQmLxTqfghGNYOfxvX2A97J7ql9EdFJfY2ImmeChAN6NVChzd/6KTjB
	 1cBtkTU43ZIeTJvooUqURRBvVcLJFrvp1qxVPOFmDPTxBwZTc7inOv7Z1sSuzXP9m1epP
	 PcVEEOLTJ9yUwdDWiKVvHiJ4QW87EJ/wNjZe4FpaTlQcLZl0P8IUGDUQZKXd8lDSGvGSq
	 xEsplVJG6562ypSnvno1I07chERQ/Pkf0rt0mywTsjKslWh9yBy8H1Fr51MzX67a6tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZUzG6wA4;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94EBF60A5BCF;
	Tue,  8 Dec 2026 16:02:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94EBF60A5BCF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZUzG6wA4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=S7
	SOFdiO/lJ10coU6YbNBYBFatym0QCiQG+JzMst6q8=; b=ZUzG6wA4lfed6hV7xp
	JINzSes8P2RFKuY1K49Vv8HBvaL77TdyqN80qg1faF/NJ0xudGdqFwoiquON6gPc
	cZgMD8ixbsbiMmf9N/YDA8hv4gZB8QuGUlbKYu3OytHDvpPaOC8oCCo+IDMLXm7C
	8ngbLuwX7xJ/GUud+Zobzv7jM=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAHxZgWKhhreGXAKg--.51296S2;
	Wed, 09 Dec 2026 00:02:30 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] media: go7007: pin HPI driver module while video device is open
Date: Wed,  9 Dec 2026 00:02:12 +0800
Message-ID: <20261208160213.2223176-2-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208160213.2223176-1-zihengw03@163.com>
References: <20261208160213.2223176-1-zihengw03@163.com>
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
X-CM-TRANSID:PygvCgAHxZgWKhhreGXAKg--.51296S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGw48ZrWkGFy7Zr1xXr1fJFb_yoWrWw4fpa
	yUAFyjyr45Jr4UWan7G3Wqka4fKwn3Aay3Ca4fZ398ur15t3y7uF4jqa4UGr13Gay7J34x
	tr1jvr9rZa4UCr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jZL0nUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hdwwGsYKhcISwAA3E

go7007_v4l2_init() registers the video device with video_register_device(),
which sets vdev->cdev->owner to go7007_fops.owner (the go7007 core module)
rather than the HPI bridge driver module (go7007-usb or saa7134-go7007).
If the hardware is disconnected while a /dev/videoN fd remains open, the
HPI driver module can be unloaded before the last fd closes; when
go7007_remove() subsequently runs, it dereferences the unmapped
go->hpi_ops structure and calls go->hpi_ops->release() in unmapped module
text.

Add an owner field to struct go7007_hpi_ops, populate it with THIS_MODULE
in go7007-usb and saa7134-go7007, and register the video device via
__video_register_device() with that owner so open file descriptors keep the
HPI driver module (and thus go7007 core) pinned until after v4l2_release()
completes go7007_remove().

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: d5d3a7cc127d ("[media] go7007: fix unregister/disconnect handling")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/media/pci/saa7134/saa7134-go7007.c | 1 +
 drivers/media/usb/go7007/go7007-priv.h     | 1 +
 drivers/media/usb/go7007/go7007-usb.c      | 2 ++
 drivers/media/usb/go7007/go7007-v4l2.c     | 3 ++-
 4 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/media/pci/saa7134/saa7134-go7007.c b/drivers/media/pci/saa7134/saa7134-go7007.c
index 1f4d77179..fd4c29109 100644
--- a/drivers/media/pci/saa7134/saa7134-go7007.c
+++ b/drivers/media/pci/saa7134/saa7134-go7007.c
@@ -366,6 +366,7 @@ static int saa7134_go7007_send_firmware(struct go7007 *go, u8 *data, int len)
 }
 
 static const struct go7007_hpi_ops saa7134_go7007_hpi_ops = {
+	.owner			= THIS_MODULE,
 	.interface_reset	= saa7134_go7007_interface_reset,
 	.write_interrupt	= saa7134_go7007_write_interrupt,
 	.read_interrupt		= saa7134_go7007_read_interrupt,
diff --git a/drivers/media/usb/go7007/go7007-priv.h b/drivers/media/usb/go7007/go7007-priv.h
index 94ce06986..1323e5f68 100644
--- a/drivers/media/usb/go7007/go7007-priv.h
+++ b/drivers/media/usb/go7007/go7007-priv.h
@@ -113,6 +113,7 @@ struct go7007_board_info {
 };
 
 struct go7007_hpi_ops {
+	struct module *owner;
 	int (*interface_reset)(struct go7007 *go);
 	int (*write_interrupt)(struct go7007 *go, int addr, int data);
 	int (*read_interrupt)(struct go7007 *go);
diff --git a/drivers/media/usb/go7007/go7007-usb.c b/drivers/media/usb/go7007/go7007-usb.c
index dc5b8750a..25a0df361 100644
--- a/drivers/media/usb/go7007/go7007-usb.c
+++ b/drivers/media/usb/go7007/go7007-usb.c
@@ -925,6 +925,7 @@ static void go7007_usb_release(struct go7007 *go)
 }
 
 static const struct go7007_hpi_ops go7007_usb_ezusb_hpi_ops = {
+	.owner			= THIS_MODULE,
 	.interface_reset	= go7007_usb_interface_reset,
 	.write_interrupt	= go7007_usb_ezusb_write_interrupt,
 	.read_interrupt		= go7007_usb_read_interrupt,
@@ -935,6 +936,7 @@ static const struct go7007_hpi_ops go7007_usb_ezusb_hpi_ops = {
 };
 
 static const struct go7007_hpi_ops go7007_usb_onboard_hpi_ops = {
+	.owner			= THIS_MODULE,
 	.interface_reset	= go7007_usb_interface_reset,
 	.write_interrupt	= go7007_usb_onboard_write_interrupt,
 	.read_interrupt		= go7007_usb_read_interrupt,
diff --git a/drivers/media/usb/go7007/go7007-v4l2.c b/drivers/media/usb/go7007/go7007-v4l2.c
index 86b853e09..9699e242a 100644
--- a/drivers/media/usb/go7007/go7007-v4l2.c
+++ b/drivers/media/usb/go7007/go7007-v4l2.c
@@ -1132,7 +1132,8 @@ int go7007_v4l2_init(struct go7007 *go)
 	go7007_s_input(go);
 	if (go->board_info->sensor_flags & GO7007_SENSOR_TV)
 		go7007_s_std(go);
-	rv = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
+	rv = __video_register_device(vdev, VFL_TYPE_VIDEO, -1, 1,
+				     go->hpi_ops->owner ? : vdev->fops->owner);
 	if (rv < 0)
 		return rv;
 	dev_info(go->dev, "registered device %s [v4l2]\n",
-- 
2.43.0

