Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739745;
	b=DvcxoGjcrHFZSCfhajhETEYZsjoLFCiImJCOi+j+zH5ZboBugQpipsvR9WVmhiEIQHpN
	 sV2mSfVHP1D1Zc9b/AZUbQNOS+38X9WX+X6CyN98O45mhcV7yqjIpPb0h2U3IPIcN6wag
	 xTn6ogyeEw2k7a/ftGE5nzAFUqwbLMInFmlXrJu7xWdNWD+pur3bw91JPRQmZbZIQPoq3
	 CMTIRRKaw/cpkdCJUbwHmWLc52UUVGsKP/0gPggrb/QMmLCt4oG7AMbFVrTzRkqWWwhJc
	 m/2H08o4lqbb9wKC0XtrWEGlpekjD76S0JI061mnvBPYGKyyeLYGHhpeSaRP18VoFFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=KI+B6ttO621OHDNRPg64lVv/EMUfvHI6fB7n0Xxw7V8=;
	b=F4RRZzXipg8UER+eS0eKiwfRDzt6C4PLEoCK1W75lB9fsFK1OGojDAztJCv0QA7RYTOl
	 OiChNFDbLwobXP+KXMdmJlTuRVKKqPU7WwDMuXy0snJzu86KnSW6z1Badh+P+mYbYV67C
	 I430uhTovB1NCrDlC2cYThSAQmDiSyGyoBRc1yy4cU7TSRiTQN2jz6gqWzekrQ3XOwwCF
	 BlAmxEIbuxSTDrxqrq3F5eP2tmTyqHhoC6dARpyr+/TeZdSEYzHD9IG0egP4l5Lug9Ay3
	 Y3+ou1MAHUOKm9WKtjaRR1o2VpISj74HbyNFPb6TE9bOQ6Cy91VkDpuQJw1ovmyjGgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFCaDbgs;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 950A3606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 17:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 950A3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFCaDbgs
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f16b711e33so2718403f8f.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 09:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739743; x=1799344543; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KI+B6ttO621OHDNRPg64lVv/EMUfvHI6fB7n0Xxw7V8=;
        b=bFCaDbgsGAx8u6DebPa5DFNq4RsRtcUqMy3t9pXt3JlotgbyQQd4ZgE/P+UuJwd7qe
         5vFg1NeoLCpvlwJrjo4uBND3k5Qm5fGIHji9+qk57cAXckaylPwOSO/N7VniX/839hoE
         ZAIm65h9NzOybn4Z4i+AToT0B644s7bMj3vcd/VNZjEecbVunEfgF5qe6T8SMVikeBD5
         wX4P2QwI1ttYEVBicPyRIpzyG1nv+vvnzhJNeX+4sUWW1ulcJ5cbT9PkutQW/x0Oc+2m
         t2ZvwQGlX1uv3ZNCQRYiTm7vF96mVnemGCTEGGY63bv8e0ti/6//MuiVY0lb4WJGAKNu
         Tl+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739743; x=1799344543;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KI+B6ttO621OHDNRPg64lVv/EMUfvHI6fB7n0Xxw7V8=;
        b=WB1LkTt2kxTs7oDJOWYKH0xF+ZqeoqhKMH2Nx9/KizVc9d3avjmFPtTHQTKHcB4KY0
         E1uA6WTdKdc1WtK8oMcEFGNWE/W8KHhEWHTkRk7MbDg7PHThPDHZJ2V8u65ftkF34Eeq
         G7GrHl1KDtwyiNbWw04Q9k2uFLjg4Xb82BJkujDGOXSSP/ySNA+7eVWxyDaIO2LKhBo7
         bYeYA2aN4EhIG+2vFgd9U+vF1qy2tY0FwNa/IFu0ij3blleioBlU7wND84kG616yD4hL
         ozlUDBGk2vFRXxjycJA2YxCKc28YTx2gUan7j7+Qdy2CXODw7YxPUaNuNwBlZzILTLx2
         CI1A==
X-Gm-Message-State: AB4q+uGwvdp9hMIL83tBnM8y+U0AyvqkFtGkR/JxSAi6nf8dJRjna9A3
	DXxeqbCHtZ1cJnNgdwrb/ZZbGZObAY8NmPS/THoWMC/vy+XNeMLSjUNy
X-Gm-Gg: AZFdTZcdlHFvuGcfMZAmVjhvPdSfsdZtsu4mos9heIPD1SMO3wg1jq3LTYYyhg+EsS+
	rDUZVzMf6wBb1TJxxLhaqmFMNuUpu0VpXki3y+Eaemkh/Zdtx9xZswq1ePT6uPsqPJiYILBWpxr
	JBu4ZCCipx9fRUk0Kqqn+emFaj0PFhJ0e4My3wJ/7n08iqjeNO03FL6VgcRVafI15kjqlMqRdh0
	ws04qZ49OBoC6RwB+CnC9iur25xedzLHk05wmu7bsGtNfetBq9O6bZ7ikHNmnY0dNI9PZ04C64P
	t+28PJhua0fg6mEbTyQCbHWLxErtNc7mhT8x6UsFxKwvfexiaLyHEThupIGSlc8S94ULbRyoIdt
	HhFJKJrYov1aA8oxFkXK8QV3p04hVJcliTV0vu2ryzR9FI1P35z2x2bHpxw97Fg4+5kS8oIJvKq
	q0oDdSmKQN79qWHm0fh4RLGDlTTfn6JscJhezVda8zPT3s92b8seHdHFlunSL9qEmYr0+AV/gmm
	Nnqe4NDao55tb2Ja0YkVqlyP2oIuwxTlQDHX3TLLOkJzK45h4KYAkR5yCH4n72KYeznzewrpTGy
	VHlikO0rXCTJEo7n+xqaVmJkggtsmgYol5Js6up/qvdhKugv
X-Received: by 2002:a05:600c:4e88:b0:4bd:bb06:c60b with SMTP id 5b1f17b1804b1-4bdcf8bea84mr506797205e9.8.1798739742536;
        Thu, 31 Dec 2026 09:55:42 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm641499755e9.3.2026.12.31.09.55.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:55:41 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: stable@vger.kernel.org,
	Mahesh Bandewar <maheshb@google.com>,
	netdev@vger.kernel.org,
	Matteo Croce <mcroce@redhat.com>
Subject: [PATCH net v2 1/2] ipvlan: pull the L3 header relative to the network header
Date: Thu, 31 Dec 2026 20:50:59 +0300
Message-ID: <20261231175502.432864-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231175502.432864-1-omermetekaya0@gmail.com>
References: <20261231175502.432864-1-omermetekaya0@gmail.com>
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

ipvlan_get_L3_hdr() uses pskb_may_pull() with L3 sizes. All transmit modes
call it with skb->data at the Ethernet header, so the last 14 bytes of the
L3 header may still sit in the frags and stale data past skb->tail is
parsed instead. The address lookup then fails, and in private mode the
packet bypasses the isolation check and reaches the other slave through
the lower device.

Use pskb_network_may_pull().

Found by Sashiko. Tested in QEMU with 5000 byte packets that have 14
linear bytes, sent between two slaves in private L2 mode: 10 of 10 were
delivered before, none after the change.

Fixes: 2ad7bf363841 ("ipvlan: Initial check-in of the IPVLAN driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v2:
- Only the commit message: all transmit modes are affected, and the stale
  data is past skb->tail, not in the headroom

 drivers/net/ipvlan/ipvlan_core.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ipvlan/ipvlan_core.c b/drivers/net/ipvlan/ipvlan_core.c
index 9bdfe403bb..685b101dc9 100644
--- a/drivers/net/ipvlan/ipvlan_core.c
+++ b/drivers/net/ipvlan/ipvlan_core.c
@@ -154,7 +154,7 @@ void *ipvlan_get_L3_hdr(struct ipvl_port *port, struct sk_buff *skb, int *type)
 	case htons(ETH_P_ARP): {
 		struct arphdr *arph;
 
-		if (unlikely(!pskb_may_pull(skb, arp_hdr_len(port->dev))))
+		if (unlikely(!pskb_network_may_pull(skb, arp_hdr_len(port->dev))))
 			return NULL;
 
 		arph = arp_hdr(skb);
@@ -166,7 +166,7 @@ void *ipvlan_get_L3_hdr(struct ipvl_port *port, struct sk_buff *skb, int *type)
 		u32 pktlen;
 		struct iphdr *ip4h;
 
-		if (unlikely(!pskb_may_pull(skb, sizeof(*ip4h))))
+		if (unlikely(!pskb_network_may_pull(skb, sizeof(*ip4h))))
 			return NULL;
 
 		ip4h = ip_hdr(skb);
@@ -184,7 +184,7 @@ void *ipvlan_get_L3_hdr(struct ipvl_port *port, struct sk_buff *skb, int *type)
 	case htons(ETH_P_IPV6): {
 		struct ipv6hdr *ip6h;
 
-		if (unlikely(!pskb_may_pull(skb, sizeof(*ip6h))))
+		if (unlikely(!pskb_network_may_pull(skb, sizeof(*ip6h))))
 			return NULL;
 
 		ip6h = ipv6_hdr(skb);
@@ -198,7 +198,7 @@ void *ipvlan_get_L3_hdr(struct ipvl_port *port, struct sk_buff *skb, int *type)
 		    ip6h->nexthdr == NEXTHDR_ICMP) {
 			struct icmp6hdr	*icmph;
 
-			if (unlikely(!pskb_may_pull(skb, sizeof(*ip6h) + sizeof(*icmph))))
+			if (unlikely(!pskb_network_may_pull(skb, sizeof(*ip6h) + sizeof(*icmph))))
 				return NULL;
 
 			ip6h = ipv6_hdr(skb);
@@ -206,8 +206,9 @@ void *ipvlan_get_L3_hdr(struct ipvl_port *port, struct sk_buff *skb, int *type)
 
 			if (icmph->icmp6_type == NDISC_NEIGHBOUR_SOLICITATION) {
 				/* Need to access the ipv6 address in body */
-				if (unlikely(!pskb_may_pull(skb, sizeof(*ip6h) + sizeof(*icmph)
-						+ sizeof(struct in6_addr))))
+				if (unlikely(!pskb_network_may_pull(skb, sizeof(*ip6h) +
+							    sizeof(*icmph) +
+							    sizeof(struct in6_addr))))
 					return NULL;
 
 				ip6h = ipv6_hdr(skb);
-- 
2.43.0

