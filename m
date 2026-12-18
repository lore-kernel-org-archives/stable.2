Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797604332;
	b=FUEshGs4PPUtYqkxDQ+V3DTuYc6erdxsCi5juUp8YGsRfXVurXohsrWNEJqrY/SvWL8g
	 wYX9OLs1ubRS0paeN2gk35sM3vq3TMQ6W2n8XAWWS0rflGQ4XAK4P4aa8r1GGTifXnjb0
	 kBKjkvx0pXjJ1A7q+LFwX52xTED8+WR7F8Fs2ACT032tQNyaqtKh4f2iFccL5u0uFf+lJ
	 6O2Vj+z2EhWKAPI3gyELQj0Y7IxlGPEsuarar2vm6QFk10eBEf9w3+nJ/AcmIdv70VwkF
	 yBYuLbhvfmNp6PPJN/rxBmyMQPSnPI3USPIbW99QqFCJjh2vN4BUFtBkuo+60csXSWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604332;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0jpxa8vnKs4J6DEXbyQIl+44jrDFvGkXqio9L39VCRU=;
	b=ECrspVeKqHahfDhNuEAWLaGBmGvNiHpQt4ElNZAdomxy0KAZN7MHYMBbabhsmbughFHb
	 AzVjbw/4Whlei9uDZvolLKi0UrmomWa5elEIk3hAy+iqqF1DANuMdvC3EHdvi07jql4fb
	 lLhHbaKe2r92AoqGwCT8oTrBlxZQyzrqWMcNppJMnqeKPE0kRCqiPyY1FbVRzgZbxB+G4
	 hcE4Y3XV+SkJkB3CaZFO7jXV/aXTnpsKJ0sWVCJjjBAJzKjevTIbCh5mXSUFIJR3QZ3tu
	 1lGiGxl6dTRyBID6mMgdhzI5f86sg6uRRjIXemTy5Mr20oQYa+IznKk9YTxQVN0BNjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HQ1nSMii;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D40D606A332;
	Fri, 18 Dec 2026 14:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D40D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HQ1nSMii
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id ACBFF205AA0;
	Fri, 18 Dec 2026 15:32:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604325;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0jpxa8vnKs4J6DEXbyQIl+44jrDFvGkXqio9L39VCRU=;
	b=HQ1nSMiiX6k9ST12QPeaF0AO1H5+C7lhooAPcgOX9NGuV1d/TvgPqRgIYtMMBT/7jqqp/s
	7MrXBm+tI7rmPkKK1PsInWp8d2O1YkKaS0tiokIWHTswSC4DEH2AJerFn0Q+b2O8RBrzMJ
	nR5w8yc9Z8ux2jxBuhhPat8jltxhmJXPgcsSuWmxrzxBEHrbG8aOX2LRWvUOWubOTI11C1
	PZBlRk36KnGV2YTuirlwMo19gaCA9YvuwE1zlQS76OYTaFYMOxKf+lLCCO3fxH7C0OzIGl
	ciy67MeoochbUWoDqGJmcaYbIspY7RhC1354BpZU3xAIFlTQ0MKPEcBdzwUliw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604325; a=rsa-sha256;
	cv=none;
	b=KH7uIA4AJKl2PPZTN4GgMB9LS4toLalF395VH3ka7bIBK86LtXq/FJNYQGp7H74oP5HH29
	aUOfnAoKggjLDfJVa2n5PoM/KqCRTHA7JOAitX4G0+CO5snqx7B2I4L4lJLwTRaADbDk2m
	/o5ajtV/+R8PXfTPx14bUm3g3M5B7YsM+RdA7FBdZqpR4wyMsHOkDG63r1C36mLWWqFJkf
	LEWVbgrzGdrq1uB3K3s2nBZ3r+xnRA+KkuLWWcZCdhF4jlekPBEG+xiIAQf2veXV2imQYW
	lNQQBVSESkUAlxpsvt1g1ljUOhBf6I7ocLhldcRoZ1L8D+kLsZG0qdFNltwbPg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604325;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0jpxa8vnKs4J6DEXbyQIl+44jrDFvGkXqio9L39VCRU=;
	b=G3xPx5uq9LAynEW+CIRSjsq8GTLTzCJYl8WrFgYKFUSOiN/EROiP5xtW3VQzsCShE5CADF
	LUSKlYVTIOKiFHCavz4VF5AiAXBvfDUS5unCC5wRfVB4SUpSWSKN5bsbiJlKsZCDHi7Hlm
	I9aORGVPHM6zmzRTEdRWHQPjrSYYtPk9J4ye5t6rC9gXF2G2R9SwKkBX7bFL7yKgbPwqi9
	l+CVl6+++h+Iy4bZtYy/BIV92O2kCOysmaj8bzhe1n5CwH9860uElgnFYchyXmB86v4ZEk
	3+RX7IdWdEElUxiHW7V+//ZdeotnYWSKYK2rTQtl13ArRC6oXNllfmORxVf1SA==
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
Date: Fri, 18 Dec 2026 15:19:08 +0100
Message-ID: <20261218143146.824403-4-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218143146.824403-1-mkl@pengutronix.de>
References: <20261218143146.824403-1-mkl@pengutronix.de>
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

