Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615779;
	b=vXti0JWmtDKTWKOjx3PH5PoVwOeFy4ndSPpdhJKDqGEpMuV5v4/BXqAAUEqHJEbP35ax
	 IyHdVjH8AjM6wqAtFxdutPtpW64D4VdG0mXS2XmJTOYzYA8FIR/F3n0XbFs9RODTC/Zi7
	 5Wu0VHHNlFVj+REdpmtvVKcPvhvoTpq3EjSuxzwv+O3plLMcR/XaYKsjnld1N8e1PUnVk
	 zeaYLVgpyjJAOAaD3SjZoMB6zjj0IsmBrLmDtm4IyyqcZO6wOunc7geD9xhExr3xp37sY
	 JRutmfjyfCwPWW7/F22ayZwpF+QZDjgwx8jkCU1r0zJp1UtSNsJA32oN5TMR9QL7RNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615779;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qYEEdvTWwEL/n4080tN3fC8gmz1nDjUuBNTWFfNu4fM=;
	b=C1N53oPWn4Sjjsnflqr8EDB9gr6V0BCuWWr/+RzJfVc+wGUMpyEaTu9gpqAM5cqiEZNC
	 WyU8IBlYCqwXfluGQjF2VccSbXP2UIU6Ao2Qd6l0WqPVJUwtYusGz6Vc9RSjryzkrc+3w
	 ajW/mCUz9tscnAo3HtOhir5g8ILL5p7e/kueUEBw2XMp6Q/Dj3m42jfpayTwL/sD0ss/n
	 fh1tHKf3M1akzeeDdEHeJJ9hpp0BNTNdYWuNe0W68RPzd2aP5FKd7PE53P3um9H2qhA7c
	 Ieq7j4TmUaFjL0qbIQByOMzsDwRR8IM6arQjnkg9sd6XY5pgugDMvwtbRqosNMM2oZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hilXx0wS;
	arc=none smtp.remote-ip=91.218.175.108
Received: from out-108.mta0.migadu.com (out-108.mta0.migadu.com [91.218.175.108])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0855B606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0855B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hilXx0wS
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lc6tpfhixQil+TY1PBkn8ANaCjGCwUhf/78RRa7bwNQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798615777; v=1; x=1799220577;
 b=hilXx0wSMp36QThrQUd/vn2bZZGrG4vV2h9ND0hIuSjYR8v1WVX6XqO3eyoSpsgEy47luQE7
 j1puQN3vN6F3mpAJk7LG/gVgDDsNHbCAsRdSKQtsfNGiMNUhwJZwzLvkLehDp0anCzGqdNe/djk
 kivmlrkk7arGMfRH8RE070NU=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 27d5062545607fd3;
	Wed, 30 Dec 2026 07:29:36 +0000
X-Mizu-Trace-ID: 27d5062545607fd3
X-Migadu-Flow: FLOW_OUT
From: Qingfang Deng <qingfang.deng@linux.dev>
To: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	Qingfang Deng <qingfang.deng@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH net] wireguard: receive: let the stack verify inner checksums
Date: Wed, 30 Dec 2026 15:29:26 +0800
Message-ID: <20261230072926.25330-1-qingfang.deng@linux.dev>
X-Mailer: git-send-email 2.53.0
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

WireGuard assumes that a valid AEAD tag is enough to skip checksum
verification at every layer of the inner packet. The tag establishes
that the packet arrived as the peer sent it. A peer can, however,
forward a TCP/UDP packet whose checksum was already wrong before
encapsulation. The tag still verifies, and CHECKSUM_UNNECESSARY causes
the TCP/UDP stack to skip checksum validation.

Stop advertising NETIF_F_RXCSUM and leave the checksum state cleared by
wg_reset_packet() intact. The inner packet then reaches GRO with
CHECKSUM_NONE and a zero csum_level so the stack can verify checksums
as usual.

Cc: stable@vger.kernel.org
Fixes: e7096c131e51 ("net: WireGuard secure network tunnel")
Signed-off-by: Qingfang Deng <qingfang.deng@linux.dev>
---
 drivers/net/wireguard/device.c  | 3 +--
 drivers/net/wireguard/receive.c | 8 --------
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/drivers/net/wireguard/device.c b/drivers/net/wireguard/device.c
index 67b07ee2d660..7bb413f63a9d 100644
--- a/drivers/net/wireguard/device.c
+++ b/drivers/net/wireguard/device.c
@@ -274,8 +274,7 @@ static const struct device_type device_type = { .name = KBUILD_MODNAME };
 static void wg_setup(struct net_device *dev)
 {
 	struct wg_device *wg = netdev_priv(dev);
-	enum { WG_NETDEV_FEATURES = NETIF_F_HW_CSUM | NETIF_F_RXCSUM |
-				    NETIF_F_SG | NETIF_F_GSO |
+	enum { WG_NETDEV_FEATURES = NETIF_F_HW_CSUM | NETIF_F_SG | NETIF_F_GSO |
 				    NETIF_F_GSO_SOFTWARE | NETIF_F_HIGHDMA };
 	const int overhead = MESSAGE_MINIMUM_LENGTH + sizeof(struct udphdr) +
 			     max(sizeof(struct ipv6hdr), sizeof(struct iphdr));
diff --git a/drivers/net/wireguard/receive.c b/drivers/net/wireguard/receive.c
index 824bbefce61c..c154dfda53c8 100644
--- a/drivers/net/wireguard/receive.c
+++ b/drivers/net/wireguard/receive.c
@@ -373,14 +373,6 @@ static void wg_packet_consume_data_done(struct wg_peer *peer,
 		goto dishonest_packet_type;
 
 	skb->dev = dev;
-	/* We've already verified the Poly1305 auth tag, which means this packet
-	 * was not modified in transit. We can therefore tell the networking
-	 * stack that all checksums of every layer of encapsulation have already
-	 * been checked "by the hardware" and therefore is unnecessary to check
-	 * again in software.
-	 */
-	skb->ip_summed = CHECKSUM_UNNECESSARY;
-	skb->csum_level = ~0; /* All levels */
 	skb->protocol = ip_tunnel_parse_protocol(skb);
 	if (skb->protocol == htons(ETH_P_IP)) {
 		len = ntohs(ip_hdr(skb)->tot_len);
-- 
2.53.0

