Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380820;
	b=U1IWVfVo6mfZGxgCZMwVrYDl7VGSCy/Vi4ZhryNp5abzFSkHD17OmivlyhAHhofW/XCu
	 It/hKeSPlSIuaLjNEDpGsEmu71//KqB0Gk2kTefrmY9X74xOX0b8cJZb8r/wzk1avA3HO
	 T7FepoUGEa+BfM7YTXguUV3j3/uCcF1U1meV2bQDMHmePB+7xF8DOgK6yhwol2nloszOE
	 U0aqXBeAs77A+gvFmEh0nv9X34S8UxLjvHRXS3gKi+6SIDmU+sQk0TmjZRWNVgZql23Cz
	 gXtkkP1PhCvh2ULz+aoGxuDCBX/wx2YdmDHlyneqsGaID+bDaWYLxaZu7sgQEZCr48w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380820;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SYAMW/tHuq/RMW7nSoiqdtfp7SIgMOVuPweF7a+Zt4g=;
	b=LbT/7250rB7oYe+3L8MnFost9pcMqvvQagPON0vzHyJkhrkzLGDBj2WoV+pdk0fruX96
	 vYm/8cpiJEqnEZdsRsHyZCf0sresn4i/Y+awT10tBJl3FqqnsL2mi6sptrawhacj2uOjh
	 r08AIcvIOZWrPdAtFhcCpsj+sMPYdn04fGzOf+8F3weuzgKWZ6uvKSMt08JelLuPTwXZu
	 3Vebnbp8nBty0fyZDOabM9sPHPJGk8chVVIPCc0OwSxIHU2405U0bQvroXkItrWTN6nOq
	 MDfu1hmK8TTx3CIDtDl6aIroM/RYTq/wUoQbePD51o26tOHyIFAa0GVWH6B6fXNEsVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxoYnCAr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDE2606A334
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LxoYnCAr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29E971F0156E;
	Wed, 16 Dec 2026 00:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380819;
	bh=SYAMW/tHuq/RMW7nSoiqdtfp7SIgMOVuPweF7a+Zt4g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LxoYnCArKPHD3uDmOrx4+GFlbc3owFPjQJslaephj1t8Wuoj6Pb8pzJinGF3TuusC
	 w10qCET1FaaXiD7lffgJEPDy6ECR4ULh/IiJ2d0DLpq/XW279vp1Va/ePJ5tkba/xS
	 UdHJfIOQFiYrLDnmeh9bRLnP9zGGOz0W85JpNmB2J4Cp2lu1zPgpi3QK7rWOprc4/x
	 TSHpN8SG1h6LSHmwctQAqnV3Dn5MSvfv4bkU2pPE1VUrziFSg7MhzjOFp/otaZhYGW
	 y9Ky7wR8lDOfL69XjCwC7kyHnBL9PS4FLe0it2n3LKeYkrb+R9MXIoV/ycLV2Io12p
	 P2b/rxtj2rwaQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jason Xing <kerneljasonxing@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] xsk: fill in header offsets for TX checksum offload
Date: Tue, 15 Dec 2026 19:26:58 -0500
Message-ID: <20261216002623.931386-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121527-dismount-willfully-b5f9@gregkh>
References: <2026121527-dismount-willfully-b5f9@gregkh>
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

From: Jason Xing <kerneljasonxing@gmail.com>

[ Upstream commit 67d7d9d30d976a1f72cdb993e1a19fedbcfc585e ]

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
[ sashal: applied the changes inline in __xsk_generic_xmit() because xsk_skb_sw_csum() is absent ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xdp/xsk.c | 77 +++++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 75 insertions(+), 2 deletions(-)

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 81211ed74a319..6c951b2286de5 100644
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
@@ -990,6 +996,11 @@ static int __xsk_generic_xmit(struct sock *sk)
 		goto out;
 
 	while (xskq_cons_peek_desc(xs->tx, &desc, xs->pool)) {
+		struct ethhdr eth_buf, *eth;
+		int csum_start, l4_proto;
+		int nhoff = ETH_HLEN;
+		__be16 proto;
+
 		if (max_batch-- == 0) {
 			err = -EAGAIN;
 			goto out;
@@ -1032,15 +1043,77 @@ static int __xsk_generic_xmit(struct sock *sk)
 			continue;
 		}
 
-		if (unlikely(xs->pool->tx_sw_csum &&
-			     skb->ip_summed == CHECKSUM_PARTIAL)) {
+		if (unlikely(skb->ip_summed != CHECKSUM_PARTIAL))
+			goto xmit;
+
+		if (unlikely(xs->pool->tx_sw_csum)) {
 			err = skb_checksum_help(skb);
 			if (unlikely(err)) {
 				xsk_drop_skb(skb);
 				goto out;
 			}
+			goto xmit;
+		}
+
+		if (unlikely(skb->dev->type != ARPHRD_ETHER))
+			goto xmit;
+
+		eth = skb_header_pointer(skb, 0, sizeof(*eth), &eth_buf);
+		if (unlikely(!eth))
+			goto xmit;
+
+		proto = eth->h_proto;
+		if (eth_type_vlan(proto)) {
+			proto = __vlan_get_protocol(skb, proto, &nhoff);
+			if (unlikely(!proto))
+				goto xmit;
 		}
 
+		csum_start = skb_checksum_start_offset(skb);
+
+		switch (proto) {
+		case htons(ETH_P_IP): {
+			struct iphdr ip_buf, *iph;
+
+			iph = skb_header_pointer(skb, nhoff, sizeof(*iph), &ip_buf);
+			if (!iph || iph->version != 4 || iph->ihl < 5 ||
+			    csum_start != nhoff + iph->ihl * 4)
+				goto xmit;
+			l4_proto = iph->protocol;
+			break;
+		}
+		case htons(ETH_P_IPV6): {
+			struct ipv6hdr ip6_buf, *ip6h;
+
+			ip6h = skb_header_pointer(skb, nhoff, sizeof(*ip6h), &ip6_buf);
+			if (!ip6h || ip6h->version != 6 ||
+			    csum_start != nhoff + (int)sizeof(*ip6h))
+				goto xmit;
+			l4_proto = ip6h->nexthdr;
+			break;
+		}
+		default:
+			goto xmit;
+		}
+
+		switch (l4_proto) {
+		case IPPROTO_TCP:
+			if (skb->csum_offset != offsetof(struct tcphdr, check))
+				goto xmit;
+			break;
+		case IPPROTO_UDP:
+			if (skb->csum_offset != offsetof(struct udphdr, check))
+				goto xmit;
+			break;
+		default:
+			goto xmit;
+		}
+
+		skb->protocol = eth->h_proto;
+		skb_set_network_header(skb, nhoff);
+		skb_set_transport_header(skb, csum_start);
+
+xmit:
 		err = __dev_direct_xmit(skb, xs->queue_id);
 		if  (err == NETDEV_TX_BUSY) {
 			/* Tell user-space to retry the send */
-- 
2.53.0

