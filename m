Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644218;
	b=DbdeEVKRtxNGZZs3ksVZf6EckzUWTkJbkS6leAMFBa1EweS7dyeEWHq1ywPCqpZjZaZG
	 4rYWgXHuxKv3iK8fvtw3CQlqMabm76R1axdleYJjWV4imIYxf/+RfnCppbi/i1Zh59/Wm
	 kx3L4RpqO/iVtSwsLSHnGKbAgmhKTb1mDDRbWpRJNkqsqNyqoNw85ELEKlphfxzuksgSV
	 4r8cktrWOIYyGvXfgZlAqEcowsDroMOfF3ybQguo4IvfQO+TTGDES+pvRmRPlizUWDLKz
	 +OUIYeJdQ9X4ZYkDwX40sJ7qU5OvdO7y3BJFyWAVsSF+25Sprbk+i0lvpp1aTjPLacQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644218;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wTpEK/0xaDAnznu25PsyNObh+jPvVGhMcmQXlvbA5k8=;
	b=3e1YTK3ieJK+9L3rwmYwVFabpwAZ9pOBmb157Zu20v3GRXygcVFzPrp+kxmWUjaAqVNr
	 A3JwgiG90/aF8cb+xwYX5+RAha3xvjAkSQOW2G1sPRpzmZP/V9pWyGA7F3ogCohWmEXPo
	 XouJCf+GAUbk49W8kKp3GeuAxN4dJm6dUIZJjJZsgolq7iTEg6eomZ4dPtSK1B/dRWh3n
	 wnZP9xIF28ehBc2l7Awiv5zDmDKRkmt5U6TUAiRX0JJlkrOj8JTh4HP99PjpFyNt7aqRz
	 kYdPmCA3EDDDk7924Vn2JoIZiAwskqW3K0rhdYxsllQeTHlEH2BWW1Kb0xKhMGvriHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyciwY68;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E98606A31D;
	Mon,  7 Dec 2026 11:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyciwY68
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C3F71F00A07;
	Mon,  7 Dec 2026 11:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644217;
	bh=wTpEK/0xaDAnznu25PsyNObh+jPvVGhMcmQXlvbA5k8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jyciwY68YyajY/cxHRIXhPihSMtSqdFm9+eu+fY/eas7Z+aldpIHXYKSv5bMlJq2v
	 W3zvDAflRNc7lFeFNIE6HTKtKg2hLQ3UOoi1/gjFqcx5QUj3qei3PnLTfPGaEBqzSO
	 RXrRgEnQ1DGrEo89kPAUICtvYubOd1KAv8vbopKVuu3KcP0gvnpOH4fVGOl+F/9Q7W
	 26Qk3xH71/6t9zPxqA5CTdWtaheMbU40ENiL803RZH8Xp/BTSK9SIckYJEpfxIb8i4
	 2c/DB5gzHtYwPb7SH2MK4/NP71YVR/hHodYedxg0LDINKd41l0uYz8KJQuFAvjteU8
	 Xq0bkgIRs7xIA==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-mips@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net-next v3 02/13] net: sgi: ioc3-eth: free a partial RX ring when allocation fails
Date: Mon,  7 Dec 2026 12:49:54 +0100
Message-ID: <20261207115005.32526-3-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207115005.32526-1-kaloz@kernel.org>
References: <20261207115005.32526-1-kaloz@kernel.org>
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

ioc3_alloc_rx_bufs() returns on failure without freeing what it
allocated, while rx_ci and rx_pi still describe the old, freed ring.
ioc3_close() then frees those skbs again and leaks the new ones.

Free the partial allocation and leave a freed ring empty.

Discovered by an AI code review agent; tested on an SGI Fuel by
injecting the failure.

Fixes: 850d2fed5bce ("net: sgi: ioc3-eth: refactor rx buffer allocation")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index 0199b10bdf1e..b5a137371ff2 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -666,6 +666,7 @@ static void ioc3_free_rx_bufs(struct ioc3_private *ip)
 		}
 		n_entry = (n_entry + 1) & RX_RING_MASK;
 	}
+	ip->rx_ci = rx_entry;
 }
 
 static int ioc3_alloc_rx_bufs(struct net_device *dev)
@@ -680,8 +681,12 @@ static int ioc3_alloc_rx_bufs(struct net_device *dev)
 	 * this for performance and memory later.
 	 */
 	for (i = 0; i < RX_BUFFS; i++) {
-		if (ioc3_alloc_skb(ip, &ip->rx_skbs[i], &rxb, &d))
+		if (ioc3_alloc_skb(ip, &ip->rx_skbs[i], &rxb, &d)) {
+			ip->rx_ci = 0;
+			ip->rx_pi = i;
+			ioc3_free_rx_bufs(ip);
 			return -ENOMEM;
+		}
 
 		rxb->w0 = 0;	/* Clear valid flag */
 		ip->rxr[i] = cpu_to_be64(ioc3_map(d, PCI64_ATTR_BAR));
-- 
2.47.3

