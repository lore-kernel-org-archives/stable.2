Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053565;
	b=RmEUBkzEc21V55Au1h4ojjuQezkJyqGPlGNn7NKN56zxoPJ4P1DUjcrpCSzTo6x7aF2p
	 Ri4OzMC6YdGtBNAqKY/fYS/+jQAq7nBhRJ1BipnPpkVVnIeuyX/gc6bo4xPZo5a7tJOJK
	 bo5MSsYayRrbzjqSAarpaBjSqDM/XKW6paBBN0LnXpBbv7A5PvtsDYaBE/7dozoTO5bjt
	 /LvZ0gqJuau38SRGwS8XJm3Zlly79v4v2lM1oIorgATafQLnatB1R71vm2DAL6S4PLaoc
	 K9urRfzUWDfKNfQ6TtGX2BD+IaYbbuf1qtaI9EmaYLRBdovInfPfOu06lQ67eLg1U/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZQoH16w/7VGAok+tYxkRabFMqui2zLT6wj6ULA8FhDM=;
	b=Qp2RUj+iTCQnA+PFAZDAxGw8USrG+j2/kMSojGEpm3EQm6gPJ+iz6U0agppLi66J5cnx
	 JnHFavalH52iXpen894+TIoyBtNSvTJXsc4gJ3lB+iVSS1vl4THgU+vf/YUFfNB5kee7V
	 jOWkM+KIbK0CgjZFeHOJJbPIz4f5upTFM+o3r6b7bjw5KfqUZgJ1jgyqSwxoV/0qj/cgL
	 hFN9BW26hOeLmNedDz/naHJw62XVo8OjZIWgD/ygy5pjEJjBA6M9kJDyXeVLscHM3MHhK
	 r2ihhXuwSwP8/fXNEDPm+kegzZWt1pHMy9s4nnry5aiYaOmV2OiV2k977nWINhj75yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dy0ZGEM9;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 007CA606A338
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 007CA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dy0ZGEM9
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33fb4680717so878733eec.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 11:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798053564; x=1798658364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZQoH16w/7VGAok+tYxkRabFMqui2zLT6wj6ULA8FhDM=;
        b=Dy0ZGEM9qQVncyoCyL2YiWmIWvWtkjzb018u43fdExg9kxc9vWs3ZDJ2a9MbWvy2je
         7Rxiiu0MWbShjyfK/oCTkYIPbYdy5bN2JX4wfsVxKjn7zD1CYW+FxYkbdon3eFi/qIoM
         H9EVXNfqLLqoM9thTU5b7w8mKmHCCPEH5ibw6Ube522PMnwrNTJmh8tuZjKjhrRBAO1s
         c/ccNSwlwdOPkKv+R8OXHk6ba9pQnf7xxAB0znXdbcd01Q5AifH26o/0JHG7v9cdEZRI
         6vqsKM1qOmLri5OLXovOMA16iDPQ/RsUcAyV/rhSML5UKAlxe7mwEw5Y5bNYKWFeBiAv
         cHtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053564; x=1798658364;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQoH16w/7VGAok+tYxkRabFMqui2zLT6wj6ULA8FhDM=;
        b=Ka/vdLYNbtA5xl2W2A28XMANYw36qGKWQ4G6OxMQfi4DHRo+xYge8UvAik75OwcoIG
         IsjNauDWDfg6QXhXTrCokEzbDxw4NahaH2h2RoMbjn3E4Dk/SDbgSqDBgKBQRiwTDMBF
         tz4mQL30QOcqdDf+6N9e8MYSDmv+mHmZyDJpWPPNUdkkxX2BRzWb7CTncRVqG7vHAk+N
         ZL/3DOvEM5hjIezef0i2NyzYie5PqrO9sZwPqlvoJiudCrkoNZ1SG1sw3keUGgzUG0ON
         6MRb0oPoQNhEnv7thU2wJC+vaspZ2C/iIiARjzFDKZokzad1TcbjoIx77SnN7kTh+2Zq
         FesQ==
X-Forwarded-Encrypted: i=1; AL+hErE1pCYy2cSh296x/AzbzvgBdGTirfIzk5cSeqpzIHy9im2Yh6yc2WK6k5KB3MQjDAuH5tYisGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1H5Q04VzmOcO21v7a1pycjeBmWi3RpIuNIRG/HjAkcs7SmzfL
	zoZ1kXUJZtE2IpvJPkXrW1YphtPRNSyLPNz8PkK7oGCMxsxQhAP4HbCs
X-Gm-Gg: AZFdTZd+fDACUyDyj8kTKmrkilkVqdJVfwtPgyQc7h6FPTTStiX8v3pyy1Boc3BUsM0
	NgDhwfFHrrFzpxvgz+4YUVoMHUFI3VXygjijEJ/qD/aTrnUxE7kDnirAKrU4joQBUoCaLMO7sN2
	6mr/yTIFMa2B0ztASelxtTdEt3b1mhzQj4HAJEc7LRqLp0fMbWgLIENJfdCMC2LUFsMlE7mL+7u
	IP0jzm/5aMfEdj19/7cfKpuh8l0iReljPY9jiT2sACKCOO+Ooh9xoH2eIi9NqQ0ojcybwCepRuY
	8HVPeYL10t2kDdbLoEUIENes/pCpoQ8JMWReNONKtKCOLCC6CPP6sO9QlxaOR9PzaBLhsEjkB+4
	G/6+3UB5brsjRdAuSKh1YYaytbXedhUUYpm+9JH13YYAvqlz7IsV4aHX7etF31tcxiXMzdtByog
	JESkjyjSVBU8/QzJqQ7HvLd1dGfEVv4cWAFG1MeSJc3LCrlHliAsGqNa5XEHfizfmryaoAs8Kgw
	aUyK27qS3Z9tHaFYd3nvcnc4HalVSKYTFpw8R+eF3S6/lmOjgcHc/2MNlq8jNCX6CLscMVKphwC
	hdm5g0J6uIIrU7E+NPum3uRFpUv7WCHkhCW5+0YgLyC1/M23v5KENE7FWN9452ljzSu7bFIhOVz
	KB7Ea5UHBbFxuO3Vu+qffGPRh
X-Received: by 2002:a05:7300:434b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38b2790a7efmr8689178eec.12.1798053564109;
        Wed, 23 Dec 2026 11:19:24 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm13712366eec.0.2026.12.23.11.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:19:23 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+b3e1928dd33a1bd6@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: mpls: keep transport offsets valid across label changes
Date: Wed, 23 Dec 2026 11:19:05 -0800
Message-ID: <20261223191903.2113888-3-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

skb_mpls_push(), skb_mpls_pop() and mpls_forward() move
skb->network_header across MPLS label changes without updating a
transport_header that sat at or before the affected network header.
Commit 35d2d6e5ac0d ("net: reject a negative TCP header offset in
qdisc_pkt_len_segs_init()") stopped the negative-offset TCP read there,
but stale transport offsets still fall behind network_header or
skb->data and underflow unsigned header-length calculations in non-TCP
qdisc_pkt_len_segs_init() and skb_gso_network_seglen(). In addition,
skb_mpls_pop() and mpls_forward() accepted encapsulated GSO skbs even
though simultaneous tunnel and MPLS GSO is unsupported.

Align outer transport headers at or before the affected network header
with its new position while preserving valid later L4 offsets, refresh
mac_len in skb_mpls_pop(), and reject encapsulated GSO skbs in
skb_mpls_pop() and mpls_forward() without dropping non-GSO encapsulated
MPLS packets.

Fixes: 0189197f4416 ("mpls: Basic routing support")
Fixes: 48d2ab609b6b ("net: mpls: Fixups for GSO")
Fixes: 8822e270d697 ("net: core: move push MPLS functionality from OvS to core helper")
Fixes: ed246cee09b9 ("net: core: move pop MPLS functionality from OvS to core helper")
Cc: stable@vger.kernel.org
Reported-by: <co+b3e1928dd33a1bd6@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - Apply the same transport_header and encapsulated-GSO adjustments in
    mpls_forward() (Sashiko).
  - Narrow the encapsulation check in skb_mpls_pop() and mpls_forward()
    to skb->encapsulation && skb_is_gso(skb) so non-GSO encapsulated MPLS
    packets are not dropped (Sashiko).
  - Rebase onto net/main and update the commit message after commit
    35d2d6e5ac0d ("net: reject a negative TCP header offset in
    qdisc_pkt_len_segs_init()").
  - v1: https://lore.kernel.org/netdev/20261011041436.1424222-2-bestswngs@gmail.com/
 net/core/skbuff.c  | 13 +++++++++++++
 net/mpls/af_mpls.c | 12 ++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 5562950060c8..82f861f064cb 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7105,6 +7105,7 @@ int skb_mpls_push(struct sk_buff *skb, __be32 mpls_lse, __be16 mpls_proto,
 		  int mac_len, bool ethernet)
 {
 	struct mpls_shim_hdr *lse;
+	bool trans_update;
 	int err;
 
 	if (unlikely(!eth_p_mpls(mpls_proto)))
@@ -7123,11 +7124,15 @@ int skb_mpls_push(struct sk_buff *skb, __be32 mpls_lse, __be16 mpls_proto,
 		skb_set_inner_protocol(skb, skb->protocol);
 	}
 
+	trans_update = skb_transport_header_was_set(skb) &&
+		       skb->transport_header <= skb->network_header;
 	skb_push(skb, MPLS_HLEN);
 	memmove(skb_mac_header(skb) - MPLS_HLEN, skb_mac_header(skb),
 		mac_len);
 	skb_reset_mac_header(skb);
 	skb_set_network_header(skb, mac_len);
+	if (trans_update)
+		skb->transport_header = skb->network_header;
 	skb_reset_mac_len(skb);
 
 	lse = mpls_hdr(skb);
@@ -7162,6 +7167,10 @@ int skb_mpls_pop(struct sk_buff *skb, __be16 next_proto, int mac_len,
 	if (unlikely(!eth_p_mpls(skb->protocol)))
 		return 0;
 
+	/* Networking stack does not allow simultaneous Tunnel and MPLS GSO. */
+	if (unlikely(skb->encapsulation && skb_is_gso(skb)))
+		return -EINVAL;
+
 	err = skb_ensure_writable(skb, mac_len + MPLS_HLEN);
 	if (unlikely(err))
 		return err;
@@ -7173,6 +7182,10 @@ int skb_mpls_pop(struct sk_buff *skb, __be16 next_proto, int mac_len,
 	__skb_pull(skb, MPLS_HLEN);
 	skb_reset_mac_header(skb);
 	skb_set_network_header(skb, mac_len);
+	if (skb_transport_header_was_set(skb) &&
+	    skb->transport_header <= skb->network_header)
+		skb->transport_header = skb->network_header;
+	skb_reset_mac_len(skb);
 
 	if (ethernet && mac_len >= ETH_HLEN) {
 		struct ethhdr *hdr;
diff --git a/net/mpls/af_mpls.c b/net/mpls/af_mpls.c
index e2e5da8d757b..24f500e4f86b 100644
--- a/net/mpls/af_mpls.c
+++ b/net/mpls/af_mpls.c
@@ -400,6 +400,9 @@ static int mpls_forward(struct sk_buff *skb, struct net_device *dev,
 	if (skb->pkt_type != PACKET_HOST)
 		goto err;
 
+	if (unlikely(skb->encapsulation && skb_is_gso(skb)))
+		goto err;
+
 	if ((skb = skb_share_check(skb, GFP_ATOMIC)) == NULL)
 		goto err;
 
@@ -425,6 +428,9 @@ static int mpls_forward(struct sk_buff *skb, struct net_device *dev,
 	/* Pop the label */
 	skb_pull(skb, sizeof(*hdr));
 	skb_reset_network_header(skb);
+	if (skb_transport_header_was_set(skb) &&
+	    skb->transport_header <= skb->network_header)
+		skb->transport_header = skb->network_header;
 
 	skb_orphan(skb);
 
@@ -465,10 +471,16 @@ static int mpls_forward(struct sk_buff *skb, struct net_device *dev,
 		if (!mpls_egress(net, rt, skb, dec))
 			goto err;
 	} else {
+		bool trans_update;
 		bool bos;
 		int i;
+
+		trans_update = skb_transport_header_was_set(skb) &&
+			       skb->transport_header <= skb->network_header;
 		skb_push(skb, new_header_size);
 		skb_reset_network_header(skb);
+		if (trans_update)
+			skb->transport_header = skb->network_header;
 		/* Push the new labels */
 		hdr = mpls_hdr(skb);
 		bos = dec.bos;
-- 
2.56.1

