Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511003;
	b=3+0gei3ZoP3TfhVxMAgOossazqokct+tD6lGGOLlPoH4JOKpxC2CuLQQvUzA3w+C2sl6
	 Nc8eVScntdo9KFs9SV0KKLlKToXYWv+QmbebieuBJqQYe1J5CfYv+6vvAL+wp64bIc11I
	 kbBsep47aojEFGXWvWIdfFqlAziYTXbNbL6gekmN8HWLPVJHg+g6+Zr1stsFDvt7U63hA
	 k4Vrj+1+QU+OskydEfi4BiDFm00CVE6i9a+Izv4RKFHAyIVlQNv9neYfJYIZF/FfmJFXG
	 qlF+Sn6x+VCaZosiQZCje1X3q+TQIMbC2xtibFyfaByW6hVPrbzRU0Lcy6xilZqhELQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IjMN9+ftYYnJMrYwkEEweHDqHpwOc690MjNLQSBTMyk=;
	b=AUd2+UhPm8kzw/SpBPIa/UYiwxnVh5Rb5XyLo2n7nrVcf29o1jb+KoEvzg9/ds81bvkH
	 sE5sZ0q+IFp6nOJfRvVf+T+sr9DTP47Nf51q9BmO2gh6UicHhbwgGBRorlzCV6bsjPACi
	 4SXk0ujDneKcMRZdZyGrZHtT9gfKQVpIgW6XQNMHJ+UWvw2RKiIz7K/gWnFG+1JJahjv+
	 pHMGeT1uiOl4j7MvYyuUD6/DKyX5yQxf9a6VwPoBqem/NvQXVdxlcRQi4b8E7Qz3M7yZy
	 pd8SXpdT5jHVhaw4Sl36cnNstvT81DtwNRrVkBCJIP9LsIcDJbt+Noqca7dEGkdTWTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JSISk9LK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37138606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JSISk9LK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70F331F00936;
	Thu, 17 Dec 2026 12:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511003;
	bh=IjMN9+ftYYnJMrYwkEEweHDqHpwOc690MjNLQSBTMyk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JSISk9LKZ8pOe+fOrpDppkK9PqcxseuDKrB8N2iP3M4YBd7LTIXeGqHMM7t/KUf0E
	 bidCG4aPFjwblhDobUsZEyAcLFGlxSrEBwxvsOHtZd8YLHje9uSNm3PWYquDjYZ6Nq
	 o7hZM+/ZYpOqcpegtotnaT1qSnQditLGCeplEzN6XPLA9wLvmJqiS4VPDPpsgbFjFh
	 fG6mu8ya3oCn5XrHMM4xgoPj1YnrnlOk36PU/Y7yu4pD/lxXwU9Gx9xQ8M40oP/G4m
	 M2bygyYLC48CBtn7GfELJDwp943LZ3oVEt3mk7JbncvsM821vHhDNRykLszhLbiOHk
	 D1fsR7fK98Zkw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Todd Freed <toddfreed@meta.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] ipv6: don't send redirects for decrypted skbs
Date: Thu, 17 Dec 2026 07:36:41 -0500
Message-ID: <20261217123316.1652231-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121554-motor-dreamboat-5a77@gregkh>
References: <2026121554-motor-dreamboat-5a77@gregkh>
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
[ sashal: Replaced skb_is_decrypted() with a CONFIG_TLS_DEVICE-guarded skb->decrypted check while retaining dst->dev->ifindex. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/ip6_output.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index de1829a00ed84..80ea9311e4e95 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -594,8 +594,13 @@ int ip6_forward(struct sk_buff *skb)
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

