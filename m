Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358413;
	b=nU6BMMAqrO/AC5a3XJ0yHs9C9tCTevpcaPxCJfWQq4g9obDQcQQ96+BK9IcrZcAPo9d1
	 KCKcQ/KTtWURQp+dP9ZcKrVZ16DDcwkBfLg2i/chex036ToW2MPAF8BYhd2eIlsRMbyKg
	 61MUDi3XArvM4+ajgAUIJrtH2qu9EMSsMlpvXQ+loAClk+W2JTbRiiK+nMS4t8+H9bRmz
	 xfZwdLIw9y5h3tslt7x+XHLnFVyz6co/uLjq7d6iyMXklZLUihYYVEcQsHyVe/U6xJ3im
	 uDPkAl8pcTzKcSO0xinxoSrthu3ITQ7OmojNN3a9Q+0ZS+L+FxuE94AdXPJo1eclHeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xh9PVUncB1vUoBXd8LuS1u1KP950btJo3WmhR2bciRU=;
	b=znGz0K8/kStNj8bDn7Jb9YcEmoFshU9QLpAwisam3qsoH081ekCRD5j3iiNNuBe3nc+y
	 qt6ZZsBjfi8UdqoOuOdnWUq8XX5LluGOeHKMDFOw/bUKWn3yQjuh0Qa7V8PcsSdliMiA2
	 abLFYXUb19mQ4W1Cuc+EVflAZWwcJNA0xGm2vyVpMmI/8LkWHHFZ8CpNdged0grtVgzDG
	 AgBt22iFkRIxhzp2wH/B6IKK/WTen97pa9WZDrPFs7EwZS17m7vWzCxG2It2UBROJX0+1
	 oTYgCchP1ovpzv11EiisuA+Jrk8Lr67edj4ZNVZgAWIVUuF1h8BwgoHP0cOKbHONQRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z/79KkqV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC6E606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/79KkqV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33AFC1F00936;
	Tue, 15 Dec 2026 18:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358413;
	bh=xh9PVUncB1vUoBXd8LuS1u1KP950btJo3WmhR2bciRU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z/79KkqVGOvz6bnSVd2kozIDICMW3Gh05uU29bxrNMJZOMqyel2awGXUwKXxJHU2q
	 LlyWWwR9YAyuT3bGJ1WFLtaMXYa1kB1NBtyW5ARk6/XKCkeXvuIZi8hLW4PZ603fQt
	 luPdMqBG8GfVeG8M3QdlYzMdWKyD9UxA0Kp8dTbXFh6T2bQiJUiPvZyyHsoD4aeY4I
	 aQhl3zkDwCIOb1RxNfU9PPMzXIjtFgVjfcO7xuw7XXa/uEFc+rWO4t1HpJnKqci+Ae
	 BHceZPpMIeI5/sR9Mfh3Q67g/LiaeKjPeU/OgRAAGOzk946St10mfG326DpvH36MK2
	 7d9wQTeEPYhng==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ankit Garg <nktgrg@google.com>,
	Jordan Rhee <jordanrhee@google.com>,
	Praveen Kaligineedi <pkaligineedi@google.com>,
	Joshua Washington <joshwash@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 3/3] gve: fix checksum state and gso_segs of HW-GRO packets
Date: Tue, 15 Dec 2026 13:13:28 -0500
Message-ID: <20261215181151.1305008-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215181151.1305008-1-sashal@kernel.org>
References: <2026121527-lego-unsubtly-f63f@gregkh>
 <20261215181151.1305008-1-sashal@kernel.org>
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

From: Ankit Garg <nktgrg@google.com>

[ Upstream commit bda3c8381653343f1b94d26853f531f30b3ddfc9 ]

With HW-GRO enabled, gve_rx_complete_rsc() turns a coalesced packet into
a GSO skb by setting gso_size, gso_segs and gso_type, but leaves it
CHECKSUM_UNNECESSARY with th->check as the device wrote it. Unlike
tcp4_gro_complete() and tcp6_gro_complete() for a SW-GRO packet, it does
not seed th->check with the TCP pseudo-header checksum or set
CHECKSUM_PARTIAL.

The GRO stack completes a HW-GRO skb itself only if it holds the skb for
merging (since commit 5eddb24901ee ("gro: add support of (hw)gro packets
to gro stack")). Otherwise the skb is delivered as is, e.g. with rx-gro
off or for a packet that is flushed immediately (e.g. with PSH set). If
such an skb is forwarded out of a TSO-capable device, netif_needs_gso()
accepts it as CHECKSUM_UNNECESSARY and the device segments it with a
bogus checksum seed, so every segment is dropped by the receiver. This
blackholes forwarded TCP traffic on VMs acting as routers or NAT
gateways and was observed on VMs in real use.

Fix it in a manner consistent with other drivers with HW-GRO: set the
network and transport headers and, for packets whose checksum the device
verified, seed th->check with the pseudo-header checksum and call
tcp_gro_complete(), passing gso_segs through NAPI_GRO_CB(skb)->count.
skb->data points at the Ethernet header on the napi_gro_frags() path and
at the IP header on the header-split and copybreak paths, so account for
that when setting the network header. Since the header layout now
matters, tell IPv4 from IPv6 by the EtherType, as qede and bnx2x do,
rather than by the packet type.

The device only coalesces TCP directly over IPv4 or IPv6, without VLAN
tags, IPv6 extension headers or encapsulation, so the IP header always
follows the Ethernet header and the TCP header always follows the IP
header. The IP and TCP header lengths are read from the packet, so check
that the headers are in the linear part before using them, and drop the
packet otherwise.

Also compute gso_segs from the TCP payload length. It was computed from
skb->data_len, which is 0 for a packet that rx_copybreak copied whole
into the linear part, leaving such packets with gso_segs 0 and a
non-zero gso_size. Such small packets usually carry a single segment, so
deliver a packet with at most one segment of payload as a non-GSO skb.

Fixes: e637c244b954 ("gve: Advertise NETIF_F_GRO_HW instead of NETIF_F_LRO")
Cc: stable@vger.kernel.org
Reviewed-by: Jordan Rhee <jordanrhee@google.com>
Reviewed-by: Praveen Kaligineedi <pkaligineedi@google.com>
Signed-off-by: Ankit Garg <nktgrg@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261118212045.3575303-1-joshwash@google.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 84 ++++++++++++++++----
 1 file changed, 68 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index dd4dae075e64a..6bb50a674f40c 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -13,6 +13,7 @@
 #include <linux/ipv6.h>
 #include <linux/skbuff.h>
 #include <linux/slab.h>
+#include <net/gro.h>
 #include <net/ip6_checksum.h>
 #include <net/ipv6.h>
 #include <net/tcp.h>
@@ -965,13 +966,34 @@ static int gve_rx_dqo(struct napi_struct *napi, struct gve_rx_ring *rx,
 	return -ENOMEM;
 }
 
+/* Prepare a HW-GRO packet the way tcp4/6_gro_complete() prepare a SW-GRO
+ * packet, so that it can be resegmented by GSO or TSO if it is forwarded:
+ * seed th->check with the TCP pseudo-header checksum and set CHECKSUM_PARTIAL.
+ */
+static void gve_rx_fixup_gro_checksum(struct sk_buff *skb)
+{
+	int len = skb->len - skb_transport_offset(skb);
+	struct tcphdr *th = tcp_hdr(skb);
+
+	if (skb_shinfo(skb)->gso_type & SKB_GSO_TCPV4)
+		th->check = ~tcp_v4_check(len, ip_hdr(skb)->saddr,
+					  ip_hdr(skb)->daddr, 0);
+	else
+		th->check = ~tcp_v6_check(len, &ipv6_hdr(skb)->saddr,
+					  &ipv6_hdr(skb)->daddr, 0);
+
+	NAPI_GRO_CB(skb)->count = skb_shinfo(skb)->gso_segs;
+	tcp_gro_complete(skb);
+}
+
 static int gve_rx_complete_rsc(struct sk_buff *skb,
 			       const struct gve_rx_compl_desc_dqo *desc,
 			       struct gve_ptype ptype)
 {
 	struct skb_shared_info *shinfo = skb_shinfo(skb);
-	int rsc_segments, rsc_seg_len, hdr_len;
+	int rsc_seg_len, hdr_len, nhoff, thoff, gso_type, payload;
 	skb_frag_t *frag;
+	__be16 proto;
 	void *va;
 
 	/* HW-GRO only coalesces TCP. */
@@ -982,20 +1004,11 @@ static int gve_rx_complete_rsc(struct sk_buff *skb,
 	if (!rsc_seg_len)
 		return 0;
 
-	switch (ptype.l3_type) {
-	case GVE_L3_TYPE_IPV4:
-		shinfo->gso_type = SKB_GSO_TCPV4;
-		break;
-	case GVE_L3_TYPE_IPV6:
-		shinfo->gso_type = SKB_GSO_TCPV6;
-		break;
-	default:
-		return -EINVAL;
-	}
-
 	if (skb_headlen(skb)) {
-		/* With header-split, payload is in the non-linear part */
-		rsc_segments = DIV_ROUND_UP(skb->data_len, rsc_seg_len);
+		/* With header-split or copybreak, eth_type_trans() has already
+		 * pulled the Ethernet header.
+		 */
+		nhoff = 0;
 	} else {
 		/* HW-GRO packets are guaranteed to have complete TCP/IP
 		 * headers in frag[0] when header-split is not enabled.
@@ -1004,7 +1017,6 @@ static int gve_rx_complete_rsc(struct sk_buff *skb,
 		va = skb_frag_address(frag);
 		hdr_len =
 			eth_get_headlen(skb->dev, va, skb_frag_size(frag));
-		rsc_segments = DIV_ROUND_UP(skb->len - hdr_len, rsc_seg_len);
 		skb_copy_to_linear_data(skb, va, hdr_len);
 		skb_frag_size_sub(frag, hdr_len);
 		/* Verify we didn't empty the fragment completely as that could
@@ -1014,10 +1026,50 @@ static int gve_rx_complete_rsc(struct sk_buff *skb,
 		skb_frag_off_add(frag, hdr_len);
 		skb->data_len -= hdr_len;
 		skb->tail += hdr_len;
+		/* napi_gro_frags() pulls the Ethernet header later. */
+		nhoff = ETH_HLEN;
+	}
+
+	/* The header lengths come from the packet, so make sure the headers are
+	 * in the linear part before reading them and writing th->check.
+	 */
+	if (unlikely(skb_headlen(skb) < nhoff + sizeof(struct iphdr)))
+		return -EINVAL;
+
+	skb_set_network_header(skb, nhoff);
+	proto = nhoff ? ((struct ethhdr *)skb->data)->h_proto : skb->protocol;
+	switch (proto) {
+	case htons(ETH_P_IP):
+		gso_type = SKB_GSO_TCPV4;
+		thoff = nhoff + ip_hdrlen(skb);
+		break;
+	case htons(ETH_P_IPV6):
+		gso_type = SKB_GSO_TCPV6;
+		thoff = nhoff + sizeof(struct ipv6hdr);
+		break;
+	default:
+		return -EINVAL;
 	}
+	if (unlikely(skb_headlen(skb) < thoff + sizeof(struct tcphdr)))
+		return -EINVAL;
+	skb_set_transport_header(skb, thoff);
+	if (unlikely(skb->len < thoff + tcp_hdrlen(skb)))
+		return -EINVAL;
+
+	/* With at most one segment of payload, this is not a GSO packet. */
+	payload = skb->len - thoff - tcp_hdrlen(skb);
+	if (payload <= rsc_seg_len)
+		return 0;
+
+	shinfo->gso_type = gso_type;
 	shinfo->gso_size = rsc_seg_len;
-	shinfo->gso_segs = rsc_segments;
+	shinfo->gso_segs = DIV_ROUND_UP(payload, rsc_seg_len);
+
+	if (!IS_ENABLED(CONFIG_INET) ||
+	    unlikely(skb->ip_summed != CHECKSUM_UNNECESSARY))
+		return 0;
 
+	gve_rx_fixup_gro_checksum(skb);
 	return 0;
 }
 
-- 
2.53.0

