Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531569;
	b=mAvvsWRVH8c5ssDR97bGQHDjGt0UZmbgNLdu5vwB5jP0V7qz8iUuzOPuCfskR0DJZBf5
	 FcsrXdZEpsDfBYl37e9JVo2V4W5WddGXkZGFg/abr18Ide7VJA//vMcak+vr5LYLFRiOd
	 WmwOnbfW73iN1RQBjCN+Uc/PJtqPJxuTXJuCBHeXmDGevqA2lFKKZOAdglImhTV+TGyPM
	 ffI94lUKY4s8Xsmq7kaR3PBESwWZmMabF3DykaR50Sbym9B4tjdL9TjCXjB2qZxD9cuKP
	 axUuEqGLwmR1x2FFfS/Q/3+uYW61nIT+wmgDHW//sHcbv+edZ10J4ZfmyKTyc2MLqng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531569;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6qsvkyCRC+ZXza+PIQ1jOHWMkgiZpznoExA0qrSzXX4=;
	b=K0O4czCj5OMZwGM/aw7PV5KuUfv+nJit1dbvAV4y+S3B2DeTOUD2VlD/8v7t8raBMu5l
	 3CwhIcTYzP18klafuioQJaL3J7s3XCXTR5LjoTb55H8xtdsGJNn+dzIaEPjgYPDVB+Kf6
	 WCS+2BT0Rk/9Kf8ZCPr7Dk/rhdCo17skDyETEfUviZe/cLx3tWtWLsTk96EPIXfWALoZJ
	 XWirIaDDBaRwvtYpK2ghg3brpre/5G8dDk046Vl4aAfCpyx46dSt/Qb6mw7c0lqn235qt
	 Nrnub6KfLQx8CSBFREh503TI8gbbtOyMUWDc8od1cf5+dXhSyRf87Zm7j5P9uZcAj7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9Raplg2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B59C606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9Raplg2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 817031F000DC;
	Thu, 17 Dec 2026 18:19:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531569;
	bh=6qsvkyCRC+ZXza+PIQ1jOHWMkgiZpznoExA0qrSzXX4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U9Raplg2HNgqthZpBIdMp1MEo6nbRBCKIBV9E8gJWQWo6QQzIjSQjqfysd5cJTjtA
	 lzcD99XiBZ4zgBeofU/6PDIBZlj/Loi73cUDfLsdJiFI6HFspHRn8VTLAH7BqnVxoZ
	 Ofq7szGbflkmVp1k3HnPSYlm1GmW4Pe+TrYfIrXuvdE2iVczUl+ndmgRDtZrK4+NdH
	 MAyrb1ifkRi9MjBAfqOChiK4t16Xuduntvocq0CiDL+uCMPU+k/q0GU5XD1oTkifxA
	 p3dbQnMGoZC09xjL6sh/9oCGGVryUAtk+Ru/E0SecYoTt8R+DCuspkRxnENdNNgaZj
	 Px+eFUYbxT1gA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: James Clark <jjc@jclark.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] net: phy: broadcom: fix one-step P2P timestamping
Date: Thu, 17 Dec 2026 13:19:27 -0500
Message-ID: <20261217180157.2645911-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121632-viewer-purposely-d38e@gregkh>
References: <2026121632-viewer-purposely-d38e@gregkh>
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

From: James Clark <jjc@jclark.com>

[ Upstream commit 7446512defefae6641d3c37ea41d11dd1aabfe8f ]

On a Raspberry Pi CM4 and CM5, with one-step P2P, the BCM54210PE PHY
sends an incorrect Pdelay_Resp: its correctionField does not include
the time between receiving the Pdelay_Req and sending the Pdelay_Resp.
This is because the driver sets up the PHY as for two-step. The peer
then measures a path delay that is tens of microseconds too large.

With one-step P2P, use mode 1 for Pdelay_Req on receive and for
Pdelay_Resp on transmit; in this mode the PHY adds the time between the
two to the correctionField. Also skip the normal processing of an RX
timestamp for a Pdelay_Req, since in this mode the PHY does not insert
one. Reject one-step P2P when the filter is HWTSTAMP_FILTER_NONE, since
that filter turns off the PHY's processing of received messages, which
would make the correctionField of Pdelay_Resp be incorrect.

With this patch, on the CM4, the path delay measured with one-step P2P
is the same as with E2E, over L2 and UDPv4. The PHY keeps the UDP
checksum of Pdelay_Resp valid over UDPv4 and UDPv6, still captures the
TX timestamp of Pdelay_Resp, and handles a Pdelay_Req and Pdelay_Resp on
either side of a second boundary.

Fixes: 39db6be781cd ("net: phy: broadcom: Add PTP support for some Broadcom PHYs.")
Cc: stable@vger.kernel.org
Signed-off-by: James Clark <jjc@jclark.com>
Tested-by: Nicolai Buchwitz <nb@tipi-net.de> # CM4, CM5
Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Link: https://patch.msgid.link/729e09f62c40ac871cd6aba1a66f78db4706c61b.1795772837.git.jjc@jclark.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: changed cfg->tx_type to cfg.tx_type because cfg is a local struct ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/phy/bcm-phy-ptp.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/bcm-phy-ptp.c b/drivers/net/phy/bcm-phy-ptp.c
index c2d7afb533827..3cfc7937baecd 100644
--- a/drivers/net/phy/bcm-phy-ptp.c
+++ b/drivers/net/phy/bcm-phy-ptp.c
@@ -399,6 +399,13 @@ static bool bcm_ptp_rxtstamp(struct mii_timestamper *mii_ts,
 	if (!header)
 		return false;
 
+	/* In one-step P2P, the PHY updates the correctionField of
+	 * Pdelay_Req instead of inserting a timestamp.
+	 */
+	if (priv->tx_type == HWTSTAMP_TX_ONESTEP_P2P &&
+	    ptp_get_msgtype(header, type) == PTP_MSGTYPE_PDELAY_REQ)
+		return false;
+
 	data = (u8 *)(header + 1);
 	sec = get_unaligned_be32(data);
 	nsec = get_unaligned_be32(data + 4);
@@ -793,6 +800,8 @@ static int bcm_ptp_hwtstamp(struct mii_timestamper *mii_ts,
 
 	switch (cfg.rx_filter) {
 	case HWTSTAMP_FILTER_NONE:
+		if (cfg.tx_type == HWTSTAMP_TX_ONESTEP_P2P)
+			return -ERANGE;
 		priv->hwts_rx = false;
 		break;
 	case HWTSTAMP_FILTER_PTP_V2_L4_EVENT:
@@ -819,13 +828,18 @@ static int bcm_ptp_hwtstamp(struct mii_timestamper *mii_ts,
 	mode = TX_MODE_SEL(PORT, SYNC, REPLACE_TS) |
 	       TX_MODE_SEL(PORT, DELAY_REQ, REPLACE_TS) |
 	       TX_MODE_SEL(PORT, PDELAY_REQ, REPLACE_TS);
+	if (priv->tx_type == HWTSTAMP_TX_ONESTEP_P2P)
+		mode |= TX_MODE_SEL(PORT, PDELAY_RESP, UPDATE_CF);
 
 	bcm_phy_write_exp(priv->phydev, TX_EVENT_MODE, mode);
 
 	mode = RX_MODE_SEL(PORT, SYNC, INSERT_TS_64) |
 	       RX_MODE_SEL(PORT, DELAY_REQ, INSERT_TS_64) |
-	       RX_MODE_SEL(PORT, PDELAY_REQ, INSERT_TS_64) |
 	       RX_MODE_SEL(PORT, PDELAY_RESP, INSERT_TS_64);
+	if (priv->tx_type == HWTSTAMP_TX_ONESTEP_P2P)
+		mode |= RX_MODE_SEL(PORT, PDELAY_REQ, UPDATE_CF);
+	else
+		mode |= RX_MODE_SEL(PORT, PDELAY_REQ, INSERT_TS_64);
 
 	bcm_phy_write_exp(priv->phydev, RX_EVENT_MODE, mode);
 
-- 
2.53.0

