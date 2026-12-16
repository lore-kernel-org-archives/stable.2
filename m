Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402313;
	b=3UkC3CXjIcTzIakWAcA9QW1mokCUkl/x3odZUyMuWfaNKGbj5ZDNkyRUvUk/M33aN+aW
	 3nCyF8yzbEOeranQ4gtdzu4+lNiQa9YvFicMFpmwrG8bRECafHoFTjrnmJF+SH0e7QF1o
	 MZJtn15STL82oV6oJ1N38ksZsbcWR2WJ4u/2yh7cNqgWbLs+952CNpxp0FAszLMUeU9Hl
	 S4o4wskkMC5UOjqqZuZdqLzBl0If2jFmAGi1jXSCUTsJ7bu9zdM9lW14xuCZxVfSt3uWo
	 NrKJ0Rwl4J/uITjBMmgX/MjStJ8UXoUDGebUlcs+/fc0KrbiSq9GsCv5L4ASus2JzPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402313;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IEAvBhlimRHeUo1tKAsv11sNZBrETigneNpghsWSCQE=;
	b=XnrsN1fkioAYVD1X1Onr2rHs/e3nzpOBd1uLFbnn942e+u5cvyBGZ1fkhYB+90FW3XoH
	 k8NjTDgdYy/E4kNIEBbNpY0unT4iTqFOm1aU2770E+HfeUTRVYoP51vSo11snIzvRotxd
	 I3f2RfGmXyZyWy5y8w28BUHJAHLO2JJkPKhXWMsPgNTPYQ1PewQ/ZmgSTdM81nGXT/CKT
	 gltSxLXVrkUx7oIfK/6MvGJVoJ3nUWoVqUgIEwscni09M48rW/4Dr6P6sdm3TivOK6jzX
	 ahxkbzKIXVyFchJbAsgtRKWvV1bBnjpys7INGmLJ1/Gbzq4MjeSSs5PROigpEgKv5sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=huNHrReJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6E2606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=huNHrReJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E49E1F00936;
	Wed, 16 Dec 2026 06:25:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797402312;
	bh=IEAvBhlimRHeUo1tKAsv11sNZBrETigneNpghsWSCQE=;
	h=Subject:To:Cc:From:Date;
	b=huNHrReJ0+r11JKHJ+6RVhHf6yVKg+ToTUDGxCQ9a4hlIN8/TKv5ZUVe3YZ3cdup8
	 w6Cg0c1ptwtrz0FxSpsxlF0qqqXMfXprET3nJzy5QVHcycTgx0LWxnvK619bYQfcZO
	 8E57U3/bq4rOETODozvQKGc4IN3Kf/OKP/fVI3AI=
Subject: FAILED: patch "[PATCH] net: phy: broadcom: fix one-step P2P timestamping" failed to apply to 6.1-stable tree
To: jjc@jclark.com,florian.fainelli@broadcom.com,nb@tipi-net.de,pabeni@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 07:20:32 +0100
Message-ID: <2026121632-viewer-purposely-d38e@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 7446512defefae6641d3c37ea41d11dd1aabfe8f
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121632-viewer-purposely-d38e@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 7446512defefae6641d3c37ea41d11dd1aabfe8f Mon Sep 17 00:00:00 2001
From: James Clark <jjc@jclark.com>
Date: Fri, 27 Nov 2026 16:50:12 +0700
Subject: [PATCH] net: phy: broadcom: fix one-step P2P timestamping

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

diff --git a/drivers/net/phy/bcm-phy-ptp.c b/drivers/net/phy/bcm-phy-ptp.c
index 4b24ba7115d7..42bd280ec80c 100644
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
@@ -801,6 +808,8 @@ static int bcm_ptp_hwtstamp_set(struct mii_timestamper *mii_ts,
 
 	switch (cfg->rx_filter) {
 	case HWTSTAMP_FILTER_NONE:
+		if (cfg->tx_type == HWTSTAMP_TX_ONESTEP_P2P)
+			return -ERANGE;
 		priv->hwts_rx = false;
 		break;
 	case HWTSTAMP_FILTER_PTP_V2_L4_EVENT:
@@ -827,13 +836,18 @@ static int bcm_ptp_hwtstamp_set(struct mii_timestamper *mii_ts,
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
 

