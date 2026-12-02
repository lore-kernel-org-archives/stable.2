Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251853;
	b=LqmW4ntU8allIQVQ9P5tOmMSf//hhYSwuezRTURhULEHI9S7agpsMsYsUvz/J1UYzjZs
	 nsR2aDmb3azqTS0jghl7RWas7QkFUGIu+URHMD5yS6iDjy3g6JUKsNgKBO3vOGkprsqIY
	 ezZ4hXhO2ZTUTZuBBvCsKzIiipyBRfEAdtA4kLmXADwhtZaV4uxwAx4MR8lSspfPGp8c0
	 3yZAoGJa1ibueakSSNXyhRo76liBam2QkuacHECBaAvP7/oZ/7srMx0hywqo8scqxkWVD
	 hFOjUaOXjm6duM9S1xD7z5ZJl2wFhRFT3f0FroDZpoihzvhN9jKW2zZ6BYVyfYrKg2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=50zSdsgljzr3qdTJRsWtqGtToRkr4zXxivFSF7Vif8o=;
	b=tFPdfA23M+N/a+8nu3UaY8SxXfSSbgl1NiE35utoR5BLcI6CR5L9z0YsiwHaS2YTbIhT
	 YnHTAvIqustTyPlDbh9CK3xtJCq2juOt5Yeyk/JYHPsFXWTSCteOggWACtp71x4l8SKXH
	 tiTs9zfcF7C3wm7IehE0lq+WFLSitGQylXVzRCJSxomk6kOggiMXm0+L2fFf8/t6JtqpT
	 9+jD6sABe5KubMgLPs1R1pwheEtc+mMNZ6yEJVcgSF7QZPyzjnXrVRpe3WlyQt9ZezpFL
	 Jkbpf0XK9qt5tcDyJ1LOsUq3QfUw+FZ7pIhLb/px1Aq4FbvJh7iFCXpQtl1P2heb2Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=EWW51Uv7;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9E7606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 22:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9E7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=EWW51Uv7
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-5722bc8ddc5so4650212b6e.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 14:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796251851; x=1796856651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50zSdsgljzr3qdTJRsWtqGtToRkr4zXxivFSF7Vif8o=;
        b=EWW51Uv7TQtOOGxtLM028HOG0M+0nNZ/Ja/+533czX7UGnl3sUcOfywHbVFLRAj5SB
         EPLYFhBUfXe3s5Cgk9rZfkN6HXVIQzvAVOH2kD35CwOk+Zgf6NU3Uu064dOU5p2wr7Cg
         uGdL9cOiS/9ys6e9/NUzudTJW0xhu1wIq0C29NSVwyYBK5lq451x9uscfmWIMdzBfkHM
         tXLrRPqel5T/59PMAkdksQSxgcVK7NI+hlfBIkUUPku68+qPgKHafy8q81W8ffhhsPba
         LytMppFhf53OtoViyojn7JjAxsaOz655qEfTWb10M1I/DwAgGkYvMRkdy7bywpr3Ynx3
         LOUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251851; x=1796856651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=50zSdsgljzr3qdTJRsWtqGtToRkr4zXxivFSF7Vif8o=;
        b=ELRLQiY5zfeImfEoIHD59Vt0qTrZr2YelM9x1kqSSh9elJ4QNI8a/1U26AIdc+waNL
         exrO5EvmE6iJbd3ZfxB15Ana2cWCUDI9Mo1jOuBYkcAL8xo/8EEcv6LcFTN3456+Z8p6
         sMlE+qKj0RF0Qu6oUR7npIegXltji50i5pJdH9ZZyrE6w4LmYq9RsAqyKF4PmlXxrpXM
         DbCNudJBLKSC7Z7yRYN12d+Ix6vPThnlGTdmwf68SL7U825Qiz5mIr81etdGsX9q3L2/
         9WE2VrubxOiArnJFlRKOqSbP5Cp/QdZrxUPT03SIOmpcQQf9u/HsHghc0rZIUsKgPql2
         53UQ==
X-Gm-Message-State: APuU4Z9YJo6I2H9ED9k2eGvMxAL2iDie3G5pxJ4gTl3AMrcBIt5HM+Bz
	pLDslchQcNzGBYvZPO7LyDYIs1Fx1Trf2/HylbKOHpIZrCXnKUMGw4KSS5VUBjl0yKhk0nbt1T4
	UtWFV4maHcg==
X-Gm-Gg: AZFdTZeIvupO6Bc8g1uqYpslE915MTv0PLaID3XsKp7/sdIhNPUvDswxR63Lhmx4dQW
	xS7XyOhGcfRRV69Zc4E2PV7kzREzlPf7VupMHG0Sn7KYkZMTq6Lzi+ziHKo/+/8DD8vBCOj5aWl
	zEW5ISK1Doe3RWP8ByXHQOlibgYo/QOnOH5pTsghCAKaXZosMy3JCu6XstqoomQuh8lfgxhNMfD
	gB45LqJXYOFyNfgdWvfXW4YZ2ey+mVaEEkJS9j7ulHQQEzF+/DYR5o3i0GvT8bRreCrdSh9SY+y
	WxXR8FPz5vOCxl88FL4piMWgyGTFb6CIWtyE1tSB9E/8nXPcioGN/fvB4ixQT5I42AIZnpvGyCJ
	nMq8ToNCNhm9pysUBsWvOZqvqXt2So0iT9qbmjiQGKmimdjrmt1pR8Y5rkURO3At2l0ly9l4OAW
	cZ1e+5BwS1C6Fo9eYIdMcVe0HH+gGTguJC1f76/Du4tDCHs+JQjLuDQcTGOm63nFxeFEmZ5b4jX
	ZSytd6L+eJS3nuV1TC3bAmyXZvsIm6yC+wpdCFZYiDzI+GcEtTrdEQKl9V9V2kXaUX9ZtbA1dKJ
	Ml5q0wWVzJUG
X-Received: by 2002:a05:6808:1484:b0:4b3:7b31:8df7 with SMTP id 5614622812f47-57a0a93091bmr44748010b6e.14.1796251851385;
        Wed, 02 Dec 2026 14:50:51 -0800 (PST)
Received: from 20HS2G4 ([2a09:bac6:bf21:2628::3cd:62])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5ebdc0acsm39708934fac.3.2026.12.02.14.50.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:50:49 -0800 (PST)
From: Chris J Arges <carges@cloudflare.com>
To: stable@vger.kernel.org
Cc: Chris J Arges <carges@cloudflare.com>,
	stable@kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.1.y] net: prevent receive header offset overflow during decapsulation
Date: Wed,  2 Dec 2026 16:50:34 -0600
Message-ID: <20261202225036.2467323-1-carges@cloudflare.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120228-uneatable-plastic-08e6@gregkh>
References: <2026120228-uneatable-plastic-08e6@gregkh>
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

[ Upstream commit b10c986f1769287270de248548476f6dc2275d59 ]

Repeated decapsulation can leave skb->data far from skb->head while
the remaining packet data is still valid. Since the skb header positions
are 16-bit offsets, a later header update can truncate and make header
access use unrelated bytes and eventually crash.

Limit receive headroom to 32 KiB. This is well beyond the headroom of
normal packets while allowing the networking stack to pull enough
headers in a single pass without overflowing 16-bit header offsets.

Tunnel decapsulation re-enters __netif_receive_skb_core(), so its check
protects nested IPIP and GRE. FOU and GUE bypass receive core, so check
their IPv4 and IPv6 resubmission paths too. Together, these checks
prevent 16-bit header-offset truncation in cases of repeated
decapsulation.

Report these rejections with the SKB_RX_HEADROOM drop reason.

Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")
Cc: stable@kernel.org
Suggested-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Chris J Arges <carges@cloudflare.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20261118-prevent_rx_header_offset_overflow-v1-1-92a5be55f994@cloudflare.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ carges: route core drops through drop_reason ]
Signed-off-by: Chris J Arges <carges@cloudflare.com>
---
 include/linux/skbuff.h   | 1 +
 include/net/dropreason.h | 6 ++++++
 net/core/dev.c           | 7 ++++++-
 net/ipv4/ip_input.c      | 6 ++++++
 net/ipv6/ip6_input.c     | 4 ++++
 5 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c19077b1e18a..e483ecd8edb1 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -273,6 +273,7 @@
 	SKB_WITH_OVERHEAD((PAGE_SIZE << (ORDER)) - (X))
 #define SKB_MAX_HEAD(X)		(SKB_MAX_ORDER((X), 0))
 #define SKB_MAX_ALLOC		(SKB_MAX_ORDER(0, 2))
+#define SKB_MAX_RX_HEADROOM	(U16_MAX / 2)
 
 /* return minimum truesize of one skb containing X bytes of data */
 #define SKB_TRUESIZE(X) ((X) +						\
diff --git a/include/net/dropreason.h b/include/net/dropreason.h
index df701ddb8324..7004bfcda485 100644
--- a/include/net/dropreason.h
+++ b/include/net/dropreason.h
@@ -69,6 +69,7 @@
 	FN(IP_INNOROUTES)		\
 	FN(PKT_TOO_BIG)			\
 	FN(TC_CHAIN_NOTFOUND)		\
+	FN(SKB_RX_HEADROOM)		\
 	FNe(MAX)
 
 /**
@@ -301,6 +302,11 @@ enum skb_drop_reason {
 	SKB_DROP_REASON_PKT_TOO_BIG,
 	/** @SKB_DROP_REASON_TC_CHAIN_NOTFOUND: tc chain lookup failed. */
 	SKB_DROP_REASON_TC_CHAIN_NOTFOUND,
+	/**
+	 * @SKB_DROP_REASON_SKB_RX_HEADROOM: accumulated receive headroom
+	 * exceeds the header-offset budget.
+	 */
+	SKB_DROP_REASON_SKB_RX_HEADROOM,
 	/**
 	 * @SKB_DROP_REASON_MAX: the maximum of drop reason, which shouldn't be
 	 * used as a real 'reason'
diff --git a/net/core/dev.c b/net/core/dev.c
index a06af07f9d36..a3e44619fc3c 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -5449,6 +5449,7 @@ static inline int nf_ingress(struct sk_buff *skb, struct packet_type **pt_prev,
 static int __netif_receive_skb_core(struct sk_buff **pskb, bool pfmemalloc,
 				    struct packet_type **ppt_prev)
 {
+	enum skb_drop_reason drop_reason = SKB_DROP_REASON_UNHANDLED_PROTO;
 	struct packet_type *ptype, *pt_prev;
 	rx_handler_func_t *rx_handler;
 	struct sk_buff *skb = *pskb;
@@ -5462,6 +5463,10 @@ static int __netif_receive_skb_core(struct sk_buff **pskb, bool pfmemalloc,
 	trace_netif_receive_skb(skb);
 
 	orig_dev = skb->dev;
+	if (unlikely(skb_headroom(skb) > SKB_MAX_RX_HEADROOM)) {
+		drop_reason = SKB_DROP_REASON_SKB_RX_HEADROOM;
+		goto drop;
+	}
 
 	skb_reset_network_header(skb);
 	if (!skb_transport_header_was_set(skb))
@@ -5638,7 +5643,7 @@ static int __netif_receive_skb_core(struct sk_buff **pskb, bool pfmemalloc,
 			dev_core_stats_rx_dropped_inc(skb->dev);
 		else
 			dev_core_stats_rx_nohandler_inc(skb->dev);
-		kfree_skb_reason(skb, SKB_DROP_REASON_UNHANDLED_PROTO);
+		kfree_skb_reason(skb, drop_reason);
 		/* Jamal, now you will not able to escape explaining
 		 * me how you were going to use this. :-)
 		 */
diff --git a/net/ipv4/ip_input.c b/net/ipv4/ip_input.c
index e7196ecffafc..4c595f8a6620 100644
--- a/net/ipv4/ip_input.c
+++ b/net/ipv4/ip_input.c
@@ -205,6 +205,12 @@ void ip_protocol_deliver_rcu(struct net *net, struct sk_buff *skb, int protocol)
 		ret = INDIRECT_CALL_2(ipprot->handler, tcp_v4_rcv, udp_rcv,
 				      skb);
 		if (ret < 0) {
+			if (unlikely(skb_headroom(skb) > SKB_MAX_RX_HEADROOM)) {
+				__IP_INC_STATS(net, IPSTATS_MIB_INDISCARDS);
+				kfree_skb_reason(skb,
+						 SKB_DROP_REASON_SKB_RX_HEADROOM);
+				return;
+			}
 			protocol = -ret;
 			goto resubmit;
 		}
diff --git a/net/ipv6/ip6_input.c b/net/ipv6/ip6_input.c
index 26f57852e81f..41baf45b197b 100644
--- a/net/ipv6/ip6_input.c
+++ b/net/ipv6/ip6_input.c
@@ -438,6 +438,10 @@ void ip6_protocol_deliver_rcu(struct net *net, struct sk_buff *skb, int nexthdr,
 		ret = INDIRECT_CALL_2(ipprot->handler, tcp_v6_rcv, udpv6_rcv,
 				      skb);
 		if (ret > 0) {
+			if (unlikely(skb_headroom(skb) > SKB_MAX_RX_HEADROOM)) {
+				SKB_DR_SET(reason, SKB_RX_HEADROOM);
+				goto discard;
+			}
 			if (ipprot->flags & INET6_PROTO_FINAL) {
 				/* Not an extension header, most likely UDP
 				 * encapsulation. Use return value as nexthdr
-- 
2.53.0

