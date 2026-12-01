Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111871;
	b=MvNOTb1/ntCewLhJ8m8gDaXB/nLo5PBCzcctjG3ZbA4wCVUFb8RAwsZwvCbmp0VCTbBq
	 f5Omv+TX94YOM8g98B73KEcslUhe//ZCRKyM0B2nkwE3WbKhbl4XidOHuHmrl5SScMzJt
	 LokFDagB1RfmKabjEBrWvrftq9Wh2sLr5Ck21D8hj8j1ozBSazqdngXKclALnCdrH14yG
	 tGK6tqv8XwALuD2glRVw8YFrARYRjgvWIidaOUrYpcHFXnlDQPT7cj6tb662ikVkBZHlU
	 isK5JsGeqLgYX/dsuyCsBRMEqMRgFejWX5Lybp7VBYlyK2EbQHec/hI8jrHOO6R1ItA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F0q34GV9sHhzsI6E0/kbhK2TNBd1c6tP6TioH6xbS5M=;
	b=wi3Ydkf/tTwECXZ5EAySlwXJixH5y5KukET6yoec0oEUi7HCiReF7Ozs4GFmuV3lccIZ
	 UOGGxKw1ZrDm1sgAY3Bm0UoiPieCXKCnOK4J/n5Q1Blq3r9chZhd1zeqXRN0q2ynm0TZf
	 Z6FADamxPmpBFDfKdFhaXp50Wikuet8/SSgmcszZtrjFYV42EHo7Rm7vsXQQ6PFEKhBtj
	 soHrtLvTvQygG4SsPjfKAQ7w6GEweM72KopD691eVX34881Wsq4RAIMfTltQpaMoioGJx
	 vZCkNnFHGStTWqCi/yXOW7orv0EyHqp8dAF+pTHcxU4/Hrhd9D+OJOq+ZMNp9RxDZFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mlkBMcGh;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5C8606A327
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 07:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA5C8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mlkBMcGh
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so17167874eec.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 23:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796111870; x=1796716670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F0q34GV9sHhzsI6E0/kbhK2TNBd1c6tP6TioH6xbS5M=;
        b=mlkBMcGhQqSZScYnxIPsg0BIUYtttnEzdlnI2v4+vKuZsrDDT7KBUkKplm/rNfq5+h
         qytulbG+IwqcxQ/nfops2RXENQcrXkCulecYd7k6czZ1RuePRzHFQcAIu2JpdKYgwjQ7
         AWQ+U5STvEM0vWSC6A3OuKT+o6fUuyfoDx8sWn7eV2aAorHfj5Mz3IdUgZWcBXBETXMk
         tG5huxASFa9OlEehGlV24ZsoqNJyF1zVIp4UMGpmX8DVdatc6jVemBkRz8iUXX8hgUf+
         9NSLjFXM+O6G3u76s4/cQ3/YfE9YaR5mRV874sRiQ/2yjOJeoCJd2KjR+p3l4cx+BX7G
         jd1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796111870; x=1796716670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F0q34GV9sHhzsI6E0/kbhK2TNBd1c6tP6TioH6xbS5M=;
        b=jKoysm5WrwIMhG18s0L1pJelw5d9vI/La0nGads01P2NulejQYZhbFo9NyKgcoTYK0
         u9OL8YBT8sBHiPP9I3kNUd1jSb7b8BeO4Jb20/0k3o7209JvThgzVJMkS2CGJsI0mhdg
         8JGlm8t6PYNgMgrvS4YJBLoFe7Q6XWek/nqI8TOQH78ke/054oSZ6LYefHow+gukSeEi
         xMrF7lC0vR1i6PGDpCHAbxCGJflw+Nm8giwS8vXCOB8TEiTZjMZ5jFHCWknsJ5I361AQ
         gtb/pUX4aUU45hZsDPsAMtKE2xXPAK2IPwDdLtvoKY98gFqmgE624KyZ4TALP2jZXlK6
         iBug==
X-Forwarded-Encrypted: i=1; AL+hErEWtITNZJxKr1KXjuwu14KBu+/I+3BcEyzPfzeyTui2TD9mDz+QLJ6+bW9+nKKilAvAst5bQrE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+YD7+jnghJR4S/nO4TZ6uDuK3r8RYsGz7udBKxsTZ/k7KqWb/
	OCg0bdKDvqDf3JSnpSgAVW/FXgQ+OyeGwjOOTtuvcV3gCIN+HbTnxKg5
X-Gm-Gg: AZFdTZffenWJBFS8Z//4nkEs2H2IBossqQ3rFiquBFPXIQ0bnIMN3Jm2tgyRkB+frj0
	WXGQ+I1aE5UUegiiydEa/KM8HvpFXc/Dn2uhlkh3ja19Yuc9ivZB91yMwcUB4GcFfe1IZw1eea7
	/Jq6ZYEWC9TlhvoKvOd4UfUmxgv2Xi4SO/Zf3FrEiSi9hk9iDHRaqLairHtr6M+kUZA0cRa01we
	lLuy6BPYwPlLV8UKNxXHOPiXVsfEcWvH8Wq6kw0vpV3R1XVvOSGciqpOMJlrAdUkxCxAqcYGhX8
	ZoEhT6MgwZvK58EM79oDgaFwwsAZiwOXHJYkpy0VYkyRCE0LjtovPKSZkitFdsAtFJTsJXnC4BP
	RSyRIfbeyDHXE1gE+xid0+kkzsP/nlE7Nlyeq59Fpo7XIQLfnd+CoedqwRBDMOFytOdmcR39KiY
	W8ooVxeA1beKzaH5AWmsSDxkwNKbWoRLAFFcrnWYV3nZZ6ia015gaBg6m6RbnbgNkASdq5m3pZ6
	Rg40uHLr9N/F5fLltSMv/751nq+KRRVv/6RZe4h3CEKLlwH6kWbbLIY/ugNBDLLQw2Pg3zkYYyg
	9iuac/3MKMG2I2iuDitciUKsXot4CcPWe5rnl4rrhSYI1CXiQGFEG3CxMX90Zy8QaQ9e8sYrLE1
	siepI2+r1JpEY5vobJp1fsU5L+vL+zGYofon0hbpoZeDCmgAORSkVm7SJgI6Aj9FBmqLeZ8m/
X-Received: by 2002:a05:7301:4d11:b0:386:c666:ec45 with SMTP id 5a478bee46e88-386c666eeb2mr19177290eec.12.1796111870048;
        Mon, 30 Nov 2026 23:57:50 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm112046693eec.6.2026.11.30.23.57.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 23:57:49 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Jason Xing <kerneljasonxing@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v4 2/2] xsk: fill in header offsets for TX checksum offload
Date: Tue,  1 Dec 2026 15:57:31 +0800
Message-ID: <20261201075731.36746-3-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201075731.36746-1-kerneljasonxing@gmail.com>
References: <20261201075731.36746-1-kerneljasonxing@gmail.com>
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
---
 net/xdp/xsk.c | 79 ++++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 75 insertions(+), 4 deletions(-)

diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 52d538160e0a..608b76cc0dd5 100644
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
@@ -1025,12 +1031,77 @@ static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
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
 
@@ -1281,7 +1352,7 @@ static int __xsk_generic_xmit(struct sock *sk)
 			continue;
 		}
 
-		err = xsk_skb_sw_csum(skb, xs->pool);
+		err = xsk_skb_csum(skb, xs->pool);
 		if (unlikely(err)) {
 			xsk_drop_skb(skb);
 			goto out;
-- 
2.43.7

