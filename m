Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796593564;
	b=AXxHWeTq2HdqMT0N7y3gjWXweKz0+w6IbDhow7lAq5uKhEIIzqMIb3SM7WWmqkst4BXK
	 cBEnmFmWtnz7YhZxVB4aS2In/voL5tnJcmtDcilqKb/K1Ik/7IJrgTpxGTp6PgSTTCj+D
	 pYYzS/2zpHy85oJdj6oJZBE3XZA12ZNoBSvvHNg3OVOBb6ek5bNa2M8UA8b8tjO31M7JT
	 6nCVmRLKvAF/E+UgCyk914gPOs2WMBc4EDGFtnL0zJ81nhZcAEmL67WA+dn7FkfFqLwlD
	 RDS3L9yij/PnuHdLwrCsnzvh+5AKGQEg0HKt4A/sth6V52UJIN1Px/EPGUVYbeLP9BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593564;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cjftK0N2UlNPTApsk9TkIcljqZZLrm7BkS5wy3xFAls=;
	b=Qo1yu7QaU6y/udGjFizl+8adDQuSpnMNqqWHegBwNfrFalT4EzsrhM1PLcH1eH2dvwYE
	 nr/8DcA2BYqcmwRxlOZtlwVMGQujzNmI1eJtnhNO/bYSjk0+vtwnfo9mOrum1qSieUrJH
	 sKtFhBlX3+vTzvxJy5QyEXRXPpk8sZEiDh1/++SdyFNHc6SlKhhmvqmeDMXylkSpBoK0j
	 HQYwHwxxtQW/ts7g6/Vk2HNNYOZq48NVQT9UZ4Ybg43apWjY10yD5FFDRqlCevfURNsGS
	 jA00wdk9EEfVHxg2Ny+21IK/t94uGuABql1JrPKEyyumI0P1zdSHcm+h6hJuYiEwGRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=cm0urURK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E47606A324;
	Sun,  6 Dec 2026 21:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E47606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=cm0urURK
Received: from pengutronix.de (p20030102af17cb002bab8040d808c877.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:2bab:8040:d808:c877])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 76774201A8C;
	Sun, 06 Dec 2026 22:46:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796593561;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cjftK0N2UlNPTApsk9TkIcljqZZLrm7BkS5wy3xFAls=;
	b=cm0urURKcVz5SG0fiutfhEe/sgatYJmhu719fEieM5RNE3rBeXY4zRjMJikbnvblwSTYvT
	zZUsAJ2m8UG/Em3qtscsyRdXtkAIAAPplIw/ep5IXfRQqCxsmaiVekK51eCVD0qvLTzlR5
	+KWhhHAmxgtYpS01TjJr4x/7KAD2lfiSZeSKg8JtdurNG2WiukX+M/zLfSOgulcgcaTzDv
	NWkXcDU36o9G7cF3XXCjFOKZgEZ1tRIgp/2oykGrqPSEJoybwY4uJaA0LztIXWxLKExLeN
	30WQXoeyP/lRZrw9iYsA8M/55hDcIgMv32TiZSp5lSb02XstrcUeXNujnTJO8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796593561;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cjftK0N2UlNPTApsk9TkIcljqZZLrm7BkS5wy3xFAls=;
	b=U+gm+Ee5INuje62XbbzoBMnym5bqHyVrtl2OWyqoh0vzLEg4e6TnB3Oer0BVjwwDeiG6lD
	K0goCCj8oQusGdoUUi46/VHiGEDLNUsCoLgibIduCTMsrdLqJNFQYlCPJPuhTXXglar4Ar
	OH7Q4dK9GTJki62TYU3CqRVODr+wOASMJ2Y+KoYxB+2G4Fbbn7QbtOy3FaDeX4hzC4n8Yr
	/J0EY1RfUZSSNuodzdekhvBGrF7FbVg0iXB03kKM/HmmCB42kfxQOcYPlLRgdR34ElbSR7
	paBroECxq+VA2onv14tFvww9x8y+LhmhbftlBtGLhJNFoaMSOqAntsJ83F0GxQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796593561; a=rsa-sha256;
	cv=none;
	b=fuBroyljbtsHxLaWgK2xy1LukewrGM8mui0DCWIW3v7T7d8lzMR4xZBgICSZDVSTM0IJ2e
	qQDSilDi2BU8dtyKrYs0HCXccaEF+v/kLxEDnj4mgRANQcEwYlzgAJXQRgG4uxNDMuIksz
	OJXk3pp6Y1OauP+2mTq/ClFadMCNpqBX2qHaHzmHpyCuZWrW2yHEuKR8rEkEHec4+AoIlT
	cUy4tj+yVWPDmUSyEvzGv8ByhTlewYuQa6z19Tcrmc6QJfBwswVmQY3ufzYWuDyKjSo+Vh
	hB+lLQh1PxrBjnrstuCyq3IDJ/IHvT+Q6pLLTuwcYvF+tsHU+kqSAi+F9x1GNQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Sun, 06 Dec 2026 22:45:46 +0100
Subject: [PATCH can-next v5 3/4] can: bittiming: can_calc_bittiming():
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
Message-Id: <20261206-bittiming-fix-conversion-v5-3-ad91d197836f@pengutronix.de>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1428; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=KnrEuRRhYqcX02cWZtYfyMoxUFY51U7mxIM08KUFWMg=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgWvT519o+H17YfnvKi7wyX0H651nscW65OF1mtcm1d9
 pNF9xuLfnSUsjCIcTHIiimyLP1xQlEg0KG092XCJJg5rEwgQxi4OAVgIsbRDP+z13gd07y0/9u9
 F/dWRrFkzQ542dXd5stzrmRqQMGT7bPMGf7XC9217c+PtXgV9kbL4yz3s2bt431vTIwl/uVNfMF
 Vx8UIAA==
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

