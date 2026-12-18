Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589246;
	b=U5vjfOzydMdjdJos4YNtsmoAsO2ykdMCKzCk0V3L172yfxuce8E5KfN37PLkmet7KadK
	 8eZpagI1NZwE6tAJ2KhI1VJEoEw2nldqp1LBRuUtiGkwMyYNqLaeZwWrWcfgvNEzI20/M
	 Sm/rRfPtoKE4kyoZ5ZVsBgyl0kdxrICDK1AtYlPfixpjUTh8ANgcY8QnCcOQvx/rM7kpu
	 a3pIY4N3YcrI3wbIcppzCeprmdAhtlojWKQAbbBr2jKhCPXxtQk+qPDkemkPpeT4lWceh
	 HJbGbcochG0ZfLIkZ22qPOyPZ8hZsMmbWmRakzQ6D7EGCmlUu991QWIapsJR0r0tcOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589246;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2qHCHLZlIUCOQlgsZQ/zIcMMaxICK+8hWVx9gkCEd+g=;
	b=HeuW25I7lmDuoFyi7tgDtNATItWsl7Dz0lvNcxS/WOoZ6iT/3D3AjJYqNsFC0ONkCRn9
	 q2vi/AHpFLi/0TAIWfaw7j10ozr+gboSaAVq1Kck7GkEj0FNF2Z9H9CGcvfH9OabJBMAc
	 C9W3lE/1AJ6V7/7OqRjKEdyXiZwOU9jgnpwgEdS+10YIv+UGaKaxtrmJuVBn1CE7VUPUd
	 W2NUWqiUw/6BAKzo/SqN/9rplsTG/UPH+qllPv/ljS/i4pzebtwdTyg0eNLfm/dnzCV7S
	 i1bebVClABlsb2z8UdjedqJ3QXZyppG40MJukkp01mLIp4xfmrO8p/ewd2GZ5LX8Adg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UPBhdKQb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C384D606A683;
	Fri, 18 Dec 2026 10:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C384D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UPBhdKQb
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0F7B9205BE7;
	Fri, 18 Dec 2026 11:20:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589241;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2qHCHLZlIUCOQlgsZQ/zIcMMaxICK+8hWVx9gkCEd+g=;
	b=UPBhdKQbP3ttd0YPtGAl6SNfVnQX9vg8DxfNBnSI6wjmXIjYLV7HfhJvcCwcR4Zhl5q8CT
	grc4qglMssN0oU2SOSlcJs9OWGzrOGCxKbwVP09qbvpN2MqxRVxQ3A4+A9yspwY1pti84O
	t1JwfJnO5D/e2wu5/ng2S1jX4wg+atWDdU4mssz46L3WMQf8nF5SRhRXBDAA/Azvm7ogVL
	d4VqP9fC5CYT616VJ8i/+pxTrL7SD6jfJvpZF0UZwGlS0IaTq0aNnuhVhmoYQa730URfMW
	A/enqURFIRkRMVDQuAaPCvzfje87hFhG2y1HUGYppjxRk+gIQPulxA13bzrUBA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589241; a=rsa-sha256;
	cv=none;
	b=asZr8mAmIUe9Ik77wXJryJH6mof08ccXcOeNMtNmkRFm9IJHTTH++ZHkz1KDsLIJGjRgMX
	TKVbMeTzxfXDbV4XjXOYejRTgUQ+Dh1Hjay97nhY0Bx8FD9B33bFtjar0JF97Fm5BzoF0z
	GvutMVMK2pKm98zQA6hODVKRe2a5XPVmWm3XVybM5bqE8J8+pXfY7Se8YUFGE24Cg9vUTw
	97/EnYMQDqE0F6xiVQ0QgfvDsHrOwOOwVjFXlj2cqD5zq1yL9FMCG7E/pLLweRwXcYRpuo
	+m3pMNqVR4Cdihsw8EbfwCBItLH83T6MkIfgB/5yq4GrlBMASYfRL7W9QRBIvA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589241;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2qHCHLZlIUCOQlgsZQ/zIcMMaxICK+8hWVx9gkCEd+g=;
	b=KUE2E7GsWTbky/4FfQ/JBSXJFD4UZuXJ+dOkkA8QdD+/rOFMJXxPxgqQAtTYX9/MuUh+NH
	TS776XT7o01ERHm+Lb6jXRJcAWThj98T9HOFI1As6Q6/f8i2tnFJT0uqhwbrMYeOSqWHZT
	OEf2v5ha07ySPPQ3mz0QpJzdxpNOiPA7ybG1PqgSUfLZoyJzmPXLTeX3Ny2A6ThOlPK0eO
	OBS+kWwIhPk8Xa4ActR/Q2a4VsIjQHz+5QMkLw9K+sxVt4HnnQh6NRJBeCLzZa2WUPDq4i
	DLZoxMbmN48WStFGkSGK7G1U/VAvbjcpPy1ZVKly1zMJvHw0/TjsJQMcYwu4ZQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Fan Wu <fanwu01@zju.edu.cn>,
	stable@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 11/16] can: kvaser_pciefd: fix use-after-free in bec poll timer
Date: Fri, 18 Dec 2026 11:02:23 +0100
Message-ID: <20261218102036.781628-12-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218102036.781628-1-mkl@pengutronix.de>
References: <20261218102036.781628-1-mkl@pengutronix.de>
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

From: Fan Wu <fanwu01@zju.edu.cn>

The bec poll timer is rearmed from the interrupt handler, so the
timer_delete() call in kvaser_pciefd_remove() neither waits for a
callback that is already running nor stops the handler from rearming
the timer until the interrupt is freed later in the same function.
The timer can therefore still be pending or running when free_candev()
frees the CAN device, causing a use-after-free in
kvaser_pciefd_bec_poll_timer().

Use timer_shutdown_sync() instead, which waits for a running callback
and makes a later rearm a no-op.  Also drain the timer in
kvaser_pciefd_teardown_can_ctrls(), which frees the CAN devices on the
probe error paths.

This issue was found by an in-house static analysis tool.

Fixes: 26ad340e582d ("can: kvaser_pciefd: Add driver for Kvaser PCIEcan devices")
Cc: stable@vger.kernel.org
Signed-off-by: Fan Wu <fanwu01@zju.edu.cn>
Link: https://patch.msgid.link/20260818063832.383829-1-fanwu01@zju.edu.cn
[mkl: convert Assisted-by: tag into prose]
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c b/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c
index d8c9bfb20230..a0597db72086 100644
--- a/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c
+++ b/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c
@@ -1739,6 +1739,7 @@ static void kvaser_pciefd_teardown_can_ctrls(struct kvaser_pciefd *pcie)
 			iowrite32(0, can->reg_base + KVASER_PCIEFD_KCAN_IEN_REG);
 			kvaser_pciefd_pwm_stop(can);
 			kvaser_pciefd_devlink_port_unregister(can);
+			timer_shutdown_sync(&can->bec_poll_timer);
 			free_candev(can->can.dev);
 		}
 	}
@@ -1879,7 +1880,7 @@ static void kvaser_pciefd_remove(struct pci_dev *pdev)
 		struct kvaser_pciefd_can *can = pcie->can[i];
 
 		unregister_candev(can->can.dev);
-		timer_delete(&can->bec_poll_timer);
+		timer_shutdown_sync(&can->bec_poll_timer);
 		kvaser_pciefd_pwm_stop(can);
 		kvaser_pciefd_devlink_port_unregister(can);
 	}
-- 
2.53.0

