Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578780;
	b=tM7ChJzCOdTulbPSGoKyWtpOtZ7UqksIvVNkkbSUyi+3U9x986YuPP/pbTH0llNtEOgr
	 tDSzkXHHGDh/DJr1TtK0xXl4fecW70n6gbMe9uDhPi+dhDCLl9wxPuIYPl9sGsPq8Gzjz
	 9hAiemIjbCDZz+2dWL+hAztMr2/qEQa8iJsI54wkwH6BDvWimOL2Qr0/7iNhHQq0IuSBC
	 Ltp+5+c+G9jT84ahcx/W0bKMMe9/+bGXvmOhoB5iKuPv4T6l43Xc+hJcntRXpEJrVg6hL
	 Vo8eJwICK+78YHIa/VePHGv/t/owi1N5yF1HblPDVOW8bpdXJi6s6h5vzWwliyb+EJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578780;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ld/FTrNKksUOWpkygaBfOQXFMH5u1UyMj2OPRoMmOm8=;
	b=Bw3pOyAQOJUsq+qG8gztwBpH+w2dx0QkGfwu+U27quAThlgVb06VfPKt4BsWjyoHVPLZ
	 iMVzfyYJCVlPkla6lF5RUZ8+8V7BdahSl7xzm/He5o38icwNZ6i0AqQA43Dsyk/d1+pZo
	 yljNJu5gwq3+q0PzNf/ah32YosLoqq1TMFPFvhfydj1O/rmNXyp/ZNPZtC2+neahduNCF
	 Dhk5Fse+nvDGR6kxlF4OvT+db4Cm2jd+KnnT7Ii/oDeLiwXqPnA/CbJGS0Aao1g5vefwC
	 e1NaLxh3KfmHHbYDzxxhMW3ZJMgRxraGDqqw9scveixuxEJ0cxS0YMMdbEqjJw4Peeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="UP/BIHpm";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCEF606A688;
	Sun,  6 Dec 2026 17:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CCEF606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UP/BIHpm
Received: from pengutronix.de (p20030102af17cb00de37061c349f40a6.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:de37:61c:349f:40a6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C91E4205C07;
	Sun, 06 Dec 2026 18:39:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578775;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ld/FTrNKksUOWpkygaBfOQXFMH5u1UyMj2OPRoMmOm8=;
	b=UP/BIHpmWMQqIc3Lsv9SdCwBREbOdFKonvoDaMBtL8AvFeaAEz8q73rheIMFsQU8zZ6fBr
	+qsQ/2bjXUIM9AzZc1nngBQikocsjIHwKlOoVM/FS7ws1aA+Epow3xHZ9fAElwrKlg2xmq
	Lc/O6nS0U8T+TXcALljhLflT3zN23gZLdGWlH3FAZUH2SItAatmxcoOtWLwjZRJyxkZKp2
	vfKSJTdRwOqTfnpIAomHj0RyBAyxT/aL/+yHOI0zpMFOsmaBJmAcI3crW4kjuvlNAQUI7B
	bk8u0PSBEtimOHSYZMxKY+3V7t1a77GfZc0XEgJt78UnHYIYKZ7HMngBRuhcOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578775;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ld/FTrNKksUOWpkygaBfOQXFMH5u1UyMj2OPRoMmOm8=;
	b=Wea5oQnTulXgmfTk2BoHfaqIbImBJXI3/YAczHlCsykNRCMw+6l3TYbG7dfIoeqjDWn9/5
	BzzhHiQV2hlczPcMnBZlvLED2gIv3W0GYOEmEnRHAXUOO3PWJ1z+znXItStRQrXAenzQ/1
	wVYTZ+QOiPXOcuggGzmRGXLqPer3tvSStNdqk+vX8HzFDPP7NHfPBdA/gI2upDbPzKEbWr
	yfSzb3SYFo8gcpxbAHC6bBwum1+QSQq/98EvevKhD1duQ6RYDlLxE8ByqgIe7r0/cpJfn2
	b/GXBjMz44wC0BCbSBzqBNo6aG6buOEtX00SJquVl5iHGUOOBiT+7FlbmRu0tw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796578775; a=rsa-sha256;
	cv=none;
	b=B98Q0aAwAftQ7esqVlIIv6kicTzw7Pa6xKrBUXOTYzp3LvZwAzrjSUjZbKKVdrpZfwctl3
	JHchYGjWYVQaxTckW35fr8b4vkFO9mVPA3VaHrthYS8QYS6zT0RcOhamjilldyOgfH3cm6
	98PAKLR9tUnXAfpypfn0xV5xepeETczt6MG6GnlsaWFJ4u1ROc/5fldjODmRvSXsHDdPCW
	fLSzw3Hgj/TRH4s3jJLXyQzfobfPASQoWgtG+/P/yvGW+fR/38OGFEpbuuNBF75RQ/xk9E
	riQxOFmrZZr/zvSvvmTEhx0AZG08t2D9yA4cOrjaRvRG47lhKB9DAaqHMMgdRA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Tristan Madani <tristan@talencesecurity.com>,
	stable@vger.kernel.org,
	=?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 10/24] can: peak_usb: fix use-after-free on PCAN-USB disconnect
Date: Sun,  6 Dec 2026 18:37:15 +0100
Message-ID: <20261206173931.2992820-11-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206173931.2992820-1-mkl@pengutronix.de>
References: <20261206173931.2992820-1-mkl@pengutronix.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
Link: https://patch.msgid.link/20261030112039.422849-1-tristmd@gmail.com
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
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

