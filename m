Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516064;
	b=0aSFQW15y76JmVZIe99HYNErQgOe8apPeihK+Bjyl9IRVwASPSVMlLDV2Hq4R/HsFi+V
	 QeteN+yhqW2wIEgzobmDOTbCuPWdvKnlnZNBaYHo/EmwSl+jZFcXNGAu3ssqdGmujl2x5
	 NacnmnbY2RZCVAaHry7T6kSiWvVsY30QleFzQ1pSv70xfj9DCnBctLohRbFIl11gDJIjT
	 N/uJg6m9cRE15VUvAw+AJFlRLXnaWGYFCrDoxzSZViLKbHj3lnHRZVfV5GKdGqYVlxqtg
	 KgFqZ74C1fxqd9FO05Gciu6iuljF8kCelAyIWLyp+KU1XsGlIZkw7l+jpBGtv6JoEPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516064;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Zh60QhA/t8Gv6WqZLAqVfYs0bWj/Efl6hwZued5sMR4=;
	b=jhKCtFADg4vq+oysrDbdJ78JX5pF7JhcotlHomvsmBPytJjcIPFpnEG9NQDWPEUoM+uj
	 HRrQCPTh4sb/i6ul4swoJQXowe/SUn17P6dwLh+U47TB6VbEUEzE4L1hdmLyyykIdmi2S
	 vbwqDeUYGFQiieZKKUJx4Fjub/IDdM0ZgnkWv0OCJyhr7Ac3e1833aN1oaPZyz5Gsi8oS
	 1/+mP51QRJqfjzZsbI1x6WnnF1B5KL4E0huPtaHY7dkCYmHg+ayRtDaR8ffQqjnCfY9H+
	 92OaM2Tr5YsDU435bCK2tAa+X0PVi+iLcWXX/ccJtxZU7fwj4rKeDhxd7q3ISVtlxCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QrvXO/FV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B9E606A31D;
	Thu, 17 Dec 2026 14:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrvXO/FV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797516064;
	b=eKwgWDz/6n+1FLpeeM2Rqwq8b7KMn1CD1lE5NsdzVfPDWWnj3frKXTTsimKgDVYtr9T8
	 GvPu8z801g6WNmOQh+CR3CVsG2Mtwfj2B1ynYHCPLv+a1WjCnbn4YsjJDb2hxgVr8YJkn
	 rWsoggrbrBXgv+BZR8yQLgAt8gdZkCtY00/6jwA6gCH911Qjxo6i+DzQKFxTA28Vn9n7J
	 VgMtOku3N4oV+J97sF+sSFQHSRoRqwEMxZ3DYUIM8ZMySrfLrODg8M1HC2R8BilC98K9b
	 cWxLowIeSN7fxXFIQAxnMrr9dVNBGz0clgKinkV/zxmY8H7Cf3zy7oQ7OAeZ7PXxk2A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516064;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Zh60QhA/t8Gv6WqZLAqVfYs0bWj/Efl6hwZued5sMR4=;
	b=Ro5LgjA0vtOXjDGpLnZbyEcshNOYrazH4fpf63WiMEVYW3YSqOAKp2gbAxnrMmOsuoKI
	 GhfTgUlqnezirbPPxOIqp7kiGwrxGlgP2NK0eONk/OpPgJiMwaN5XnOSnVnPqunaNTzI1
	 spT+ctj8whOVtyosQ52PTqtSi0/hRMte/pTBdvu91uQMaUGlXR18YmdyihykhTptrORW3
	 nvJd9qTmaLjwgwG0/VNiq6IN2i09wCgoSiKS1y06ycBUC84B9hHLeZp0RLxX2K/3dm22a
	 iYrd+/Cr01D5pVIBOcnrwEIYgAVLOdPann3HX0UefoETwHz6mXulKqaGZa9GEUKK5Tg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 913DD1F01566;
	Thu, 17 Dec 2026 14:01:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516064;
	bh=Zh60QhA/t8Gv6WqZLAqVfYs0bWj/Efl6hwZued5sMR4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QrvXO/FVEgvA3gWl3Hb6IYvcVRNM2rKTW8zD2Vlziz7cSKtz9ZX1n3dSwYS8db2xP
	 aTVSfMmcXaCnAFvEN5mqw0+MfxqMSGEeamOkZaKR7HsyPzJwzMW5CZUWO4S3y47lY1
	 9pVZEQ++KPcXjWyMr4ZSb+bxnKofiPaT2h5ijtlXiN0ktvmyfFBbLQKWZTaesm1txi
	 5jV5AoAxCFxqa0Bl1GvVlr/kGjDybxSQi7xVPEub0HhpRS/vdasCNYbUf2tCW5jysg
	 9Xv09IA6oqKRVKzDIY1nycBGnRgFIyl6nmCA3MtYiqgwErNIxGepBYyFNGDi+EBNsO
	 t7CpI26MyZl0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 255AC54D0F;
	Thu, 17 Dec 2026 14:01:03 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Thu, 17 Dec 2026 15:00:47 +0100
Subject: [PATCH v12 01/15] can: peak_usb: fix use-after-free on PCAN-USB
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
Message-Id: <20261217-canfd_check_channel_idx-v12-1-adc1da3ca7b8@peak-system.fr>
References: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr>
In-Reply-To: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797516061; l=2009;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=WJc45xAjjRgoOFTZsJgsqtJ9RLysgRyeQezcXLmkRz0=;
 b=9BddcGV4bu7B4GI7I0bARE5o7RMJF1a7LL8SxhZR6cKWsrWtUvunZNcOsjqrJLxQS8jvHRNN9
 OkufdxBO1jGDSRG+0EBa6KZg+XtrHqVi9XT85gucgoW/nmVZtTREVnT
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


