Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219890;
	b=3eh0ImrVZuikiEjgYCG8aBhynICMMo3V6hzt0MoVa5bb4wQ0fyr5sFDBFz4PMOY2P7OG
	 +/7aNnZ0ZxKX2+moaZpdBnrsc5jqSOTwaE5HXW39mCy5xBJ273x/M+55aHYYjutGUcb2b
	 C0Q+Nz/LejiSbmXKUuuMJ9bdfhzTK+WP9c97bJZUZzlJjY/FHafHBRGhWp/e7a6m0gpLV
	 JnqoqPdBSKeVQilGqJVxwCfBkuSNkmdQgcR930n0/gqc84CUlRZ9YYQ+/ZDl0G6MmHl0U
	 9bxHtG8QHNXz5KJd5hDOQ/TMn23M4uXVGp14Qp5y7QiNPXnUlGup5p+B9uyLA82AeUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219890;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dHjByWK5h2TJ66qBE/6VEeS9ykDOftdrdtmrMUXUnSg=;
	b=HJWY/ffRUSENhLpfDYDFs6jeIFXqcckP5JTaTxOwCtMPQBXWJzMQj1rWYe9l1/mKqRev
	 GEeblDinDhWptGOsdDW3hYd04IMDqo+tuMvlBRIlwy4WC+6i1rqENTtaVfLbGxK2KwV/+
	 WxI2slJeU06lPT7YAZTZAJswsPODEFNcjpJLA29m8TC2fWPrAjmLzArNN53VUJBRtI/8k
	 3C3iaHva0f0YcVps/xxfLL+E/916nyZZo24fVfw/k3bZ/8IdMc488XkxNCOost11WrYDj
	 g4I18FrxDwJNGZIZw4gW8cBgAXMTXHffTo5umtmgnWJfwXaX2yCS+X1rNActFBXqkvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=aDvhKH8U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 350C3606A31A;
	Wed,  2 Dec 2026 13:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 350C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=aDvhKH8U
Received: from pengutronix.de (p20030102af17cb00796611a948ef4207.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:7966:11a9:48ef:4207])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5EB00205BF8;
	Wed, 02 Dec 2026 14:58:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796219884;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dHjByWK5h2TJ66qBE/6VEeS9ykDOftdrdtmrMUXUnSg=;
	b=aDvhKH8Ut6AsYNFqhAIiSl5UYOUmmXrlN2OlWTES8Ah8iDghj1XrDr0pLf5RhjZj7swU+T
	Js53jfIHgFhn0sEs6kKvPDjMyc25nCGme+pFQyPdkWAb2q1yQ9qfpzlYoqi+CDcV69M8of
	xd/I/m2lHQx4upPXTdSle7qqqH3XVNhz3o6vrf0zCjEIipmTD4Uuy7xTK6IZwSNLZt2cW+
	Av2zAzh/XrXsjkj3eteYrZF4ydM6Nvj7ca/T83XmHCHiRCFQdcIiguMdZ1IRpwL5c0STcN
	UoYk7bgKA834DzwPXzG4CdQSN+H0k80Tpd7OsBjJueGHfASQUP/KCO3+mZffhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796219884;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dHjByWK5h2TJ66qBE/6VEeS9ykDOftdrdtmrMUXUnSg=;
	b=axsTVNrKZ+76mW+dyX8+FCm3h2Y9tD3GmZgWACJkbbuEcuHE+TFfncky74VzyYkDlnXPaf
	j0Lvhhzq4TkHVfO6nWlfCwLCRK+TrNEN20I0cHr8j1NymEikj+Iss/LlOXAUIneOR36E3c
	qAntjD5mhZp3QBZayDRHtLCwrB7qx3Ng19K0kNklO5GOG0guE7zQa/EJpwQMiM69c2qmBM
	nHp3nSmb+/Go4AmUSdX7OoUzxrvPpmJZQ2tRHHZcL+FC1UdSSawQssNqEiSdh6k/+e+HT4
	3WnNxuH8fBWpEb4/gqmOWkV5jkb9MROiYlKbLjKTaLfItsoMmOpcLcb1FR1ZAA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796219884; a=rsa-sha256;
	cv=none;
	b=fJziiCUWzJ00FgojOcY/sYLvs5ibh7yxMolZjKWBoIcRF84jVHRjgFzUsgGDIOa65A2+I8
	2Wj/SICwbt8eu+daqourL8Bfd8PXoT9vEt4sbStpuiuH2rCKaM4hOIDsedv1RRi/jtEse3
	eYgIQ7rbh8kxtBTyPdlVaYbFkQqzLP+ooL3yT6vMoWpZ41g5CTAxUuREyOkiCF+9882rsl
	xo46YX+C1yg91uIIITyyNtQM+FKk6mHnKm8K93bl6cK6l1jpeVeA9K/PSmHX16R5yZPIpU
	T6RGgMJ1ADnB7TkkxO9+gI7jCrXRA3r6U2r8z/YHMdMuyaw8Zb2SEzL1e1sRFw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Wed, 02 Dec 2026 14:57:31 +0100
Subject: [PATCH can-next v4 5/6] can: bittiming: can_fixup_bittiming():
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
Message-Id: <20261202-bittiming-fix-conversion-v4-5-fae7aaaf3191@pengutronix.de>
References: <20261202-bittiming-fix-conversion-v4-0-fae7aaaf3191@pengutronix.de>
In-Reply-To: <20261202-bittiming-fix-conversion-v4-0-fae7aaaf3191@pengutronix.de>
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
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgWUL6s5npQsMooxOXUxHUvjSZ5OlbuX/W7bTLTlpbnC
 7ZGlutc6ShlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBEfAMZGd4efJFY5z1/xZ28
 dyuuF/RP36j84IxOT9mRmR9O/975/Zo/I8OFiR2m6SkL8y+XmB904uJ888qCWexRdeWEmNnHk70
 4QnkA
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

