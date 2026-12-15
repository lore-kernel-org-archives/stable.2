Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357932;
	b=w6xQt4OG2jnrnsOzAySb2zHTKQIDBYkLfSuwlU2C4rJgDNfIQVcaaELcrT6OMw/2pfCM
	 dA38LaJB4XRfGuzDtuZuNxDFn45esBddI3lesGy8F0KWw5Hwk7d2bO/knD7+XT11sUdnt
	 55j+H53VNyipGBHJHYvT1sdvA7sQUv9jROjwy5lwrGNUwkzftWmdH0dsEhAjnxLjRBVNO
	 IZBc1+UjVfQaex3BXgR8MGvWFa7V/DLxqQ+2hbEBbQ5MHvJXgMTEJiLCQjlQZYNhpCxp7
	 tbEobjL+k0JocBMhJneKsiULn09Uomze06lUegBfzQEiykHUx9ZsvFibvhyA6dJhAaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357932;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GDSERIwZt9x11LfETwvJcloQSgiFH//aGZOftxr9Fqk=;
	b=IjO2LCS8wzR8710ij3zcMzSWjZ/ffuQsLmIhVeMP/AewkvLL84HwAS6bC9qGNp7zvU8z
	 /KQqw56rfGNobEa/w68GC26S7N0SO70hDeEZRD5IxUZdIHZ6R43RzbI8I1zLuO3zJKq37
	 gWDK2VhCklo8dqXAiv+DMFp/N1tmq7MFx0XjJwb/bICE0dvozDakw5EzTyJxV4PfvisYr
	 cJABKNXJ4+L2WfufOgoA2pitprUKSNUFCHxAj6n2i79slmPfNVpSqIzluSCSSOZClnr5n
	 TXxg9Oy9Ydu+0xVQwbKQO1uq7nKiXDNFnPM7lWLnEl2iKGncA+Nq9wG9Lxr4usY7fPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Th1jUtdA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91EA1606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Th1jUtdA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E695D1F01567;
	Tue, 15 Dec 2026 18:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357932;
	bh=GDSERIwZt9x11LfETwvJcloQSgiFH//aGZOftxr9Fqk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Th1jUtdA5nVCJwj1SYErxo7jW/S44f7LDomiH8bdbibmQ5fR/q3MjKmwBgWM2r4Ce
	 VPyt3zWISKG5Lsb4m/Z372N6GCFM0/qrnL5jx9S0yr2e4tH9uAjYP+5HHONC05Ooef
	 CYRf7ICDdUuw3SxZjIbleinqd/zXCk0HLuT7lXWPovEHgd7rAwoHT5UYr9BE7KP9Gi
	 Ki6okycoy2sy8Kj6PanXqXhLCMR0XL89GBtchOUJxB+oryWlZ9M9JqhbnikWkU/oYW
	 w5jatXCdHCeXFqjDNT5whZP/r9bV9d+h91TyrWg5UtKRCZDWOTakptXPQwuQra2mD7
	 7/GyOF7vxJaqA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Todd Freed <toddfreed@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] psp: don't encapsulate ipv6 packets with extension headers
Date: Tue, 15 Dec 2026 13:05:30 -0500
Message-ID: <20261215180451.1284357-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215180451.1284357-1-sashal@kernel.org>
References: <2026121510-unsent-humility-01c3@gregkh>
 <20261215180451.1284357-1-sashal@kernel.org>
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

[ Upstream commit ad1ce01d218acbf1fea40c8d5e4abf6f2f57c452 ]

psp_dev_encapsulate() inserts the UDP+PSP headers at the transport
header, rewrites the protocol of the fixed IP header to UDP, and writes
TCP as the PSP next header. So TCP must directly follow the fixed
header.

If the packet is an IPv6 packet with extension headers, UDP+PSP is
placed after them, but the next header indicating the L4 protocol is on
the last extension header in the chain, not in the fixed header.
Therefore this produces a malformed packet.

In addition to being malformed, with mlx5 this kind of packet goes out
unencrypted. Since the Tx association encodes intent to send encrypted
packets, drop such packets instead.

A PSP TCP socket emits such packets if certain socket options are set on
it (e.g. IPV6_DSTOPTS). Refusing the combination of such socket options
with a PSP association would be helpful but is not implemented here.
Since extension headers can also come from a route, the datapath check
is needed anyway.

The check also covers IPv4: the L4 protocol must be TCP, and the
transport header must follow the IP header and its options. Packets of
a PSP TCP socket always pass it.

Fixes: fc724515741a ("psp: provide encapsulation helper for drivers")
Cc: stable@vger.kernel.org
Signed-off-by: Todd Freed <toddfreed@meta.com>
Link: https://patch.msgid.link/20261124010601.3995693-3-toddfreed@meta.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/psp/psp_main.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/net/psp/psp_main.c b/net/psp/psp_main.c
index 0fc4b10f220d6..ea1e395d80610 100644
--- a/net/psp/psp_main.c
+++ b/net/psp/psp_main.c
@@ -217,6 +217,24 @@ static void psp_write_headers(struct net *net, struct sk_buff *skb, __be32 spi,
 	memset(&psph->iv, 0, sizeof(psph->iv));
 }
 
+/* UDP+PSP goes in at the transport header, the protocol of the fixed IP
+ * header becomes UDP, and TCP the PSP next header: TCP must directly follow
+ * the fixed header. It doesn't with IPv6 extension headers, whose last one
+ * holds the L4 protocol.
+ */
+static bool psp_dev_encap_ok(const struct sk_buff *skb)
+{
+	u32 network_len = skb_network_header_len(skb);
+
+	if (skb->protocol == htons(ETH_P_IP))
+		return ip_hdr(skb)->protocol == IPPROTO_TCP &&
+		       network_len == ip_hdrlen(skb);
+	if (skb->protocol == htons(ETH_P_IPV6))
+		return ipv6_hdr(skb)->nexthdr == IPPROTO_TCP &&
+		       network_len == sizeof(struct ipv6hdr);
+	return false;
+}
+
 /* Encapsulate a TCP packet with PSP by adding the UDP+PSP headers and filling
  * them in.
  */
@@ -227,8 +245,7 @@ bool psp_dev_encapsulate(struct net *net, struct sk_buff *skb, __be32 spi,
 	u32 ethr_len = skb_mac_header_len(skb);
 	u32 bufflen = ethr_len + network_len;
 
-	if (skb->protocol != htons(ETH_P_IP) &&
-	    skb->protocol != htons(ETH_P_IPV6))
+	if (!psp_dev_encap_ok(skb))
 		return false;
 
 	if (skb_cow_head(skb, PSP_ENCAP_HLEN))
-- 
2.53.0

