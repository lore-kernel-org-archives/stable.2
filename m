Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797592406;
	b=bl0gOrP5dgtxjr7TymuLSkjMFUlI/CnALUZKXBQnI6F6qQYoZ7D8v4VkNkdvzSzL9p8d
	 xlNlvqFdlhXKpKz5jGj9Eex5C8T3Ggq/3SYXEF9uvd007Dx6iNg6pqMVwELCiT80oMHQh
	 SL/q1j5l5vegqQTay8ufrKa6neL4KenWs7KhCOjNb6olFPfUnlQfXJ8xQjzE+ThixJDiw
	 52WjpQ+B4wgXgxJzzNu4U5eBokOpEEdnS3clqaXwy6r8EWQ2JMahcf2UQqe1ViSio7GCa
	 Bjc7wHCBGh91QP2ZLKZkbtfiztKO3YLlXB4PJlHuGN+dNtUPsrGaoojwQg0665wFeVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592406;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0jpxa8vnKs4J6DEXbyQIl+44jrDFvGkXqio9L39VCRU=;
	b=b2267cua4TGKarOg5lpS4Anh2CmhVCCRMVxzZmBkJ79Kb+AZudF8X2DHLblcDmTS6GCX
	 rkB4d320Br2VOcNqITFNfjpdcInTLVWaAUUEgaM90l2DBcjCDEdJP+I4yLjHXrsU8tV7u
	 Dp4UnWP9uQ1PHqLOd2ffDesZy2DsrWfabKq1VAsLlGs9VZsDoGV3n0f3j0XnK1gBel3C+
	 ZJQH72rUl97C79PCKUilN0W2bYT3x6a8q6TrdmQmYtowlF3JI3MGgnMBud8gRwC/Z+swu
	 bZNxr6MOujDpCBPvUJ0wNZLs6C1NUvYedZXl0+OVnhQl9zXo1eHqUUTiBmbTrQBR/tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=YFvdAW7c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DB7606A331;
	Fri, 18 Dec 2026 11:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DB7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=YFvdAW7c
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2A3E9205BCF;
	Fri, 18 Dec 2026 12:13:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797592403;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0jpxa8vnKs4J6DEXbyQIl+44jrDFvGkXqio9L39VCRU=;
	b=YFvdAW7cOeYiNrY870NfuwELS5g6bhB9UATwcx8VFv6fqt43hMQCsEtsJxbunymRnxh7h+
	hH5T/yXvhvkdVgnJsHot3TApuny5jI70hIKtMiJjhYkcsCmfhPPNPb2YKxxiTKOjmdjxob
	Pmmo4c/FaBQhUYapj8BmYqL1IPSyrH2e/ONbnrHhSLkciqc2RWpQ1xIGVzcvlOUh+gNulj
	oS9MhVmJjgGzfxCqOhGSleMokdv3GBNCipBmmu0RIjtsHY1BQBR4DmKYHmotnzY09yCDUR
	2YckkgOY0b27OWE5zaJRiqMFnQZgBpMsKdkMT5GKofJbdsET4UZh/d8CsNaqYA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797592403; a=rsa-sha256;
	cv=none;
	b=eHobDAGBq4j4oAzwCwNKB279l5OASdOopeBFB1yD/048TRGOhXsEvk4AprZnJ7rJJq2CRL
	kukkUsTJYrfPkKBjLmVlOVnjjb++fTLAVwVZbLV+DWfq3q5exIz3jetBzk5y3o7jr/ZMqv
	mHgnNqPpLPhHVMhKvSlX/nQ026ABSAftC1dctHyuVUaAA27Iik8mtMzpIPG8oAHzCglNKw
	xwwDeRBd/8ktb5fCUSZSzxv3UZPHyp7Dkf94Go54msjjAJVgh81rexsQgiGhFO3soTyoLY
	hba+Ju487zOemM39tqUmXmrasLx7D47jo6hPqqX6OpRloWbv2GBwcDM6HFsLqA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797592403;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0jpxa8vnKs4J6DEXbyQIl+44jrDFvGkXqio9L39VCRU=;
	b=DZLlU/5rjF8nEFr8r+QepkQfilDQwPeGqmM5GixbxrXFM+AlIS5QDYkjfEoprngc6TyjHf
	yao0G2BIp+9T40qUzRryqEM3NKki7BlLmcffqzl6TpJ/tPZQ0B7FwHOx24SSB6J64Nc5dX
	1+dlRiBwy/HdJ8JyP2yWJ6FIlmon66/ye2QHHPKaZOJk5PdZAhHz24eCOU2lT767EI2xtX
	ijSDn4pfEOIdaiKrGEpfAIvxMyQ2JnrImjJYXXUOyHFDC1Nyr/pnbvJyDp+net5gDnLH0K
	lyz+kAlqrXM8yytobW/lrxhRT552k2xvTLl3d3XYqFB3pnt9+DLBBjyA+lIUcQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	stable@vger.kernel.org
Subject: [PATCH net-next 3/8] can: bittiming: can_fixup_bittiming(): reject too high values for prop-seg/phase-seg1
Date: Fri, 18 Dec 2026 11:45:57 +0100
Message-ID: <20261218111320.787409-4-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218111320.787409-1-mkl@pengutronix.de>
References: <20261218111320.787409-1-mkl@pengutronix.de>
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

In can_fixup_bittiming() the sum pf `bt->prop_seg + bt->phase_seg1` is
calculated. These are user space supplied values, and the sum can overflow
and still pass the following tseg1_min and tseg1_max checks.

Refuse too high values for bt->prop_seg and bt->phase_seg1 by using
check_add_overflow() to calculate the sum.

Closes: https://sashiko.dev/#/bug/linux-afe8ea64-0e1f-42a4-a82c-6275ddeeaebc
Fixes: 39549eef3587 ("can: CAN Network device driver and Netlink interface")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261206-bittiming-fix-conversion-v5-4-ad91d197836f@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/dev/bittiming.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/dev/bittiming.c b/drivers/net/can/dev/bittiming.c
index 8f82418230ce..40a571f6f939 100644
--- a/drivers/net/can/dev/bittiming.c
+++ b/drivers/net/can/dev/bittiming.c
@@ -51,11 +51,17 @@ static int can_fixup_bittiming(const struct net_device *dev, struct can_bittimin
 			       const struct can_bittiming_const *btc,
 			       struct netlink_ext_ack *extack)
 {
-	const unsigned int tseg1 = bt->prop_seg + bt->phase_seg1;
 	const struct can_priv *priv = netdev_priv(dev);
+	unsigned int tseg1;
 	u64 brp64;
 	int err;
 
+	if (check_add_overflow(bt->prop_seg, bt->phase_seg1, &tseg1)) {
+		NL_SET_ERR_MSG_FMT(extack, "prop-seg + phase-seg1: greater than tseg1-max: %u",
+				   btc->tseg1_max);
+		return -EINVAL;
+	}
+
 	if (tseg1 < btc->tseg1_min) {
 		NL_SET_ERR_MSG_FMT(extack, "prop-seg + phase-seg1: %u less than tseg1-min: %u",
 				   tseg1, btc->tseg1_min);
-- 
2.53.0

