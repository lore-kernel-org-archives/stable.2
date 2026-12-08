Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746047;
	b=NI6cLhriJlA4ItOjU6YQ94TSx6qAK1FaaYDK7IDXoBpdbzw27AywXaU/rBF3FRhfvLh0
	 sqcWknQTn/ZZG+M3zzX4JE6hpngHiWtpBWOr7xvQbuvvuEQAQRSYdZVZKmpv9MTPG9GMa
	 chbOZ9y1GVBZ2nv9ZOvM6Yz3o6ikZHfEXltD2dzmeo5US8P1LCO2Bnakn10RedGo36bj5
	 2RvfKwha9JgbB1xWPnkaRtzCwQ2B0Bc4LOjKwS4CAkpDzWdb7wOqxT9V10ShYrZeapZvt
	 ZLM1m7afEOq+qraEv1mKar4dB4LmlUt/cG9vF/Se7pd376P4uY9bxx2LDTJkOVbO45w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746047;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RQKksPk7otU7sh2Okxo3YDdet7hU1yw+8QQ9WKEgt/8=;
	b=hT9ncrvdTBqVCNZ/FHcRM8SQnfI35wYMY7p1TKlMmHdhANuB72FSmPql+tcMjqdKYIGe
	 fACuFd4ryZUN5fQfObx8VhwxUIg5nfc/R43u0fC4WBnfRzR5MOw19HvK8q/WOISLnuqMN
	 VBRu4qA6wa6f4tb7l/BqidOXZ/gCqHd8zVqFf8ScuwWAAtxbXTsMZKf25/sDa1YfqpVrI
	 Ls9qDs4MsSIF4Fp7SmUZbM9y2nlbGUrih7YK4CGBl7CNMO1+g9ALe5JeI0jPi0u2e/NAx
	 dezrcuZuu+4pTyhXKApiHODEWwCvUf8fALyxAq7Kn5bgkhy/rGfs+WO6rtDJh2QdpoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOpZ7510;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA5BF606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOpZ7510
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B90DF1F0092B;
	Tue,  8 Dec 2026 16:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746047;
	bh=RQKksPk7otU7sh2Okxo3YDdet7hU1yw+8QQ9WKEgt/8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aOpZ75101UIHh7UnsZeRoUnRREGX6NhpscltzVcDRbXR2UtEJb6Lf6fls3L0p7KPk
	 nOiaxWhv7pAu1C6AwvN1yVI429jc+NlgUdKSBTiP5mVl/MFcBJHrB9VfZ2nCdT/BSL
	 I9qT+MDe+oMsTP8sIYyriYUwSkvvdO7ePgz05JNz/lZCvbNCWZVzpSR36nxLIFftIB
	 KU9wyQlwMFaJQ9Fu5TqkH38MhTGRkjtmj2faN5tU+zqPEdnGWuBJ4L1RQRpjvqRLFe
	 Bge15WNCC7OMEWTq4EUSPH2omxqAeuFERlS5JTI7+fSoJxksyNk1ZdtbxfSEyZpeZV
	 c+Ktf3hnU7PKA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Willem de Bruijn <willemb@google.com>,
	Hassan Sultan <hassansultan@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] net: gso: fall back to skb_segment when fraglist cannot satisfy checksum
Date: Tue,  8 Dec 2026 11:07:25 -0500
Message-ID: <20261208160701.2749414-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120700-hacked-flaccid-311d@gregkh>
References: <2026120700-hacked-flaccid-311d@gregkh>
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

From: Willem de Bruijn <willemb@google.com>

[ Upstream commit ab5b219a7340b0083fca4ea4d55409d126512856 ]

skb_segment_list() keeps the original headers and checksum state of the
frag_list members. It ignores the checksum features and does not set up
the SKB_GSO_CB() checksum state. This breaks:

1. Outer tunnel checksums. __skb_udp_tunnel_segment() and
   gre_gso_segment() compute these with gso_make_checksum(), which
   reads stale SKB_GSO_CB() state, and needs an inner payload sum that
   skb_segment_list() does not compute.

2. CHECKSUM_PARTIAL packets, e.g., from veth or tun, sent to a device
   without checksum offload. Unlike skb_segment(), skb_segment_list()
   does not resolve these.

Extend the existing fallback to skb_segment() for modified geometry and
SKB_GSO_DODGY, from
commit 17bd3bd82f9f ("net: gso: fix tcp fraglist segmentation after pull
from frag_list"), to when:

- skb_tnl_header_len() is non-zero: UDP, GRE and MPLS tunnels (case 1).
- the features cannot checksum a CHECKSUM_PARTIAL packet (case 2).
- skb->encapsulation is set: encapsulations not seen by
  skb_tnl_header_len(). For example, ESP with xfrm offload in transport
  mode, as skb_segment_list() does not copy the ESP header and IV to
  the frag_list members. IPIP and SIT are excluded too, for simplicity.

Share this test between TCP and UDP in skb_gso_fraglist_ok().

This moves some correctly handled tunnel traffic to the slower
skb_segment(). Fraglist GRO is off by default.

Discovered through analysis by an LLM. Reproduced on an unmodified
kernel and verified with LLM-generated reproducers in virtme-ng.

Fixes: 9fd1ff5d2ac7 ("udp: Support UDP fraglist GRO/GSO.")
Fixes: bee88cd5bd83 ("net: add support for segmenting TCP fraglist GSO packets")
Cc: stable@vger.kernel.org
Reported-by: Hassan Sultan <hassansultan@google.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20261120044733.222627-3-willemdebruijn.kernel@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Placed skb_gso_fraglist_ok() next to can_checksum_protocol() because the dedicated GSO header is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/netdevice.h | 32 ++++++++++++++++++++++++++++++++
 net/ipv4/tcp_offload.c    |  5 ++---
 net/ipv4/udp_offload.c    |  5 +++--
 net/ipv6/tcpv6_offload.c  |  5 ++---
 4 files changed, 39 insertions(+), 8 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 5ef240eec4458..4c615043a5570 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -4871,6 +4871,38 @@ static inline bool can_checksum_protocol(netdev_features_t features,
 	}
 }
 
+/**
+ * skb_gso_fraglist_ok - test whether skb_segment_list() can segment an skb
+ * @skb: SKB_GSO_FRAGLIST skb to segment
+ * @features: features for the output path
+ * @hdrlen: transport header length
+ * @proto: network protocol, for checksum offload
+ *
+ * Return: false if the skb must be passed to the more general skb_segment().
+ */
+static inline bool skb_gso_fraglist_ok(const struct sk_buff *skb,
+				       netdev_features_t features,
+				       unsigned int hdrlen, __be16 proto)
+{
+	/* Geometry modified, e.g., by a pull from frag_list */
+	if (skb_pagelen(skb) - hdrlen != skb_shinfo(skb)->gso_size)
+		return false;
+
+	if (skb_shinfo(skb)->gso_type & SKB_GSO_DODGY)
+		return false;
+
+	/* Tunnel headers and outer checksums are not rebuilt */
+	if (skb->encapsulation || skb_tnl_header_len(skb))
+		return false;
+
+	/* Checksums are not resolved in software */
+	if (skb->ip_summed == CHECKSUM_PARTIAL &&
+	    !can_checksum_protocol(features, proto))
+		return false;
+
+	return true;
+}
+
 #ifdef CONFIG_BUG
 void netdev_rx_csum_fault(struct net_device *dev, struct sk_buff *skb);
 #else
diff --git a/net/ipv4/tcp_offload.c b/net/ipv4/tcp_offload.c
index f21a35019ae45..bb5d1e298ef4a 100644
--- a/net/ipv4/tcp_offload.c
+++ b/net/ipv4/tcp_offload.c
@@ -104,11 +104,10 @@ static struct sk_buff *tcp4_gso_segment(struct sk_buff *skb,
 		return ERR_PTR(-EINVAL);
 
 	if (skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST) {
-		struct tcphdr *th = tcp_hdr(skb);
 		int err;
 
-		if ((skb_pagelen(skb) - th->doff * 4 == skb_shinfo(skb)->gso_size) &&
-		    !(skb_shinfo(skb)->gso_type & SKB_GSO_DODGY))
+		if (skb_gso_fraglist_ok(skb, features, tcp_hdrlen(skb),
+					htons(ETH_P_IP)))
 			return __tcp4_gso_segment_list(skb, features);
 
 		err = skb_cow_head(skb, 0);
diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index 0197156ca406e..5d603ca808c67 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -357,8 +357,9 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 		 * the frag_list skbs still have the IP family we segment for,
 		 * as their network headers are not rebuilt.
 		 */
-		if ((skb_pagelen(gso_skb) - sizeof(*uh) == skb_shinfo(gso_skb)->gso_size) &&
-		    !(skb_shinfo(gso_skb)->gso_type & SKB_GSO_DODGY) &&
+		if (skb_gso_fraglist_ok(gso_skb, features, sizeof(*uh),
+					is_ipv6 ? htons(ETH_P_IPV6) :
+						  htons(ETH_P_IP)) &&
 		    ip_hdr(skb_shinfo(gso_skb)->frag_list)->version == (is_ipv6 ? 6 : 4))
 			return __udp_gso_segment_list(gso_skb, features, is_ipv6);
 
diff --git a/net/ipv6/tcpv6_offload.c b/net/ipv6/tcpv6_offload.c
index e47880625bde6..feaad80382744 100644
--- a/net/ipv6/tcpv6_offload.c
+++ b/net/ipv6/tcpv6_offload.c
@@ -106,11 +106,10 @@ static struct sk_buff *tcp6_gso_segment(struct sk_buff *skb,
 		return ERR_PTR(-EINVAL);
 
 	if (skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST) {
-		struct tcphdr *th = tcp_hdr(skb);
 		int err;
 
-		if ((skb_pagelen(skb) - th->doff * 4 == skb_shinfo(skb)->gso_size) &&
-		    !(skb_shinfo(skb)->gso_type & SKB_GSO_DODGY))
+		if (skb_gso_fraglist_ok(skb, features, tcp_hdrlen(skb),
+					htons(ETH_P_IPV6)))
 			return __tcp6_gso_segment_list(skb, features);
 
 		err = skb_cow_head(skb, 0);
-- 
2.53.0

