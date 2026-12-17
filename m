Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530511;
	b=mwMlRXxdKw8ueajSQBn3l5wap7doLz1FfFMXQkLPQmNRKHConi8wJMkWkj2uuqmUIXBF
	 +hvgIWLzzYrzhLANy99nLN98HaV8z8hCuZS1DBWnrvOx1cKe08sbIqlo1P3nWU5Jg/g6M
	 FwI2n3xGPQgiEuRVWwo1HJ2zNhsnkvbeR0Ow+s4vBky9VoitZ/eJ6Eb4QW/86EX+GNKru
	 KE5FmBIFPGuJ9K7ILa4GY3qPIEZMnQlNiIeliRQAB0K3kz+8LwY25cSp96hqkA26CiHlw
	 BFLrrpySNBfns83ROwt2C0R8kJDoFno+IEvAqanbVadszxUyp2dAguRWkRCmrOYdNQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530511;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3bZkpDJdDcNzJq85Qb6cRJdqS3/uWh9DPrN0i1lqA7Y=;
	b=NFcdbleAX6Ye+0Zo/X6B/NIRWb3OVoCpd91huE/JBQOXi12NWeRzmVtDl3GmujwguhRY
	 AlOmXBjUYMd7GFLw7EZ3WF5g0rQzBH9OTniYJjJaI6JHk6TpUsX1LNtYYSdzteKfHw5iO
	 SHYVzA60/TURiK7QKzc5/z+kQ87a1QsGeFqrTaK1+wFVajia9J6LzxM4blNTfP8QvsqUa
	 GCjf+dIBJFq+dYCtpoPyoog4zkxmDcRk+7q19jjWg5QaOM/TVilca4YB2npwXgOdzBJOa
	 LEj+8xIy5c/6YY/3QIHhCDEl+uOjoJNADSf6yQZzfGM8dXiXoaAIpAeIk8qJOjm33YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZFcGBiN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843DB606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZFcGBiN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 848F01F000D9;
	Thu, 17 Dec 2026 18:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530511;
	bh=3bZkpDJdDcNzJq85Qb6cRJdqS3/uWh9DPrN0i1lqA7Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gZFcGBiNkwju04VX+hPoJT8yxV24OZSXRiZjOUznoC7cia47E0mKLtcGl3aO/h9PQ
	 L2nhw6+DtwY+CthWW11actRY9PqEcB+HeKRV+CWfhDhAXf4s/Pn26jocDhYFEmbVjB
	 9veicJErhmk/N22JHLjSI3kKHklq3TzDtmIlxaQcJxhWJ8E8mqvOIiiTcJqfyrH2G0
	 COhCSK7HgSA+2OWudV7SC8BQabn16tRqPwbk9Bta+WhY4mzFp1fvUeFmHfFHJRw+ts
	 DogIa4litzvMUd3leK9Qpu8UbOO+9kV3MTzta0pQWAdkcn9JyHQ6RpXN7/cQhjfPBV
	 iG27jEJcyt3DA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Todd Freed <toddfreed@meta.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ipv6: don't send redirects for decrypted skbs
Date: Thu, 17 Dec 2026 13:01:49 -0500
Message-ID: <20261217125420.2636518-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121555-backer-vest-ebf5@gregkh>
References: <2026121555-backer-vest-ebf5@gregkh>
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

From: Todd Freed <toddfreed@meta.com>

[ Upstream commit 2cca0ee2bc1fab31f3bdc4f949660440ac044efc ]

When ip6_forward() forwards a packet back out of the interface it came
in on, it sends an NDISC Redirect to the packet's source. The Redirected
Header option quotes as much of the invoking packet as fits in the
minimum IPv6 MTU. If the device had decrypted the packet (as indicated
by skb->decrypted), the redirect sends part of it back out onto the
network in cleartext.

The redirect is built by ndisc_send_redirect(), not icmp6_send(), so the
previous patch for ICMPv6 errors doesn't cover it. On IPv4 the redirect
goes through __icmp_send(), which the patch for ICMP errors covers.

Both PSP and kTLS RX device offload can get a decrypted skb forwarded:

 - mlx5 decrypts PSP packets whatever their destination address. A PSP
   packet encrypted with the server's key but addressed to another host
   on the link, and routed via the server, is decrypted and forwarded.
 - kTLS RX device offload keeps decrypting a connection's packets after
   its local address is removed. With TCP early demux disabled
   (net.ipv4.ip_early_demux=0), they are then forwarded. With early
   demux, ip6_forward() drops them, as early demux attached the socket.

Note that the forwarded packet itself is dropped by
sk_validate_xmit_skb() because of skb->decrypted.

Reproduced with mlx5 (ConnectX-7), with a client C, a server S and a
peer P on the same link. On S, forwarding is enabled on the interface
only:

  sysctl -w net.ipv6.conf.eth0.force_forwarding=1

PSP:

 - C routes P's address via S:
     ip -6 route add P/128 via S dev eth0
 - C connects to a TCP server on P, with PSP on its socket using S's
   key.
 - S's device decrypts the segments C sends, and ip6_forward() routes
   them back out of eth0 towards P. S sends the redirect.

kTLS:

kTLS RX device offload only decrypts the flows of local kTLS sockets, so
the packets have to belong to a connection to S that is no longer
delivered locally:

 - S has a second address S2 on the prefix. C opens a kTLS connection
   to S2, with kTLS RX device offload on S.
 - S disables TCP early demux (net.ipv4.ip_early_demux=0), then removes
   S2 while C keeps sending.
 - S's device keeps decrypting the connection's records, S forwards them
   back out of eth0, and sends C redirects quoting them in cleartext.

With this patch, no redirect is sent for the decrypted packets (in both
cases), and packets which weren't decrypted still get one.

Don't send redirects for decrypted skbs, as for skbs decapsulated from
IPsec.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261117203137.804424-1-toddfreed%40meta.com
Fixes: 784abe24c903 ("net: Add decrypted field to skb")
Cc: stable@vger.kernel.org
Signed-off-by: Todd Freed <toddfreed@meta.com>
Link: https://patch.msgid.link/20261124010601.3995693-7-toddfreed@meta.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: Replaced skb_is_decrypted(skb) with a direct skb->decrypted check guarded by CONFIG_TLS_DEVICE. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/ip6_output.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 60d793810d344..d31025b07fcb7 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -606,8 +606,13 @@ int ip6_forward(struct sk_buff *skb)
 	/* IPv6 specs say nothing about it, but it is clear that we cannot
 	   send redirects to source routed frames.
 	   We don't send redirects to frames decapsulated from IPsec.
+	   Nor to frames decrypted by the device: the redirect would quote
+	   them in cleartext.
 	 */
 	if (IP6CB(skb)->iif == dst->dev->ifindex &&
+#ifdef CONFIG_TLS_DEVICE
+	    !skb->decrypted &&
+#endif
 	    opt->srcrt == 0 && !skb_sec_path(skb)) {
 		struct in6_addr *target = NULL;
 		struct inet_peer *peer;
-- 
2.53.0

