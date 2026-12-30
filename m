Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655543;
	b=Anu+IEpo/mxrPV31Y1dU4YYcvSC71UpLt3KWIC9Birqrs3C8OqvvOug3pWNd6AdE7hVa
	 fUyFeypOq9q2MDpmQsEr3xus3eqPtw4w9slFazle/n+VRDKnnVWFnNkTF6X0P7cifGzmY
	 XaQFks9AB7TSQpogQVNhVXBiv1HtJZvi1pvLr8fbtwYgvS451x/cEedUF3YuMe6mEifWb
	 HBWyC6LGvB6L2IUhFoYbfsa3ZXSCWQP48/NIBDNC7gMvYIagtm5244AUUErhdKrK+yEcr
	 sp5BXp9PW72XM0C6dI29rh80wxQ8WQDKiyzkf14Gsv4o/8CSBQFTaPzW7FKMhR5aG3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mObxKzAv8xFk890jiCtfmPE2YjMAACcibnLPfYz18wU=;
	b=dLyN0ca2mWPMLT8TCoaZq+kO3rIad88qypHCh3m7ab9QEKPHFpz7IMpiJumAB2AkoyFD
	 agNiqJKKNXmcvr8SsjRxqZN+DHjQ7OH+7HxoH2rzMz8sgFT03MseusdoG5sunts9s47dv
	 FgYKmv3p6U074B2AHTdxoNa9Nw45oykdgWI3fwW/Uq9SJqbIGC06CjsDgtjYXC3QkB3lF
	 hO+e8l0ywM48EJ4YrjI6gDxsSe7MO3CWjQuglDBvcu6zXs/8b88f4C7YzvTDvlQ7BAm4j
	 lasxJRU6CCmAk7l5msm+zxEppNaZIY/Oqsp7PUC6RtCtP0HyVgytQcEhICl3ub7eTBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFdjkf+u;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A208606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 18:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A208606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BFdjkf+u
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so3347871b3a.2
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655543; x=1799260343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mObxKzAv8xFk890jiCtfmPE2YjMAACcibnLPfYz18wU=;
        b=BFdjkf+uxNLvtud/GoTHy5sRg+4pTdYofZuRHoJ1xoABYhSWCphKcjRZsoYSrYrKL4
         9ByGAsvlqfjAsbX2okNKXNRWCxbUnD6Uc/9ePVr+3bVFZ5qRSNgzsg0kBeplLidIX90R
         MZiny6J9oF6X1k7KCp0GoPTPkPreuv6Wsjq6SvNGr8LkD4f5rbq9kw6RmN8rqicYFQsB
         YfDBPLVqA0zaxqKWfe637cwS4Y21h++AG5n3HWNo8vcfAH/QtoehVWA34GjZdO0Ii9qK
         ZlnkJquUNRkGJxq0g6vkeB3DDs3jMt/M8TWuLW+Jy5geVfNZCV6ihSDu7kx0F1FBTt30
         XuRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655543; x=1799260343;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mObxKzAv8xFk890jiCtfmPE2YjMAACcibnLPfYz18wU=;
        b=BgqPKv6E1EfEvRv5kMStjZItCkxyy7tmpQG3JBwe8jUbDsAHzkGalNZZfHOr3JI457
         rpLoJMLldAuqjKompFsgqSu+UhyP8WKCE/+PCioVVrFFrigNyyHDYFHFmVO9EhBSjkvr
         y9Yok+w3EhM4cFlc0Ode1AzqDJa6utyL6nq3RVc6UDEpYyVGkUQsOi5SSzOEL89fe9Q8
         Xtm9yCeL6fCWZQ2lxtJhtAa6ZsHvg0e5h74v8i5UknNF1/YhXh0Gbfvugih08oNBCTot
         7oVYypngJFITplwfSSHDNcghX4bQ1eQiw5GHXHFrn0m/WXZx0Pac1blHjWRX6l+ePOve
         tSrQ==
X-Forwarded-Encrypted: i=1; AL+hErHtdJkjdO58a4oqwGrE9llAN2N7yqoGW0dblv5PI+QByYdDZ+Ncu1IRrWR8GCDMJMh3YoMFpas=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPeSs+vuqHo+7EJtzavPoQ0mGwSL58Ae929u5hvUi+/W+AsC9q
	QulucZhbfl6g0gfGpnNuNzdJu/UW+wLEy9Q6HXa3bTS5cBGKzBjhEwjnB4HKpIbn
X-Gm-Gg: AZFdTZcAs2urHCRzvxYNgF539v8INdkit6DxbPNFKIQPc8rhRuoeoTmYoxuFiGqGKQY
	T0hVhsaQaxYqZO0E8vWsMMn+1V5mI3L1jibXn2Wm+PuXD6AFAECpHoViqvqs8jCodfKIUej9Z3r
	KMgTR811k7BJbsARjDFNVGoebH5ERB0DCRubrztxiCVCMYrJBgzcQQJjxTOam2f2sDJfPjbFIjo
	9RtDdy1LHD311O6dpzfUkw4x8usEi3JqadLirilsS7v4jVCqAWH+adAVhMLXKjFpcNjtrupsB0T
	AjMZ70moKopM5f4qgH+Ibmks4hiCkzvAmwmm1lbsmuhxjfu9LYuDvABqlb3jOMS6TOpIHwEq0cz
	llrmZSm3JmGkaYv4ecNqdssAGE+rweDEmzfuKFl8nojD9XgLHud8yVxKwS7uxjs6fZ6qnn5Vcs3
	fic9O88wYkDsuF78mWIE2WP+7hlVds7JJZXWUhZAkVDz6eqQgDxPXQdufeexd4ivkLbfJn1Ua1w
	SpjhHazKNjLgyILYlH0lG+gZ+sUsd9dtLnwypT+Kp/bgwA+3b96h2jjEN+gcXyUipeEMXKyEqPE
	xKqeAHWZkg6za+4Yl6HySy2mErSPq3JZ/lcTMBydHWeeBygsSS/Q+JlTdPBsylc9
X-Received: by 2002:a05:6a00:4512:b0:8f2:28cf:b385 with SMTP id d2e1a72fcca58-8f274c09d11mr21581860b3a.8.1798655542617;
        Wed, 30 Dec 2026 10:32:22 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b2d0sm23885231b3a.15.2026.12.30.10.32.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:32:22 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>,
	Sean Tranchetti <sean.tranchetti@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Weber <kernel@phwe.de>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: qualcomm: rmnet: fix out-of-bounds write in uplink checksum offload
Date: Thu, 31 Dec 2026 03:32:16 +0900
Message-ID: <20261230183216.1237-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

With MAPv4 uplink checksum offload, rmnet inverts the transport checksum
field in the packet. It looks for the field behind the IP header, with the
header length from the packet, and does not check that the field is still
in the linear data. A packet from a tap device with a virtio_net_hdr can
have any header length, so rmnet can be made to invert two bytes in struct
skb_shared_info.

If that is nr_frags, it goes from 0 to 255, and skb_release_data() releases
whatever is in frags[], which is not initialized:

  BUG: kernel NULL pointer dereference, address: 0000000000000008
  RIP: 0010:skb_release_data+0xc8/0x200
   consume_skb
   dummy_xmit
   dev_hard_start_xmit
   __dev_queue_xmit
   rmnet_egress_handler
   rmnet_vnd_start_xmit
  Kernel panic - not syncing: Fatal exception in interrupt

An unprivileged user can do this in a user and network namespace, with
rmnet on top of a dummy device.

Use csum_start and csum_offset instead. For packets from the stack they
point to the same field. They can be odd if they come from user space, so
use the helpers for unaligned access.

They were checked when the checksum was requested, but the packet can be
trimmed after that. rmnet does this itself: it cuts a received packet to
the length in the MAP header and leaves ip_summed at CHECKSUM_PARTIAL. A
copy of that packet, for example from nftables dup, can have a buffer that
ends before csum_start. So also check that the field is in the linear data,
and drop the packet if it is not.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64 with KASAN,
not with Qualcomm hardware: the reproducer does not crash the kernel
anymore, a trimmed packet is dropped, and valid IPv4 and IPv6 packets with
TCP and UDP are sent as before.

Fixes: 5eb5f8608ef1 ("net: qualcomm: rmnet: Add support for TX checksum offload")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2:
 - Drop packets if the checksum field is not in the linear data. Philipp
   Weber found that csum_start can be behind the end of a packet that rmnet
   has trimmed, and the Sashiko review that a copy can then have a smaller
   buffer. Without this check, v1 could write further behind the buffer
   than the old code.
 - Use the helpers for unaligned access (Sashiko)
v1: https://lore.kernel.org/netdev/20261228121530.1107-1-sbfmt06@gmail.com/

Philipp has a fix for the trimming [1]. This patch works with and without
it, and both apply in any order.

[1] https://lore.kernel.org/netdev/20261229-rmnet-ingress-trim-v1-1-kernel@phwe.de/

 .../ethernet/qualcomm/rmnet/rmnet_handlers.c  | 17 +++++++--
 .../ethernet/qualcomm/rmnet/rmnet_map_data.c  | 35 ++++++-------------
 2 files changed, 25 insertions(+), 27 deletions(-)

diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c
index aa5523f4618..b1463a53246 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c
@@ -157,6 +157,17 @@ static int rmnet_map_egress_handler(struct sk_buff *skb,
 		csum_type = RMNET_FLAGS_EGRESS_MAP_CKSUMV5;
 	}
 
+	/* The checksum field can be cut off if the packet was trimmed after the
+	 * checksum was requested.
+	 */
+	if (csum_type && skb->ip_summed == CHECKSUM_PARTIAL) {
+		int offset = skb_checksum_start_offset(skb) + skb->csum_offset;
+
+		if (unlikely(offset < 0 ||
+			     offset + sizeof(__sum16) > skb_headlen(skb)))
+			return -EINVAL;
+	}
+
 	required_headroom += additional_header_len;
 
 	if (skb_cow_head(skb, required_headroom) < 0)
@@ -268,10 +279,10 @@ void rmnet_egress_handler(struct sk_buff *skb)
 		goto drop;
 
 	err = rmnet_map_egress_handler(skb, port, mux_id, orig_dev);
-	if (err == -ENOMEM)
-		goto drop;
-	else if (err == -EINPROGRESS)
+	if (err == -EINPROGRESS)
 		return;
+	else if (err)
+		goto drop;
 
 	rmnet_vnd_tx_fixup(skb, orig_dev);
 
diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c
index e4867e5829c..d86682f1b0d 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c
@@ -9,6 +9,7 @@
 #include <linux/ipv6.h>
 #include <net/ip6_checksum.h>
 #include <linux/bitfield.h>
+#include <linux/unaligned.h>
 #include "rmnet_config.h"
 #include "rmnet_map.h"
 #include "rmnet_private.h"
@@ -164,16 +165,16 @@ rmnet_map_ipv6_dl_csum_trailer(struct sk_buff *skb,
 }
 #endif
 
-static void rmnet_map_complement_ipv4_txporthdr_csum_field(struct iphdr *ip4h)
+/* The hardware wants the pseudo header checksum inverted. Don't look for it
+ * with the header length in the packet, that can point past the data.
+ */
+static void rmnet_map_complement_csum_field(struct sk_buff *skb, u8 protocol)
 {
-	void *txphdr;
-	u16 *csum;
-
-	txphdr = (void *)ip4h + ip4h->ihl * 4;
+	__sum16 *csum;
 
-	if (ip4h->protocol == IPPROTO_TCP || ip4h->protocol == IPPROTO_UDP) {
-		csum = (u16 *)rmnet_map_get_csum_field(ip4h->protocol, txphdr);
-		*csum = ~(*csum);
+	if (protocol == IPPROTO_TCP || protocol == IPPROTO_UDP) {
+		csum = (__sum16 *)(skb_checksum_start(skb) + skb->csum_offset);
+		put_unaligned(~get_unaligned(csum), csum);
 	}
 }
 
@@ -194,24 +195,10 @@ rmnet_map_ipv4_ul_csum_header(struct iphdr *iphdr,
 
 	skb->ip_summed = CHECKSUM_NONE;
 
-	rmnet_map_complement_ipv4_txporthdr_csum_field(iphdr);
+	rmnet_map_complement_csum_field(skb, iphdr->protocol);
 }
 
 #if IS_ENABLED(CONFIG_IPV6)
-static void
-rmnet_map_complement_ipv6_txporthdr_csum_field(struct ipv6hdr *ip6h)
-{
-	void *txphdr;
-	u16 *csum;
-
-	txphdr = ip6h + 1;
-
-	if (ip6h->nexthdr == IPPROTO_TCP || ip6h->nexthdr == IPPROTO_UDP) {
-		csum = (u16 *)rmnet_map_get_csum_field(ip6h->nexthdr, txphdr);
-		*csum = ~(*csum);
-	}
-}
-
 static void
 rmnet_map_ipv6_ul_csum_header(struct ipv6hdr *ipv6hdr,
 			      struct rmnet_map_ul_csum_header *ul_header,
@@ -229,7 +216,7 @@ rmnet_map_ipv6_ul_csum_header(struct ipv6hdr *ipv6hdr,
 
 	skb->ip_summed = CHECKSUM_NONE;
 
-	rmnet_map_complement_ipv6_txporthdr_csum_field(ipv6hdr);
+	rmnet_map_complement_csum_field(skb, ipv6hdr->nexthdr);
 }
 #else
 static void
-- 
2.43.0

