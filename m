Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916139;
	b=IZYoAbKtEQJ203uDpGMbpoipGlr5UV1bEz1RSVp618SPYUJQTA05Wfwz+zPuCbMlVm6u
	 DiV4zVDwYS3hSFFo2q3z+xiyodzOJwz4BWbi73Qx3Ppg+RVfxA9C70laIOW9C594PwTDs
	 aVfdO3Zq62PAkL+S5MTBbQQwbLQqQQRdGXLoUo/hLr1E2Zp/rqw0k9eOtWUvORG614j5P
	 kygbVWaXD5H/2sjzzZ9FOQH8CNBFnBQajm9vWi8RVaH9m8b+JtD8/pGo+UND1JWnnRAuw
	 NqwB6Tq3YPqptYSNY0KZuqCbuLw7SKn56yuh0v4+BZdrlADNCVj/+gJ8+aUOYGdj7OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916139;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SqEhs00Qrare2BlYWh71f7lMi6fWNyO9s9pLRwv4xks=;
	b=ILnIrfM7sww5PzqLSv/71kD3Xrn9FnCEWykHA48kbBeWc5c18yQxKOkaw1QoFENN3WL8
	 oU6eNyVld+3ZiHNyXcN8GVkfhSmFqHyNA6ngkhaZ9zIdNnF9CA5w/phVYt4jXIGCQEY07
	 IHDHRy0s9f6F08sg6UgWLrt8GVRzvr1WvfNK5lvaqfeJKZ+MDzxVO3jUzKOp/SPqvn4cF
	 RkhzHukpMYSOCALPd+AA2lDBWECOzed0dIVDyDGX5em22uDeh4GGIIsGFrrHSjTPeJrAB
	 MjzgxezXUTU3FVFBcazgTe1lzLZ0qoSJcm4xgGhpqb5AJr+2i6ov5vylCysqmd0tyuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlzTuSup;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD202606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlzTuSup
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95DB01F0092B;
	Thu, 10 Dec 2026 15:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916139;
	bh=SqEhs00Qrare2BlYWh71f7lMi6fWNyO9s9pLRwv4xks=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AlzTuSupeI7gtmQbBU2jVpPYGfqkeAtI7Aluh+cFgGT6VWlDkkd1Go0l+qUd/DCZF
	 NY2QGZQmiXECemkPBa84WHOm9nJCzCbAaGF+jRIt3OxfGTbdkadHcw5xBi1+vIHCbe
	 s+xZefrTjeRz6RrPKcLLWcVddCNeOvtymBbWiDSxKpRcnye0DMPQqlIGxaSHxrHuoV
	 RmetHyf69NrtNOzWrIaLZb/bbbvPkCLH2THCGqb1kBwJFy52NxzKn8hUU1yc/uKt6J
	 9DGBkxsQ8WVoP3kE8VoN9g2tvLQKmj9b4W1BtIipUMWjlxbZiurIAcktVaoeMucmT0
	 /n42X6oPUIetg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Luxiao Xu <rakukuip@gmail.com>,
	VEGA <vega@nebusec.ai>,
	Sashiko <sashiko-bot@kernel.org>,
	Ren Wei <weir@nebusec.ai>,
	Florian Westphal <fw@strlen.de>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] netfilter: bridge: detach conntrack template on invalid IP frames
Date: Thu, 10 Dec 2026 10:22:17 -0500
Message-ID: <20261210152208.3397002-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121011-clatter-boondocks-3df7@gregkh>
References: <2026121011-clatter-boondocks-3df7@gregkh>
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

From: Luxiao Xu <rakukuip@gmail.com>

[ Upstream commit 75dc1bad7897766e722e1552e5408e2497d6be36 ]

A bridge rule such as nftables `ct zone set` can attach a conntrack
template with IP_CT_NEW to an skb before nf_ct_bridge_pre() runs. When
a frame has an ETH_P_IP or ETH_P_IPV6 protocol, nf_ct_bridge_pre()
performs header pull, length trimming, and nf_ct_br_ip_check() /
nf_ct_br_ipv6_check() validation before invoking defragmentation and
nf_conntrack_in().

If any of those six checks fails, nf_ct_bridge_pre() returns NF_ACCEPT
immediately without passing the skb to nf_conntrack_in(), which would
normally clear skb->_nfct and drop the template reference on parse
failure. Because nft_ct_get_eval() evaluates NFT_CT_STATE from ct and
ctinfo before rejecting template objects, the retained template causes
malformed, truncated, or wrong-version IP frames to match `ct state new`
instead of `ct state invalid`.

Jump to a shared error path that calls nf_reset_ct(skb) before returning
NF_ACCEPT on all IPv4 and IPv6 header/length rejection paths so the
template reference is released and the frame is treated as invalid,
even on kernels without downstream template filtering in ct readers.

[ While at it, drop packet if pskb_trim_rcsum() fails, when memory is
  exhausted. --pablo ]

Fixes: 3c171f496ef5 ("netfilter: bridge: add connection tracking system")
Cc: stable@vger.kernel.org
Reported-by: VEGA <vega@nebusec.ai>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/3cf187b612fd78f8835fa9dad870326ce380f82f.1785479514.git.zhilinz@nebusec.ai
Signed-off-by: Luxiao Xu <rakukuip@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
Acked-by: Florian Westphal <fw@strlen.de>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bridge/netfilter/nf_conntrack_bridge.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/net/bridge/netfilter/nf_conntrack_bridge.c b/net/bridge/netfilter/nf_conntrack_bridge.c
index e73477f5a83d2..654c1cdab5610 100644
--- a/net/bridge/netfilter/nf_conntrack_bridge.c
+++ b/net/bridge/netfilter/nf_conntrack_bridge.c
@@ -258,28 +258,28 @@ static unsigned int nf_ct_bridge_pre(void *priv, struct sk_buff *skb,
 	switch (skb->protocol) {
 	case htons(ETH_P_IP):
 		if (!pskb_may_pull(skb, sizeof(struct iphdr)))
-			return NF_ACCEPT;
+			goto invalid;
 
 		len = ntohs(ip_hdr(skb)->tot_len);
 		if (pskb_trim_rcsum(skb, len))
-			return NF_ACCEPT;
+			return NF_DROP;
 
 		if (nf_ct_br_ip_check(skb))
-			return NF_ACCEPT;
+			goto invalid;
 
 		bridge_state.pf = NFPROTO_IPV4;
 		ret = nf_ct_br_defrag4(skb, &bridge_state);
 		break;
 	case htons(ETH_P_IPV6):
 		if (!pskb_may_pull(skb, sizeof(struct ipv6hdr)))
-			return NF_ACCEPT;
+			goto invalid;
 
 		len = sizeof(struct ipv6hdr) + ntohs(ipv6_hdr(skb)->payload_len);
 		if (pskb_trim_rcsum(skb, len))
-			return NF_ACCEPT;
+			return NF_DROP;
 
 		if (nf_ct_br_ipv6_check(skb))
-			return NF_ACCEPT;
+			goto invalid;
 
 		bridge_state.pf = NFPROTO_IPV6;
 		ret = nf_ct_br_defrag6(skb, &bridge_state);
@@ -294,6 +294,10 @@ static unsigned int nf_ct_bridge_pre(void *priv, struct sk_buff *skb,
 		return ret;
 
 	return nf_conntrack_in(skb, &bridge_state);
+
+invalid:
+	nf_reset_ct(skb);
+	return NF_ACCEPT;
 }
 
 static unsigned int nf_ct_bridge_in(void *priv, struct sk_buff *skb,
-- 
2.53.0

