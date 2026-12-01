Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796130324;
	b=vQjGKoY+N7MUBRhSLU8IVrTUvSFsrDTJRPHAv7dh9nloc0hYkBbAQw8XN+Gku7lCr/+y
	 OX7X3OWXq9y2XU4/oKusJPe6sdpYTZFPY9Rqy4tsrJRMbDhR/VGy2unGTimUZWu7j+GBN
	 xob+ATtkHzrJOdvMb5PsU2QYG5g7eampZTEApuyy3h4LDbTZJSv0qk3dAfXVq9s0Y3+DU
	 SkoCeSX7bcWugMENI48DqYG9grswPR750Pc34yPT4kxNKgLznwbJF0qu6rINatSsC1qvY
	 mTk4EpwK2D5x4uC4cxjbqdjbUDmbXpnjfq3Xgi6grX1bs71xjFDljgA7Uqaz98bvzRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130324;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MoVnPnGROEtYG00Mxe7a4v75dtlVLYTf1U1N1lDhYOE=;
	b=ethsOwPbL0lC2oY2KwalonhqOgrZznqefZYoSOEMNig9nithX0RzJcR/UaS12vfp1m7k
	 Og7lXcx7QmRpbgHUIVQRlP3QMbiC3LCUflpOrYzGWahqlWv6YNpDzYZg69ZBFOzQRRW6Q
	 +L5tpi/OS++OCh4+NVHWWZu5IJ+ZmgYO4jceIXvDXF+51ajuAywEWZYQ/DADEDbR1XJIi
	 Lf1lpDCw0qaa/ztpJ50XJMjI5LXFr0BvjhValmUZVx50Ems+EZ3x2QJ08Hsy9a0eJsWmJ
	 cCqxgjPbgYw98QyZsyDkuCQxn0pdqGbtOuzZIBJdF5KFzfW317Ag5MZ9Ljvv21TakRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=S4umC9ed;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B180606A32D;
	Tue,  1 Dec 2026 13:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B180606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=S4umC9ed
Received: from pengutronix.de (p20030102af17cb00c4330b233ae7cbb8.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:c433:b23:3ae7:cbb8])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BBB0B2029FF;
	Tue, 01 Dec 2026 14:05:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796130317;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MoVnPnGROEtYG00Mxe7a4v75dtlVLYTf1U1N1lDhYOE=;
	b=S4umC9edEWr7LHLRfF95pxwrY31wXfX0JJrIVhwlfJOLkH0tu7nOEI7l9gOZa3JcpgvX4r
	xleW876S2WWCL3LyKeIkOAA1PbrNVnnetUfON8EpBlmCo+jQ8vKvzx2i/+IUhFU1INrIbi
	Azlc+JhsBmkBXR1nvfn/65C5tYA2EevuG92DxgUC4CbiSuKFGHpzyMw8rjm/+8Q2dLCfRy
	XOWDRmTEJYtEnxpS6ZL8qX9AhbESof3QZqZ8CwH/xvDPuw3jV2VbNr02GILhdg1noL1Dtv
	MJ1jK+ibla2kl5gMqjhQIXoGIX5pLoB1UcEdXIa8kqb+j6PJkxbJxkhTcT5M9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796130317;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MoVnPnGROEtYG00Mxe7a4v75dtlVLYTf1U1N1lDhYOE=;
	b=Uh9khUPDYqAoDRI2PujFk1SEQeeZO4c1ifJLkGUEBPR5jdZ/4YMrCCMWSi7Gow5Px9EIkI
	BIlPXFb8ySbZloAqMybzTqLPxrLOvTj+/omybjm9u/pkAhLchBmBQzg4KNwtpM5Y9nRHm4
	sYhGOhcwCpwR1Xp+gd8hZtUF2Gf5LI/QGn2Bt6Wj2MCDmH+T12uog3RHMEc0dlrJv/GGNU
	U2jY/yhFUt4vZ0XOYpXUWVXLMMzU/7ubTukn4QVwpY7S0rHNljMODyYoly09htyWjLUQ2j
	anASeeO74pfPIV0XHWkvmSl0YEnRTXly0ixyPgWJC9CGEIQlCYFLzeRJRQ6/nw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796130317; a=rsa-sha256;
	cv=none;
	b=INHTcoLjR4puYJX09K7rCDacKIRLcUO+PdBp1B9H0U2JgIvkR2g2ChuI35/bIiHja9IxYx
	eGwirq9UtQ2RL0W+2U2WX+Wz1SnrRFQlLkJPnbW1tVOKLXNWnR0x9o8Qzf03PDhNQw3zmq
	EfWTJgdYmkEYIOAi4Sbt6NFlH/C5CTQP9WO0LqQbOLD7wUfVGjP8IAQcClkWhg5Nkzpga1
	PQ0L7D0Rz/W4dKanoVCOL/Qb5fu30aJkr9sM1cK3VBG4+lN1eiS2awvLkJIQk+bgM7Unmv
	6haS8g8fBaRO1altHt8L5qhnYZfvC39FNeD52wZ8a9L42Xp6a9sg0q/BP0h+fQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Vincent Mailhol <mailhol@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	stable@vger.kernel.org
Subject: [PATCH net-next 4/9] can: gs_usb: gs_usb_receive_bulk_callback(): add missing call to can_rx_offload_irq_finish
Date: Tue,  1 Dec 2026 14:02:58 +0100
Message-ID: <20261201130450.2195418-5-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201130450.2195418-1-mkl@pengutronix.de>
References: <20261201130450.2195418-1-mkl@pengutronix.de>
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

If the overflow flag is set for a host frame and the allocation of the
error SKB fails, the URB should not be resubmitted immediately.

Instead, call can_rx_offload_irq_finish(), since an SKB may have been added
to rx-offload.

Closes: https://sashiko.dev/#/bug/linux-441137e2-cd75-411f-9ff5-dc4d473c5ddb
Fixes: 24bc41b45583 ("can: gs_usb: convert to NAPI/rx-offload to avoid OoO reception")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261201-gs_usb-fixes-v13-4-f28c5cf468da@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 9dceafb92352..06bf0580b3aa 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -742,7 +742,7 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
 		skb = alloc_can_err_skb(netdev, &cf);
 		if (!skb)
-			goto resubmit_urb;
+			goto can_rx_offload_irq_finish;
 
 		cf->can_id |= CAN_ERR_CRTL;
 		cf->len = CAN_ERR_DLC;
@@ -751,6 +751,7 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 		gs_usb_rx_offload(dev, skb, hf);
 	}
 
+can_rx_offload_irq_finish:
 	can_rx_offload_irq_finish(&dev->offload);
 
 resubmit_urb:
-- 
2.53.0

