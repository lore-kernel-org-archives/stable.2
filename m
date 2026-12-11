Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003075;
	b=ff6uMtR+C4Gbk6s+noOOWtOOxfBPb+Dty9l/+Nq18RQMFVfrDkyJKzk/XK+4fa+HvWuw
	 9pfcJAVQTqF2jpJOhjNda6TKSKE4NE5J9AW51mPfG/NPogHcm7eyadFEyMOybXYZdcw2S
	 Ov1r0nic7WuXKTTR5nNcCxRmEiGu9FOThWCNWL5UJEbiC6rPlON4spnVK+YcB1yopYX9P
	 7PaNB0kVfaALpdpKWPb3ihrq1pSnwAYkAD+ettiFrHrMFES24YBNyHOh/dXS7CIF/Gq4F
	 dJB83QXeX4ZmHTAAPuEYy4htLW81R/k6wJyCuRBUTps/v/KO8R4s/2Fw2aoOKGYj9Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003075;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Zh60QhA/t8Gv6WqZLAqVfYs0bWj/Efl6hwZued5sMR4=;
	b=tk9lWy/3of1PxQSgSrjgq/o7V0eVHWjTn1IdqKroAfrdrak34PwDd7aaQFnWEVo532fC
	 IIoC6ZJo//C0EkoNpEyznpyGykB4chDdmyqHVgS5B6cCsTlBQTvNwASxwgmqGF75IamIc
	 a33cNagfX4fHJl6pjxQ4lzMaHjFbUvPL90Gb4FqbRH2q6a8eGX+9yCXHGx0JnQfn263eu
	 x3Cwj1swz6asbShu7hQioaQhZCZPWt9WsCRgct+QPQnl5a+l5gZiBdaZ5+C4EMgoDM5Am
	 M7bC526E5Pj4pONXGuAXKQmgVtKNzIqKXH+TNbxsfq9CqN+G/K32tKD9tObx8i1vq3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VW3J4Cqc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75C7606A31D;
	Fri, 11 Dec 2026 15:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VW3J4Cqc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797003075;
	b=Zr2eh4lVdNgfCIzhT45VPIFseEKRD7VhBgj33OFzGnKMRbm4ZbH0Ec0iHM4rI07pSYQn
	 GKTFH04iH66tbvAYf6hEgmFVsO8qmXkmFNLTftsO6hKbTf2C8iXPO6rN5YT0i+STnhA/r
	 ySQLNDQz8WyUC5uFeGxlLyQPEEwU12u5K+kIWo3lP2Qfyf24rngnint3VKXgvIEps+ziT
	 9hBxMiEO1Rg5+luyqy/H6J7OjbFpes0mZvrClkbZh0EvCIWOjDQFFO+3sne3nB+KugCeh
	 oDwI8tGCKzAik0oPxM0R/WO94dXCxoRZTzuasglK93oiwBXrV/Pu7deMeLnTkSw86rA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797003075;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Zh60QhA/t8Gv6WqZLAqVfYs0bWj/Efl6hwZued5sMR4=;
	b=EFGmnzZSOn2EB3QFOe8ssIEvnoVzF3CChNQbaReKtvyz/UTNfW1ZBBqz/sHLfj0Lj6XL
	 jVuhKJCTxKC46F8GiA/X4EJyI5/m1QJwuqj8nTPWuD1gYnP2jncc4nYBd+hAVsdoAuSqL
	 jA4KlgFle/G2L0zXJFyjk9NDiTaQyrV6VQPapA3h1tbwm/J1K/3VvJcF24iGe/47nc/oo
	 a+bp8O6YZusD+Va7hxakGk9hpT2BkYkPa13J3Jpb9znKO4apOFL78pF4XHi61mA8qgzRI
	 Ddlet928Y2SFSCQ8sRC9MWuS4tSaEYrWGSaFGWAygrzIR3WWktzsErQuqOv9fd92WwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D74891F01565;
	Fri, 11 Dec 2026 15:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003075;
	bh=Zh60QhA/t8Gv6WqZLAqVfYs0bWj/Efl6hwZued5sMR4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VW3J4CqcRLqAhi/mjFoOLyZVLf2ng6XpxDi2+ruCLKwkxqt+njLNQx0YvXWUKgrx9
	 Bjmp53xfyK4L7Y8NQUSiMDCsk023NMac5/pK4RYgOjUdCDu3C7x/PTQcXA4ElOaC/E
	 kswbz/0D6hovTiqp83+EQLkZ2UqhW7Wi2L9OtWjufpST5fQ58POViY/FAp5iSxBK3h
	 1B5FDepN6IfYQzl/pwsj6L7QWDZ7wtRFcqmcsNz4cLlabAwUoqeCYnvuAVfk7f3kd6
	 GdlNCCE+7bvUgCblST1J19x2cghmH+xtyINkSCzs947o24g7yT+TXD0fcloQ3WWNvm
	 3TvuOsPgHFlFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 62E454D871;
	Fri, 11 Dec 2026 15:31:14 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Fri, 11 Dec 2026 16:30:42 +0100
Subject: [PATCH v10 01/15] can: peak_usb: fix use-after-free on PCAN-USB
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
Message-Id: <20261211-canfd_check_channel_idx-v10-1-dae38e6429e4@peak-system.fr>
References: <20261211-canfd_check_channel_idx-v10-0-dae38e6429e4@peak-system.fr>
In-Reply-To: <20261211-canfd_check_channel_idx-v10-0-dae38e6429e4@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797003072; l=2009;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=WJc45xAjjRgoOFTZsJgsqtJ9RLysgRyeQezcXLmkRz0=;
 b=rLeqp14svAPu7gRXXjtXjM90n6WiENxtFC8N2MVW9SltWMA2PADkC9u3LTlcPRLKC/t5m6eqo
 wThSfAqZb90AdLz3ns9tMShwQLqufkcA9N/NjfsfWHe4h0uoaTD951g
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


