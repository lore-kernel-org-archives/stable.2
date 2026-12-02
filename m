Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244555;
	b=x+h80EPFjuZkSza6rSuPGgaoBOGyudm6vCE4J6/3N3ENe5LAuwTciMLoQkc0vdDsUndc
	 2yTKjjuwvP4NPNxSlLkEHEJrUlVeDF8cbAA6ahzVxAuzs/N+6ae4VLxczx51RoRf2ahVs
	 s6J5r0ITNtH78cBdpakOIat9iAVtLL4nf0enHZ6fHBiJSkQNUh8abK5c2Pc8Hxn1mio+7
	 nj3mbPbcLQ+hL61VLxU/og5jIYNEv8Dx3Hhqfhwp0D8g17u5msrHszWEvpR6FvglUY7rc
	 EDhAUdq5yogi5u1Nd0WAZE8pl5JIcYZ562S9Se+gAMjDT3UJPbYen46pUpOHRVAMmWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Change-ID:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=qi4/zFWKj5DqgZDLuxkkqGGE8HEMO9zq2ZJZO0ljEmA=;
	b=DreZCpOB58SmfxY2qewaX4q63g/ia2OkmuhUsohCbadrAXJozyV9dct+Rkw5cIIPxVIA
	 fhbrkZg4ENX1KVnWeHajNYIaJrv/by5v7l7mD+NkPr5ggBUU+s1czk96yuhqmr6fu8Cwi
	 aYcQ3Ll4vvCp/SLvmnBs3FZB8mURvfXvJaPF5FG9jEIC3lIooRVQ89/khwdyBSBFljzwY
	 clxeBvIS8XoactU+MYUz6U91DcMbKZuH5/gElUjKxabHvxUolobyvwRtFKWbhg14sDUrj
	 HLAtHIN1Un34KseltNWSS72JvS0/e8Bj9r3daeJ+arKi5ieH21N+N65fcy5cticKzbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=HJSTmV4L;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8591D606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 20:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8591D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=HJSTmV4L
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-862b76e3c8cso5841193a34.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 12:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796244553; x=1796849353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qi4/zFWKj5DqgZDLuxkkqGGE8HEMO9zq2ZJZO0ljEmA=;
        b=HJSTmV4LB7cqpqLdB1UicqxJgx6AAsb321Mutf5H7M86f/KMZAQAfg2jJzkiBae+xc
         6ZXhPwFSoY1QIoP26kC82MPKwU5ZCrof/sT6xgLBSsoc67ItnLSbNazV23O/g/wYOlQT
         mK/rakIfKKhMVFh1jQcyN/YqGI2SqF5WQhlX1/wgboZ4y4yTrdivUK6lZ9GHV5ws9aqU
         au5ot5YFi2w1NINj2a/ejA+wTHwcycekHqCEMfgvta8aDprVPgRDZ2bGNAfvE3SgVab2
         Pf/c2nyQCl1rBgd/jLuIMl5A6QF6uWWt56THHjyMZDxjim8vBi5Sc1dh4zmowmaoeQFQ
         lTDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244553; x=1796849353;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qi4/zFWKj5DqgZDLuxkkqGGE8HEMO9zq2ZJZO0ljEmA=;
        b=eOap3cWj8cOny7e5ZXRVwliKLWr8cq1NCVkq2M/9612R7RXGJCGTnnxzngwHKjr9x3
         aoBjxQSxyQ71/hceJkylmWR6cqQt0cyWLuNfjBxMD+9GEYB5SX5uaRwVImViaFgH7ApL
         sIj7dpJdjJ6GNvUjYvJYCt7/njOIEtAk8jBPGyCA7kR6g4MsLUBcBnHTcifzaJZQRRBs
         MlfhjVqMWbqMfiLyJ9CPzNKVMz1vPdNOGzqSXuNnAlQE2+gnaempEdYHnQLEh4Wl7CvC
         r1pqpSFE8rfN2OBpmjR7FxPbBobtk9byHCZv0e22TGgK95OQcHMYvk1M0r16sSZqI1nE
         2yDA==
X-Gm-Message-State: APuU4Z84dv1XAblpL26rJkbdfyrfcq9PdlsAN+Rl+OtsyucQcQ6beicy
	ZqMfU/SIAIPrOeOXRfGmSSsscpyaiEPoG+g2zSbXduGHNXZ4oDZxDMnJ76cXpcQXa2LWKTOTgPS
	Ab69N4zg=
X-Gm-Gg: AZFdTZfdaBSACKleC4vsp7xLUvkCU79XO9KzbkJedHOSziToXqtfTpCqRhc2UDtA/b6
	92+xFlmKoYbihvKuvvqd7M39eVqZJeBG5w0rIpEB1jQ/eSX4kjj6lViL189+0rBX0J5zllJfceL
	TxoUY+RCWXO9xKExCXvSq4h6u3QhQsHNb5q14jjD0QfZTZOVC9Dop555i9EJVv8G8loaPDluWJD
	TLHfb5gjrIMh4bXneTzUnbHdR2qxAqY0sth9LHY16Dvys663QFdzWNWd3BeC40zLrwKtbcNtwey
	IQOOXSF3iWaPOlempVYzeof32BulgR0v50UlyehLYQ73aE/cpfHFEX+/cQiK/ZiXbL0gpB5OhM6
	lA0jpdkPRlLQqzJSsZkl3vPptXZZrdY1kec2uoTKTDuqVCTPH70CKPAyl2n9nA5TlecqJfRUzpA
	EM3wwAE49G5J3iL+R/Y+qwk2igBk/6CW0x8Y6aUhd+j7EZtGIP+ZX3PMK4l9ZQUjfmrIjeRf2NY
	oCoJucKvCZW5FEpq41kjacskP9Si4JHaNbWTnMaszzg9GSjt8JUkJYS3vOUSSbU2cnGt2gINZG3
	OrJajgqat9s=
X-Received: by 2002:a05:6830:43a0:b0:862:bb04:b567 with SMTP id 46e09a7af769-86315932b63mr43000879a34.29.1796244553391;
        Wed, 02 Dec 2026 12:49:13 -0800 (PST)
Received: from 20HS2G4 ([2a09:bac6:bf21:1923::281:c])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168f784fsm30167919a34.16.2026.12.02.12.49.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:49:12 -0800 (PST)
From: Chris J Arges <carges@cloudflare.com>
To: stable@vger.kernel.org
Cc: Chris J Arges <carges@cloudflare.com>,
	idosch@nvidia.com,
	pabeni@redhat.com,
	gregkh@linuxfoundation.org,
	edumazet@kernel.org,
	stable@kernel.org
Subject: [PATCH 6.12.y] net: prevent receive header offset overflow during decapsulation
Date: Wed,  2 Dec 2026 14:49:11 -0600
Message-ID: <20261202-backport-b10c986f1769287270de248548476f6dc2275d59-v1-1-0cc052ae3eee@cloudflare.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120227-guzzler-quickness-a3af@gregkh>
References: <2026120227-guzzler-quickness-a3af@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261202-backport-b10c986f1769287270de248548476f6dc2275d59-367a96dbaee6
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796244390; l=5728; i=carges@cloudflare.com; h=from:subject:message-id; bh=YTxf6Lua6fgKOiU+xdWpZ7H4JjpBRu2ZX+YeWNdsx2g=; b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgaxY1IIT5oTohBZJmhnVgJo2HsM7Sv 9I0LdJCgpeGX6gAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA QE1aBMewR8pbuCiI43M9VOT+wlAPCP0lS9M8wcq1oSTJdVdS7s80n/8PzqeRZG4DRluKDkR84u1 KKaCktZcxIwU=
X-Developer-Key: i=carges@cloudflare.com; a=openssh; fpr=SHA256:Cun99EBiH0EV7wvmfTBF9eDrld2NJx+aD4ScWZ45Q5M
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
[ carges: add drop_reason variable to dev.c and adjust dropreason-core.h ]
Signed-off-by: Chris J Arges <carges@cloudflare.com>
---
 include/linux/skbuff.h        | 1 +
 include/net/dropreason-core.h | 6 ++++++
 net/core/dev.c                | 7 ++++++-
 net/ipv4/ip_input.c           | 6 ++++++
 net/ipv6/ip6_input.c          | 4 ++++
 5 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index 0e352786115c..a3b37d2726f8 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -267,6 +267,7 @@
 	SKB_WITH_OVERHEAD((PAGE_SIZE << (ORDER)) - (X))
 #define SKB_MAX_HEAD(X)		(SKB_MAX_ORDER((X), 0))
 #define SKB_MAX_ALLOC		(SKB_MAX_ORDER(0, 2))
+#define SKB_MAX_RX_HEADROOM	(U16_MAX / 2)
 
 /* return minimum truesize of one skb containing X bytes of data */
 #define SKB_TRUESIZE(X) ((X) +						\
diff --git a/include/net/dropreason-core.h b/include/net/dropreason-core.h
index 31e0cc1b64ff..ac4bf047d7b9 100644
--- a/include/net/dropreason-core.h
+++ b/include/net/dropreason-core.h
@@ -106,6 +106,7 @@
 	FN(IP_TUNNEL_ECN)		\
 	FN(TUNNEL_TXINFO)		\
 	FN(LOCAL_MAC)			\
+	FN(SKB_RX_HEADROOM)		\
 	FNe(MAX)
 
 /**
@@ -488,6 +489,11 @@ enum skb_drop_reason {
 	 * the MAC address of the local netdev.
 	 */
 	SKB_DROP_REASON_LOCAL_MAC,
+	/**
+	 * @SKB_DROP_REASON_SKB_RX_HEADROOM: accumulated receive headroom
+	 * exceeds the header-offset budget.
+	 */
+	SKB_DROP_REASON_SKB_RX_HEADROOM,
 	/**
 	 * @SKB_DROP_REASON_MAX: the maximum of core drop reasons, which
 	 * shouldn't be used as a real 'reason' - only for tracing code gen
diff --git a/net/core/dev.c b/net/core/dev.c
index bd1b0f10d937..81d64166cd18 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -5661,6 +5661,7 @@ static inline int nf_ingress(struct sk_buff *skb, struct packet_type **pt_prev,
 static int __netif_receive_skb_core(struct sk_buff **pskb, bool pfmemalloc,
 				    struct packet_type **ppt_prev)
 {
+	enum skb_drop_reason drop_reason = SKB_DROP_REASON_UNHANDLED_PROTO;
 	struct packet_type *ptype, *pt_prev;
 	rx_handler_func_t *rx_handler;
 	struct sk_buff *skb = *pskb;
@@ -5674,6 +5675,10 @@ static int __netif_receive_skb_core(struct sk_buff **pskb, bool pfmemalloc,
 	trace_netif_receive_skb(skb);
 
 	orig_dev = skb->dev;
+	if (unlikely(skb_headroom(skb) > SKB_MAX_RX_HEADROOM)) {
+		drop_reason = SKB_DROP_REASON_SKB_RX_HEADROOM;
+		goto drop;
+	}
 
 	skb_reset_network_header(skb);
 	if (!skb_transport_header_was_set(skb))
@@ -5851,7 +5856,7 @@ static int __netif_receive_skb_core(struct sk_buff **pskb, bool pfmemalloc,
 			dev_core_stats_rx_dropped_inc(skb->dev);
 		else
 			dev_core_stats_rx_nohandler_inc(skb->dev);
-		kfree_skb_reason(skb, SKB_DROP_REASON_UNHANDLED_PROTO);
+		kfree_skb_reason(skb, drop_reason);
 		/* Jamal, now you will not able to escape explaining
 		 * me how you were going to use this. :-)
 		 */
diff --git a/net/ipv4/ip_input.c b/net/ipv4/ip_input.c
index 9db51472c1e0..29d7afaa1f58 100644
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
index 54fc4b0eb57b..e6e71f6f60b2 100644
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

---
base-commit: fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7
change-id: 20261202-backport-b10c986f1769287270de248548476f6dc2275d59-367a96dbaee6

Best regards,
--  
Chris J Arges <carges@cloudflare.com>
