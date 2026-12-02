Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219877;
	b=ONpZ1uyD6YrijPBYv/q7gajoFcKPvCdxtIjOkkYyd9NY6mq5tw4ZlmUgckIrspuQDXDO
	 1KWBUHu95hnhrYiRA14iw/9/0cdrr4+Qal6oKvAc8A+OFk4FTBcIs0B3tpfpXgPzJvKZm
	 SiTCjU8wyygA5iGag7m2wjW47c3QEqckeczL9KnPPICPwdkhD0svYT+7DYVoZPxE8U5oN
	 NpzmuTCjLHT5r52P/xoNEypRqFTAHCth0ZnnK4cC5skKIoBa8GaeXV/tPUk5MEkWDEoKO
	 FkvWzz/p9ms82JQ4WvBS3Gv3nJdBH/QmdSyE+08AqjUi1hjvSG7cy/LrmdZwhgPLvtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219877;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cjftK0N2UlNPTApsk9TkIcljqZZLrm7BkS5wy3xFAls=;
	b=idPSrMCU9X01q9u+Bhrx4R/pCxvkt4egbD/UpvfUsRadK/uTAkB1swrYQrmbkCPoh6DW
	 jeMsYj8KS0XKoh4E+/86R+BnW2PWBWrV30SBMhEqwcasgDdtI2nsDkuFV4k6Y8nlox9kq
	 /GLsPo3aYpUl81Ng18ZduXELiEtK5GFpwPV5WNHqhx5VpqM7OvVGDCbCvST/jcj/hnNeL
	 GKYMZaWm9AagV6lh8edpFPEX4GcheqxRfJqkRYsPHWi0Ha0alfSDdOv6tz9rVVBwcdfgK
	 IKXpLdDVvQTlZNY+nFFKT7X4ieJBlBSAi6IGIiZm4zTn+RQb7We/+CZzDqLeqqOlIEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QdGvRaC+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F38606A31A;
	Wed,  2 Dec 2026 13:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QdGvRaC+
Received: from pengutronix.de (p20030102af17cb00796611a948ef4207.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:7966:11a9:48ef:4207])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 63A24205BCA;
	Wed, 02 Dec 2026 14:57:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796219871;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cjftK0N2UlNPTApsk9TkIcljqZZLrm7BkS5wy3xFAls=;
	b=QdGvRaC+oewuZt4aSaDAtbNrxcaJP3B8SuLcZJiA5b5wzvuRQW7XSfcsexqO9sNBlEK2YP
	kGrab3sU5NuEYtLs1OlAImZd9bs3dFaWs8AjRICfziv5laIIlCscZRDA9vY1tEVEPsubML
	2+eEBkcSingridj1iAZtf+MDMJ6NidcuaJsbMUAC2Ao+KjBtyX6QJqSYr3x8Qf3/pGrVFv
	zBRDOhgz+gvuLmsOJNKpsTW7pGDAL3GNClRUf5vYf894YT7B7hqUfImiLd7/BOTU75yMua
	/sKzvjyp1+9hslH8nE56CN8Thh4RuLltkj+bro9xkHV1CcH1PnNYz/NuIkDIEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796219871;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cjftK0N2UlNPTApsk9TkIcljqZZLrm7BkS5wy3xFAls=;
	b=Wb94zDBPvEmA2V3qj1AYSOabvz7l6M1gTa2oFkkGZWgkdWP6R5cgxPyiztIFMxV5QIUvr2
	+kK5nVuXti9Z741/04shAHX3Zv+ge2agIJzNeiwM3QKgu+VAZa4PYUjfhwl0x0O8+GQ9yJ
	WOmWEy5rA8DnFW6xo6YfyNSpVCl3wp8TgtAnp5RtyzAaNL8VGmTWolBBXx7hU0EmONaXHA
	nYpMEtMNCZacZSqPU3T0K9bWHLhu5h8zlbaNNNO55HRqI6a/jS9eX/lHOHM7Z/erTRGkfh
	dfqduaOHCyAwtYTEVpFScse99bFcLkLzU+M/3+MYHlWk+JBWfn3OD6vZqRBqIQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796219871; a=rsa-sha256;
	cv=none;
	b=KVDOuL7mvUepBComGATNfFYInLs+rZL66B3zWB6gLaCKG2pOJi0IHDq1OWIslVGRQEa+8g
	Rbq+UdiDwWIJW3MrVZpkc1xTefaAm12dO9K/8Y+GzEgdqMpvuKvHvalNRPHd5felSSIZ4s
	i7IrR2LLvgoQs1flUQrMb32NLnCYusjqXTXEd5aXv6x6fm/KMTgjiKivOmJGtte/D8GMTm
	dWyOeVe8Kn8DxJrde7i2xrb+IkHIyHJWVoDFakLE9uBfcMUnaYApsSuCoPmHpPww9BTjrM
	4BfjmqLVYZsdkfIZlnAUJjCeoKrfjJgg8075tyuxQ/VyhOjv0HoxsIBdXCpqAg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Wed, 02 Dec 2026 14:57:28 +0100
Subject: [PATCH can-next v4 2/6] can: bittiming: can_calc_bittiming():
 catch brp * tsegall overflow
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
Message-Id: <20261202-bittiming-fix-conversion-v4-2-fae7aaaf3191@pengutronix.de>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1428; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=KnrEuRRhYqcX02cWZtYfyMoxUFY51U7mxIM08KUFWMg=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgWUL5wYSazdr3pTs+K78ZarY6ee7u/b0z7f+3cFJF5u
 0s8p9ZP7ShlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBEdh9g+B/8RjOwJofnR77P
 LaW/t6KcGWZOO86XzWt2aO3vLR0hW/cz/DObrCu2ld/1grKzqJbcve7LMya3WV6peuEXvXfmvUd
 //bkB
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

can_calc_bittiming() scans the possible time segment combinations and
computes the bit rate for each of them as:

        bitrate = priv->clock.freq / (brp * tsegall)

The threshold values for brp and tsegall are set by the CAN controller. On
some controllers, these values are read via USB. `brp * tsegall` is a 32
bit multiplication, so the product may overflow or wraps to zero.

Check whether `brp * tsegall` exceeds the value of an unsigned int, and
abort the calculation for this value if this is the case.

Fixes: 39549eef3587 ("can: CAN Network device driver and Netlink interface")
Cc: stable@vger.kernel.org
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/dev/calc_bittiming.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/dev/calc_bittiming.c b/drivers/net/can/dev/calc_bittiming.c
index 8889d55fea65..cf8310537df2 100644
--- a/drivers/net/can/dev/calc_bittiming.c
+++ b/drivers/net/can/dev/calc_bittiming.c
@@ -133,7 +133,10 @@ int can_calc_bittiming(const struct net_device *dev, struct can_bittiming *bt,
 		if (brp < btc->brp_min || brp > btc->brp_max)
 			continue;
 
-		bitrate = priv->clock.freq / (brp * tsegall);
+		if (check_mul_overflow(brp, tsegall, &div))
+			continue;
+
+		bitrate = priv->clock.freq / div;
 		bitrate_error = abs(bt->bitrate - bitrate);
 
 		/* tseg brp biterror */

-- 
2.53.0

