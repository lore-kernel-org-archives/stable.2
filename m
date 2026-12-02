Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796252988;
	b=C48ZkUqG1ww/DXnHrKg6i9nn1KtOUc/YSJF2O+SWHcb0If7wGvPTMvpGzgajvuKJUqfO
	 AGMtNGiMY+aFfQIrASTOkocisbmRUy+dj0YEArzbqHjtPRj3DQBL5fRhfGZk0WM1go22k
	 hhd9XpbRO8GVynxHp64iXwpQyBUsD+coCiB8R0C43+Zan1MLDcrYAFOIG77o8qIzgr0oA
	 xlGwysv0RvlARl7rFY2zt7jLrF9DyR2JarZfkj+boOQwoakzZ4LWybQcwAC4D73xPEIkj
	 6CF/V6k8E/bQQ+mlA6BG3E+iJkfNhaZcLOGhm7ZxhOPJoxnN76MrwlDSTdeoZ8fP22A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252988;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=R9i9zxQR1VHMLwY8/hXqcT8CWN5bWmrNRY8+bo+5Wzs=;
	b=P008GWV6F70I0+1k96TiZfUdNuO22Kj0zt9JPdK0DllAYgD6p3Nic6R2H3JC4SUrtZxN
	 kXQnKxEQHPpibCTvQ7IPXAFn1hhhrampDOnz7/Nklppe9eZ0CNr+4w520BRw8PikQ88LW
	 kLfldzFHyGx3iPxI5HN/aPky+rvURqCYnl1LS1hc6WqdZYfQFywkIFi8CTOS+/hcfVMwB
	 lNaLKwGXGqF288UTLe6bGLg4mjKWIG8UJj8dtIo1NGJzy6G9G7SCxFxgMqodwyoW62aiE
	 eQ2wrNU54dxZnf13gERJvl5KJG8xX0u/UiiD1v1o1wJdrsTMk25KtdQQRdTWBT7xCwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=EwdVaMi5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C99606A332;
	Wed,  2 Dec 2026 23:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59C99606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=EwdVaMi5
Received: from pengutronix.de (unknown [IPv6:2a0e:1580:1000::2dff:fe0e:e982])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6B71F205BD6;
	Thu, 03 Dec 2026 00:09:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796252982;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R9i9zxQR1VHMLwY8/hXqcT8CWN5bWmrNRY8+bo+5Wzs=;
	b=EwdVaMi5NNCVnp2TzddY2vZZcACNwZeT8lMUx9LlJHAb9axvPZiHQasdq7oyn2POYFrTNb
	n3d5G6lRypoWz5R9lgR75as3FGfP2v6bpILJq0Hm3ykyV6wmD7Ifgv1sjHa6s4HrweYhwH
	N/y8RI+cwPe5+MIeTZMs/tMwiPTqtuMPEP/75FxDkO9eHeysBAFoG7EXGaiVnAqq7T23mM
	60bmUboshD8HgKM3Jjl7PflktDaEsSa0CbkWr2kJk7EVSW+KTh0IfVmH57fkbR+4+GUddf
	rTI1Kw5KzjZCgP8lq8DHVd+ZXlr6aGwmaNOn4lY0fJveLsG1XjukIv5yOwUmzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796252982;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R9i9zxQR1VHMLwY8/hXqcT8CWN5bWmrNRY8+bo+5Wzs=;
	b=LZffiEh1EV8gjXewhh92/1sUTJZ8YZtq+NSRPEwZlosv6o9C8oiFDItzGYh50QVEpv5VD+
	EN0Ly98hBvXXYeAY8QocR4vPtIRPkFeDwph1cOJL0qycWhex1Oh2tpLZQoVoshQZdKGWA8
	hhJ5R7ePYRccr0mjrmZlHcezI1RPyzp9LaKTArcANcZKFzAaQSUyW3L06gj3wxIVTsw8xm
	a7Ix88FIiBidC+UF9djvcNYbt/O+Fn9buK9v0MRfvBEEcDKn23FZ+PU/DlWH6KYsUwmN55
	DfaUigeXuq6OGlVpgTg/AZNG/gT/pu2Htf+KcAq3B8ZCqUD2HhrtkfT/04yymw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796252982; a=rsa-sha256;
	cv=none;
	b=Y+zA2RDuAI4MNpjYx1LhS0X+DLAU/+4q/JK3qGq/xAAWFUlIZ6iO64/FekUH4H7jv0UARd
	yMpP6nCfAp65kcw2IqFvGJl148Qrhq+ZN2XxnRQtOjypYtkf5fB5flMqU8C71Gpg4ygB0C
	wN82rVAAfwPP+qHtaeuIzq4Gx6MFxWUAgl3G0UkBw0D70jDiEfn3Xdx8bq0/Rm6NVZh+D8
	6BRDN1Nzx2Y+AdbCyuDwVdS1lRV9qb0LkVQ+dgZF37K4lSSqyAcw99AsaH5kJd6XWKpG5Q
	zt3yew1TfIx/+s0/5eaRX5b1TriC8ZYNaaiYXHJpCwZb0kCYP2ymQY4JZTuF2g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	=?UTF-8?q?Stefan=20G=C3=BCnther?= <stefangun@pm.me>,
	stable@vger.kernel.org,
	=?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 10/23] can: peak_usb: fix missing CAN_ERR_FLAG when reporting error counters
Date: Thu,  3 Dec 2026 00:04:35 +0100
Message-ID: <20261202230853.2665144-11-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202230853.2665144-1-mkl@pengutronix.de>
References: <20261202230853.2665144-1-mkl@pengutronix.de>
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

From: Stefan Günther <stefangun@pm.me>

When the device reports error counters, the driver incorrectly uses an
assignment (=) instead of a bitwise OR (|=) for CAN_ERR_CNT. This wipes
out the CAN_ERR_FLAG and CAN_ERR_CRTL flags, causing the error frame to
be sent to userspace as a regular CAN frame with ID 0x200.

Fix this by using a bitwise OR to preserve the flags.

Signed-off-by: Stefan Günther <stefangun@pm.me>
Cc: stable@vger.kernel.org
Fixes: 3e5c291c7942 ("can: add CAN_ERR_CNT flag to notify availability of error counter")
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
Link: https://patch.msgid.link/20261126-canfd_check_channel_idx-v9-1-abe0099b4585@peak-system.fr
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/peak_usb/pcan_usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/usb/peak_usb/pcan_usb.c
index 8fd058c32856..785224e00c4e 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb.c
@@ -526,7 +526,7 @@ static int pcan_usb_decode_error(struct pcan_usb_msg_context *mc, u8 n,
 			/* Supply TX/RX error counters in case of
 			 * controller error.
 			 */
-			cf->can_id = CAN_ERR_CNT;
+			cf->can_id |= CAN_ERR_CNT;
 			cf->data[6] = mc->pdev->bec.txerr;
 			cf->data[7] = mc->pdev->bec.rxerr;
 		}
-- 
2.53.0

