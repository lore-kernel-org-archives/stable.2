Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896454;
	b=kZG3EM5yZErg2tXteW0daEtpOGd1WFvBj/KwociBZ/UKyxAEZT0rfgBBMRgsGM5lwCCb
	 6B7Mds4tq/JHm3p6y2AIn7gRs7CGCjCTuLZuSKrkKq8y6Bn9PDPwlmsfufktFbwe+3HUi
	 2H3TFMWcimoh7dSOCjlxQMvg93iMAfMM7DSbi36Q3Atu80hTfq1XwIBhUJpkB821GIcpy
	 QtATnelo5PU+NXgA7NIJpU+Ya8hEk2+4tToIg33GfBOXa2O7lNJF2wy8g5/6pvuFma/yS
	 SqtND4r0AUdIXsMH3eByZphrrwpyC3JVb1wt+PYDqY9oq1tBS7FqDqYXZhH0OS+q9+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896454;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6WzoCkT8zUqo4UHDlzCjH07NlrC54OjEGI1d2Ll02jA=;
	b=DT1Q6i4MccWR5mEQGORVK9rFr94nMRxIRKjj5bEH2WnAcePbKBxgax5BCNXqsb93F337
	 rlZMPN6Hyq47zAB9xfkSflXuwhmMhHtCVyobRqVe1TEEackhb3BNcoPtHkab1GxAeWqfS
	 9lhYM1nX4qTLPZACDrsTT38vCj7t0exvW2cS9rtnoV/dKThjrYlB9lGwQVp6s0Lb7ppPA
	 tY2JtentyvIFsNbPngEqOndQCkfgjoJ7um2+C8GmsdfW8445teqViCg3ieCdo04/SlPva
	 dU2+7OzoCsH3ja3QvU8gwklZTSEgGR+phdgGIIPaXVZVIuBg31Pjok9ssx6zsO2gt4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nIcd9ktd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F45606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nIcd9ktd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CBAD1F0092B;
	Thu, 10 Dec 2026 09:54:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896454;
	bh=6WzoCkT8zUqo4UHDlzCjH07NlrC54OjEGI1d2Ll02jA=;
	h=Subject:To:Cc:From:Date;
	b=nIcd9ktdpQ0Lt+sqLqr4eMh3DS3Y/N4S3EfvI5+kbNF2hMJ1Fj5YKKs06RPpCHJPj
	 k9ieKgjeMkm9oIOHBmZ1P+OVkQxfJ8KJau1+gpdCniFQ3E2KML1+BpMsJIxeTctA4Y
	 CSQLH0PuOInXbMGnRQZ/jIntNdawsWlfHLWKJ9u8=
Subject: FAILED: patch "[PATCH] netfilter: bridge: detach conntrack template on invalid IP" failed to apply to 6.1-stable tree
To: rakukuip@gmail.com,fw@strlen.de,pablo@netfilter.org,sashiko-bot@kernel.org,vega@nebusec.ai,weir@nebusec.ai
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:54:11 +0100
Message-ID: <2026121011-clatter-boondocks-3df7@gregkh>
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
git cherry-pick -x 75dc1bad7897766e722e1552e5408e2497d6be36
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121011-clatter-boondocks-3df7@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 75dc1bad7897766e722e1552e5408e2497d6be36 Mon Sep 17 00:00:00 2001
From: Luxiao Xu <rakukuip@gmail.com>
Date: Mon, 23 Nov 2026 11:11:01 +0800
Subject: [PATCH] netfilter: bridge: detach conntrack template on invalid IP
 frames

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

diff --git a/net/bridge/netfilter/nf_conntrack_bridge.c b/net/bridge/netfilter/nf_conntrack_bridge.c
index 8c83dc05114b..aa1e01213e84 100644
--- a/net/bridge/netfilter/nf_conntrack_bridge.c
+++ b/net/bridge/netfilter/nf_conntrack_bridge.c
@@ -257,28 +257,28 @@ static unsigned int nf_ct_bridge_pre(void *priv, struct sk_buff *skb,
 	switch (skb->protocol) {
 	case htons(ETH_P_IP):
 		if (!pskb_may_pull(skb, sizeof(struct iphdr)))
-			return NF_ACCEPT;
+			goto invalid;
 
 		len = skb_ip_totlen(skb);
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
 
 		len = sizeof(struct ipv6hdr) + skb_ipv6_payload_len(skb);
 		if (pskb_trim_rcsum(skb, len))
-			return NF_ACCEPT;
+			return NF_DROP;
 
 		if (nf_ct_br_ipv6_check(skb))
-			return NF_ACCEPT;
+			goto invalid;
 
 		bridge_state.pf = NFPROTO_IPV6;
 		ret = nf_ct_br_defrag6(skb, &bridge_state);
@@ -293,6 +293,10 @@ static unsigned int nf_ct_bridge_pre(void *priv, struct sk_buff *skb,
 		return ret;
 
 	return nf_conntrack_in(skb, &bridge_state);
+
+invalid:
+	nf_reset_ct(skb);
+	return NF_ACCEPT;
 }
 
 static unsigned int nf_ct_bridge_in(void *priv, struct sk_buff *skb,

