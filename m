Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348206;
	b=gXr+eGxNFYTUKlJs1uBMG8Fm8gcGxySD4pFTLXjkB9dGy/pERedOn5t2zkWJk0m4wlwp
	 PRb07um1vyOVQGfJxMt2lHrIsOMifcdBsw9WhMc9GyB9zmIFMDsYrz/HBni2tsLwcLFdd
	 zPIZst+M2nMbsCtkXs1NcVhX6uANFCrKPcZjMeeVk6ce6oUUsikRSVdNBKL7yBQE9aIpf
	 UtNKE9tTD/0cTyrNF4dcIz6si4+xGJMeAkHAPnrMeqyRCITdi5TOwZ9VgP+iq2tMMLmZa
	 RFc0utvhC/pKiZ+mB4yN7JAuk5MG0YsJZ7CXZUli04TBvewkU2rys2qvRnWGTWS3G1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348206;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=N1NYxoFLsAV1Mj6ofR29emLlbI8hVNWdeMX2yJNWa4Y=;
	b=xuKOo+3AbFwMOHq1hqbf5UWsdTmTdsGMkM351MMgwV6BTvWiHNdEH4WXprs2UWj6zZh2
	 ZvegQA1/n6LQTNMgwlzOQxd8hHw+84cw1JPJRNVUl94WSfAqz0ehf8bzr4lxz7DUmskc5
	 rhfsQJRVz5IaCnV+bDMjWqMuvVVcRZqK9BxojJqkoJuCL1dXoZ/ms2VsAZ/8RbH1oVYvo
	 mvu7Pz/3xctg3n1jhPVan5gjRJY8i8SuqHfxuGiFiRovHROA13vcwuPD/TSIkvotk4l7P
	 2w3iVbe9zgOfJSssD6vD1fz70zEFKqPXs4+SRo+Wap8KNoWLZ00ZeVjlbrk9uKl26gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PCEexL6u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E79606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PCEexL6u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B70A1F00936;
	Tue, 15 Dec 2026 15:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797348206;
	bh=N1NYxoFLsAV1Mj6ofR29emLlbI8hVNWdeMX2yJNWa4Y=;
	h=Subject:To:Cc:From:Date;
	b=PCEexL6ulfgAYC+c2fLaqCKDIif3SkDTx/Hh79JHWdKElV3dmjNaQpidISI079D0u
	 huJbw+wnT3fGzZIYfmVoKychVzjeR39+VYrp8f0ixL2tUhuKDzFnFjXAPoCZWm8AZz
	 f0wggPmfcdsIkf4txVvXWvb6pHEGCye9jiV9xO+g=
Subject: FAILED: patch "[PATCH] xsk: fill in header offsets for TX checksum offload" failed to apply to 6.12-stable tree
To: kerneljasonxing@gmail.com,bjorn@kernel.org,maciej.fijalkowski@intel.com,pabeni@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:10:27 +0100
Message-ID: <2026121527-dismount-willfully-b5f9@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 67d7d9d30d976a1f72cdb993e1a19fedbcfc585e
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121527-dismount-willfully-b5f9@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 67d7d9d30d976a1f72cdb993e1a19fedbcfc585e Mon Sep 17 00:00:00 2001
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Tue, 1 Dec 2026 15:57:31 +0800
Subject: [PATCH] xsk: fill in header offsets for TX checksum offload
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An XDP_TXMD_FLAGS_CHECKSUM request is turned into an skb carrying
CHECKSUM_PARTIAL by xsk_skb_metadata() where csum_start/csum_offset/
ip_summed are set.

However skb->protocol stays 0, the offload never actually reaches
the hardware and checksum ends up being computed in software:
1. harmonize_features() strips the checksum features on devices.
2. ice_features_check() rejects the frame on NETIF_F_HW_CSUM capable ice.

The frame layout comes from user space, and request.csum_start is
already the offset of the L4 header from the start of the frame. It is
checked against the L3 header length found in the frame, and the L4
protocol has to be TCP or UDP with a matching csum_offset, so the
transport header is known exactly.

Only the L2 length has to be found, by parsing the Ethernet header and,
when present, the VLAN tag stack. skb_header_pointer() is used for that,
so it works for frames whose data is not in the linear part of the skb.

skb->protocol is set to the outer ethertype, as the rest of the stack does
for in-band VLAN tags, so skb_vlan_tagged() and vlan_features_check()
keep seeing the tags. can_checksum_protocol() and the drivers get the L3
type through vlan_get_protocol(). The mac header is anchored by the
previous commit ("net: reset the mac header in __dev_direct_xmit()").

A frame whose L2 header cannot be parsed, whose L3 type is not IPv4 or
IPv6, whose csum_start does not match the L3 header length, or whose L4
protocol and csum_offset disagree is left untouched, so
validate_xmit_skb() keeps deciding between hardware offload and software
checksum as before.

The patch is based on Maciej suggestion: 1) do not rely on mac header that
probe in AF_PACKET uses, 2) use skb_header_pointer and walk vlan tags to
inspect the accurate location of each field that existing drivers
possibly use.

[1]: https://lore.kernel.org/all/arKm5gCaERk6MaGA@boxer/

Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload support")
Cc: stable@vger.kernel.org # depends on "net: reset the mac header in __dev_direct_xmit()"
Suggested-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
Link: https://patch.msgid.link/20261201075731.36746-3-kerneljasonxing@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 48a835e53518..c01e7087020f 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -11,8 +11,14 @@
 
 #define pr_fmt(fmt) "AF_XDP: %s: " fmt, __func__
 
+#include <linux/if_arp.h>
+#include <linux/if_vlan.h>
 #include <linux/if_xdp.h>
 #include <linux/init.h>
+#include <linux/ip.h>
+#include <linux/ipv6.h>
+#include <linux/tcp.h>
+#include <linux/udp.h>
 #include <linux/sched/mm.h>
 #include <linux/sched/signal.h>
 #include <linux/sched/task.h>
@@ -1009,12 +1015,77 @@ static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
 	return 0;
 }
 
-static int xsk_skb_sw_csum(struct sk_buff *skb, struct xsk_buff_pool *pool)
+static int xsk_skb_csum(struct sk_buff *skb, struct xsk_buff_pool *pool)
 {
-	if (unlikely(pool->tx_sw_csum &&
-		     skb->ip_summed == CHECKSUM_PARTIAL))
+	struct ethhdr eth_buf, *eth;
+	int csum_start, l4_proto;
+	int nhoff = ETH_HLEN;
+	__be16 proto;
+
+	if (unlikely(skb->ip_summed != CHECKSUM_PARTIAL))
+		return 0;
+
+	if (unlikely(pool->tx_sw_csum))
 		return skb_checksum_help(skb);
 
+	if (unlikely(skb->dev->type != ARPHRD_ETHER))
+		return 0;
+
+	eth = skb_header_pointer(skb, 0, sizeof(*eth), &eth_buf);
+	if (unlikely(!eth))
+		return 0;
+
+	proto = eth->h_proto;
+	if (eth_type_vlan(proto)) {
+		proto = __vlan_get_protocol(skb, proto, &nhoff);
+		if (unlikely(!proto))
+			return 0;
+	}
+
+	csum_start = skb_checksum_start_offset(skb);
+
+	switch (proto) {
+	case htons(ETH_P_IP): {
+		struct iphdr ip_buf, *iph;
+
+		iph = skb_header_pointer(skb, nhoff, sizeof(*iph), &ip_buf);
+		if (!iph || iph->version != 4 || iph->ihl < 5 ||
+		    csum_start != nhoff + iph->ihl * 4)
+			return 0;
+		l4_proto = iph->protocol;
+		break;
+	}
+	case htons(ETH_P_IPV6): {
+		struct ipv6hdr ip6_buf, *ip6h;
+
+		ip6h = skb_header_pointer(skb, nhoff, sizeof(*ip6h), &ip6_buf);
+		if (!ip6h || ip6h->version != 6 ||
+		    csum_start != nhoff + (int)sizeof(*ip6h))
+			return 0;
+		l4_proto = ip6h->nexthdr;
+		break;
+	}
+	default:
+		return 0;
+	}
+
+	switch (l4_proto) {
+	case IPPROTO_TCP:
+		if (skb->csum_offset != offsetof(struct tcphdr, check))
+			return 0;
+		break;
+	case IPPROTO_UDP:
+		if (skb->csum_offset != offsetof(struct udphdr, check))
+			return 0;
+		break;
+	default:
+		return 0;
+	}
+
+	skb->protocol = eth->h_proto;
+	skb_set_network_header(skb, nhoff);
+	skb_set_transport_header(skb, csum_start);
+
 	return 0;
 }
 
@@ -1265,7 +1336,7 @@ static int __xsk_generic_xmit(struct sock *sk)
 			continue;
 		}
 
-		err = xsk_skb_sw_csum(skb, xs->pool);
+		err = xsk_skb_csum(skb, xs->pool);
 		if (unlikely(err)) {
 			xsk_drop_skb(skb);
 			goto out;

