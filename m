Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798799078;
	b=cvhijOmV7lZPsCw4HSm7t9baaHqosoTmLiLW0XG+DPRXgYpooVoLK8uZ/VaZopNg5Gy2
	 ljtGOzFezeMZovnwy2bWcyzmcQ3Trq2PDxT1UluoBDpQ/Do2oGIYc4yxHZZqrytBof9tt
	 55XQTBgpuJulVqJHsi6TIhQKcBAXfXINd8XzhcOQW/d6rsJxq2CnJDieQ1+IqaQbCPfLW
	 Icx3LFt56Q7uE6Vug9nuVoS7uxVOggYbgoXHZnbsZHQy8OXVE8Zg2f/xGVoYS3H5Lyu3C
	 zsrf+8Ccxv7vJztobD2rGMbhqpbwa6lR66kJYgbCRxf0AaTjKaxIWJ+udZHHnFww+dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799078;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QFMysI8Uz96wzoyfT7FYlBD5RUpa/fx3XCiBqNjG05s=;
	b=upx10zK2erqrjSp6DzWuVcVSB0hhc0mK782qTu+CAjR6eWza2ORL2fSASAAOOS/UnWKe
	 64ISnEV/OxrMTnLRHv6XRk6VrW4mrKSqZWTePactW1GhoVS1oCSwA/waLE9wjPIAR0Yrw
	 +nDU8lkCPO3wIcvHamVUyWPmjdLq58dqdOiHfy2WzAX/V0f2qiQ8L34qg4cZhJVpdrPTO
	 m+3HJrlzA4qtYk+ZPHFIyX/yHsn2cQnD8BRfrqtzWJEKTgS0zt5++F1enxH5oS62Xp9J2
	 A9nr5TMSDWKv9E8E07YwzfPieDqWYA2UeoyT1pobQmo3XyazTS1jujMnxeusTpDdlbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtQTmSfU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0825606A31F;
	Fri,  1 Jan 2027 10:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtQTmSfU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798799078;
	b=ZivIWwPe77kmgmEqyrVkrL7RhZrXqfu5XpFY/RNSZpuYz61+t7jkshpnH8nNBhUV2WiA
	 oOt+Ikv4D+JjgATSQyTKYOW3mqYORnCu0GOnkrg4xJF3DvQdBBFLs+21o5T9xtRYbH0Pj
	 SkClZ9xipHjR3YlitCGI94XPrky50J+UdBs3hgMpeySYViq3Cm0MSwtxtV49hes11kF64
	 Q3qR48pfI9Rb9pwgqtvUt44UH9k/l+AyNDFzTTZbwbMuXhoTPB5i8Ny38FvVXfDBGGWim
	 dExmwhOrVQfCDmdaUuT/r42s8Hrr8ctWOfnmaoxacd8eNDPEJ2C8x5RwzFiaLxPPpAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798799078;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QFMysI8Uz96wzoyfT7FYlBD5RUpa/fx3XCiBqNjG05s=;
	b=2jKfVJ0ZH6Z7VjyuvwecL529iFHc1QJgPdJs6VkJedG6FZl8+aMdwEPYrH7gvSj6WQEU
	 9hFxYbo9xVVlRvjVQE7WarKy0KZOcIZVnbPPpOmiRB1B/RK9HYEvKXokEnjEczAv4PG6S
	 ajegWchPIaWqpP0GjMhDN/0MNpPrcGqp4HBKHKfLCpN6l7X4vFkHF4SgRaMWH6niNTbN8
	 M/MOe7B4TC8RYMmZyQO19iiMbMvRnrafN43F3UBnPHwK2NmbjLhhPs7eAa7v8/JJCWVeh
	 MCRaPdCDD5iHahZgEi6XEniE2rHSr+ya8FdCGqt7EaA99ZUBtk5eTGg7qHx8Vd0PJWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AC2571F000C4;
	Fri,  1 Jan 2027 10:24:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798799078;
	bh=QFMysI8Uz96wzoyfT7FYlBD5RUpa/fx3XCiBqNjG05s=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=XtQTmSfUq83Hb5y1YT30D4XzIXG7msb52nm++yjjtuKq56rxOgVxYDdlGBSgTCRO0
	 JsYBN/x5Im/RZoutVIvsP6G3HwHmQFssOPMVr89uvfzf/Mcx5rTYmKStHBtbkdKdZ7
	 oNMyu71XO6CVVWRjSr64kwlFZD7jnH+wtiqMONgj4Hba3GADvEPpgvmrSastDNDpf4
	 6PSFyJ39G3tXyLtHbhUrfdhJaWd92rKy+xgd5hfipmq0jOEONt5G88YU8CPJT5Sj97
	 zn7JXH3jWlUHpVFmDX3DdfZABAE4vgUZfqjQd3cEivAvYN/d5DzxAIUNyy0r6clbNO
	 za+EOOdyGP+Hg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3CD1255052;
	Fri,  1 Jan 2027 10:24:37 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Fri, 01 Jan 2027 10:24:31 +0000
Subject: [PATCH net] net: fix drop of forwarded IPv6 TCP GSO packets with
 extension headers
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
Message-Id: <20270101-gso-exthdr-v1-1-0ad6aeec0ce8@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDMBQFryJv3UBiCrW9SulC41O/i1jyowji3
 Zu2yxmYOaBMQsWjOpC4icoSC7hLhTC1caSRvjBqW9+ss86MuhjueeqTGZpr6Dy98/aOErwTB9l
 /syciM15/qWs3M+TvBuf5AfgP2KNzAAAA
X-Change-ID: 20270101-gso-exthdr-f84cb3e31309
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, Joe Damato <joe@dama.to>
Cc: netdev@vger.kernel.org, stable@vger.kernel.org, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798799076; l=3997;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=zJY63SLXhkGtEwm6YnbVAmOx/flDHcyv/wP07f/YLcE=;
 b=QuaAPhlHyM6njrsTxjdZ4iV2RP1gRZftbJ6Cvzpf3aC9k0YP5TL49Uokq7nPnu1/c/q8xmQ0U
 xlVIitOVpvqDaKWUUjK/Xer2XL14BDJotLZkXsi+Fel+1OpFNm0xmqS
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

When GRO merges IPv6 TCP packets that have extension headers, and the
result is forwarded, qdisc_pkt_len_segs_init() can drop it with
SKB_DROP_REASON_SKB_BAD_GSO.

It expects the transport header to point to the TCP header. But
ip6_rcv_core() sets it to what follows the IPv6 header, which is the first
extension header. br_nf_pre_routing_ipv6() does the same for
bridged packets. The TCP header length is then read from byte 12 of the
extension header, and if that gives less than 20 bytes, the packet is
dropped. Packets that GRO didn't merge are not affected.

Before the commit below, a wrong length only made the estimated packet
length less precise.

Set the transport header to the TCP header before using it. Do the same for
the inner transport header, because a tunnel copies the wrong one when a
forwarded packet is encapsulated.

With destination options or a segment routing header, no data of the merged
packets arrives when they are routed, bridged with br_netfilter, or routed
into a Geneve tunnel. With this patch, all of it arrives.

Found while testing another GRO patch. An AI assistant (Claude) was used
for the analysis, the patch, the tests and this description.

Fixes: 7fb4c1967011 ("net: pull headers in qdisc_pkt_len_segs_init()")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Tested on net (a3aa9c4fb370) on arm64 with KASAN and crafted packets over
veth and tap, with and without TSO on the output device, and with normal and
fraglist GRO. Not tested on real NICs.

I put the fix here because it covers routing, bridging and tunnels at once.
The alternative is to restore the transport header in ip6_forward() and in
br_netfilter. That would also help skb_gso_validate_network_len(), which
from reading the code leaves out the extension headers for the same reason
when it checks the MTU. I can do it that way if you prefer.
---
 net/core/dev.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/net/core/dev.c b/net/core/dev.c
index 307c78b6cd80d..c013c6b516e2f 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -4316,6 +4316,41 @@ struct sk_buff *validate_xmit_skb_list(struct sk_buff *skb, struct net_device *d
 }
 EXPORT_SYMBOL_GPL(validate_xmit_skb_list);
 
+/* ip6_rcv() and br_netfilter leave the transport header at the first
+ * IPv6 extension header. Move it to the TCP header.
+ */
+static void skb_gso_fix_tcpv6_header(struct sk_buff *skb)
+{
+	const struct ipv6hdr *ip6h;
+	struct ipv6hdr _ip6h;
+	__be16 frag_off;
+	u8 nexthdr;
+	int offset;
+
+	if (!skb->encapsulation)
+		offset = skb_network_offset(skb);
+	else if (skb_inner_network_header_was_set(skb))
+		offset = skb_inner_network_offset(skb);
+	else
+		return;
+
+	ip6h = skb_header_pointer(skb, offset, sizeof(_ip6h), &_ip6h);
+	if (!ip6h || ip6h->version != 6 || likely(ip6h->nexthdr == IPPROTO_TCP))
+		return;
+
+	nexthdr = ip6h->nexthdr;
+	offset = ipv6_skip_exthdr(skb, offset + sizeof(*ip6h), &nexthdr,
+				  &frag_off);
+	if (offset < 0 || nexthdr != IPPROTO_TCP ||
+	    skb_headroom(skb) + offset > U16_MAX)
+		return;
+
+	if (!skb->encapsulation)
+		skb_set_transport_header(skb, offset);
+	else
+		skb_set_inner_transport_header(skb, offset);
+}
+
 static enum skb_drop_reason qdisc_pkt_len_segs_init(struct sk_buff *skb)
 {
 	struct skb_shared_info *shinfo = skb_shinfo(skb);
@@ -4330,6 +4365,9 @@ static enum skb_drop_reason qdisc_pkt_len_segs_init(struct sk_buff *skb)
 
 	qdisc_skb_cb(skb)->pkt_segs = gso_segs = shinfo->gso_segs;
 
+	if (shinfo->gso_type & SKB_GSO_TCPV6)
+		skb_gso_fix_tcpv6_header(skb);
+
 	/* To get more precise estimation of bytes sent on wire,
 	 * we add to pkt_len the headers size of all segments
 	 */

---
base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
change-id: 20270101-gso-exthdr-f84cb3e31309

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


