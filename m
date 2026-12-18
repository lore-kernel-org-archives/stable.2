Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589243;
	b=f0PmXalywcjf2WSi01hytQp278bp3tWapHn88GVm5+0kdFQtMcqgC88jhOTKvSRNw7KF
	 zdFEBdfwUvf8gfHC1HHuB9O5aFGLlYlwI0xTwzCQ8lSUG/iF5mzLpMU2VIRPW/YWGDwUx
	 Yt4cLawmVB9iWHXkoSovwe9rv26DHlZqO8w8mm3WEgCWcgUgaCvbPovPcVKDMNAqpQD3T
	 HCeDS/DeTNf7fI3SGQnqdr+zBQuyGoO9coxcHwXy+A0PoElJp+w/nhwvRoCESehhUunEX
	 J0EmFyDysyu0i59O9BwcmY08i2BaBtPuzyHf5d4JmW3HJphrGVrg3sh+7l+LGRED7YQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589243;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C2aJi2y7nNXbJgFYoInLJbBBLdR5QQMwMzc6UAKadIA=;
	b=fOgG6SSm4HX85cotmpeevD0yYyu+3v1JABoTBzJa69HcXbf6jSlsxYITgNc/qaL2Os/5
	 U18Axxxv6LE85LJ0Ht8wcHsu2EpEry/uBz1SsG6cp7VFuMC39gpC7spxetB8upr/Ez8f8
	 4Bd5Ctk7mLJGXap3FSWJ8TgB54L0j7GrbTxFp8+ktR/N/LCP2xp/e0Kmp+C+tk4mAdWn4
	 KP2X/OjYzYjmdRZo6SmYwM84raQJLUh60XKPOjcAZzp/KvMpA1WfrC4e5U/eeskNstuCi
	 Jby2dLMgJ2AYAcwboo1z8vogltysTGVSCnqngUZzgTh4Rdcc5H0gX7bd5vLmfjx2y+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=e9Zoye7J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F4F606A32F;
	Fri, 18 Dec 2026 10:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F4F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=e9Zoye7J
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3DB8D205AB7;
	Fri, 18 Dec 2026 11:20:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589239;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C2aJi2y7nNXbJgFYoInLJbBBLdR5QQMwMzc6UAKadIA=;
	b=e9Zoye7JAnY2qrZKI05wHym2SQF9FVUME7zcCvc9CRLh7lASZ5LD2FJXm+IhYUGx76M1E1
	QqzaAt/TwEfsxhyMKwf1mZJ/K10fiXzG37JwCQ6Nb6/yXgCiprnVZSF0MWM7UAgaM8w1Bp
	Khm85nkVtKZqUNymQitDcxRc93b8Y83E4QTt0yHqxi94tt+A2VLRb/MBQ1/oBLPgjbSK7B
	W+kTSgXKjhsC/B2Gj7uBzPbZGDU56KzxSrq2TJt5oKbXWaPELhrtTiLmLuYNENWrrkZ6M0
	f06Kw31e9kgU//7uFRPiKCB19JH17pJgi2f+GyL9xvwTPcYLhDk8KjSYsaL8xA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589239; a=rsa-sha256;
	cv=none;
	b=OrTIyzEFxxHgDc4deaCq53r36T8DQeILdZnprxgeeKhhtc0pPPaZahkwrnlEVrjOnuCRIX
	9w5VM1dCfe/tgaM4K/ftA8ijR6KdA4Jkn9O+MEtEmPhCIPOHNkl4t+nIvEerQC0HJQRMbp
	kRVpFpZafTuKwawKVsb4KSVjCuHHXE4iJVHXH9N+ucraxPMTVb3Dar7Z4GvGe7VGYCcjKe
	3xvobA3gFn5hPeyfqgovWl75JPFnIbVicZ5Uv+KLgF4Y20iiwVx3t0l2s/q0BBhvjUMrqf
	A5tI8a2GtoY36CCu5e0n/0PObj/eDriMHOSZwWPlCyv4t0d9a63cNGLpiuV+JQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589239;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C2aJi2y7nNXbJgFYoInLJbBBLdR5QQMwMzc6UAKadIA=;
	b=QTYlZWYStzNnwzcgibn9rfsOASYCV2tFXXso2+Yju6UM/P/xvhYeLy0eTUlm19jDGEKVLj
	YvcZ8VIay0vH692khEzReJ4EWLm7mJX6BavBq1N1+sR1tV9PX2zo/5OH47zDm5bgPcDptQ
	Or32pKfLHC7LaY0MLKe7RGqTYxUhi30fip7dP15SdZdjN/vdqYMhUOilRsFxlIlWFxPus4
	FA+MbayCi2/fptTGdQm7CGA2gMdD2b/1qj7TzOl8tb3TktgeeCTWMJcbkLXtKVh/K3t6uY
	+eL3mzZCP7jXjBfM+KzkYXG7aRFCTpIa/18XleRlgdTNMVxtKrFWNzmh4Xzi2Q==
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
	Harini T <harini.t@amd.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 04/16] can: xilinx_can: enable NAPI before starting the controller
Date: Fri, 18 Dec 2026 11:02:16 +0100
Message-ID: <20261218102036.781628-5-mkl@pengutronix.de>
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

xcan_open() calls xcan_chip_start(), which writes XCAN_IER_OFFSET to
unmask the RX interrupts and then sets XCAN_SRR_CEN_MASK to enable the
controller, and only then calls napi_enable(). A frame that arrives in
that window raises the RX interrupt. xcan_interrupt() clears the RX
bits in XCAN_IER_OFFSET and calls napi_schedule(). NAPI is still
disabled, so napi_schedule_prep() finds NAPI_STATE_SCHED set and the
schedule is dropped. Only xcan_rx_poll() unmasks RX again, and it never
runs. The interface receives no data frames until the next close.
Transmit still works. The RX overflow interrupt stays enabled, so once
the RX FIFO fills, xcan_err_interrupt() counts rx_over_errors and
reports overflow error frames, but nothing reads the FIFO. Every
re-open (ip link down/up, a driver rebind) runs the same race again.

The window is only the tail of xcan_chip_start(), so the failure is
rare. Adding an mdelay(50) at the end of xcan_chip_start() makes it
reproducible with continuous traffic from another node and a single
"ip link set down/up" on the test device.

Enable NAPI before the controller starts, so that an early RX interrupt
can schedule the poll. NAPI can be enabled while the controller is in
reset, because nothing schedules it until an interrupt arrives. If
xcan_chip_start() fails, disable NAPI again. Otherwise the next open
would call napi_enable() on an already enabled instance and trip the
BUG_ON() in napi_enable_locked().

This is the same race as in "can: ctucanfd: enable NAPI before starting
the controller".

Tested on a Versal board.

Fixes: b1201e44f50b ("can: xilinx CAN controller support")
Cc: stable@vger.kernel.org
Signed-off-by: Patrick Zhang <patrzhan@amazon.com>
Reviewed-by: Harini T <harini.t@amd.com>
Link: https://patch.msgid.link/20261102230339.1260288-3-patrzhan@amazon.com
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/xilinx_can.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/xilinx_can.c b/drivers/net/can/xilinx_can.c
index 52661e088205..e95373db2d0c 100644
--- a/drivers/net/can/xilinx_can.c
+++ b/drivers/net/can/xilinx_can.c
@@ -1576,18 +1576,22 @@ static int xcan_open(struct net_device *ndev)
 	if (ret)
 		goto err_irq;
 
+	/* Keep before xcan_chip_start(): the ISR masks RX interrupts and only
+	 * the poll unmasks them.
+	 */
+	napi_enable(&priv->napi);
 	ret = xcan_chip_start(ndev);
 	if (ret < 0) {
 		netdev_err(ndev, "xcan_chip_start failed!\n");
 		goto err_candev;
 	}
 
-	napi_enable(&priv->napi);
 	netif_start_queue(ndev);
 
 	return 0;
 
 err_candev:
+	napi_disable(&priv->napi);
 	close_candev(ndev);
 err_irq:
 	free_irq(ndev->irq, ndev);
-- 
2.53.0

