Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347904;
	b=YE0HTH8QsnTEeybC0x1lBGHMGr7wlIqKRStxzHh4FPsPKerRmPkWJldTZGO0lLsKYNr4
	 LZnRNaD32ItLPwz7vQ29AE2nv/zX3WXOa2hDBveH3KXm4pzRn7YGzNzv5h1gJdymIkKRV
	 5NQlSx8J3hO6jFf+wFNrdNqNLwdKx9jbmnGhd+ByVwd6QSosM73yQVv5RoX3SsyAnqtQ6
	 Jc2ll4USyaVw/d5HtODx283HTQ1GbmQvo+HGsbMDunHJKiSWGMJ82CX1J8rc5jvAdCblk
	 XvrmvkN/cHyTq0XfE9uKwK6eVfvzgsCcLIyXcLC4Hu11p4Q+BtwvnBDRZH8YlvOT7GQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347904;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Zh60QhA/t8Gv6WqZLAqVfYs0bWj/Efl6hwZued5sMR4=;
	b=HoE+BFtCD2APwre3XCeFGnuI1jhJhob6yyLUnisT4xjF4JlERRWEqNiVHhcougSbxtdV
	 FQavzNOPDU/Mczc0Tssw4N5A6vZwn7JnZMOfpUXkdDdpJgOKPRPleeP+8rNei28L8SvFg
	 1lZ1yPWImJ0KzCDB6KQolhqlf3031e1mV8toETEW4rB78JvIDjSSlUqDdZoDdkE5LC2gJ
	 VlhQ5V1M5zYIh3ftZpbXUlOGZi56Q2lsRVhZcEQ2hlfQ6ImRdbNPzDpfezyo1caY1ktpS
	 o7cACh4DG+/VCFGe3il3jwSrDgBQgBCpAGBbQfP373efqT9LoRpem8YNNNm3J3f2XCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DibP+z/w";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0DAF606A31D;
	Tue, 15 Dec 2026 15:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DibP+z/w
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797347904;
	b=l6ia8F5lQzMx4htbyw4mgA6qjN0UrwhkWqqocDFTadinJWV7nblaIt1WT2c+draRVkZH
	 jwx5VxK6mFBlx5eyLBIXKZ8ixcB+MhQOD/JfIZCpzeal3OLcBDL0xeaMWInfESOFGsYts
	 QFj9nH6qLZqKUg4O7SCAPL6vRTHJlYsTjpGlMOxMfNpcENPiwiDqCGZjaNjNzEKKzzo3t
	 l+8VHBVA9MY7yqfJuyU2TIkMXHUgBqquPKk2Lk1JIy1MwgMM8URK/c9iOuumjLogWewHd
	 ENatdOp+uEehw4D62IbDSz6e1gr8syeG/YwmU8YWRxUn1rRbbOyu2Cw3nC659X+IvZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347904;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Zh60QhA/t8Gv6WqZLAqVfYs0bWj/Efl6hwZued5sMR4=;
	b=Rmp8cVMiyXtYxny8Ggwt4IlO/Bl9Az25KmaeBm9kLJ2v3BpTU6J8ywu/DczTRVZWlchn
	 mT47LlZVZKm5X6U6qV0ku0pHe0RU26X3U4s+azwodg2vCZ3/cOHxatv2cGNUGO8uw3FIr
	 skOBWxXB1t71VkThQQnMAUQ9U5NnMP5AcOTD3p1Dxj6JkS2C9g8gdUukn5sSIKf9Xb0cF
	 pYTXgIbnOw39/Ya6nkhuAva8FMhI0lfYkVTC85VnK3LiGFL0/kKeJbSZ6t1qBKLjwrnEB
	 zGtA11eSrLIislNXmOV0YvgB51ybhDeZ9P/+qmCdtglZkBo1rNC3uIHLzDOL7BfKdOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B6CDA1F01564;
	Tue, 15 Dec 2026 15:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347904;
	bh=Zh60QhA/t8Gv6WqZLAqVfYs0bWj/Efl6hwZued5sMR4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DibP+z/wyEVGF2iuiJSKadolL+pQ3/t4w2oX2th5GL1jbb/1zsqGiPZkRH8L08Mwp
	 jJ3dDLosr2EEBULb4vhmWfOIeqfooZjYATTDqvrdB98RmhlfEZDvpGEKGL4daxVt++
	 2B8M/5M/al9xstbONt1EFhzIQQH3ZG6wT+MfE7KmrKrSBkQl8pJQh5WQ+pWUxWUno1
	 WY2+tVQeLNGNzY8GfZ0Jyaq8YDt+6KH1QbkAUJQ/tj8i3wT1pQJYqNDuxyIs9xNRHl
	 +HROXZ3F5QWV7zXb5S25Up3AONv5zdL28wwlF2HxmimMoys2Sz/jXdMAcO4Wq9290Z
	 wG47J2uTl6Cgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 45225541F3;
	Tue, 15 Dec 2026 15:18:23 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Tue, 15 Dec 2026 16:18:02 +0100
Subject: [PATCH v11 01/15] can: peak_usb: fix use-after-free on PCAN-USB
 disconnect
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-canfd_check_channel_idx-v11-1-f90986b7ff65@peak-system.fr>
References: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr>
In-Reply-To: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>, 
 Dan Carpenter <error27@gmail.com>, Lukas Magel <lukas.magel@posteo.net>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Tristan Madani <tristmd@gmail.com>, 
 Tristan Madani <tristan@talencesecurity.com>, 
 =?utf-8?q?Stefan_G=C3=BCnther?= <stefangun@pm.me>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797347901; l=2009;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=WJc45xAjjRgoOFTZsJgsqtJ9RLysgRyeQezcXLmkRz0=;
 b=GpL0NYNF+0b/MW1nlNdt+3RdG8CGVXt7skWoajlMa5TtAK+LkeD4eA05SPqoCfVR/mixL/rwQ
 ZNE1HyxOdJyD32qKnoePE/Qy8wfYZe5k20OHTQw9YkIuUD/u04u8tHc
X-Developer-Key: i=s.grosjean@peak-system.fr; a=ed25519;
 pk=bP7QV2zvvAKAfConZlUOGKGEcXL64SNUpVUm++Ai+/c=
X-Endpoint-Received: by B4 Relay for s.grosjean@peak-system.fr/20261020
 with auth_id=1250
X-Original-From: =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>
Reply-To: s.grosjean@peak-system.fr

From: Tristan Madani <tristan@talencesecurity.com>

The PCAN-USB adapter uses a restart_timer for bus error recovery
but does not define a dev_free callback.  When the device is
unplugged, peak_usb_disconnect() frees the candev without cancelling
the timer.  If the restart URB completion handler
pcan_usb_restart_pending() has armed the timer and USB disconnect
races with the timer callback, the timer fires on freed memory.

Add a pcan_usb_free() callback that calls timer_shutdown_sync() on
the restart_timer and register it as the adapter dev_free handler so
that peak_usb_disconnect() drains the timer before freeing the
device.

Found by code review.

Fixes: 46be265d3388 ("can: usb: PEAK-System Technik PCAN-USB specific part")
Cc: stable@vger.kernel.org
Reviewed-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
---
 drivers/net/can/usb/peak_usb/pcan_usb.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/usb/peak_usb/pcan_usb.c
index 8fd058c32856..0926e9affa95 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb.c
@@ -882,6 +882,13 @@ static int pcan_usb_start(struct peak_usb_device *dev)
 	return pcan_usb_set_ext_vcc(dev, 0);
 }
 
+static void pcan_usb_free(struct peak_usb_device *dev)
+{
+	struct pcan_usb *pdev = container_of(dev, struct pcan_usb, dev);
+
+	timer_shutdown_sync(&pdev->restart_timer);
+}
+
 static int pcan_usb_init(struct peak_usb_device *dev)
 {
 	struct pcan_usb *pdev = container_of(dev, struct pcan_usb, dev);
@@ -1051,6 +1058,7 @@ const struct peak_usb_adapter pcan_usb = {
 	.dev_decode_buf = pcan_usb_decode_buf,
 	.dev_encode_msg = pcan_usb_encode_msg,
 	.dev_start = pcan_usb_start,
+	.dev_free = pcan_usb_free,
 	.dev_restart_async = pcan_usb_restart_async,
 	.do_get_berr_counter = pcan_usb_get_berr_counter,
 };

-- 
2.53.0


