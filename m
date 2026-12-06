Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796593564;
	b=ww6+yCpiStAB+zMm96c9S2INgJmrPali7F1dzVhyLN3ThumcTxryqpdI48eLNjaTjAG1
	 B7JnJCl1vFtHu56Du/Axq9JEvaWGF/bc81cKEHQ5+yIZegP5I0b/TXY7XuFYSEfE8bOL0
	 2JL3Fw3tWFhm+tTk9zu9szgqRXcOyQNnaYX7xtBagp4M1iM3WPDpWRQlr0V7bIHwKnbkQ
	 UoHSr0GMiikC8gQy9mpptby6wQxEivrvC5R8TMNQjas/J9RVQcB+AwNmHKCo2F/O6kLdG
	 MpMHV7WDk091uAwOPoQocTef6iPeP+Fg7c70OM2XgnrWmcDtVtQBNKl/Y+eQj4i7tXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593564;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dHjByWK5h2TJ66qBE/6VEeS9ykDOftdrdtmrMUXUnSg=;
	b=CMqJSsnxZ8+Ce8Yzju7r9ketETOTLq5iVsCVlCv0REHXCzuf9xYiq5E6C0WB1FHYIIGt
	 ntRpDiLlVmRXgk54dq2muChScUPHWs2cwatpdhl+ge9KNatoMRxaGBXO9YnT2eIs1UA+I
	 5cqp07id0AiC/KLiGX6I3AQr0Qd64CtYcZhtXFcjbhYjvvLKv/alwTZVzzHoxCA0STU5W
	 TWv4F7gHRkbm0b7g8UGzyNh3Xg5OtJXEtS/wXkHRQ6Bq3qz4SiGVHvX4ddFKaudbP/Qt9
	 1CEHlpO5LE5Og5Jn8+G0/f0atulyU9wJutZBGPK2zFm4MGdy/mUrF9WiMy2503Mi1+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Fr9Rdfwz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A91606A326;
	Sun,  6 Dec 2026 21:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A91606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Fr9Rdfwz
Received: from pengutronix.de (p20030102af17cb002bab8040d808c877.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:2bab:8040:d808:c877])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id AA0C3201ACF;
	Sun, 06 Dec 2026 22:46:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796593561;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dHjByWK5h2TJ66qBE/6VEeS9ykDOftdrdtmrMUXUnSg=;
	b=Fr9Rdfwz8lIiYxiU+2BXjXfXethNbcEfuWfYC3EKrtF/yOL5yEa0+ZDuIcxWYXuuYfGbpS
	nkie0RzNGPcyOSU2+iePuv7XM1JE/iRXSwWxk9pzcaB6aA0SX/r4G6jp7YpjDb/bem333R
	WFxu8dpWuQ1xivsmgjXRnKb6HvE8dAB515sO2mULogwxBwfkDjbDevz9vzJ4i4hN8Gat90
	MyAkajrtQWoYpCSKb1E2STXujw7jcjTbT28OSRlH3t6vkybTv2f2hTWF9r9et/V7g5ugfr
	qRL6II6z9ahTn8v+Y97w0QAh/YxZlCBikkc960uU0wJno6IcE4cVpvqq0HHdkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796593561;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dHjByWK5h2TJ66qBE/6VEeS9ykDOftdrdtmrMUXUnSg=;
	b=Qyssn2wnrt5a3Qb68iny3NpvGIR/bfmbVfQ3bq/FKKSRBnW1PmDVVZAsT7lyVDl7ZOQb+g
	VR3pwPbiMRU6FMZEm05AU7lDtIMcwfrWO6kI3n7nJjKY4XTMvsSR3Xh89bCjv2HSWNh1cQ
	BzaPxJ3cu7rqCzMWI98GnkiHyw4MpCoAIoGcNgeW8g8ooLIS7Ddle9J8JOj9q3M3MOVoe/
	pwhAb+p/1OrSDGI0rPiar6fRyyllDE0W/YY60UkYaRANX1Z/Eo6pqnEoAgvcCciXKq2IBa
	DW2xJydAI1ABT4JA9cy3qfAIRaBVvrMDHqPmul816zhYBnZG+tUxjLZQxd2Ttw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796593561; a=rsa-sha256;
	cv=none;
	b=PupmjbFw/a9Qz48pW6S4sJ9Js+nOmbnOO+dNbH6cHnlOUco9tU+defJfrb8x8M9tR6355o
	TqKmPMS8U9IT4F5MHEk4G0bc5rOMH9ZlCwXeaA0bk3c9IrUyzTScDK+1afQqB9D9waTBha
	MSjYyB2K29d+82H2d6h6JzrY6kBOglsrrJR1k/sazUk56waPiE/cdziDFtBBq/FmzoGeJp
	BE+xpKkJ9TM78Mo8xwGnxvBYt+ZhgXqr340zw8DeATmd+tDsRDxXeVIK1SOjJGC7vnw9r+
	Xh9Jk4eg8oAkD2Yo4b3rb5pK/ksqG9aqQgdMzLWzMfW1IZYSfcPrLVs1cXTJuA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Sun, 06 Dec 2026 22:45:47 +0100
Subject: [PATCH can-next v5 4/4] can: bittiming: can_fixup_bittiming():
 reject too high values for prop-seg/phase-seg1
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-bittiming-fix-conversion-v5-4-ad91d197836f@pengutronix.de>
References: <20261206-bittiming-fix-conversion-v5-0-ad91d197836f@pengutronix.de>
In-Reply-To: <20261206-bittiming-fix-conversion-v5-0-ad91d197836f@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1603; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=86A4qPJqj4Y7hGabOFL5j9PdcARiSqmwyv6eHLq6gKk=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgWvT7Nqdjunws/u+OBnYl+fY+La5zelEe8nGMo/r+L6
 6/m/dLkjlIWBjEuBlkxRZalP04oCgQ6lPa+TJgEM4eVCWQIAxenAEzE6D0jw4fT5lL+X05yW8ns
 CrVaIvlYou733utfQ9c6SHO8lX52bjPD/xjjlnX/v1R9Dny6yGxzuLPlgd7WnNBtlqx9H/5+V3y
 +khkA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

In can_fixup_bittiming() the sum pf `bt->prop_seg + bt->phase_seg1` is
calculated. These are user space supplied values, and the sum can overflow
and still pass the following tseg1_min and tseg1_max checks.

Refuse too high values for bt->prop_seg and bt->phase_seg1 by using
check_add_overflow() to calculate the sum.

Closes: https://sashiko.dev/#/bug/linux-afe8ea64-0e1f-42a4-a82c-6275ddeeaebc
Fixes: 39549eef3587 ("can: CAN Network device driver and Netlink interface")
Cc: stable@vger.kernel.org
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

