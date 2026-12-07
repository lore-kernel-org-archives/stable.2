Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679418;
	b=EzXaVREJaXNmInOaVawTmq7I+tnU/eGIhttPnbuVo3uPP+ahRk9vEPssSzPeA259UA5D
	 oMY2P6yJ/DTYf1phkpmWsKKeOCtAHoQj3dlWCB5ZzBSIC1o+AcsZAhjJcmB6E4dFM8/dt
	 zWMew7Fva8KQxYHm9yx7KNr944EAlp12g0+2jsSNolmGPl3X5g/pRwh8+2QvKc9wU4gRo
	 5NL3EUUUuK30IJQKYz13Bac+ebNDHc59o0MnfftEwWf+/N2XVvnhSuCgRHFku5ECvFQ3d
	 1l5HJNJhHTlORvOH/TO3QqHp6gcWF5TLux4rD4iQCePwPsZtbEQNlzGRVLk2E/qKtRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DhGYNURhU5jNGwa7YbDPE1zA2cW1jeqUepcFNPHqar8=;
	b=gl/P3uA+nDrOLSEw9LWjxljk0QF8iKg4CyXCA+l7W0fO5CUiCRNSKq5EBHaSDx0aKGWe
	 fB4z0T+QBs+iDJsRrGlRHj/+kro+qwlsXKT+7CP1IAtLwOTlvHnU7T+Vud5r/Obg83Xz6
	 6fi7YXyqoHIgzpabB0NqG0rnTP+/THFb+TZAeWLHciq7l/AKsGkQ31bry6R8jeUV1il+k
	 dISaBiknu5Iq/APt+glx8JgIE9PZuNNJNb2PtDwvthRhqhDkMO/QwW+MqM4uY6g22K8TI
	 6CubnhO3xgaY0dEBobxuLHpnzfOwGToB9cTsh9RhbZerxNKaCTVRYrB05Ro8RwcQTwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P7x3olV9;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B52606A680
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 21:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B52606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P7x3olV9
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso10043475e9.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 13:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679417; x=1797284217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DhGYNURhU5jNGwa7YbDPE1zA2cW1jeqUepcFNPHqar8=;
        b=P7x3olV9vhY1zdQy5gnvToXHPoUs8xmwNNTMGYpiKif97YXQELqpmH5c9aZOSOHIHm
         BMTCTTh9W+JJGdDwBTfpFsZ5OtOQWpqryBWU2EH5MFINeaMl7vRquhiLgSi5XXcxCqB9
         Eu6oTTF1mjZ6cw+dtjtcLrYa9CAox2LZgy7tisHwbJecIGVW/rZPiFqqZpvhBux402pr
         2XMD4RWTWSqL5B/y2oGw29gK0Y++yp71pGfZyGDs1rMo8gfom32I4PCVmp88Bkm400wD
         GyqJl/uiWedY4JehkEbcuiDfeJdISnkffezwJEK3ZS0CUlykOf0I3qrQl9yu06W+d7tU
         poFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679417; x=1797284217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DhGYNURhU5jNGwa7YbDPE1zA2cW1jeqUepcFNPHqar8=;
        b=YuAv4nIKvjBWFtULIdbsEXLayqlGD3Wjkr6xEzwQJOQ+yRop/RHq2zy/byPXfhzLt7
         Mpn77Tnn/Q+U422KMYsu/Npmp9allCtsyaXYDq+vlFZfHgUjH1izkIeRZbVx8btSwtbc
         7l4eCxNTWZgufWP/DPIzRDenjUzZtmIUicLDJSiyVO6CLJmCVKW1zmpB2nWmyr0wi2Cv
         ak5alV6wHZq6Hd5Uime6NxLT3NSologB9fofG7Nk2FJaHidZjZxKirDb0xCT0VmEDh72
         xwoSjhOwnSdqCZ85wIiwGqZ6upDPDCEET/H5NVbSdXQnr/2sCxG929hfyaLknjQdlsRA
         1e+A==
X-Forwarded-Encrypted: i=1; AL+hErFII6gXSi2bHqAJDDv8winyTdrx18kwdDOttvcbOcliOm2N1Qdfpy1vHtnP3YRA8ElbL8jfWlM=@vger.kernel.org
X-Gm-Message-State: APuU4Z80vP7sTruwPK1rBs2JHbl/v6Pxm/s7BCd93k+Yg6UFWgBsFlK+
	4PwA3u4uAqHxIUdZWKEUB3QJOxVTD6+HK/UcO2w1oaWRVYxuD9POgQx+
X-Gm-Gg: AZFdTZfsgIv6vtFCr+vbJb8XrLU4PbeRFmfqpBt3lsiaLFQzh4DBKM50v/J0kZ6oLOR
	X3hd8DkXtPFZs5tUdMfEMSo647HX5+cZbi/7XDXHusbAh74gTYLodkcEuerxn3283zrIOB4iK9t
	XRbcSVQ0GB4kZXnfEGQ6eqgQQlq+3SoJ4jXq68fAHvet1QL2UhzOYb6SQCZGY+RI53o2BmTU9wv
	sPoYsfTFFmHpKahIimYrHQ6P0+5gmcF1qOOqOfddzyIgCQbR0UUvovWppzuwEWoQ80PCvCuPM77
	FeyG/fpJMfBCfRsBMp9ZDT4/v83/U5Wd4As3hWV3GwkIsetbTn0tfrK6iduSBiATXUcY5PuZNl/
	i80y6AKV0rG+EzzMkjxEPz0q6SMrMMeaKknv0JMSsjpDyZo5SUplW9rt4I7QQFXgx6o23TYUctR
	DoLfLj4gIXC3MT9e9uH6LqDFyrhTUMy0mknNO+TS8BlODlFEI03SuT2vVPL5EFVAO//RlHKBvae
	e/U/idC1FeWb3CMEL6IIXqmsmNBYUJvjtbKNRaBzfuq7VurgS3ylnLGcHUxyGnmKR2NSYGlX0zx
	Jl3jl8j3a/Mlk4hLZHYjDXhxZmTwsW2DsGHE/tkhQz6zC6dEILw5aGDbk0+PzjJxmbbI5q/tfhV
	vZyH074RjltVjYW4iB+GBChMtyaaEbLsZREEaadLUP7EhdQIZXWrz/Qr1Hn5zMvwivKU7H/w2YI
	BUiJl1+Q==
X-Received: by 2002:a05:600c:3f18:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bbf10a980fmr173602305e9.2.1796679416455;
        Mon, 07 Dec 2026 13:36:56 -0800 (PST)
Received: from L-022584.energy.envision.com (dynamic-077-012-155-244.77.12.pool.telefonica.de. [77.12.155.244])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06b4de3asm17951305e9.0.2026.12.07.13.36.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:36:56 -0800 (PST)
From: Xin Xie <xiexinet@gmail.com>
To: netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	shuah@kernel.org,
	kees@kernel.org,
	petr.wozniak@gmail.com,
	qingfang.deng@linux.dev,
	fmaurer@redhat.com,
	luka.gejak@linux.dev,
	bigeasy@linutronix.de,
	xiaoliang.yang_1@nxp.com,
	skhawaja@google.com,
	liuhangbin@gmail.com,
	stable@vger.kernel.org,
	sdf.kernel@gmail.com,
	xiexinet@gmail.com,
	lukma@denx.de,
	fmancera@suse.de,
	danishanwar@ti.com,
	richardcochran@gmail.com
Subject: [PATCH net v11 1/3] net: hsr: segment GSO before per-frame forwarding
Date: Mon,  7 Dec 2026 22:36:49 +0100
Message-ID: <20261207213652.1989-2-xiexinet@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207213652.1989-1-xiexinet@gmail.com>
References: <20261207213652.1989-1-xiexinet@gmail.com>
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

HSR and PRP tag and de-duplicate each wire frame separately. A GSO
super-packet reaching the forwarding path hides several wire frames,
which cannot be tagged or numbered per frame. Such skbs come from GRO
on a member, or from a container or VM attached through veth, tap or
virtio to a software RedBox.

Add one forwarding entry, hsr_forward_input(), for master TX and for
frames received on any port. It segments GSO input outside seqnr_lock,
and each segment then takes the per-frame forwarding and local delivery
path of its entry port. Frames from master TX and interlink RX are
numbered locally and submitted under the lock one at a time, as before;
the lock is now taken in hsr_forward_frame() instead of in the callers.
LAN A/B input is not numbered locally and takes no lock.

Classify by the effective inner protocol with the core's bounded VLAN
decoder (802.1Q, 802.1AD, nested or accelerated). Drop aggregates with
inner HSR/PRP or undecodable headers, and IPv4 or IPv6 aggregates whose
nonzero IP length ends before the skb does, since the trailing bytes
would become segment payload. GSO_PARTIAL and zero IP lengths are left
to the segmenter. Aggregates with unreadable fragments, for example
device memory, are left whole, because segmenting them here would have
to copy payload that cannot be read; they are not checked and take the
per-frame path as before, so locally destined ones are still delivered.
An aggregate that hsr_forward_input() drops is counted once on the
entry device in the core per-CPU drop counters. Segmentation writes the
control block, the headers and the L4 checksum, so a still-shared input
is unshared first, and a head still shared with a clone, for example
from a packet socket, is copied.

Older HSR and PRP senders can pass a whole GSO skb with one tag or one
RCT, for example over tap or virtio. When the checks above recognize
such an aggregate, it is now dropped, even if locally destined, instead
of being delivered. They recognize the tag, and the RCT only behind an
IPv4 or IPv6 datagram with a nonzero length outside GSO_PARTIAL; they
do not look at aggregates with unreadable fragments.

Remove the NETIF_F_GSO_MASK types from the master's hw_features so the
core segments local traffic before ndo_start_xmit(). This also holds
over ports with HSR tag insertion offload, at some cost in performance.

Fixes: f421436a591d ("net/hsr: Add support for the High-availability Seamless Redundancy protocol (HSRv0)")
Signed-off-by: Xin Xie <xiexinet@gmail.com>
---
Integration with net-next: Sebastian's pending series "hsr: Allow to
send packets on specific port and pass the timestamp" (v14) changes
hsr_forward_skb() to take the requested TX port and a has_hsr_header
flag, and keeps seqnr_lock in hsr_dev_xmit() and in the interlink path
of hsr_handle_frame(). With both series:
- keep his PTP header parsing in hsr_dev_xmit(), then call
  hsr_forward_input(skb, master, req_tx_port, has_hsr_header) without
  taking seqnr_lock there;
- call hsr_forward_input(skb, port, HSR_PT_NONE, false) from
  hsr_handle_frame(), without the interlink lock;
- add both arguments to hsr_forward_input() and hsr_forward_frame()
  and pass them down on every path: a non-GSO skb, an aggregate with
  unreadable fragments and each segment;
- keep both include sets in hsr_forward.c.
A frame with the PTP header is not GSO and takes the single-frame path
under the lock, as in his series. A readable GSO input with the header
is classified after the pull: with an HSR header it is dropped like any
inner HSR/PRP aggregate, otherwise each segment keeps req_tx_port.
Checked: on net-next a16891a6c2f7 with his v14 applied, this series with
the resolution builds without warnings, and on a lockdep kernel
hsr_ptp.sh, the two tests of patch 3 and the existing hsr selftests
pass.

 net/hsr/hsr_device.c  |   6 +-
 net/hsr/hsr_forward.c | 162 ++++++++++++++++++++++++++++++++++++++++++
 net/hsr/hsr_forward.h |   1 +
 net/hsr/hsr_slave.c   |  12 ++--
 4 files changed, 169 insertions(+), 12 deletions(-)

diff --git a/net/hsr/hsr_device.c b/net/hsr/hsr_device.c
index fc512204600c..2521a72280ac 100644
--- a/net/hsr/hsr_device.c
+++ b/net/hsr/hsr_device.c
@@ -232,9 +232,7 @@ static netdev_tx_t hsr_dev_xmit(struct sk_buff *skb, struct net_device *dev)
 		skb->dev = master->dev;
 		skb_reset_mac_header(skb);
 		skb_reset_mac_len(skb);
-		spin_lock_bh(&hsr->seqnr_lock);
-		hsr_forward_skb(skb, master);
-		spin_unlock_bh(&hsr->seqnr_lock);
+		hsr_forward_input(skb, master);
 	} else {
 		dev_core_stats_tx_dropped_inc(dev);
 		dev_kfree_skb_any(skb);
@@ -686,7 +684,7 @@ void hsr_dev_setup(struct net_device *dev)
 	dev->needs_free_netdev = true;
 
 	dev->hw_features = NETIF_F_SG | NETIF_F_FRAGLIST | NETIF_F_HIGHDMA |
-			   NETIF_F_GSO_MASK | NETIF_F_HW_CSUM |
+			   NETIF_F_HW_CSUM |
 			   NETIF_F_HW_VLAN_CTAG_TX |
 			   NETIF_F_HW_VLAN_CTAG_FILTER;
 
diff --git a/net/hsr/hsr_forward.c b/net/hsr/hsr_forward.c
index 44f6d9c83180..de820b8e2100 100644
--- a/net/hsr/hsr_forward.c
+++ b/net/hsr/hsr_forward.c
@@ -12,6 +12,9 @@
 #include <linux/skbuff.h>
 #include <linux/etherdevice.h>
 #include <linux/if_vlan.h>
+#include <linux/ip.h>
+#include <linux/ipv6.h>
+#include <net/gso.h>
 #include "hsr_main.h"
 #include "hsr_framereg.h"
 
@@ -794,3 +797,162 @@ void hsr_forward_skb(struct sk_buff *skb, struct hsr_port *port)
 	port->dev->stats.tx_dropped++;
 	kfree_skb(skb);
 }
+
+/* Master TX and interlink RX are numbered locally: number and submit
+ * one frame at a time under seqnr_lock, as before. LAN A/B input
+ * is not numbered here and needs no lock.
+ */
+static void hsr_forward_frame(struct sk_buff *skb, struct hsr_port *port)
+{
+	struct hsr_priv *hsr = port->hsr;
+	bool numbered = port->type == HSR_PT_MASTER ||
+			port->type == HSR_PT_INTERLINK;
+
+	if (numbered)
+		spin_lock_bh(&hsr->seqnr_lock);
+	hsr_forward_skb(skb, port);
+	if (numbered)
+		spin_unlock_bh(&hsr->seqnr_lock);
+}
+
+/* One count per rejected GSO input on its entry device. */
+static void hsr_gso_drop_stat(struct hsr_port *port)
+{
+	if (port->type == HSR_PT_MASTER)
+		dev_core_stats_tx_dropped_inc(port->dev);
+	else
+		dev_core_stats_rx_dropped_inc(port->dev);
+}
+
+/* Return the inner EtherType using the core's bounded 802.1Q/802.1AD
+ * decoder. An accelerated outer tag is metadata, not frame bytes.
+ */
+static __be16 hsr_gso_effective_proto(const struct sk_buff *skb, int *l3off)
+{
+	struct ethhdr eh;
+	const struct ethhdr *eth;
+
+	if (skb_vlan_tag_present(skb) &&
+	    !eth_type_vlan(skb->vlan_proto))
+		return 0;
+
+	eth = skb_header_pointer(skb, 0, sizeof(eh), &eh);
+	if (!eth)
+		return 0;
+
+	return __vlan_get_protocol(skb, eth->h_proto, l3off);
+}
+
+/* Bytes beyond the IP datagram must not become segment payload. Older
+ * PRP senders can append an RCT to a whole GSO skb. Zero IP lengths and
+ * GSO_PARTIAL headers do not provide the full aggregate length here.
+ */
+static bool hsr_gso_trailing_data(const struct sk_buff *skb, __be16 proto,
+				  int l3off)
+{
+	unsigned int l3len;
+
+	if (skb_shinfo(skb)->gso_type & SKB_GSO_PARTIAL)
+		return false;
+
+	if (proto == htons(ETH_P_IP)) {
+		struct iphdr buffer;
+		const struct iphdr *iph;
+
+		iph = skb_header_pointer(skb, l3off, sizeof(buffer), &buffer);
+		if (!iph)
+			return true;
+		l3len = ntohs(iph->tot_len);
+	} else if (proto == htons(ETH_P_IPV6)) {
+		struct ipv6hdr buffer;
+		const struct ipv6hdr *ip6h;
+
+		ip6h = skb_header_pointer(skb, l3off, sizeof(buffer), &buffer);
+		if (!ip6h)
+			return true;
+		l3len = ntohs(ip6h->payload_len);
+		if (l3len)
+			l3len += sizeof(*ip6h);
+	} else {
+		return false;
+	}
+
+	return l3len && l3off + l3len < skb->len;
+}
+
+/* Unfold GSO super-packets before per-frame processing so that each
+ * wire frame gets its own HSR tag or PRP RCT and sequence number.
+ * Segmentation runs outside seqnr_lock; each segment then takes the
+ * per-frame path of its entry port.
+ */
+void hsr_forward_input(struct sk_buff *skb, struct hsr_port *port)
+{
+	struct sk_buff *segs, *next;
+	__be16 proto;
+	int l3off;
+
+	if (likely(!skb_is_gso(skb))) {
+		hsr_forward_frame(skb, port);
+		return;
+	}
+
+	/* Segmenting an aggregate with unreadable fragments here would
+	 * have to copy payload that cannot be read. Pass it on whole:
+	 * HSR's local delivery does not read the payload, a PRP copy
+	 * that needs a software RCT cannot be made, and egress is left
+	 * to the core transmit path.
+	 */
+	if (!skb_frags_readable(skb)) {
+		hsr_forward_frame(skb, port);
+		return;
+	}
+
+	/* The gate is content-based, not port-based. An aggregate
+	 * whose effective protocol is ETH_P_HSR or ETH_P_PRP cannot be
+	 * segmented safely and is dropped, as is any skb whose headers
+	 * cannot be read. Ordinary VLAN GSO (802.1Q/802.1AD at any
+	 * reachable tag depth, accelerated or in-band) is classified to
+	 * its inner protocol through the core VLAN decoder and segmented
+	 * like plain input. With NETIF_F_HW_HSR_TAG_RM the lower has
+	 * already stripped the tag, so such aggregates arrive plain.
+	 */
+	proto = hsr_gso_effective_proto(skb, &l3off);
+	if (!proto)
+		goto drop;
+	if (proto == htons(ETH_P_HSR) || proto == htons(ETH_P_PRP))
+		goto drop;
+	if (hsr_gso_trailing_data(skb, proto, l3off))
+		goto drop;
+
+	/* Segmentation writes skb->cb, header metadata and the L4
+	 * checksum in the head: work on a private skb if the input is
+	 * still shared, and on a private head if a clone (for example
+	 * from a packet socket) still shares it.
+	 */
+	skb = skb_share_check(skb, GFP_ATOMIC);
+	if (!skb) {
+		hsr_gso_drop_stat(port);
+		return;
+	}
+	if (skb_cow_head(skb, 0))
+		goto drop;
+
+	/* features = 0 requests full software segmentation into single
+	 * wire frames; tx_path is true only for locally generated
+	 * traffic on the master.
+	 */
+	segs = __skb_gso_segment(skb, 0, port->type == HSR_PT_MASTER, 0);
+	if (IS_ERR_OR_NULL(segs))
+		goto drop;
+
+	consume_skb(skb);
+	skb_list_walk_safe(segs, segs, next) {
+		skb_mark_not_on_list(segs);
+		hsr_forward_frame(segs, port);
+	}
+	return;
+
+drop:
+	hsr_gso_drop_stat(port);
+	kfree_skb(skb);
+}
diff --git a/net/hsr/hsr_forward.h b/net/hsr/hsr_forward.h
index 206636750b30..ec08c4330259 100644
--- a/net/hsr/hsr_forward.h
+++ b/net/hsr/hsr_forward.h
@@ -14,6 +14,7 @@
 #include "hsr_main.h"
 
 void hsr_forward_skb(struct sk_buff *skb, struct hsr_port *port);
+void hsr_forward_input(struct sk_buff *skb, struct hsr_port *port);
 struct sk_buff *prp_create_tagged_frame(struct hsr_frame_info *frame,
 					struct hsr_port *port);
 struct sk_buff *hsr_create_tagged_frame(struct hsr_frame_info *frame,
diff --git a/net/hsr/hsr_slave.c b/net/hsr/hsr_slave.c
index a546f70f9cc8..3611c820e9a5 100644
--- a/net/hsr/hsr_slave.c
+++ b/net/hsr/hsr_slave.c
@@ -74,15 +74,11 @@ static rx_handler_result_t hsr_handle_frame(struct sk_buff **pskb)
 	skb_reset_mac_len(skb);
 
 	/* Only the frames received over the interlink port will assign a
-	 * sequence number and require synchronisation vs other sender.
+	 * sequence number and require synchronisation vs other sender;
+	 * hsr_forward_input() takes seqnr_lock for them, one frame at a
+	 * time.
 	 */
-	if (port->type == HSR_PT_INTERLINK) {
-		spin_lock_bh(&hsr->seqnr_lock);
-		hsr_forward_skb(skb, port);
-		spin_unlock_bh(&hsr->seqnr_lock);
-	} else {
-		hsr_forward_skb(skb, port);
-	}
+	hsr_forward_input(skb, port);
 
 finish_consume:
 	return RX_HANDLER_CONSUMED;
-- 
2.53.0

