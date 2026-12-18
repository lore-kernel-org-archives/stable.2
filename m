Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589244;
	b=eJ/0DEqvANV/6hyBrS2E/Cm5UgKmHFRh+aQSNCEnVP/sRkEJfXcatASJaOFbanh+P/eH
	 NVpObiyifEtsvHOYLRU52Xacpev+zF+ay9YnEMxZ75msYapsCa6D3iwZEiGdLa5H6ugar
	 ghl9DSdFVFoIMdEr0mFomDqTIeQTH4Lpjd1ZtKfNd6928QtUcxGvYwcdeFM6t8Q3ch5ot
	 qkrSzkLb8pFQ7NgBO9THUi51V1yBDwZy2FoLLLxsPLch02LHxQmFwIKo0Zo/vXS/f19uP
	 YSX/Tg8wyjVAgFZhh4+766r9Kf7xF2qYU6Ri+kkJ4qHPvLn9BtTNr50wUMHPdRS3cPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589244;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O+I/BiEhZWTkf8dVMg4Z4aBq3lw6ZHKVAK0DhyrSX5Y=;
	b=uo4iC+HHNEPBBwXpVta8JIB1kJA3dICL9GlBwmp2IOmHJ4+NNJl+dehMGunJkAGz/2he
	 qCOLI3y4/uPhevjTEnwCD5HfbfO7MWSttROM5rl+e7ahmX3uwuEIBrxmf1aSEdF7moNE2
	 z0MQS4bXBQM33NBLrN3f9VcD0IWrh+jOAFG/WQemKFICAMkOoMBXy/aN3cBt3YA6WhcK2
	 Zfi5FXgPr1+3NDws+0T0QArajv4kll8Yt2XAEZa7pwJrRDDbaJWzJDUbAcdJ1DPzSWekR
	 +iMlz4yKKdC4MGER4MXEyy221IsIJOHJiMfV/w222ckoAgKtmnvuthjlX/JPwzCjaQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Hi0lsFU6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2051606A331;
	Fri, 18 Dec 2026 10:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2051606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Hi0lsFU6
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 013E3205AA0;
	Fri, 18 Dec 2026 11:20:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589239;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=O+I/BiEhZWTkf8dVMg4Z4aBq3lw6ZHKVAK0DhyrSX5Y=;
	b=Hi0lsFU6Noiby41L88bTWUKLUE3toNk3q9twUbXGjEaI6Vi3Nsqa+TewFd7akP/o+I9u0J
	0J/RNZTkaNRyM8XCinMfLf1zD63K066NECxg7GZVyAMlzO5UOYHUCqYvS0cw5AQS88qzw+
	bS2ftcNAig3Iw4uDHtMQdsI5fboZY6eQKy6y+jRps4xwPpi9x23BIm8mgkNDcQozmX/8Bs
	lXYUAf9u7GbSHEfFQ4t/xIrHaGyBSAyN3IDpJEwK+aqIEQPCewuzqtdQixcoBzsHvkJFGT
	FChChh1+9oo7Bg4t0Whh5h9cv1HJ8EDTfKQg93FZSbPUuFVzf8h+MiQ7fbmN5w==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589239; a=rsa-sha256;
	cv=none;
	b=fPQdgCueA4oiAnUDBWl0/W2cdfnGJaR+CL50p3hZkQmF0baXXarZh7F9SXhRTyJ19rl1uO
	WBzM7NaROe3WTdMylTXhlVy2mcYY/M30IY6c2AUnY0WU7ix2RK2MP9Z14QVQOkQR/RkdKZ
	nB76ziMKF2GGSrvGglMlyHMrJzeqwur++5cxNOiz0xnFlqhrz4TyQBGpdLVJhgj7d48gpz
	xZlBHc2dShMWrO9VBkepNsN16sX2Q/xZfUcuQhmsxLZV9b56TTRbuqO8azU6DwNhdEZA1S
	Ij3UmdtOTwJsTyJM4y7FQvNBnDSpA/6YZJ0iPcJDohG1YUTyRppEDDGHelk3CA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589239;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=O+I/BiEhZWTkf8dVMg4Z4aBq3lw6ZHKVAK0DhyrSX5Y=;
	b=JzpeCrO3oUpJ4/Xc37cTjOF311bRJWq6LzzN4Lzp92PJouUFxaCU5+Q6avdPfIcus9Yl7P
	Jzh5+hzbQGzMCn5DrXDhGsw1y9utLfwmwaADz2SCimPYqvoLd3WI99PUcIv/29ARIl78od
	cnDviFSBdUNUbW74TJy/Z+hhECibYzWH+AFJ3VKDfT0M8Bpj3Fjqc8IMnyCs+GtrJbOwsL
	J7tNNBGOtlwHgJVyGQas2afgP2DebQ+oOUSFNmniJqfKDnZRl0Jfufugr7KjMhzYeTJD7l
	pA0CeHf+v3zdLTK2APyyMDEKlLpolBzjeMJW6Qrx/VJax+nMroHAajxzhWqyig==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Patrick Zhang <patrzhan@amazon.com>,
	stable@vger.kernel.org,
	Pavel Pisa <pisa@fel.cvut.cz>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 03/16] can: ctucanfd: enable NAPI before starting the controller
Date: Fri, 18 Dec 2026 11:02:15 +0100
Message-ID: <20261218102036.781628-4-mkl@pengutronix.de>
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

From: Patrick Zhang <patrzhan@amazon.com>

ctucan_open() starts the controller and unmasks RBNEI in
ctucan_chip_start(), prints "ctu_can_fd device registered", and only
then calls napi_enable(). A frame that arrives in that window raises
RBNEI. ctucan_interrupt() masks RBNEI and calls napi_schedule(). NAPI is
still disabled, so napi_schedule_prep() finds NAPI_STATE_SCHED set and
the schedule is dropped. napi_enable() then clears SCHED without
scheduling anything. Only ctucan_rx_poll() unmasks RBNEI again, and it
never runs. The interface receives nothing until the next close.
Transmit still works. The RX FIFO fills up and the core sets DOR, but
the overrun is only accounted in ctucan_rx_poll(), so rx_errors and
rx_over_errors stay at zero and nothing is logged. Every re-open (ip
link down/up, a driver rebind) runs the same race again.

The netdev_info() in the window makes it much wider on a slow console.
This can be reproduced by sending continuous traffic with cangen from
another node and repeating "ip link set down/up" on the test device.

Enable NAPI before the controller starts, so that an early RX interrupt
can schedule the poll. NAPI can be enabled while the controller is in
reset, because nothing schedules it until an interrupt arrives. If
ctucan_chip_start() fails, disable NAPI again. Otherwise the next open
would call napi_enable() on an already enabled instance and trip the
BUG_ON() in napi_enable_locked().

Tested on QEMU with the ctucan_pci device.

Fixes: 2dcb8e8782d8 ("can: ctucanfd: add support for CTU CAN FD open-source IP core - bus independent part.")
Cc: stable@vger.kernel.org
Signed-off-by: Patrick Zhang <patrzhan@amazon.com>
Acked-by: Pavel Pisa <pisa@fel.cvut.cz>
Tested-by: Pavel Pisa <pisa@fel.cvut.cz>
Link: https://patch.msgid.link/20261102230339.1260288-2-patrzhan@amazon.com
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/ctucanfd/ctucanfd_base.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/ctucanfd/ctucanfd_base.c b/drivers/net/can/ctucanfd/ctucanfd_base.c
index 07d4aa43c700..82bf6c6454b8 100644
--- a/drivers/net/can/ctucanfd/ctucanfd_base.c
+++ b/drivers/net/can/ctucanfd/ctucanfd_base.c
@@ -1231,6 +1231,10 @@ static int ctucan_open(struct net_device *ndev)
 		goto err_irq;
 	}
 
+	/* Keep before ctucan_chip_start(): the ISR masks RBNEI and only the
+	 * poll unmasks it.
+	 */
+	napi_enable(&priv->napi);
 	ret = ctucan_chip_start(ndev);
 	if (ret < 0) {
 		netdev_err(ndev, "ctucan_chip_start failed!\n");
@@ -1238,12 +1242,12 @@ static int ctucan_open(struct net_device *ndev)
 	}
 
 	netdev_info(ndev, "ctu_can_fd device registered\n");
-	napi_enable(&priv->napi);
 	netif_start_queue(ndev);
 
 	return 0;
 
 err_chip_start:
+	napi_disable(&priv->napi);
 	free_irq(ndev->irq, ndev);
 err_irq:
 	close_candev(ndev);
-- 
2.53.0

