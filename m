Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520663;
	b=DXpRdJB8Wnep0LrRXg8tidf+YXWFPypvm0D8m8Mm7L1I8x7yjq41lT72RJw852ZjnxPZ
	 HV38NDm8um+742YHIxv4c4imLLXUbKsHYYnEMjCbG3//v05bjPuVGUyDgQVy0o/zv/xfN
	 SE8S6oDfhRHEa+0R+Zf/o4VoGxnc32zRqOjd0swBY13stovxfkotgmwwOm3ZH4OQVNIaL
	 LqNcUTfYOWbcO5UPleANj4yci5XPdm5ulehYH3IDEP/mPyEbf+PJWQ1EVpxohNAMX9ikp
	 cZEmnPZFJQrdpZwo/UuzwxC+bdDINKSHIcfyQq1Upa4KxXETbIZR6z33/xwRTwH7NiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Message-ID:In-Reply-To:References:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PuCF+gyj62EfOS2NGxDP4YDlqjLtaz7b9StIIOKIaEU=;
	b=wFjOAkvhWihiXmOSYJI7cwA+UCPzXLnWNOu36A3t7/+DlbM4uwVmeBG91M9EdQFc81FA
	 f/qaItF0O5V8KGkTQtKF6ljW/y7HQiA6971/+3lDj2WqkyxdqMceYDX3W+g1DAKa9jXFR
	 +IgIc0c14fTBCXeKuWgy7l3uQ/lGvzJ+cjR720HulTNLsGb8vvnxnMdeML5epSHYcRyXK
	 SvD+f9GBcUFZtRLnZc21khqN5HOCPDXBQoy9J1AoLs3SPZ/lcR3S9t+yEOMoKFf1mmmgq
	 PNThoPOBnz9TkW2+pgUpN38C8xnxCkXx5TtoUa9PG9Rf1ew9BzaTrvfKwWiX0f70BtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDCZoIVq;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B694606A334
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B694606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDCZoIVq
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f06ff94acfso5228735ad.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797520662; x=1798125462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PuCF+gyj62EfOS2NGxDP4YDlqjLtaz7b9StIIOKIaEU=;
        b=UDCZoIVqdBm0Qsrq327FCyZUMo8gxo592U05rVnlDnT4Qhsl7dLpn+fZFHa/7nVN/D
         LRb2DWn6YqC4m/5JAGhCLBLcT2VM7IeTLQlBURzPSxO+pQ8Pzhs3PsBC4i5eUehVCxlN
         n07ELqwrX4TfuqPy14PF8atdHKBPOJL2Gv8GBR2EYUR6FMOFqMQcO36+SDRq15XL59le
         Wp/bUy8VxXrYaeUy5uSbhaqsev3RtmnP6mK5yrJ/hT9Nd6mBvMuFJh+2wW983JtvDg1a
         FbBp79YmGOWnyXkcwa+oUVg5ao3P+9GIQdyZpaoiioB8VcdQSO0nJR0oLla+UHyZiJwj
         vmiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520662; x=1798125462;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PuCF+gyj62EfOS2NGxDP4YDlqjLtaz7b9StIIOKIaEU=;
        b=rW3Pfud0daeEYoZsepQ2M6RLyTGoU1Dvq2g21K89ADb+lCNbvmkla6CmFJImrFfQbh
         sFao30Kec41zEwsJR5uOwb6aV1sdjQmGWFT3Y56rTgy/vwBFDqChyM7qn9lAYPyarluD
         KVzodnqaXEMsk5usZwcyOGW7yl1D1AVQJaX8qAWKSRRGjOQaWzv4XityoPunNopaG+Sf
         +jXAXgOneUyqF6WmJWYr8M1UCRoyQGqO0PpA4sDBFv3WFcFeIck/RgSR8CRcj0rVBOgS
         8mWFG9OIHHOUd0r9zHVG0KNpPjRikN+J+5Dx5DArSjfVMf5maX34nuHQARFhlYxb/3ap
         vkkQ==
X-Forwarded-Encrypted: i=1; AL+hErG95ixlObM7m0Xqfm65AGqVjOa5rPo9K4GqNqGHTVu5zF3DfzEyQia9+4toaKvh/LmCzA0zJPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIZ4ZF0PmGXHvZA1qtoj/g20ksMyhbqLHZ4+IH/FYGrtwGB+Ti
	UsU2elQysOMNFfw5zhqkRHXR5986Dm6kbZ/1Qm/beJWVdjeHqXO0J+BS
X-Gm-Gg: AZFdTZdxNmsu7xTfuh4JgYhbKcqRGPOejdoWclbFwsU5gzskDWjg0KOXBduYF+3yc8O
	/dQHqz1Tw6K8BUUHk2PRz2HhIYmEgbvx8Iwge0Fbus0ydRSJXnGYu0Zw415ak1bQwlRB28s2DEF
	0QmFo1SJ052HYLNC4m39/m6GJkaoW8IKwMV/4FGIhpowH+E6WxkQDDAH7jrPWZFOqA0BtE2eNHN
	OFVV3UlWTK7OikenQIEjgjWCMwz/ch453mSrG9cJCfxtriSRSo/UOizDo69HIFdxvllbCkh/R2d
	8I+5hvCh9w7bbHC/5KBKtteMFvF6ArJZfiLRdkhUdNp2jSOepuBAg21b8Npc3wHgBz8HyXJ2ScJ
	X8bTqwvbWleAGytRq7eciqlX7rLY0TTKO0rVkEKcTodZnOAxlCEhjRQuM3UfNEDQgNt4p+WHwUv
	Re6cUMc741mULXfDinazkya/tLPa6vW+fZMOAyA5y0ODQqjrFUXeK3AXJOJTTKjMHMjGX09TR7G
	GMwHBwHDvAbo5+EshkMNuU8K0m/+kXG4563b/v1uiXsx9w4joQ6EFK8jt3IxTs7EeM5afVCvBWh
	kGO+9W6KO1EbPTzyh7gb+JuhbELUW6vPr3diVK0hG3gxlo9SGm+5H/s/XSj7ZyloA3rpBQy65jq
	qZ8Msfxed9rdq8Qn+bZWGtE8516pVSSU=
X-Received: by 2002:a17:903:324d:b0:2f0:3e48:8cdd with SMTP id d9443c01a7336-2f548c9bb86mr20023315ad.46.1797520662175;
        Thu, 17 Dec 2026 07:17:42 -0800 (PST)
Received: from patch.eml (n058152022226.netvigator.com. [58.152.22.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9cac2sm77365345ad.50.2026.12.17.07.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:17:41 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev@vger.kernel.org,
    linux-bluetooth@vger.kernel.org,
    linux-wpan@vger.kernel.org
Cc: Alexander Aring <alex.aring@gmail.com>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Simon Horman <horms@kernel.org>,
    Marcel Holtmann <marcel@holtmann.org>,
    Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
    Miquel Raynal <miquel.raynal@bootlin.com>,
    stable@vger.kernel.org,
    Vega <vega@nebusec.ai>,
    Ren Wei <weir@nebusec.ai>,
    xuyq21@lenovo.com
Date: Mon, 14 Dec 2026 11:44:34 +0800
Message-ID: <702a3867a84661386b85220a24eb45a0f0290076.1797519720.git.xuyuqiabc@gmail.com>
In-Reply-To: <cover.1797519720.git.xuyuqiabc@gmail.com>
References: <cover.1797519720.git.xuyuqiabc@gmail.com>
Subject: [PATCH net 1/1] 6lowpan: validate the headers used by IPHC
 compression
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

lowpan_header_compress() parses the IPv6 header and, after looking at
hdr->nexthdr, may take the NHC compression path.  Neither step checks
that the bytes exist inside the skb or lie in its linear area.

The NHC compress callback reads the transport header and
lowpan_nhc_do_compression() then pulls nhc->nexthdrlen bytes.  A frame
that carries only an IPv6 header, or that keeps its transport header in
a fragment, therefore has the callback read past the end of the linear
area, and the pull that follows is charged against bytes that do not
hold a transport header.  Measured with dynamic debug on a 40-byte IPv6
frame whose nexthdr is UDP and which carries no UDP header at all:
udp_compress() runs, logs "UDP header: can't compress", and encodes the
source port, destination port and checksum that it read past the end of
the frame.  The IPHC header for that frame is 41 bytes instead of the 35
bytes the inline nexthdr encoding needs.

The callback also trusts skb->transport_header:
lowpan_nhc_do_compression() only sets it when it equals the network
header.  AF_PACKET can already set it through PACKET_VNET_HDR with a
csum_start near the end of the frame, so checking only the network
offset lets udp_compress() read past the linear area.

Validate the IPv6 header with pskb_may_pull() before it is parsed, and
in lowpan_nhc_check_compression() require the transport header to be in
the linear area.  Both checks are relative to the network header, not to
skb->data: lowpan devices reserve hard_header_len bytes, so an AF_PACKET
SOCK_RAW frame reaches compression with a non-zero network offset.  Drop
that link header after validating the IPv6 header, so the pulls removing
the IPv6 and transport headers start at the network header instead of
removing the link header.  If the transport header is not linear, fall
back to the inline nexthdr encoding, which needs no transport bytes.
Check linearity with skb_headlen() instead of calling pskb_may_pull()
after hdr was taken: a pull there can move skb->head and leave hdr
dangling.  Set the transport header to the position directly after the
IPv6 header before calling the compress callback; that is the position
lowpan_nhc_check_compression() validated.

Both callers ignored the result, so a frame that failed compression was
still transmitted.  Propagate the error from the ieee802154 transmit path
and from the Bluetooth setup_header() path, and validate the IPv6 header
in the Bluetooth path before it dereferences it.  The ieee802154 caller
also subtracts the link header from the datagram size it reports before
compression, so the fragment header size and offsets describe the IPv6
datagram.  On the Bluetooth side this also means a frame that fails
compression is now dropped instead of being sent unmodified, which is
the intended behaviour but a change from before.

Fixes: 44331fe2aa0d ("IEEE802.15.4: 6LoWPAN basic support")
Fixes: 3bd5b958c2a2 ("6LoWPAN: UDP header compression")
Fixes: 8df8c56a5abc ("6lowpan: Moving generic compression code into 6lowpan_iphc.c")
Fixes: 18722c247023 ("Bluetooth: Enable 6LoWPAN support for BT LE devices")
Fixes: 36b3dd250dde ("Bluetooth: 6lowpan: Ensure header compression does not corrupt IPv6 header")
Fixes: 187625e18498 ("ieee802154: 6lowpan: remove tx full-size calc workaround")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Assisted-by: LLM
Signed-off-by: Yuqi Xu <xuyuqiabc@gmail.com>
Reviewed-by: Ren Wei <weir@nebusec.ai>
---
 net/6lowpan/iphc.c          | 12 ++++++++++++
 net/6lowpan/nhc.c           | 21 ++++++++++++++++-----
 net/bluetooth/6lowpan.c     |  8 +++++++-
 net/ieee802154/6lowpan/tx.c | 11 +++++++++--
 4 files changed, 44 insertions(+), 8 deletions(-)

diff --git a/net/6lowpan/iphc.c b/net/6lowpan/iphc.c
index 37eaff3f7b694..861e33574c7f7 100644
--- a/net/6lowpan/iphc.c
+++ b/net/6lowpan/iphc.c
@@ -1135,11 +1135,23 @@ int lowpan_header_compress(struct sk_buff *skb, const struct net_device *dev,
 	struct ipv6hdr *hdr;
 	u8 head[LOWPAN_IPHC_MAX_HC_BUF_LEN] = {};
 	struct lowpan_iphc_ctx *dci, *sci, dci_entry, sci_entry;
+	int network_offset = skb_network_offset(skb);
 	int ret, ipv6_daddr_type, ipv6_saddr_type;
 
 	if (skb->protocol != htons(ETH_P_IPV6))
 		return -EINVAL;
 
+	/* The IPHC encoder reads the whole IPv6 header. */
+	if (network_offset < 0 ||
+	    !pskb_may_pull(skb, network_offset + sizeof(struct ipv6hdr)))
+		return -EINVAL;
+
+	/* AF_PACKET SOCK_RAW leaves a link header ahead of the network
+	 * header.  Drop it so the pulls below start at the IPv6 header.
+	 */
+	if (network_offset)
+		skb_pull(skb, network_offset);
+
 	hdr = ipv6_hdr(skb);
 	hc_ptr = head + 2;
 
diff --git a/net/6lowpan/nhc.c b/net/6lowpan/nhc.c
index a4dde85664f2f..ddf5e3b1f1010 100644
--- a/net/6lowpan/nhc.c
+++ b/net/6lowpan/nhc.c
@@ -47,7 +47,16 @@ int lowpan_nhc_check_compression(struct sk_buff *skb,
 	spin_lock_bh(&lowpan_nhc_lock);
 
 	nhc = lowpan_nexthdr_nhcs[hdr->nexthdr];
-	if (!(nhc && nhc->compress))
+	/*
+	 * The compress callback reads the transport header at
+	 * skb_network_offset(skb) + sizeof(struct ipv6hdr), and the
+	 * transport header plus IPv6 header are pulled afterwards, so those
+	 * bytes need to be in the linear area.  Fall back to the inline
+	 * nexthdr encoding otherwise.
+	 */
+	if (!(nhc && nhc->compress) ||
+	    skb_headlen(skb) < skb_network_offset(skb) +
+			       sizeof(struct ipv6hdr) + nhc->nexthdrlen)
 		ret = -ENOENT;
 
 	spin_unlock_bh(&lowpan_nhc_lock);
@@ -79,11 +88,13 @@ int lowpan_nhc_do_compression(struct sk_buff *skb, const struct ipv6hdr *hdr,
 		goto out;
 	}
 
-	/* In the case of RAW sockets the transport header is not set by
-	 * the ip6 stack so we must set it ourselves
+	/* The NHC header directly follows the IPv6 header.  Normalize the
+	 * transport header here so the callback reads the bytes checked by
+	 * lowpan_nhc_check_compression(), not an AF_PACKET PACKET_VNET_HDR
+	 * supplied value.
 	 */
-	if (skb->transport_header == skb->network_header)
-		skb_set_transport_header(skb, sizeof(struct ipv6hdr));
+	skb_set_transport_header(skb, skb_network_offset(skb) +
+				      sizeof(struct ipv6hdr));
 
 	ret = nhc->compress(skb, hc_ptr);
 	if (ret < 0)
diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index 68ca2f49dadc9..d668fc3e1b0cc 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -389,6 +389,10 @@ static int setup_header(struct sk_buff *skb, struct net_device *netdev,
 	u8 *daddr;
 	int err, status = 0;
 
+	if (skb_network_offset(skb) < 0 ||
+	    !pskb_may_pull(skb, skb_network_offset(skb) + sizeof(*hdr)))
+		return -EINVAL;
+
 	hdr = ipv6_hdr(skb);
 
 	dev = lowpan_btle_dev(netdev);
@@ -420,7 +424,9 @@ static int setup_header(struct sk_buff *skb, struct net_device *netdev,
 		status = 1;
 	}
 
-	lowpan_header_compress(skb, netdev, daddr, dev->netdev->dev_addr);
+	err = lowpan_header_compress(skb, netdev, daddr, dev->netdev->dev_addr);
+	if (err)
+		return err;
 
 	err = dev_hard_header(skb, netdev, ETH_P_IPV6, NULL, NULL, 0);
 	if (err < 0)
diff --git a/net/ieee802154/6lowpan/tx.c b/net/ieee802154/6lowpan/tx.c
index d346e906e41e2..94f80e40c8852 100644
--- a/net/ieee802154/6lowpan/tx.c
+++ b/net/ieee802154/6lowpan/tx.c
@@ -226,12 +226,19 @@ static int lowpan_header(struct sk_buff *skb, struct net_device *ldev,
 {
 	struct wpan_dev *wpan_dev = lowpan_802154_dev(ldev)->wdev->ieee802154_ptr;
 	struct ieee802154_mac_cb *cb = mac_cb_init(skb);
+	int network_offset = skb_network_offset(skb);
 	struct lowpan_addr_info info;
+	int err;
+
+	if (network_offset < 0 || (unsigned int)network_offset > skb->len)
+		return -EINVAL;
 
 	memcpy(&info, lowpan_skb_priv(skb), sizeof(info));
 
-	*dgram_size = skb->len;
-	lowpan_header_compress(skb, ldev, &info.daddr, &info.saddr);
+	*dgram_size = skb->len - network_offset;
+	err = lowpan_header_compress(skb, ldev, &info.daddr, &info.saddr);
+	if (err)
+		return err;
 	/* dgram_offset = (saved bytes after compression) + lowpan header len */
 	*dgram_offset = (*dgram_size - skb->len) + skb_network_header_len(skb);
 
-- 
2.56.1

